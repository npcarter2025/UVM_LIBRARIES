//-------------------------------------------------------------
//    Copyright 2011 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
// SYNOPSYS CONFIDENTIAL - This is an unpublished, proprietary work of 
// Synopsys, Inc., and is fully protected under copyright and trade 
// secret laws. You may not view, use, disclose, copy, or distribute this 
// file or any information contained herein except pursuant to a valid 
// written license from Synopsys. 
//
//-------------------------------------------------------------

`ifndef  OVM_VCS_MSGLOG_PKG
`define OVM_VCS_MSGLOG_PKG
package msglog_pkg;
   
//----------------------------------------------------------------------------
// msglog_msgname
//----------------------------------------------------------------------------
class msglog_msgname;
  string  name;
  int     stream_id;

  function new(string name, int stream_id);
    this.name        = name;  
    this.stream_id   = stream_id;
  endfunction
endclass

//----------------------------------------------------------------------------
// msglog
//----------------------------------------------------------------------------
  static int cur_stream_id = 0;
  static int cur_msgname_id = 0;

  static string         stream_aa[int];
  static msglog_msgname msgname_aa[int];
  static string         xtend_msg_aa[int];

  static int recording_detail_fptr = 0;  // default is to not record

  // create_stream
  static function int create_stream(string name);
    // associate the msglog stream with an id/handle and store
    cur_stream_id++;
    stream_aa[cur_stream_id] = name;
    return cur_stream_id;
  endfunction
 
  // create_msgname
  static function int create_msgname(string name, int stream_id);
    msglog_msgname mname;
    if ( !(stream_aa.exists(stream_id)) ) return 0; // error check
    // associate the msglog msgname with an id/handle and store
    cur_msgname_id++;
    mname = new(name, stream_id);
    msgname_aa[cur_msgname_id] = mname;
    return cur_msgname_id;
  endfunction
 
  // begin_transaction
  static function bit begin_transaction(int msgname_id, string header="", string msg="");
    string         stream, msgname;

    if (!(decode_msgname_id(msgname_id, stream, msgname))) return 0;

    if (recording_detail_fptr != 0)
      $fdisplay(recording_detail_fptr,"@ %0t: %0s (%0d):  Stream: %0s   Msgname: %0s", $time, msg, msgname_id, stream, msgname);

    msgname = map_name(msgname);
    stream  = map_name(stream);
    $vcdplusmsglog(stream, _vcs_msglog::XACTION, msgname, _vcs_msglog::NORMAL, header, msg, _vcs_msglog::START);
    xtend_msg_aa[msgname_id] = "";
    return 1;
  endfunction

  // xtend_transaction_msg -- build message to display during end_transaction
  static function bit xtend_transaction_msg(int msgname_id, string msg);

    if (!(xtend_msg_aa.exists(msgname_id))) return 0; // error check

    if (recording_detail_fptr != 0)
      $fdisplay(recording_detail_fptr,"@ %0t: Xtend (%0d): %0s", $time, msgname_id, msg); 

    if (xtend_msg_aa[msgname_id] != "")
      xtend_msg_aa[msgname_id] = {xtend_msg_aa[msgname_id],"<br>",msg};
    else
      xtend_msg_aa[msgname_id] = msg;
    return 1;
  endfunction

  // end_transaction
  static function bit end_transaction(int msgname_id, string msg="");
    string         stream, msgname, tr;

    if (!(decode_msgname_id(msgname_id, stream, msgname))) return 0;

    if (recording_detail_fptr != 0)
      $fdisplay(recording_detail_fptr,"@ %0t: %0s (%0d):  Stream: %0s   Msgname: %0s", $time, msg, msgname_id, stream, msgname);

    msgname = map_name(msgname);
    stream  = map_name(stream);
    tr = xtend_msg_aa[msgname_id];
    if (tr != "") begin // sequence_items will contain values, sequences will not
      if (msg != "") 
        msg = {"<pre>", tr, "</pre><br>", msg};
      else
        msg = {"<pre>", tr, "</pre>"};
    end
    $vcdplusmsglog(stream, _vcs_msglog::XACTION, msgname, _vcs_msglog::NORMAL, "", msg, _vcs_msglog::FINISH);

    msgname_aa.delete(msgname_id); //free memory since transaction is complete
    xtend_msg_aa.delete(msgname_id); //free memory since transaction is complete
    return 1;
  endfunction

  // link_transaction
  static function bit link_transaction(int h1, int h2, string relation="", string msg="Link"); 
    string         stream, msgname1, msgname2;

    if (relation != "child") return 0;

    if (!(decode_msgname_id(h1, stream, msgname1))) return 0;
    if (!(decode_msgname_id(h2, stream, msgname2))) return 0;

    if (recording_detail_fptr != 0)
      $fdisplay(recording_detail_fptr,"@ %0t: %0s (%0d)&(%0d):  Stream: %0s   Msgname2: %0s  %0s of  Msgname1: %0s", $time, msg, h1, h2, stream, msgname2, relation, msgname1);

    msgname1 = map_name(msgname1);
    msgname2 = map_name(msgname2);
    stream   = map_name(stream);
    $vcdplusmsglog(stream, _vcs_msglog::XACTION, msgname2, _vcs_msglog::NORMAL, _vcs_msglog::CHILD, msgname1);
    return 1;
  endfunction

  // decode_msgname_id
  static function bit decode_msgname_id(input int msgname_id, output string stream, output string msgname);
    msglog_msgname mname;

    if ( !(msgname_aa.exists(msgname_id)) || !(stream_aa.exists(msgname_aa[msgname_id].stream_id))) return 0; // error check 
     
    mname   = msgname_aa[msgname_id];
    msgname = mname.name; 
    stream  = stream_aa[mname.stream_id]; 
    return 1;
  endfunction

 // map_name
 static function string map_name(string text);
   string result;
   if (text[0]>="0" && text[0]<="9")  // msglog does not accept 0-9 in the first character
     result = {"_",text};  
   else 
     result = text;

   foreach(result[i]) begin
     if (!( (result[i]>="a" && result[i]<="z") ||
            (result[i]>="A" && result[i]<="Z") ||
            (result[i]>="0" && result[i]<="9") ||
            (result[i]=="_")))
       if (result[i]==".") 
        result[i] = "$";  // use "#" to denote testbench logical hierarchy separator
       else  
        result[i] = "_";
   end
   return result;
 endfunction

endpackage // msglog_pkg
   
`endif //  `ifndef OVM_VCS_MSGLOG_PKG
   