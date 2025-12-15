#!/bin/bash

echo "Running Post Install Script...."

# This script is for installing VCS Docs under $VCS_HOME/doc/ area

usage()
{
cat << EOF
usage: $0

This script is for installing VCS Docs under $VCS_HOME/doc/ area 

OPTIONS:
   -h      Show this message
   -post_install Install the VCS Docs to the already existing VCS_HOME
EOF
}

## Understand Whether VCS is installed and the corresponding Version
getVcsVersion()
{
 export VCS_HOME=$vcs_home
 export PATH=$VCS_HOME/bin:$PATH
 add=""
 vcsidPlatformFlag=""

 if [[ $platform =~ "linux64" ]]; then
    vcsidPlatformFlag="-full64"   
 elif [ -d "$vcs_home/linux64" ]; then
    vcsidPlatformFlag="-full64"   
 fi   

 full_version=`vcs -id $vcsidPlatformFlag |grep 'Compiler version' |awk '{print $5}'`
 vcs_release_version=${full_version/\_Full64/}

 if [[ $full_version =~ "SP1" ]]; then
    add="-sp1"
 fi
 if [[ $full_version =~ "SP2" ]]; then
    add="-sp2"
 fi
 
 version=`vcs -id $vcsidPlatformFlag |grep 'vcs script version' |awk '{print $5}'`
 
 trim_version=$version
 trim_version=${trim_version/[A-Z]-/}

 tool=`vcs -id $vcsidPlatformFlag |grep 'Compiler version' |awk '{print $4}'`
 if [[ "$tool" =~ "VCS-MX" ]]; then
    product="vcs-mx"
    product_header="VCS_MX"
 else
    product="vcs"
    product_header="VCS"
 fi

}


## Banner kind of Message
getMsg()
{
cat << EOF
-----------------------------------------------------------------------------------
This Post Install script helps you to install VCS SmartSearch Documentation (VCS doc search tool) along with the Product Installation, provided you have downloaded the required VCS SmartSearch Doc (with python) from SolvNet already.
Note: VCS SmartSearch Documentation and Python installation are need to be in sync with VCS installation. 
Example: 
ECS downloaded docs & Python will work only with VCS ECS and ECS-* releases
SP1 downloaded docs & Python will work only with VCS SP1 and SP1-* releases
SP2 downloaded docs & Python will work only with VCS SP2 and SP2-* releases and not with other releases.
The VCS SmartSearch doc and python tar files can be downloaded from SolvNet :
https://solvnetplus.synopsys.com/ --> Documentation --> VCS --> VCS SmartSearch Help
-----------------------------------------------------------------------------------
EOF
}

wishToInstall() 
{
  case $installDoc in
        [Nn]* ) 
        	echo "If you want Install VCS Docs explicitly, run $vcs_home/etc/post_install.sh " 
        	exit;;
	[Yy]* )
               check_doc_python_source_dir
  esac
}

check_doc_python_source_dir()
{
     if [ -z $docSourcePath ] || [ ! -d $docSourcePath ]; then
           echo "Error!! - Given docSourcePath directory $docSourcePath doesn't exists or not accessible.Please provide the correct path"
           exit 1
     fi

     if [ -z $pythonPath ] || [ ! -d $pythonPath ]; then
           echo "Error!! - Given pythonPath directory $pythonPath doesn't exists or not accessible.Please provide the correct path"
           exit 1
     fi
}

## Get the Doc tar file directory path. Please Note this filed should be download from SolvNet
getDocDir()
{
  read -p "Enter the full path to the source directory containing VCS Docs+SmartSearch tarball :" docSourcePath
  while [ ! -d $docSourcePath ] || [ -z $docSourcePath ]
   do
    echo "[WARNING] Given directory path $docSourcePath doesn't exists or not accessible.Please provide the correct path"
    read -p "Enter the full path to the source directory containing VCS Docs+SmartSearch tarball :" docSourcePath
   done

}

