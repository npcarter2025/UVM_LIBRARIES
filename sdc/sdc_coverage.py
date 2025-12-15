#!/usr/bin/python3
# pylint: disable=I0011,W0603,W0212,C0303,W0612,C0325
from os import path
import gzip
import argparse
import hashlib as hashlib

CLOCK_GROUP = 'CLOCK_GROUP'
MCP = 'MCP'
FALSE_PATH = "FALSE_PATH"
MAX_DELAY = "MAX_DELAY"
SET_CASE = "SET_CASE"
CLK = "CLK"
is_gui = False#True
row_id=0
PRINT_STATUS = 0
mcpLogs_dir = "mcpLogs"
ifMcpLogs = False

#remove this idx value from command string
checkSumIdx = -2
count = 0
report = []
debug = False

class Lines():
    def __init__(self, line, status, print_status):
        self.line = line
        self.status= status
        self.print_status=print_status

arr= []
def report_write(line, type1 = 0, status=0):
    report[0].write(line)
    if type1 != 1:
        arr.append(Lines(line, status, PRINT_STATUS))

paths = []

class SrcDest():
    def __init__(self, src_name, dest_name, status):
        self.src = src_name
        self.dest = dest_name
        self.status = status


class BaseDb():

    PATH_COUNT_LOC = -1
    COMMAND_NAME = None
    COMMAND_NAME_LOC = -1
    is_cg = False
    is_sca = False
    is_clk = False

    _log = None

    def __init__(self, value):
        self.value = value
        self.is_cov_build = False
        self._path_db = dict()
        self.db_status_count = [0] * 11
        self.command_summary = dict()
        self.command_hash_map = dict()
        self.path_status_db = dict()
        self.command_status = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
        self.empty_paths = []


        #super().__init__(self)

    #@abstractmethod
    def read_paths(self, command: list, path_dir):
        path_count = int(command[self.PATH_COUNT_LOC])

        paths = list()

        signal_db = SignalDb.instance()
        #if debug:
        #    print("1 : ",path_dir)
        #    for i in signal_db._path_to_path_map:
        #        print(i)
        if path_dir not in signal_db._path_to_path_map:
            for i in range (0, path_count):
                #print(self._log)
                path = self._log.readline().strip().split()
                try:
                    path_id = [int(path[0]), int(path[1])]#int(self._log.readline().strip())
                    paths.append(path_id)
                except IndexError:
                    print (path[0])
        else:
            for i in range (0, path_count):
                #print(self._log)
                path = self._log.readline().strip().split()
                try:
                    p2p = signal_db._path_to_path_map[path_dir]
                    new_pathid = p2p[int(path[0])]
                    path_id = [new_pathid, int(path[1])]#int(self._log.readline().strip())
                    paths.append(path_id)
                except IndexError:
                    print (path[0])


        command_id = command[self.COMMAND_NAME_LOC]
        #removing checksum from the list, get it checked
        command.pop(checkSumIdx)
        for i in command[self.COMMAND_NAME_LOC+1:-1]:
            command_id += " " + i
        self.command_hash_map[command_id] = command
        self._path_db[command_id] = paths

    #@abstractmethod
    def print_db(self):
        print(self._path_db)

    def isValidCategory(self, args, sum_val):
        is_valid_category = (not args.inactive and not args.active and not args.violating) or ((args.inactive and (sum_val == 1 or sum_val == 2)) or \
                                                                                                   (args.active and (sum_val == 3 or sum_val == 4)) or (args.violating and sum_val == 5))
        return is_valid_category


    #@abstractmethod
    def print_summary(self, args):
        rt_db = RtDb.instance()
        if not rt_db.get_log():
            return # Cannot proceed if rt_db is not populated
        for entry in self._path_db:
            sum_val = 0
            command_name = entry
            if self.is_cg:
                command = self.command_hash_map[command_name]
                command_name = command[1] + " " + command[2] + " -> " + command[3]

            for path in self._path_db.get(entry):
                path_info = rt_db.get_path_info(path[0])
                sum_val = path_info if path_info > sum_val else sum_val
            is_valid_category = self.isValidCategory(args, sum_val)
            if sum_val > 0:
                if is_valid_category:
                    line = self.COMMAND_NAME + "\t" + command_name + "\t\t\t: " + self.get_status(sum_val) + "\n"
                    report_write(line, 0 , sum_val)
            else:
                self.empty_paths.append(self.COMMAND_NAME + "\t" + command_name)


    #@abstractmethod
    def print_empty_paths(self):
        if len(self.empty_paths) > 0:
            for item in self.empty_paths:
                report_write("\t" + item + "\n")

    #@abstractmethod
    def get_empty_path_count(self):
        return len(self.empty_paths)


    #@abstractmethod
    def build_coverage_summary(self):
        if self.is_cov_build:
            return
        self.is_cov_build = True
        rt_db = RtDb.instance()
        SignalDb.instance()
        if not rt_db.get_log():
            return # Cannot proceed if rt_db is not populated
        #self.empty_paths = []
        #self.command_status = [0, 0, 0, 0, 0]
        for entry in self._path_db:
            status_count = [0] * 11
            sum_val = 0
            for path_f in self._path_db.get(entry):
                path = path_f[0]
                path_info = rt_db.get_path_info(path)
                path_frequency = path_f[1]#signal_db.get_path_info(path)[2]
                #path_frequency = signal_db.get_path_info(path)[2]
                #if self.is_sca:
                #    print(path_info)
                #    print(path)
                self.db_status_count[path_info-1] += path_frequency
                status_count[path_info-1] += path_frequency
                if entry in self.path_status_db:
                    self.path_status_db[entry].append([int(path_info), path, path_frequency])
                else:
                    self.path_status_db[entry] = [[int(path_info), path, path_frequency]]
                sum_val = path_info if path_info > sum_val else sum_val
            if sum_val <= 0:
                self.empty_paths.append(self.COMMAND_NAME + "\t" + entry)

            tot_paths_for_command = sum(status_count)
            if tot_paths_for_command == 0:
                summary = [0, status_count, 0, 0, 0, 0, 0]
                self.command_summary[entry] = summary
                continue
            active_and_vio_percentage = round((status_count[4] / tot_paths_for_command) * 100,2)
            active_and_within_window = round((status_count[3] / tot_paths_for_command) * 100,2)
            active_percentage = round((status_count[2] / tot_paths_for_command) * 100,2)
            inactive_percentage = round((status_count[0] / tot_paths_for_command) * 100,2)
            inactive_suspended = 0
            if self.is_cg:
                inactive_suspended = round((status_count[1] / tot_paths_for_command) * 100,2)
            summary = [tot_paths_for_command, status_count, active_and_vio_percentage, active_and_within_window, active_percentage, inactive_suspended, inactive_percentage, sum_val]
            self.command_summary[entry] = summary
            self.command_status[sum_val-1] += 1


    def cmd_counts(self):
        return self.command_status

    #@abstractmethod
    def print_coverage_summary(self, args):
        rt_db = RtDb.instance()
        is_Written = False
        for entry in self.command_summary:
            summary = self.command_summary[entry]
            tot_paths_for_command = summary[0]
            if tot_paths_for_command == 0:
                continue
            status_count_temp = summary[1]
            command_name = entry
            if self.is_cg:
                command = self.command_hash_map[command_name]
                command_name = command[1] + " " + command[2] + " -> " + command[3]

            if self.is_sca:
                status1 = summary[1][5]
                status2 = summary[1][6]
                print_status = -1
                if (status1 == 1):
                    print_status =6
                elif (status2 == 1):
                    print_status = 7
                else :
                    print_status = 8
                #print_status = 6 if (status == 1) else 7  
                line = self.COMMAND_NAME + " " + command_name + " : " + self.get_status(print_status)
                #if print_status == 7:
                #    path = self._path_db.get(entry)
                #    test = rt_db.get_path_test_info(path[0][0])
                #    line = line + " (Failed in test " + test + ")"
                report_write(line)
                report_write("\n", 1)
                is_Written = True
                continue 

            if self.is_clk:
                status1 = summary[1][8]
                status2 = summary[1][9]
                print_status = -1
                if (status1 == 1):
                    print_status = 9
                elif (status2 == 1):
                    print_status = 10
                else :
                    print_status = 11
                line = self.COMMAND_NAME + " " + command_name + " : " + self.get_status(print_status)
                #if print_status == 9:
                #    path = self._path_db.get(entry)
                #    test = rt_db.get_path_test_info(path[0][0])
                #    line = line + " (Failed in test " + test + ")"

                report_write(line)
                report_write("\n", 1)
                is_Written = True
                continue 
            line = self.COMMAND_NAME + " " + command_name + " : " +self.get_status(int(summary[7])) +"\nTotal Paths  \t: \t\t\t\t\t\t" + str(tot_paths_for_command) + "\n"
            report_write(line)
            if status_count_temp[4] > 0 and (not args.inactive and not args.active):
                line = "Violating Paths : \t\t\t\t\t\t" + str(status_count_temp[4]) + " (" + str(summary[2]) + "%)" + "\n"
                report_write(line)
            if (status_count_temp[2] + status_count_temp[3]) > 0 and (not args.inactive and not args.violating):
                line = "Active Paths    : \t\t\t\t\t\t" + str(status_count_temp[2]+status_count_temp[3]) + " ("+ str(round(summary[4]+summary[3],2)) + "%)" + "\n"
                report_write(line)
            if (status_count_temp[0] > 0) and (not args.violating and not args.active):
                line = "Inactive Paths  : \t\t\t\t\t\t" + str(status_count_temp[0]) + " ("+ str(summary[6]) + "%)\n"
                report_write(line)
            if self.is_cg:
                if status_count_temp[1] > 0 and (not args.violating and not args.active):
                    line = "Clock Sanity Disabled Paths : \t\t\t" + str(status_count_temp[1]) + " ("+ str(summary[5]) + "%)" + "\n"
                    report_write(line)

            report_write("\n", 1)

        if is_Written:
            report_write("\n")

    #@abstractmethod
    def get_status(self, status):
        if status == 1:
            return "INACTIVE"
        if status == 2:
            return "INACTIVE & CLK_SANITY_SUPPRESSED"
        elif status == 3:
            return "ACTIVE"
        elif status == 4:
            return "ACTIVE"
        elif status == 5:
            return "VIOLATING"
        elif status == 6:
            return "INACTIVE"  # set_case inactive 
        elif status == 7:
            return "PASSING" # set case passing
        elif status == 8:
            return "VIOLATING" # set case violating
        elif status == 9:
            return "INACTIVE"  # clock period passing
        elif status == 10:
            return "PASSING" # clock period error
        elif status == 11:
            return "VIOLATING" # clock period error

    #@abstractmethod
    def get_status_count(self, status):
        return self.db_status_count[status]

    def printActiveInactive(self,  signl_db, violating_paths, active_paths, inactive_paths, inactive_clk_suppressed_paths, path_count):
        if len(violating_paths) > 0:
            report_write(self.get_status(5), 0, 5)
        elif len(active_paths) > 0:
            report_write(self.get_status(4), 0, 4)
        elif len(inactive_clk_suppressed_paths) > 0:
            report_write(self.get_status(2), 0, 2)
        elif len(inactive_paths) > 0:
            report_write(self.get_status(1), 0, 1)

        total_paths = sum(path_count)
        violating_percent = round(path_count[0]*100/float(total_paths), 2)
        active_percent = round(path_count[1]*100/float(total_paths), 2)
        inactive_percent = round(path_count[2]*100/float(total_paths), 2)
        inactive_clk_percent = round(path_count[3]*100/float(total_paths), 2)

        report_write("\n")

        if total_paths != 0:
            line = "Total Paths     : \t\t\t\t" + str(total_paths) + "\n"
            report_write(line)
        if len(violating_paths) != 0:
            line = "Violating Paths : \t\t\t\t" + str(path_count[0]) + " (" + str(violating_percent) + "%)" + "\n"
            report_write(line)
        if len(active_paths) != 0:
            line = "Active Paths    : \t\t\t\t" + str(path_count[1]) + " ("+ str(active_percent) + "%)" + "\n"
            report_write(line)
        if len(inactive_paths) != 0:
            line = "Inactive Paths  : \t\t\t\t" + str(path_count[2]) + " ("+ str(inactive_percent) + "%)\n"
            report_write(line)
        if len(inactive_clk_suppressed_paths) != 0:
            line = "Clock Sanity Disabled Paths : \t" + str(path_count[3]) + " ("+ str(inactive_clk_percent) + "%)" + "\n"
            report_write(line)



        for k in signl_db.inst_names1.values():
            if k in violating_paths or k in active_paths or k in inactive_paths or k in inactive_clk_suppressed_paths:
                report_write("\nDesign " + k + "\n")
            if k in violating_paths:
                for i in violating_paths[k]:
                    report_write(i.src + " -> " + i.dest + "\t" +self.get_status(i.status) + "\n")
            if k in active_paths:
                for i in active_paths[k]:
                    report_write(i.src + " -> " + i.dest + "\t" +self.get_status(i.status) + "\n")
            if k in inactive_paths:
                for i in inactive_paths[k]:
                    report_write(i.src + " -> " + i.dest + "\t" +self.get_status(i.status) + "\n")
            if k in inactive_clk_suppressed_paths:
                for i in inactive_clk_suppressed_paths[k]:
                    report_write(i.src + " -> " + i.dest + "\t" +self.get_status(i.status) + "\n")

    def isValid(self, vector):
        index = vector.rfind("[")
        arrid = vector[index+1:-1]
        return arrid.isdigit(), arrid

    def getVectorName(self, vector):
        if vector[-1] == ']':
            return vector[:vector.rfind("[")]
        elif vector[-1] == '}':
            return vector[:vector.rfind("{")]

    def appendToLast(self, srcdest, arrid):
        dest = srcdest.dest
        dest_arr = list(dest)
        index = -1
        if dest[-1] == ']':
            index = dest.rfind('[')
            dest_arr[index] = '{'
            dest_arr[-1] = '}'
        else:
            index = dest.rfind('{')

        comm_id = dest.rfind(',')
        dot_id = dest.rfind("...")
        next_id = int(arrid)
        if comm_id == -1:
            if dot_id == -1:
                cur_id = int(dest[index+1:-1])
                #if cur_id == next_id - 1:
                #    dest_arr.insert(-1, "..." + arrid)
                #else:
                dest_arr.insert(-1, "," + arrid)

            else:
                cur_id = int(dest[dot_id + 3:-1])
                if cur_id == next_id - 1:
                    del dest_arr[dot_id + 3:-1]
                    dest_arr.insert(-1,  arrid)
                else:
                    dest_arr.insert(-1, "," + arrid)

        else:
            if dot_id == -1:
                cur_id = int(dest[comm_id+1:-1])
                cur_id1 = dest[:comm_id].rfind(',')
                if cur_id1 == -1:
                    cur1_int = int(dest[index+1:comm_id])
                    if (cur1_int +1 == cur_id) and (cur_id == next_id - 1):
                        del dest_arr[comm_id:-1]
                        dest_arr.insert(-1, "..." + arrid)
                    else:
                        dest_arr.insert(-1, "," + arrid)
                else:
                    cur1_int = int(dest[cur_id1+1:comm_id])
                    if (cur1_int +1 == cur_id) and (cur_id == next_id - 1):
                        del dest_arr[comm_id:-1]
                        dest_arr.insert(-1, "..." + arrid)
                    else:
                        dest_arr.insert(-1, "," + arrid)


            else:
                if comm_id > dot_id:
                    cur_id = int(dest[comm_id+1:-1])
                    cur_id1 = dest[:comm_id].rfind(',')
                    cur_id2 = dest[:comm_id].rfind('...')
                    if cur_id1 == -1:
                        cur1_int = int(dest[cur_id2+3:comm_id])
                        if (cur1_int +1 == cur_id) and (cur_id == next_id - 1):
                            del dest_arr[comm_id:-1]
                            dest_arr.insert(-1, "..." + arrid)
                        else:
                            dest_arr.insert(-1, "," + arrid)

                    else:
                        cur1_int = int(dest[cur_id1+1:comm_id])
                        if (cur1_int +1 == cur_id) and (cur_id == next_id - 1):
                            del dest_arr[comm_id:-1]
                            dest_arr.insert(-1, "..." + arrid)
                        else:
                            dest_arr.insert(-1, "," + arrid)




        dest1 = "".join(dest_arr)
        srcdest.dest = dest1
        return srcdest


    def checkAndAppendRange(self, inst_name, src_name, dest_name, path_dict):
        #return False

        a = path_dict[inst_name]
        srcdest = a[-1]
        src_prev = srcdest.src
        dest_prev = srcdest.dest
        self.isValid(dest_prev)
        if src_prev == src_name:
            isVal, arrid = self.isValid(dest_name)
            if isVal:
                if self.getVectorName(dest_prev) == self.getVectorName(dest_name):
                    a[-1] = self.appendToLast(srcdest, arrid)
                    path_dict[inst_name] = a
                    return True
        return False


    def printSCACLK(self):
        rt_db = RtDb.instance()
        is_Written = False
        for entry in self.command_summary:
            command_name = entry
            summary = self.command_summary[entry]
            if self.is_sca:
                status1 = summary[1][5]
                status2 = summary[1][6]
                print_status = -1
                if (status1 == 1):
                    print_status = 6
                elif (status2 == 1):
                    print_status = 7
                else :
                    print_status = 8
               # print_status = 6 if (status == 1) else 7  
                line = self.COMMAND_NAME + " " + command_name + " : " + self.get_status(print_status)
                if print_status == 7:
                    path = self._path_db.get(entry)
                    test = rt_db.get_path_test_info(path[0][0])
                    line = line + " (Failed in test " + test + ")"
                report_write(line)
                report_write("\n", 1)
                is_Written = True

            if self.is_clk:
                status1 = summary[1][8]
                status2 = summary[1][9]
                print_status = -1
                if (status1 == 1):
                    print_status = 9
                elif (status2 == 1):
                    print_status = 10
                else :
                    print_status = 11
                line = self.COMMAND_NAME + " " + command_name + " : " + self.get_status(print_status)
                if print_status == 11:
                    path = self._path_db.get(entry)
                    test = rt_db.get_path_test_info(path[0][0])
                    line = line + " (Failed in test " + test + ")"
                report_write(line)
                report_write("\n", 1)
                is_Written = True

        if is_Written:
            report_write("\n")




    #@abstractmethod
    def print_detailed_path_summary(self, args):
        if self.is_clk or self.is_sca:
            self.printSCACLK()
            return

        signal_db = SignalDb.instance()
        for entry in self.path_status_db:
            path_list = self.path_status_db[entry]
            command = entry
            command_name = command
            if self.is_cg:
                command = self.command_hash_map[command]
                command_name = command[1] + " " + command[2] + " -> " + command[3]
            report_write(self.COMMAND_NAME + " " + command_name + " : ")

            violating_paths = dict()
            active_paths= dict()
            inactive_paths=dict()
            inactive_clk_suppressed_paths=dict()
            path_count = [0, 0, 0, 0]
            for path_info in path_list:
                status = path_info[0]
                path = path_info[1]
                freq = path_info[2]
                #print(status, " ", path, " ", freq)
                src_dest = signal_db.get_path_info(int(path))
                src_dest_id = signal_db.get_signals_from_path(int(path))
                is_valid_category = (not args.inactive and not args.active and not args.violating) or ((args.inactive and (status == 1 or status == 2)) or \
                                                                                                   (args.active and (status == 3 or status == 4)) or (args.violating and status == 5))
                if is_valid_category:

                    inst_name1 = signal_db.getSignal_to_inst(src_dest_id[0])
                    src_name = src_dest[0][len(inst_name1)+1:]
                    dest_name = src_dest[1][len(inst_name1)+1:]
                    #line = src_name + " -> " + dest_name + "\t" +self.get_status(status) + "\n"
                    src_dest_stat = SrcDest(src_name, dest_name, status)

                    if status == 5:
                        if inst_name1 in violating_paths:
                            retVal = self.checkAndAppendRange(inst_name1, src_name, dest_name, violating_paths)
                            if not retVal:
                                violating_paths.setdefault(inst_name1, []).append(src_dest_stat)
                        else:
                            violating_paths[inst_name1] = [src_dest_stat]
                    elif (status == 3) or (status == 4): #active
                        if inst_name1 in active_paths:
                            retVal = self.checkAndAppendRange(inst_name1, src_name, dest_name, active_paths)
                            if not retVal:
                                active_paths.setdefault(inst_name1, []).append(src_dest_stat)
                        else:
                            active_paths[inst_name1] = [src_dest_stat]
                    elif status == 2:
                        if inst_name1 in inactive_clk_suppressed_paths:
                            retVal = self.checkAndAppendRange(inst_name1, src_name, dest_name, inactive_clk_suppressed_paths)
                            if not retVal:
                                inactive_clk_suppressed_paths.setdefault(inst_name1, []).append(src_dest_stat)
                        else:
                            inactive_clk_suppressed_paths[inst_name1] = [src_dest_stat]

                    elif status == 1:
                        if inst_name1 in inactive_paths:
                            retVal = self.checkAndAppendRange(inst_name1, src_name, dest_name, inactive_paths)
                            if not retVal:
                                inactive_paths.setdefault(inst_name1, []).append(src_dest_stat)
                        else:
                            inactive_paths[inst_name1] = [src_dest_stat]

                if status == 5:
                    path_count[0] += freq
                elif (status == 3) or (status == 4): #active
                    path_count[1] += freq
                elif status == 2:
                    path_count[3] += freq
                elif status == 1:
                    path_count[2] += freq

            self.printActiveInactive(signal_db, violating_paths ,  active_paths, inactive_paths, inactive_clk_suppressed_paths, path_count)
            report_write("\n")


class McpDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'MCP'
    COMMAND_NAME_LOC = 1

    _instance = None
    _path_db = dict()
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()


class FpDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'FP'
    COMMAND_NAME_LOC = 1

    _instance = None
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()


class CgDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'CG'
    COMMAND_NAME_LOC = 1
    is_cg = True

    _instance = None
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()

class MxDelDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'MAX DELAY'
    COMMAND_NAME_LOC = 1
    is_cg = False

    _instance = None
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()

class SetCaseDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'SCA'
    COMMAND_NAME_LOC = 1
    is_sca = True

    _instance = None
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()

class ClkDb(BaseDb):
    PATH_COUNT_LOC = -1
    COMMAND_NAME = 'CLK'
    COMMAND_NAME_LOC = 1
    is_clk = True

    _instance = None
    is_cov_build = False

    #def __init__(self):
    #    raise RuntimeError('Call instance() instead')

    @classmethod
    def instance(cls):
        if cls._instance is None:
            super().__init__(cls, 1)
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def read_paths(self, command: list, path):
        return super().read_paths(command, path)

    def print_db(self):
        return super().print_db()

    def print_summary(self, args):
        return super().print_summary(args)

    def build_coverage_summary(self):
        return super().build_coverage_summary()

    def get_status(self, status):
        return super().get_status(status)

    def get_status_count(self, status):
        return super().get_status_count(status)

    def print_coverage_summary(self, args):
        return super().print_coverage_summary(args)

    def print_detailed_path_summary(self, args):
        return super().print_detailed_path_summary(args)

    def print_empty_paths(self):
        return super().print_empty_paths()

    def get_empty_path_count(self):
        return super().get_empty_path_count()