## Get the Python tar file directory path. Please Note this filed should be download from SolvNet
getPythonDirPath()
{
    read -p "Enter the full path to the source directory containing python tarball :" pythonPath
    python_file="vcs_smartsearch_python*.tar.gz"
    
    checkPythonAndInstall    

}


## Process for the downloaded Doc file .tarz name from SolvNet
checkDocFile()
{
 doc_file="${product}_docs_${trim_version}${add}.tar.gz"

 while [ ! -e $docSourcePath/$doc_file ]
  do
	echo "-------------------------------------------------------------------------------------------------------"
	echo "[WARNING] The needed VCS SmartSearch Documentation tar file $doc_file is not available under $docSourcePath"
	echo "VCS SmartSearch Documentation need to be in sync with VCS release.(i.e. only $doc_file can installed with $vcs_release_version release.)"
	echo "Example:"
	echo "ECS downloaded docs & Python will work only with VCS ECS and ECS-* releases"
	echo "SP1 downloaded docs & Python will work only with VCS SP1 and SP1-* releases"
	echo "SP2 downloaded docs & Python will work only with VCS SP2 and SP2-* releases and not with other releases."
	echo "You can download $doc_file from SolvNet at:"
	echo "https://solvnetplus.synopsys.com/ --> Documentation --> VCS --> VCS SmartSearch Help"
	echo "-------------------------------------------------------------------------------------------------------"
	if [[ $post_install -eq 1 ]]; then
		read -p "Please download the doc file under $docSourcePath before continuing [continue|quit] :" ynn  
		case $ynn in
			[Cc]* ) 
				if [[ ! -e $docSourcePath/$doc_file ]]; then
					echo "Error!! Still not able to find VCS Doc tar file $doc_file under $docSourcePath."
					echo "Just Quiting without installing the Docs"
					exit 1
				fi
				break;;
			[Qq]* ) 
				echo "Error!! Quiting without installing the Docs" 
				exit 1;;
			* ) echo "Please download to continue or quit.";;
		esac
	else
		echo "Error!! The needed VCS SmartSearch Documentation tar file $doc_file is not available under $docSourcePath. $product_header Documentation wont be installed now. "
		exit 1
	fi
  done
}

untarDocAndSmartSearch() {
    tarFile="$docSourcePath/$doc_file"
    echo "Untarring  $tarFile ..."
    `cd $vcs_home/doc/UserGuide && gtar zxvf $tarFile 1> /dev/null 2> /dev/null`
    if [ $? != 0 ];then
        echo "Error!! - command failed \"cd $vcs_home/doc/UserGuide && gtar zxvf $tarFile\""
        exit 1
    fi
    
    if [ -L $vcs_home/doc/UserGuide/html ]; then
        rm $vcs_home/doc/UserGuide/html     
    fi

    if [ -L $vcs_home/doc/UserGuide/pdf ]; then
        rm $vcs_home/doc/UserGuide/pdf
    fi


    if [ -d $vcs_home/doc/UserGuide/smartsearch ]; then 
        cd $vcs_home/doc/UserGuide && ln -s smartsearch/doc/html .
        cd $vcs_home/doc/UserGuide && ln -s smartsearch/doc/pdf .
    fi 

    echo ""
    echo "$product_header Docs & SmartSearch are installed under $vcs_home/doc/UserGuide/ ..."
}


## Get the VCS_HOME Instalaltion path for the post_install process
getVcsHome()
{
  read -p "Enter the full path to current VCS_HOME directory to which VCS docs would be added:" vcs_home
  while [ ! -e $vcs_home/bin/vcs ]
   do
    echo "[WARNING] - Given directory $vcs_home doesn't exists or not accessible.Please provide the correct path"
    read -p "Enter the full path to current VCS_HOME directory to which VCS docs would be added:" vcs_home
   done
}

## check whether python or python Tar ball exit
checkPythonAndInstall()
{
    python_file="vcs_smartsearch_python*.tar.gz"

    if [ -z $pythonPath ]; then
        if [[ $post_install -eq 1 ]]; then
           echo "Error!! - Given directory $pythonPath doesn't exists or not accessible.Please provide the correct path"
           getPythonDirPath
        fi

    
    elif [ ! -f $pythonPath ] && [ ! -f $pythonPath/python ] && [ ! -f $pythonPath/bin/python ] && [ ! -f $pythonPath/$python_file ] && [ -d $vcs_home/doc/UserGuide/smartsearch ]; then
         echo "-------------------------------------------------------------------------------------------------------"
         echo "[WARNING] The needed python tar file $python_file is not available under $pythonPath which is required for SmartSearch"
         echo "You can download $python_file from SolvNet at:"
         echo "https://solvnetplus.synopsys.com/ --> Documentation --> VCS --> VCS SmartSearch Help"
         echo "-------------------------------------------------------------------------------------------------------"
         if [[ $post_install -eq 1 ]]; then
            getPythonDirPath 
         else
            echo "Error!! $product_header Documentation wont be installed now. "
            exit 1
         fi
        
    elif [ -f $pythonPath/$python_file ];then
        echo "Python tarball is available at $pythonPath .... "
        if [[ $post_install -eq 1 ]]; then
           read -p "Enter the full path where you want to install python [default location will be <VCS_HOME>/doc/UserGuide]:" pythonDestinationPath
           if [ "$pythonDestinationPath" == "" ]; then
               pythonDestinationPath="default location will be <VCS_HOME>/doc/UserGuide"
           fi
        fi
        
        untarPython
        pythonModuleAndVersionCheck $pythonDestinationPath
    fi
    
}

## python module and version string 

pythonModuleAndVersionCheck()
{
    local python_installed_path="$1"
    local flag=0
    python_file="vcs_smartsearch_python*.tar.gz"

    echo "Verifying the python packages and version..."

    if [ -f $python_installed_path/$python_file ]; then
        `$python_installed_path/$python_file -c 'import PyQt5,argparse,bs4,copy,datetime,glob,gzip,json,math,nltk,numpy,os,pickle,psutil,re,scipy,shutil,signal,string,sys,time,traceback,types,xml,zlib; exit(int(sys.version_info > (3,6,5) or sys.version_info < (3,6,1)))' >& /dev/null`
        flag=$?

    elif [ -f $python_installed_path/$python_file/python ]; then
         `$python_installed_path/$python_file/python -c 'import PyQt5,argparse,bs4,copy,datetime,glob,gzip,json,math,nltk,numpy,os,pickle,psutil,re,scipy,shutil,signal,string,sys,time,traceback,types,xml,zlib; exit(int(sys.version_info > (3,6,5) or sys.version_info < (3,6,1)))' >& /dev/null`
        flag=$?

    elif [ -f $python_installed_path/$python_file/bin/python ]; then
         `$python_installed_path/bin/$python_file/python -c 'import PyQt5,argparse,bs4,copy,datetime,glob,gzip,json,math,nltk,numpy,os,pickle,psutil,re,scipy,shutil,signal,string,sys,time,traceback,types,xml,zlib; exit(int(sys.version_info > (3,6,5) or sys.version_info < (3,6,1)))' >& /dev/null`
        flag=$?
    fi
    
    if [ $flag -eq 0 ]; then
       echo "$python_installed_path can be used for SmartSearch ..."
       pythonlinkCreation $python_installed_path
    else
       echo "-------------------------------------------------------------------------------------------------------"
       echo "Error!! It seems to be an issue with python tar file $python_file available under $pythonPath."
       echo "Please verify python tar file with downloaded file."
       echo "The python tar files can be downloaded from SolvNet :"
       echo "https://solvnetplus.synopsys.com/ --> Documentation --> VCS --> VCS SmartSearch Help"
       echo "-------------------------------------------------------------------------------------------------------"
       exit 1
    fi


}