class RtDb:
    _instance = None
    _path_db = dict()
    _path_test_db = dict()

    status_count = [0] * 5
    command_summary = dict()
    is_cov_build = False
    path_status_db = dict()
    _log = None
    read_path_dbs = []
    rt_db_count = 0

    @classmethod
    def instance(cls):
        if cls._instance is None:
            cls._instance = cls.__new__(cls)

        return cls._instance

    def set_log(self, ct_log):
        self._log = ct_log

    def get_log(self):
        return self._log

    def printDB(self):
        print("============RT db=======")
        for i in self._path_db:
            print(i, " " , self._path_db[i])

    def read_paths(self, path_db_path):
        if debug:
            print("DB " , path_db_path, " reading")
        #if debug:
        #    print("RT DB ", self.rt_db_count)

        status = self._log.readline()
        if path_db_path in self.read_path_dbs or self.rt_db_count == 0:
            #if debug:
            #    print("Flow A")
            self.read_path_dbs.append(path_db_path)
            self.rt_db_count = self.rt_db_count + 1
            while status:
                path_info = status.strip().split()
                self._path_db[int(path_info[0])] = int(path_info[1])
                if (int(path_info[1]) == 8) or (int(path_info[1]) == 11):
                    self._path_test_db[int(path_info[0])] = self.get_log().name
                status = self._log.readline()
        else :
            #if debug:
            #    print("Flow B")
            signal_db = SignalDb.instance()
            p2p = signal_db._path_to_path_map[path_db_path]
            while status:
                path_info = status.strip().split()
                pid = int(path_info[0])
                new_pid = p2p[pid]
                self._path_db[new_pid] = int(path_info[1])
                if (int(path_info[1]) == 8) or (int(path_info[1]) == 11):
                    self._path_test_db[new_pid] = self.get_log().name
                status = self._log.readline()


    def compare_paths(self, new_db):
        for _ in range(0,12):
            new_db.readline()
        status = new_db.readline()
        while status:
            path_info = status.strip().split()
            path_id = int(path_info[0])
            if int(self._path_db[path_id]) < int(path_info[1]):
                self._path_db[path_id] = int(path_info[1])
            #print(path_id in self._path_test_db)
            if ((int(path_info[1])==8) or (int(path_info[1])==11)) and (path_id in self._path_test_db):
                self._path_test_db[path_id] = str(self._path_test_db[path_id]) + "/" + new_db.name
            else :
                self._path_test_db[path_id] = new_db.name
                
                
            status = new_db.readline()

    #def print_db(self):
    #    return super().print_db()

    def get_path_info(self, path_id):
        return self._path_db.get(path_id)

    def get_path_test_info(self, path_id):
        #print(self._path_test_db)
        #print(path_id)
        return self._path_test_db.get(int(path_id))

    def print_summary(self):
        print("Summary is not implemented for Rt-Db")

    def print_coverage_summary(self):
        print("Coverage Summary is not implemented for Rt-Db")

    def get_status(self):
        print("Status is not available in Rt-Db")

    def get_status_count(self):
        print("Status count is not available in Rt-Db")

    def build_coverage_summary(self):
        print("Coverage Summary is not implemented for Rt-Db")

    def print_detailed_path_summary(self):
        print("Detailed path Summary is not implemented for Rt-Db")

    def print_empty_paths(self):
        print("Empty path Summary is not implemented for Rt-Db")

    def get_empty_path_count(self):
        print("Empty path Count is not implemented for Rt-Db")