## untar pythonTarFile

untarPython()
{
     python_file="vcs_smartsearch_python*.tar.gz"
     tar_file="$pythonPath/$python_file"
     python_default_tag="default location will be <VCS_HOME>/doc/UserGuide"

     if [ "$pythonDestinationPath" == "$python_default_tag" ]; then
         echo "Untarring python at default directory $vcs_home/doc/UserGuide/ ..."
         pythonDestinationPath="$vcs_home/doc/UserGuide/"
    
     elif [ -e $pythonDestinationPath ]; then
         testDir="$pythonDestinationPath/python_path"
         mkdir -p $testDir > /dev/null 2> /dev/null
         flag=$?

         if [ $flag -eq 1 ];then
             echo "[WARNING ] Unable to untar python at $pythonDestinationPath. Instead, untarring in the default directory $vcs_home/doc/UserGuide/ ..."
             pythonDestinationPath="$vcs_home/doc/UserGuide/"
         fi


     elif [ ! -e $pythonDestinationPath ]; then
         echo "Creating directory ...."
         mkdir -p $pythonDestinationPath
         flag=$?
         
         if [ $flag -eq 1 ];then
           echo "[WARNING ] Unable to create a directory $pythonDestinationPath. Instead, untarring in the default directory $vcs_home/doc/UserGuide/ ..."
           pythonDestinationPath="$vcs_home/doc/UserGuide/"
         fi
     else
        echo "Untarring python for SmartSearch ....."
     fi

     `cd $pythonDestinationPath && gtar zxvf $tar_file 1> /dev/null 2> /dev/null`
     if [ $? != 0 ];then
         echo "Error!! - command failed \"cd $pythonDestinationPath && gtar zxvf $tar_file\""
         exit 1
     fi

}

#python Link Creation
pythonlinkCreation()
{
    local python_installed_path="$1"
    python_directory="python*_smartsearch"

    if [ -L $vcs_home/doc/UserGuide/smartsearch/python ]; then
        rm $vcs_home/doc/UserGuide/smartsearch/python
    fi 

    if [ -f $python_installed_path/$python_directory/bin/python  -a -f $docSourcePath/$doc_file ]; then
        cd $vcs_home/doc/UserGuide/smartsearch && ln -s $python_installed_path/$python_directory python 

    fi

    if [ -L $vcs_home/doc/UserGuide/smartsearch/python ]; then
        echo "Link to the installed Python is created at $vcs_home/doc/UserGuide/smartsearch ... "
    else
        echo "Link has not been created ..."
    fi

}

#######################################
#### Main Starts here  ####
#######################################

if [[ $# -lt 1 ]]; then
 post_install=1
fi

while [[ $# -ge 1 ]]
do
key=$1
case $key in
  -r)
	vcs_home=$2
	install=1
	shift
	;;
  -plat)
	platform=$2
	shift
	;;
  -docSourcePath)
    docSourcePath=$2
    shift
    ;;
  -installDoc)
    installDoc=$2
    shift
    ;;
  -pythonVersion)
    pythonPath=$2
    shift
    ;;
  -pythonDestinationPath)
    pythonDestinationPath=$2
    shift
    ;;
  -post_install)
	post_install=1;
	shift
	;;
  -h)
	usage
	shift
	;;
esac
shift
done

#echo "### $vcs_home # Platform : $platform # $post_install"

#### Flow - Docs are also installed along with the VCS Instalaltion
if [[ $install -eq 1 ]]; then
  getVcsVersion
  wishToInstall
  checkDocFile
  untarDocAndSmartSearch
  checkPythonAndInstall

fi
 

#### Flow - Docs are installed to an already existing VCS Instalaltion
if [[ $post_install -eq 1 ]]; then
  getMsg
  getVcsHome
  getVcsVersion
  getDocDir
  checkDocFile
  untarDocAndSmartSearch
  getPythonDirPath
fi