class SignalDb:
    _instance = None
    _signal_db = dict()
    _path_db = dict()
    _signal_name_to_id = dict()
    _ctdb_to_mapping_map = dict()
    _path_to_path_map = dict()
    _current_ct_db = ""
    _signal_to_inst = dict()
    _signal_db_hash = 0
    _path_db_hash = 0
    inst_names1 = dict()
    read_db_paths = []
    path_db_read_count = 0
    path_to_path_mapping = []
    signal_db_hashes = []
    path_db_hashes = []

    @classmethod
    def instance(cls):
        if cls._instance is None:
            cls._instance = cls.__new__(cls)

        return cls._instance

    def validate_db_consistency(self, db_path: str, db_name: str, db_hash):
        hash_val = build_hash_for_file(db_path)
        return hash_val

    def getSignal_to_inst(self, id1):
        return self._signal_to_inst[id1]

    def printSignalDB(self):
        print("=======Signal id to name========")
        for i in self._signal_db:
            print (i, "  ", self._signal_db[i] )

        print("=======Signal name to id========")
        for i in self._signal_name_to_id:
            print(i, "  ", self._signal_name_to_id[i])

        print("=======Path Src - Dest==========")
        for i in self._path_db:
            print (i, " ", self._path_db[i][0], " ",  self._path_db[i][1])

        print("=======local to global signal id========")
        for i in self._ctdb_to_mapping_map:
            print(i)
            for j in self._ctdb_to_mapping_map[i]:
                print (j , " " , self._ctdb_to_mapping_map[i][j])

        print("=======loacal to global path id========")
        for i in self._path_to_path_map:
            print(i)
            for j in self._path_to_path_map[i]:
                print (j , " " , self._path_to_path_map[i][j])


    def read_signal_db(self, signal_db_path: str):
        if debug:
            print('Readig signal db ', signal_db_path)
        val = self.validate_db_consistency(signal_db_path, \
                                    "Signal Db", self._signal_db_hash)
        if val in self.signal_db_hashes:
            return True
        else :
            self.signal_db_hashes.append(val)

        self._current_ct_db = signal_db_path
        normalize = False
        if signal_db_path not in self.read_db_paths:
            self.read_db_paths.append(signal_db_path)
            #print(len(self.read_db_paths))
            if len(self.read_db_paths) > 1:
                normalize = True
        else :
            return False
        if normalize:
            return self.normalize_new_db(signal_db_path)

        with gzip.open(signal_db_path, 'rt') as signal_db:
            design_count = int(signal_db.readline().strip())
            inst_c = 1
            for design in range(0, design_count):
                inst_count = int(signal_db.readline().strip().split()[1])
                inst_names = dict()
                for inst in range(0, inst_count):
                    inst_name = signal_db.readline().strip()
                    inst_names[inst+1] = inst_name
                    self.inst_names1[inst_c] = inst_name
                    inst_c += 1
                signal_count = int(signal_db.readline().strip())
                for _ in range(0, signal_count):
                    signal_info = signal_db.readline().strip().split()
                    for inst in inst_names:
                        signal_id = ((design+1) * (inst-1) * signal_count) + int(signal_info[1])
                        signal_name = inst_names[inst] + "." + signal_info[0]
                        self._signal_db[signal_id] = signal_name
                        self._signal_name_to_id[signal_name] = signal_id
                        self._signal_to_inst[signal_id] = inst_names[inst]


        return True

    def normalize_new_db(self, signal_db_path: str):
        if debug:
            print ("Normalize...")
        if signal_db_path in self._ctdb_to_mapping_map:
            return
        self._ctdb_to_mapping_map[signal_db_path] = dict()
        self.path_to_path_mapping.append(signal_db_path)
        if debug:
            print('Reading signal db ', signal_db_path)
        with gzip.open(signal_db_path, 'rt') as signal_db:
            design_count = int(signal_db.readline().strip())
            inst_c = 1
            for design in range(0, design_count):
                inst_count = int(signal_db.readline().strip().split()[1])
                inst_names = dict()
                for inst in range(0, inst_count):
                    inst_name = signal_db.readline().strip()
                    inst_names[inst_c] = inst_name
                    inst_c += 1
                signal_count = int(signal_db.readline().strip())
                for _ in range(0, signal_count):
                    signal_info = signal_db.readline().strip().split()
                    for inst in inst_names:
                        signal_id = ((design+1) * (inst-1) * signal_count) + int(signal_info[1])
                        signal_name = inst_names[inst] + "." + signal_info[0]
                        if signal_name in self._signal_name_to_id:
                            old_signal_id = self._signal_name_to_id[signal_name]
                            self._ctdb_to_mapping_map[signal_db_path][signal_id] = old_signal_id
                        else:
                            new_signal_id = len(self._signal_name_to_id)+1
                            self._ctdb_to_mapping_map[signal_db_path][signal_id] = new_signal_id
                            self._signal_db[new_signal_id] = signal_name
                            self._signal_name_to_id[signal_name] = new_signal_id
                            self._signal_to_inst[new_signal_id] = inst_names[inst]

        return True





    def read_path_db(self, signal_db_path, path_db_path):
        val = self.validate_db_consistency(path_db_path,
                                    "Path db", self._path_db_hash)
        if val in self.path_db_hashes:
            return True
        else :
            self.path_db_hashes.append(val)

        with gzip.open(path_db_path, 'rt') as path_db:
            try:
                if path_db_path not in self.read_db_paths:
                    self.read_db_paths.append(path_db_path)
                    self.path_db_read_count += 1
                else:
                    if debug:
                        print("Path db ", path_db_path, " is already read. Skipping...")
                    return

                if self.path_db_read_count == 1:
                    for line in path_db:
                        db_entry = line.strip().split()
                        path = [int(db_entry[0]), int(db_entry[1])]
                        self._path_db[int(db_entry[2])] = path
                else:
                    self._path_to_path_map[path_db_path] = dict()
                    #if debug:
                    #    print("Path to path mapping for ", path_db_path)
                    for line in path_db:
                        db_entry = line.strip().split()
                        src = int(db_entry[0])
                        dest = int(db_entry[1])
                        src_id = self._ctdb_to_mapping_map[signal_db_path][src]
                        dest_id = self._ctdb_to_mapping_map[signal_db_path][dest]
                        path_id = int(db_entry[2])
                        new_path_id = len(self._path_db)+1
                        self._path_to_path_map[path_db_path][path_id] = new_path_id
                        self._path_db[new_path_id] = [src_id, dest_id]




            except EOFError:
                self._path_db = self._path_db

        return True

    def get_path_info(self, path_id: int):
        src_dest = self._path_db[path_id]
        #mapped_src_id = -1
        #mapping_dest_id = -1

        #if self._current_ct_db in self._ctdb_to_mapping_map:
        #    mapping = self._ctdb_to_mapping_map[self._current_ct_db]
        #    mapped_src_id = mapping[int(src_dest[0])]
        #    mapping_dest_id = mapping[int(src_dest[1])]
        #else:
        #    mapped_src_id = int(src_dest[0])
        #    mapping_dest_id = int(src_dest[1])
        src_name = self._signal_db[src_dest[0]]
        dest_name = self._signal_db[src_dest[1]]

        return [src_name, dest_name]#, int(src_dest[2])]

    def get_signals_from_path(self, path_id: int):
        src_dest = self._path_db[path_id]
        #mapped_src_id = -1
        #mapping_dest_id = -1

        #if self._current_ct_db in self._ctdb_to_mapping_map:
        #    mapping = self._ctdb_to_mapping_map[self._current_ct_db]
        #    mapped_src_id = mapping[int(src_dest[0])]
        #    mapping_dest_id = mapping[int(src_dest[1])]
        #else:
        #    mapped_src_id = int(src_dest[0])
        #    mapping_dest_id = int(src_dest[1])

        #return [mapped_src_id, mapping_dest_id]
        return [src_dest[0], src_dest[1]]


def init():
    #global report
    parser = argparse.ArgumentParser(formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    mut_ex_group = parser.add_mutually_exclusive_group()
    mut_ex_group.add_argument("-l", "--list", help="File containing Runtime DB list")
    mut_ex_group.add_argument("-f", "--file", help="Runtime DB File")

    parser.add_argument("-d", "--detail", help="Create the detailed path Summary", action="store_true")
    parser.add_argument("-o", "--output", help="Name of the output file", default="coverage.rpt")
    parser.add_argument("-m", "--debug", help="Enable debug messages", action = "store_true")
    parser.add_argument("-p", "--mcpLogs", help="Absolute path of the mcpLogs directory", default = "")
    #parser.add_argument("-g", "--gui", help="Show the report in GUI", action="store_true")
    #parser.add_argument("-load", "--load", help="Load GUI from the previous run", action="store_true")

    mut_ex_group_paths = parser.add_mutually_exclusive_group()
    mut_ex_group_paths.add_argument("-i", "--inactive", help="Only print information related to inactive paths", action="store_true")
    mut_ex_group_paths.add_argument("-a", "--active", help="Only print information related to active paths", action="store_true")
    mut_ex_group_paths.add_argument("-v", "--violating", help="Only print information related to violating paths", action="store_true")
    args = parser.parse_args()

    global mcpLogs_dir
    global ifMcpLogs
    mcpLogs_dir = args.mcpLogs
    if args.mcpLogs == "":
        ifMcpLogs = False
    else :
        ifMcpLogs = True

    if args.debug:
        global debug
        debug = True
    #if args.load:
    #    loadGUI()
    #    return
    report.append(open(args.output, "w"))

    #global is_gui
    #if args.gui:
    #    print("GUI")
    #    is_gui = True
    #else:
    #    is_gui = False

    #if is_gui:
    #    global gui
    #    gui = gui_start()

    #print(args.file)
    if args.file:
        if not read_ct_db(args.file):
            exit()
        if not read_signal_db(args.file):
            exit()
        read_rt_db(args.file)
    elif args.list:
        read_rt_db_list(args.list)

    #signal_db = SignalDb.instance()
    #rt_db = RtDb.instance()
    #signal_db.printSignalDB()
    #mcp_db = McpDb.instance()
    #cg_db = CgDb.instance()
    #fp_db = FpDb.instance()
    #mx_db = MxDelDb.instance()
    #mcp_db.print_db()
    #cg_db.print_db()
    #fp_db.print_db()
    #mx_db.print_db()
    #rt_db.printDB()

    mcp_db, cg_db, fp_db, mx_del = print_summary()
    if args.detail:
        #printCommmandSummary(report, args, mcp_db, cg_db, fp_db)
        report_write("\n\n", 1)
        print_detailed_path_log(args)
    else:
        report_write("\n\n", 1)
        print_coverage_summary(args)
        #printCommandsWithZeroPaths(report, mcp_db, cg_db, fp_db)
    printCommandsWithZeroPaths(mcp_db, cg_db, fp_db, mx_del)

    #with open("super.file", "wb") as f:
    #    pickle.dump(arr, f, pickle.HIGHEST_PROTOCOL)
    #if is_gui:
    #    gui.start()



def print_detailed_path_log(args):
    #global PRINT_STATUS
    #PRINT_STATUS = 5
    report_write("Detailed path summary\n", 1)
    report_write("=====================\n\n", 1)
    mcp_db = McpDb.instance()
    cg_db = CgDb.instance()
    fp_db = FpDb.instance()
    mx_db = MxDelDb.instance()
    sca_db= SetCaseDb.instance()
    clk_db= ClkDb.instance()

    mcp_db.build_coverage_summary()
    fp_db.build_coverage_summary()
    cg_db.build_coverage_summary()
    mx_db.build_coverage_summary()
    sca_db.build_coverage_summary()
    clk_db.build_coverage_summary()

    mcp_db.print_detailed_path_summary(args)
    cg_db.print_detailed_path_summary(args)
    fp_db.print_detailed_path_summary(args)
    mx_db.print_detailed_path_summary(args)
    sca_db.print_detailed_path_summary(args)
    clk_db.print_detailed_path_summary(args)


def read_signal_db(rt_log_name: str):
    with gzip.open(rt_log_name, 'rt') as rt_log:
        mcp_directory_path = mcpLogs_dir if ifMcpLogs else rt_log.readline().strip()
        rt_log.close()

    signal_db_path = mcp_directory_path + "/.Mcp_Signal_Cov.db"
    path_db_path = mcp_directory_path + "/.mcp.SrcDestPathInfo.Coverage.log"

    signal_db = SignalDb.instance()
    return signal_db.read_signal_db(signal_db_path) and signal_db.read_path_db(signal_db_path, path_db_path)



def build_hash_for_file(file: str):
    BLOCKSIZE = 65536

    sha = hashlib.sha256()
    with gzip.open(file, 'rb') as file:
        file_buffer = file.read(BLOCKSIZE)
        while len(file_buffer) > 0:
            sha.update(file_buffer)
            file_buffer = file.read(BLOCKSIZE)

    return sha.hexdigest()


ct_db_hash = [0]
ct_db_hashes = []
def read_ct_db(rt_log_name: str):
    #global ct_db_hash
    if not path.exists(rt_log_name):
        print("Invalid Runtime time log path. Exiting...")
        return False

    with gzip.open(rt_log_name, 'rt') as rt_log:
        mcp_directory_path = mcpLogs_dir if ifMcpLogs else rt_log.readline().strip()
        #print("McpLog directory ", mcp_directory_path)
        #print("RT log name ", rt_log_name)
        rt_log.close()
    ct_log_path = mcp_directory_path + "/.mcp.CmdPathInfo.Coverage.log"
    path_to_path = mcp_directory_path + "/.mcp.SrcDestPathInfo.Coverage.log"

    hash_val = build_hash_for_file(ct_log_path)
    if hash_val in ct_db_hashes:
        return True
    else :
        ct_db_hashes.append(hash_val)
    #if ct_db_hash[0] != 0:
    #    if hash_val != ct_db_hash[0]:
    #        print("Inconsistent ct_db files are present. Skipping the runtime db")
    #        return False
    #    else:
    #        return True
    #else:
    #    ct_db_hash[0] = hash_val

    if not path.exists(ct_log_path):
        print("Invalid CT Log ", ct_log_path, " found in RT Log. Exiting...")
        return False

    mcp_db = McpDb.instance()
    cg_db = CgDb.instance()
    fp_db = FpDb.instance()
    mx_db = MxDelDb.instance()
    sca_db= SetCaseDb.instance()
    clk_db= ClkDb.instance()
    if debug:
        print ("Currently reading", ct_log_path)
    with gzip.open(ct_log_path, 'rt') as ct_log:
        #if mcp_db.get_log() is None:
        mcp_db.set_log(ct_log)
        #if cg_db.get_log() is None:
        cg_db.set_log(ct_log)
        #if fp_db.get_log() is None:
        fp_db.set_log(ct_log)
        #if mx_db.get_log() is None:
        mx_db.set_log(ct_log)
        sca_db.set_log(ct_log)
        clk_db.set_log(ct_log)

        command = ct_log.readline().strip()

        while command:
            command = command.split()
            if len(command) == 0:
                break

            if command[0] == CLOCK_GROUP:
                cg_db.read_paths(command, path_to_path)
            elif command[0] == MCP:
                mcp_db.read_paths(command, path_to_path)
            elif command[0] == FALSE_PATH:
                fp_db.read_paths(command, path_to_path)
            elif command[0] == MAX_DELAY:
                mx_db.read_paths(command, path_to_path)
            elif command[0] == SET_CASE:
                #print ("Set case")
                sca_db.read_paths(command, path_to_path)
            elif command[0] == CLK:
                clk_db.read_paths(command, path_to_path)

            command = ct_log.readline()

    return True


def read_rt_db(rt_log_path):
    if not path.exists(rt_log_path):
        print("Invalid run time log path. Exiting...")
        exit()

    rt_db = RtDb.instance()
    with gzip.open(rt_log_path, 'rt') as rt_log:
        mcpDir = rt_log.readline().strip() # skip mcpDirectory
        signal_db_path = mcpDir + "/.mcp.SrcDestPathInfo.Coverage.log"

        # Skip the violation legend for now
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        rt_log.readline()
        #if rt_db.get_log() is None:
        rt_db.set_log(rt_log)

        rt_db.read_paths(signal_db_path)

def read_rt_db_list(list_path):
    #if debug:
    #    print('Start RT db reading')
    if not path.exists(list_path):
        print("Invalid run time list path. Exiting...")
        exit()

    rt_db = RtDb.instance()

    with open(list_path) as rt_log_list:
        rt_db_path = rt_log_list.readline().strip()
        #print(rt_db_path)
        if not path.exists(list_path):
            print("Invalid run time log path. Exiting...")
            exit()
        if not read_ct_db(rt_db_path):
            exit()
        read_rt_db(rt_db_path)
        if not read_signal_db(rt_db_path):
            exit()
        if debug:
            print("Done reading... ", rt_db_path)
        rt_db_path = rt_log_list.readline().strip()
        while rt_db_path:
            if debug:
                print("Reading RT DB ...", rt_db_path)
            if not path.exists(rt_db_path):
                print("Invalid run time log path. Exiting...")
                exit()
            read_signal_db(rt_db_path)
            read_ct_db(rt_db_path)
            #read_rt_db(rt_db_path)
            #        read_rt_db(rt_db_path)
            with gzip.open(rt_db_path, 'rt') as rt_db_file:
                rt_db.compare_paths(rt_db_file)

            rt_db_path = rt_log_list.readline().strip()


def print_summary():
    mcp_db = McpDb.instance()
    cg_db = CgDb.instance()
    fp_db = FpDb.instance()
    mx_db = MxDelDb.instance()
    sca_db= SetCaseDb.instance()
    clk_db= ClkDb.instance()

    #global PRINT_STATUS
    #PRINT_STATUS = 1
    report_write("Coverage Summary\n", 1)
    report_write("===============\n\n", 1)
    #global count
    #report_write(str(count), 1)

    mcp_db.build_coverage_summary()
    fp_db.build_coverage_summary()
    cg_db.build_coverage_summary()
    mx_db.build_coverage_summary()
    sca_db.build_coverage_summary()
    clk_db.build_coverage_summary()

    commands_counts = [u + v + w + x + y + z for u , v, w, x, y, z in zip(sca_db.cmd_counts(), clk_db.cmd_counts(), mcp_db.cmd_counts(), fp_db.cmd_counts(), cg_db.cmd_counts(), mx_db.cmd_counts())]
    empty_paths = len(mcp_db.empty_paths) + len (fp_db.empty_paths) + len(cg_db.empty_paths) + len(mx_db.empty_paths)
    cmd_sum = sum(commands_counts) + empty_paths
    #print("SCA ", sca_db.cmd_counts())
    #print("CLK ", clk_db.cmd_counts())

    line = "Total commands considered      : \t" + str(cmd_sum) + "\n"
    report_write(line)
    line = "Violating commands             : \t" + str(commands_counts[4]) + " (" + str(round(commands_counts[4]*100/float(cmd_sum), 2)) + "%)" + "\n"
    report_write(line)
    #if True:#not args.inactive and not args.active:
    line = "Active commands                : \t" + str(commands_counts[3]+commands_counts[2]) + " (" + str(round((commands_counts[3]+commands_counts[2])*100/float(cmd_sum), 2)) + "%)" + "\n"
    report_write(line)
    #if True:#not args.violating and not args.inactive:
    line = "Inactive commands              : \t" + str(commands_counts[0]) + " (" + str(round(commands_counts[0]*100/float(cmd_sum), 2)) + "%)" + "\n"
    report_write(line)
    #if True:#not args.violating and not args.active:
    line = "Clock Sanity Disabled commands : \t" + str(commands_counts[1]) + " (" + str(round(commands_counts[1]*100/float(cmd_sum), 2)) + "%)" + "\n"
    report_write(line)
    line = "Commands with empty paths      : \t" + str(empty_paths) + " (" + str(round(empty_paths*100/float(cmd_sum), 2)) + "%)" + "\n"
    report_write(line)

    sca_cmds = sum(sca_db.cmd_counts())
    if sca_cmds > 0:
        line = "\nTotal Set Case commands        : \t" + str(sca_cmds) + "\n"#+ " (" +str((round(sca_cmds*100/float(cmd_sum), 2))) + "%)\n"
        report_write(line)
        line = "SCA violating commands         : \t" + str(sca_db.cmd_counts()[6]) + " (" + str(round(sca_db.cmd_counts()[5]*100/float(sca_cmds), 2)) + "%)" + "\n"
        report_write(line)
        line = "SCA passing commands           : \t" + str(sca_db.cmd_counts()[5]) + " (" + str(round(sca_db.cmd_counts()[6]*100/float(sca_cmds), 2)) + "%)" + "\n"
        report_write(line)

    clk_cmds = sum(clk_db.cmd_counts())
    if clk_cmds > 0:
        line = "\nTotal CLK commands             : \t" + str(clk_cmds) + "\n"#+ " (" +str((round(clk_cmds*100/float(cmd_sum), 2))) + "%)\n"
        report_write(line)
        line = "CLK violating commands         : \t" + str(clk_db.cmd_counts()[8]) + " (" + str(round(clk_db.cmd_counts()[8]*100/float(clk_cmds), 2)) + "%)" + "\n"
        report_write(line)
        line = "CLK passing commands           : \t" + str(clk_db.cmd_counts()[7]) + " (" + str(round(clk_db.cmd_counts()[7]*100/float(clk_cmds), 2)) + "%)" + "\n\n"
        report_write(line)



    #print(count)
    active_and_vio = mcp_db.get_status_count(4) + cg_db.get_status_count(4) \
                                    + fp_db.get_status_count(4) + mx_db.get_status_count(4)
    active_and_within_window = mcp_db.get_status_count(3)+ cg_db.get_status_count(3) \
                                    + fp_db.get_status_count(3) + mx_db.get_status_count(3)
    active = mcp_db.get_status_count(2)+ cg_db.get_status_count(2) \
                                    + fp_db.get_status_count(2) + mx_db.get_status_count(2)
    inactive_suppressed = mcp_db.get_status_count(1)+ cg_db.get_status_count(1) \
                                    + fp_db.get_status_count(1) + mx_db.get_status_count(1)
    inactive = mcp_db.get_status_count(0)+ cg_db.get_status_count(0) \
                                    + fp_db.get_status_count(0) + mx_db.get_status_count(0)

    total_paths = active_and_vio + active_and_within_window + active + inactive_suppressed + inactive
    if total_paths==0:
        return mcp_db, cg_db, fp_db, mx_db
    #print(total_paths)
    percentages = [round(active_and_vio/total_paths*100, 2), round((active+active_and_within_window)*100/total_paths, 2), \
                    round(inactive_suppressed*100/total_paths, 2), round(inactive*100/total_paths, 2)]

    line = "Total paths considered         : \t" + str(total_paths) + "\n"
    report_write(line)
    #if True:#not args.inactive and not args.active:
    line = "Violating Paths                : \t" + str(active_and_vio) + " ("+ str(percentages[0]) + "%)" + "\t# Paths with violations\n"
    report_write(line)
    #if True:#not args.violating and not args.inactive:
    line = "Active Paths                   : \t" + str(active+active_and_within_window) + " ("+ str(percentages[1]) + "%)" + "\t# Active paths with no violations\n"
    report_write(line)
    #if True:#not args.violating and not args.active:
    line = "Inactive Paths                 : \t" + str(inactive) + " ("+ str(percentages[3]) + "%)" + "\t# Inactive paths\n"
    report_write(line)
    line = "Clock Sanity Disabled Paths    : \t" + str(inactive_suppressed) + " ("+ str(percentages[2]) + "%)" + "\t# Path Disabled due to Clock Sanity Error\n"
    report_write(line)
    report_write("\n\n", 1)
    return mcp_db, cg_db, fp_db, mx_db

def printCommmandSummary(args, mcp_db, cg_db, fp_db, mx_db):
    print("command summary")
    #global PRINT_STATUS
    #PRINT_STATUS = 2
    report_write("Command Summary\n", 1)
    report_write("===============\n\n", 1)
    mcp_db.print_summary(args)
    cg_db.print_summary(args)
    fp_db.print_summary(args)
    mx_db.print_summary(args)

def printCommandsWithZeroPaths(mcp_db, cg_db, fp_db, mx_db):
    if mcp_db.get_empty_path_count() > 0 or cg_db.get_empty_path_count() > 0 or fp_db.get_empty_path_count() > 0 or mx_db.get_empty_path_count() > 0:
        #global PRINT_STATUS
        #PRINT_STATUS = 5
        report_write("\nCommands with 0 paths\n", 123)
        mcp_db.print_empty_paths()
        cg_db.print_empty_paths()
        fp_db.print_empty_paths()
        mx_db.print_empty_paths()



def print_coverage_summary(args):
    #global PRINT_STATUS
    mcp_db = McpDb.instance()
    cg_db = CgDb.instance()
    fp_db = FpDb.instance()
    mx_db = MxDelDb.instance()
    sca_db= SetCaseDb.instance()
    clk_db= ClkDb.instance()

    mcp_db.build_coverage_summary()
    fp_db.build_coverage_summary()
    cg_db.build_coverage_summary()
    mx_db.build_coverage_summary()
    sca_db.build_coverage_summary()
    clk_db.build_coverage_summary()

    #PRINT_STATUS = 4
    report_write("Detailed Command Summary\n", 1)
    report_write("================\n\n", 1)
    mcp_db.print_coverage_summary(args)
    cg_db.print_coverage_summary(args)
    fp_db.print_coverage_summary(args)
    mx_db.print_coverage_summary(args)
    sca_db.print_coverage_summary(args)
    clk_db.print_coverage_summary(args)






init()



