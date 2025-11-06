#!/bin/bash
#Usage: $0 CheckCert|ChangeOPID|GenerateCertChain
#          CheckCert: Copy security related files in image to dest path.
#          ChangeOPID: Copy security related files in image related to OPID to dest path
#          GenerateCertChain: Combine intermediate certs and device cert

fct_echo()
{
  local date="$(date '+%Y-%m-%d %H:%M:%S')"
  local uptime="$(cat /proc/uptime | awk '{print $1}')"
  echo "$(basename $0)[${date} ${uptime}] : ${*}"  
}

fct_check_dir()
{
  #P1: full path & file
  local dir=$(dirname $1)
  [ ! -d ${dir} ] && mkdir -p ${dir}
}
fct_check_and_create_sw_link()
{
  #P1: target file
  #P2: sw link
  
  if [ -h $2 ];then
    local target=$(readlink $2)
    if [ "${target}" != "$1" ];then
    	fct_echo "Info: Create softlink $2 to $1"
      rm -f $2 
      ln -s $1 $2 
    fi
  else
    rm -f $2 &>/dev/null
    fct_echo "Info: Create softlink $2 to $1"
    ln -s $1 $2 
  fi
}
	
fct_check_certs()
{
  #P1: config file
  local OPID nbr i DestFile  DefaultSourceFile OperatorUnique SourceFile filename srcdir fileext md5file DestFilemd5 recordedmd5 sourcefilemd5
  local downloaded_file
  fct_echo "fct_check_certs : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  fi

  
  nbr=$(cat $1 |jq '.CertParams.InitCertFileList|length')
  	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
  	  i=0
  	  while [ $i -lt $nbr ]
  	  do
  	    
        DestFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DestFile'|sed 's/"//g')
  	    DefaultSourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DefaultSourceFile'|sed 's/"//g')
  	    OperatorUnique=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].OperatorUnique'|sed 's/"//g')
  	    SourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].SourceFile'|sed 's/"//g')
#  	    fct_echo "Info: OperatorUnique=$OperatorUnique DestFile=$DestFile SourceFile=$SourceFile DefaultSourceFile=$DefaultSourceFile"
  	    if [ "R${DestFile}" = "R" ]||[ "${DestFile}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
  	    else
          fct_check_dir ${DestFile}
        fi
  	    if [ "R${SourceFile}" = "R" ]||[ "${SourceFile}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
        fi        
  	    if [ "R${OperatorUnique}" = "R" ]||[ "${OperatorUnique}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
        fi        
        
  	    fileext=$(echo "${DestFile}" |awk -F. '{print $NF}')
  	    md5file=$(echo "${DestFile}"  |sed "s/\.${fileext}$//")
  	    md5file=${md5file}.md5
  	    [ -f ${md5file} ] && rm -f ${md5file} 
     	  rm -f ${DestFile} &>/dev/null

  	    if [ "${OperatorUnique}" = "true" ];then
  	        if  [ "R${OPID}" != "R" ];then
  	             filename=$(basename ${SourceFile})
  	             srcdir=$(dirname ${SourceFile})
  	             if  [ -f /configs/cert/${OPID}_${filename} ];then
  	             	   fct_check_and_create_sw_link /configs/cert/${OPID}_${filename} ${DestFile}
  	             elif  [ -f ${srcdir}/${OPID}_${filename} ];then
  	             	   fct_check_and_create_sw_link ${srcdir}/${OPID}_${filename} ${DestFile}
  	             else
  	                 if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                 	   downloaded_file=$(basename ${DefaultSourceFile})
  	                 	   if  [ -f /configs/cert/${downloaded_file} ];then
  	                 	   	 fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	                       elif [ -f ${DefaultSourceFile} ];then
  	                     	 fct_check_and_create_sw_link ${DefaultSourceFile} ${DestFile}
  	                       else
  	                         fct_echo "Warning: Fail to create softlink ${DestFile}"
  	                       fi
  	                 fi
  	             fi
  	        fi
  	    else
  	        downloaded_file=$(basename ${SourceFile})
  	        if  [ -f /configs/cert/${downloaded_file} ];then
  	        	  fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	        elif [ -f ${SourceFile} ];then
  	        	  fct_check_and_create_sw_link ${SourceFile} ${DestFile}
  	        else
  	            if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	            	  downloaded_file=$(basename ${DefaultSourceFile})
  	            	  if  [ -f /configs/cert/${downloaded_file} ];then
  	            	  	fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	                  elif [ -f ${DefaultSourceFile} ];then
  	                	fct_check_and_create_sw_link ${DefaultSourceFile} ${DestFile}
  	                  else
  	                    fct_echo "Warning: Fail to create softlink ${DestFile}"
  	                  fi
  	            fi
  	        fi
  	    fi

  	    i=$(( $i + 1))
  	  done
  	fi
 fct_echo "fct_check_certs : Done"
}

fct_update_cert()
{
  #P1: config file
  #P2: Dest cert file
  local OPID nbr i DestFile  DefaultSourceFile OperatorUnique SourceFile filename srcdir fileext md5file DestFilemd5 recordedmd5 sourcefilemd5
  local downloaded_file
  fct_echo "fct_update_cert : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  fi

  
  nbr=$(cat $1 |jq '.CertParams.InitCertFileList|length')
  	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
  	  for (( i = 0; i < ${nbr} ; i ++ ))  
  	  do
  	    
        DestFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DestFile'|sed 's/"//g')
        [ "${DestFile}" != "$2" ] && continue
        
  	    DefaultSourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DefaultSourceFile'|sed 's/"//g')
  	    OperatorUnique=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].OperatorUnique'|sed 's/"//g')
  	    SourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].SourceFile'|sed 's/"//g')
#  	    fct_echo "Info: OperatorUnique=$OperatorUnique DestFile=$DestFile SourceFile=$SourceFile DefaultSourceFile=$DefaultSourceFile"
        fct_check_dir ${DestFile}

  	    if [ "R${SourceFile}" = "R" ]||[ "${SourceFile}" = "null" ];then
  	    	fct_echo "Error: SourceFile is not defined"
  	      exit 1
        fi        
  	    if [ "R${OperatorUnique}" = "R" ]||[ "${OperatorUnique}" = "null" ];then
  	    	fct_echo "Error: OperatorUnique is not defined"
  	      exit 1
        fi        
        
  	    fileext=$(echo "${DestFile}" |awk -F. '{print $NF}')
  	    md5file=$(echo "${DestFile}"  |sed "s/\.${fileext}$//")
  	    md5file=${md5file}.md5
  	    [ -f ${md5file} ] && rm -f ${md5file} 
#     	  rm -f ${DestFile} &>/dev/null

  	    if [ "${OperatorUnique}" = "true" ];then
  	        if  [ "R${OPID}" != "R" ];then
  	             filename=$(basename ${SourceFile})
  	             srcdir=$(dirname ${SourceFile})
  	             if  [ -f /configs/cert/${OPID}_${filename} ];then
  	             	   fct_check_and_create_sw_link /configs/cert/${OPID}_${filename} ${DestFile}
  	             elif  [ -f ${srcdir}/${OPID}_${filename} ];then
  	             	   fct_check_and_create_sw_link ${srcdir}/${OPID}_${filename} ${DestFile}
  	             else
  	                 if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                 	   downloaded_file=$(basename ${DefaultSourceFile})
  	                 	   if  [ -f /configs/cert/${downloaded_file} ];then
  	                 	   	 fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	                       elif [ -f ${DefaultSourceFile} ];then
  	                     	 fct_check_and_create_sw_link ${DefaultSourceFile} ${DestFile}
  	                       else
  	                         fct_echo "Warning: Fail to create softlink ${DestFile}"
  	                       fi
  	                 fi
  	             fi
  	        fi
  	    else
  	        downloaded_file=$(basename ${SourceFile})
  	        if  [ -f /configs/cert/${downloaded_file} ];then
  	        	  fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	        elif [ -f ${SourceFile} ];then
  	        	  fct_check_and_create_sw_link ${SourceFile} ${DestFile}
  	        else
  	            if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	            	  downloaded_file=$(basename ${DefaultSourceFile})
  	            	  if  [ -f /configs/cert/${downloaded_file} ];then
  	            	  	fct_check_and_create_sw_link /configs/cert/${downloaded_file} ${DestFile}
  	                  elif [ -f ${DefaultSourceFile} ];then
  	                	fct_check_and_create_sw_link ${DefaultSourceFile} ${DestFile}
  	                  else
  	                    fct_echo "Warning: Fail to create softlink ${DestFile}"
  	                  fi
  	            fi
  	        fi
  	    fi

  	    break
  	  done
  	fi
  	
 fct_echo "fct_update_cert : Done"
}
fct_check_certs_bak()
{
  #P1: config file
  local OPID nbr i DestFile  DefaultSourceFile OperatorUnique SourceFile filename srcdir fileext md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_check_certs : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  fi

  
  nbr=$(cat $1 |jq '.CertParams.InitCertFileList|length')
  	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
  	  i=0
  	  while [ $i -lt $nbr ]
  	  do
  	    
        DestFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DestFile'|sed 's/"//g')
  	    DefaultSourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DefaultSourceFile'|sed 's/"//g')
  	    OperatorUnique=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].OperatorUnique'|sed 's/"//g')
  	    SourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].SourceFile'|sed 's/"//g')
  	    fct_echo "Info: OperatorUnique=$OperatorUnique DestFile=$DestFile SourceFile=$SourceFile DefaultSourceFile=$DefaultSourceFile"
  	    if [ "R${DestFile}" = "R" ]||[ "${DestFile}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
  	    else
          fct_check_dir ${DestFile}
        fi
  	    if [ "R${SourceFile}" = "R" ]||[ "${SourceFile}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
        fi        
  	    if [ "R${OperatorUnique}" = "R" ]||[ "${OperatorUnique}" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
        fi        
        
  	    fileext=$(echo "${DestFile}" |awk -F. '{print $NF}')
  	    md5file=$(echo "${DestFile}"  |sed "s/\.${fileext}$//")
  	    md5file=${md5file}.md5
        
  	    if [ ! -f ${DestFile} ];then
  	    
            #If DestFile doesn't exist,
            #    if OPID_SourceFile / SourceFile exist, copy it to dest path & generate md5.
            #    if OPID_SourceFile / SourceFile doesn't exist,copy DefaultSourceFile to dest path & generate md5.
  	        if [ "${OperatorUnique}" = "true" ];then
  	            if  [ "R${OPID}" != "R" ];then
  	                 filename=$(basename ${SourceFile})
  	                 srcdir=$(dirname ${SourceFile})
  	                 if  [ -f ${srcdir}/${OPID}_${filename} ];then
  	                     fct_echo "Info: Copy ${srcdir}/${OPID}_${filename} to ${DestFile}"
  	                     cp -pf ${srcdir}/${OPID}_${filename} ${DestFile}
  	                     fsync ${DestFile}
  	                     md5sum ${DestFile} >${md5file}
  	                     fsync ${md5file}
  	                 else
  	                     if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                         if [ -f ${DefaultSourceFile} ];then
  	                           fct_echo "Info: Copy ${DefaultSourceFile} to ${DestFile}"
  	                           cp -pf ${DefaultSourceFile} ${DestFile}
  	                           fsync ${DestFile}
  	                           md5sum ${DestFile} >${md5file}
  	                           fsync ${md5file}
  	                         fi
  	                     fi
  	                 fi
  	            fi
  	        else
  	            if  [ -f ${SourceFile} ];then
  	                fct_echo "Info: Copy ${SourceFile} to ${DestFile}"
  	                cp -pf ${SourceFile} ${DestFile}
  	                fsync ${DestFile}
  	                md5sum ${DestFile} >${md5file}
  	                fsync ${md5file}
  	            else
  	                if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                    if [ -f ${DefaultSourceFile} ];then
  	                      fct_echo "Info: Copy ${DefaultSourceFile} to ${DestFile}"
  	                      cp -pf ${DefaultSourceFile} ${DestFile}
  	                      fsync ${DestFile}
  	                      md5sum ${DestFile} >${md5file}
  	                      fsync ${md5file}
  	                    fi
  	                fi
  	            fi
  	        fi
  	    else
  	    
            #If DestFile exists,compare md5file and DestFile
            #    if mismatch, operator downloaded new DestFile. Do nothing.
            #    if match, compare md5file and OPID_SourceFile&SourceFile (if )
            #          if match, do nothing.
            #          if mismatch, new firmware installed with updated OPID_SourceFile&SourceFile, copy OPID_SourceFile or SourceFile,generate md5.
            #          if OPID_SourceFile&SourceFile are not existing, delete DestFile & md5file
            DestFilemd5=$(md5sum ${DestFile}|awk '{print $1}')
            if [ ! -f ${md5file} ];then
              md5sum ${DestFile} >${md5file}
              fsync ${md5file}
            else
              recordedmd5=$(cat ${md5file}|awk '{print $1}')
              recordedmd5=$(echo $recordedmd5)
              if [ "R${recordedmd5}" = "R" ];then
              	md5sum ${DestFile} >${md5file}
              	fsync ${md5file}
              fi
            fi
            recordedmd5=$(cat ${md5file}|awk '{print $1}')

            if [ "${DestFilemd5}" = "${recordedmd5}" ];then
  	            if [ "${OperatorUnique}" = "true" ];then
  	                if  [ "R${OPID}" != "R" ];then
  	                     filename=$(basename ${SourceFile})
  	                     srcdir=$(dirname ${SourceFile})
  	                     if  [ -f ${srcdir}/${OPID}_${filename} ];then
  	                         sourcefilemd5=$(md5sum ${srcdir}/${OPID}_${filename}|awk '{print $1}')
  	                         if [ "${DestFilemd5}" != "${sourcefilemd5}" ];then
  	                             fct_echo "Info: Copy ${srcdir}/${OPID}_${filename} to ${DestFile}"
  	                             cp -pf ${srcdir}/${OPID}_${filename} ${DestFile}
  	                             fsync ${DestFile}
  	                             md5sum ${DestFile} >${md5file}
  	                             fsync ${md5file}
  	                         fi
  	                     else
  	                         if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                             if [ -f ${DefaultSourceFile} ];then
  	                                 sourcefilemd5=$(md5sum ${DefaultSourceFile}|awk '{print $1}')
  	                                 if [ "${DestFilemd5}" != "${sourcefilemd5}" ];then
  	                                     fct_echo "Info: Copy ${DefaultSourceFile} to ${DestFile}"
  	                                     cp -pf ${DefaultSourceFile} ${DestFile}
  	                                     fsync ${DestFile}
  	                                     md5sum ${DestFile} >${md5file}
  	                                     fsync ${md5file}
  	                                 fi
  	                             else
  	                               fct_echo "Info: Delete  ${DestFile}  ${md5file}"
  	                               rm -rf ${DestFile}  ${md5file}
  	                             fi
  	                         else
  	                           fct_echo "Info: Delete  ${DestFile}  ${md5file}"
  	                           rm -rf ${DestFile}  ${md5file}
  	                         fi
  	                     fi
  	                fi
  	            else
  	                if  [ -f ${SourceFile} ];then
  	                    sourcefilemd5=$(md5sum ${SourceFile}|awk '{print $1}')
  	                    if [ "${DestFilemd5}" != "${sourcefilemd5}" ];then
  	                        fct_echo "Info: Copy ${SourceFile} to ${DestFile}"
  	                        cp -pf ${SourceFile} ${DestFile}
  	                        fsync ${DestFile}
  	                        md5sum ${DestFile} >${md5file}
  	                        fsync ${md5file}
  	                    fi
  	                else
  	                    if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
  	                        if [ -f ${DefaultSourceFile} ];then
  	                            sourcefilemd5=$(md5sum ${DefaultSourceFile}|awk '{print $1}')
  	                            if [ "${DestFilemd5}" != "${sourcefilemd5}" ];then
  	                                fct_echo "Info: Copy ${DefaultSourceFile} to ${DestFile}"
  	                                cp -pf ${DefaultSourceFile} ${DestFile}
  	                                fsync ${DestFile}
  	                                md5sum ${DestFile} >${md5file}
  	                                fsync ${md5file}
  	                            fi
  	                        else
  	                          fct_echo "Info: Delete  ${DestFile}  ${md5file}"
  	                          rm -rf ${DestFile}  ${md5file}
  	                        fi
  	                    else
  	                      fct_echo "Info: Delete  ${DestFile}  ${md5file}"
  	                      rm -rf ${DestFile}  ${md5file}
  	                    fi
  	                fi
  	            fi
            fi
  	    fi
  	     
  	    i=$(( $i + 1))
  	  done
  	fi
 fct_echo "fct_check_certs : Done"
}

fct_check_IntermediateCA_certs()
{
  #P1: config file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  local basefilename
  
  fct_echo "fct_check_IntermediateCA_certs : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  else
    return
  fi
  [ "R${OPID}" = "R" ] && return
  
  #Create sw link in DestPath to OPID_deviceintermediateCA_N.pem in image
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
    return
  fi

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
    fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
    basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
    srcdir=$(dirname ${SourceFileNameTemplate} )
    
    rm -f ${DestPath}/${basename}_*.${fileext} &>/dev/null
    rm -f ${DestPath}/${basename}_*.md5 &>/dev/null
    
    filelist=$(ls ${srcdir}/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        basefilename=$(basename ${i})
        if [ -f /configs/cert/${basefilename} ];then
        	fct_check_and_create_sw_link ${i} ${DestFile}
        else
            fct_check_and_create_sw_link ${i} ${DestFile}
        fi
    done

    filelist=$(ls /configs/cert/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        fct_check_and_create_sw_link ${i} ${DestFile}
    done

  fi
  fct_echo "fct_check_IntermediateCA_certs : Done"
}

fct_update_IntermediateCA_certs()
{
  #P1: config file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  local basefilename
  
  fct_echo "fct_update_IntermediateCA_certs : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  else
    return
  fi
  [ "R${OPID}" = "R" ] && return
  
  #Create sw link in DestPath to OPID_deviceintermediateCA_N.pem in image
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
    return
  fi

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
    fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
    basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
    srcdir=$(dirname ${SourceFileNameTemplate} )
    
#    rm -f ${DestPath}/${basename}_*.${fileext} &>/dev/null
    rm -f ${DestPath}/${basename}_*.md5 &>/dev/null
    
    filelist=$(ls ${srcdir}/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        basefilename=$(basename ${i})
        if [ -f /configs/cert/${basefilename} ];then
        	fct_check_and_create_sw_link ${i} ${DestFile}
        else
          fct_check_and_create_sw_link ${i} ${DestFile}
        fi
    done

    filelist=$(ls /configs/cert/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        fct_check_and_create_sw_link ${i} ${DestFile}
    done

  fi
  fct_echo "fct_update_IntermediateCA_certs : Done"
}
fct_check_IntermediateCA_certs_bak()
{
  #P1: config file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_check_IntermediateCA_certs : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  else
    return
  fi
  [ "R${OPID}" = "R" ] && return
  
  #Copy OPID_deviceintermediateCA_N.pem to DestPath
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
    return
  fi

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
    fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
    basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
    srcdir=$(dirname ${SourceFileNameTemplate} )
    
    #Delete Destfile if no mapped source file exists
    filelist=$(ls ${DestPath}/${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
    	fct_echo "Info: Check dest file - ${i}"
    	srcfile=$(basename $i)
    	if [ ! -f ${srcdir}/${OPID}_${srcfile} ];then
        md5file=$(echo "${i}" |sed "s/\.${fileext}$//")
        md5file="${md5file}.md5"    		
    		fct_echo "Info: Delete ${i} & ${md5file}"
    		rm -rf ${i} ${md5file}
    	fi
    done
    
    filelist=$(ls ${srcdir}/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    for i in ${filelist}
    do
        fct_echo "Info: Check ${i}"
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        md5file=$(echo "${destfile}" |sed "s/\.${fileext}$//")
        md5file="${DestPath}/${md5file}.md5"
        #If destfile is missing, copy it from image.
        if [ ! -f ${DestFile} ];then
            fct_echo "Info: Copy ${i} to ${DestFile}"
            cp -pf ${i} ${DestFile}
            fsync ${DestFile}
            md5sum ${DestFile} >${md5file}
            fsync ${md5file}
        else
            #If destfile is present, compare md5file with destfile.
            #    if mismatch, operator downloaded new DestFile. Do nothing.
            #    if match, compare md5file and SourceFile
            #          if match, do nothing.
            #          if mismatch, new firmware installed with updated SourceFile, copy SourceFile,generate md5.

            DestFilemd5=$(md5sum ${DestFile}|awk '{print $1}')
            if [ ! -f ${md5file} ];then
              md5sum ${DestFile} >${md5file}
              fsync ${md5file}
            else
              recordedmd5=$(cat ${md5file}|awk '{print $1}')
              recordedmd5=$(echo $recordedmd5)
              if [ "R${recordedmd5}" = "R" ];then
              	md5sum ${DestFile} >${md5file}
              	fsync ${md5file}
              fi
            fi

            recordedmd5=$(cat ${md5file}|awk '{print $1}')

            if [ "${DestFilemd5}" = "${recordedmd5}" ];then
  	             sourcefilemd5=$(md5sum ${i}|awk '{print $1}')
  	             if [ "${DestFilemd5}" != "${sourcefilemd5}" ];then
  	                 fct_echo "Info: Copy ${i} to ${DestFile}"
  	                 cp -pf ${i} ${DestFile}
  	                 fsync ${DestFile}
  	                 md5sum ${DestFile} >${md5file}
  	                 fsync ${md5file}
  	             fi
  	        fi
        fi
    done
  fi
  fct_echo "fct_check_IntermediateCA_certs : Done"
}

fct_change_certs_of_opid()
{
  #P1: config file
  local OPID nbr i DestFile  DefaultSourceFile OperatorUnique SourceFile filename srcdir fileext md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_change_certs_of_opid : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  else
    return
  fi
  [ "R${OPID}" = "R" ] && return

  
  nbr=$(cat $1 |jq '.CertParams.InitCertFileList|length')
  if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
      i=0
      while [ $i -lt $nbr ]
      do
        
          DestFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DestFile'|sed 's/"//g')
          DefaultSourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DefaultSourceFile'|sed 's/"//g')
          OperatorUnique=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].OperatorUnique'|sed 's/"//g')
          SourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].SourceFile'|sed 's/"//g')
          fct_echo "Info: OperatorUnique=$OperatorUnique DestFile=$DestFile SourceFile=$SourceFile DefaultSourceFile=$DefaultSourceFile"
          if [ "R${DestFile}" = "R" ]||[ "${DestFile}" = "null" ];then
              i=$(( $i + 1))
              continue
          else
              fct_check_dir ${DestFile}
          fi
          if [ "R${SourceFile}" = "R" ]||[ "${SourceFile}" = "null" ];then
              i=$(( $i + 1))
              continue
          fi        
          if [ "R${OperatorUnique}" = "R" ]||[ "${OperatorUnique}" = "null" ]||[ "${OperatorUnique}" = "false" ];then
              i=$(( $i + 1))
              continue
          fi        
          
          fileext=$(echo "${DestFile}" |awk -F. '{print $NF}')
          md5file=$(echo "${DestFile}"  |sed "s/\.${fileext}$//")
          md5file=${md5file}.md5
          
          filename=$(basename ${SourceFile})
          srcdir=$(dirname ${SourceFile})
          if  [ -f ${srcdir}/${OPID}_${filename} ];then
              fct_echo "Info: Copy ${srcdir}/${OPID}_${filename} to ${DestFile}"
              cp -pf ${srcdir}/${OPID}_${filename} ${DestFile}
              fsync ${DestFile}
              md5sum ${DestFile} >${md5file}
              fsync ${md5file}
          else
              if [ "R${DefaultSourceFile}" != "R" ]&&[ "${DefaultSourceFile}" != "null" ];then
                  if [ -f ${DefaultSourceFile} ];then
                    fct_echo "Info: Copy ${DefaultSourceFile} to ${DestFile}"
                    cp -pf ${DefaultSourceFile} ${DestFile}
                    fsync ${DestFile}
                    md5sum ${DestFile} >${md5file}
                    fsync ${md5file}
                  fi
              fi
          fi
	         
          i=$(( $i + 1))
      done
  fi
 fct_echo "fct_change_certs_of_opid : Done"
}

fct_change_IntermediateCA_certs_of_opid()
{
  #P1: config file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_change_IntermediateCA_certs_of_opid : Starting"
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  else
    return
  fi
  [ "R${OPID}" = "R" ] && return
  
  #Copy OPID_deviceintermediateCA_N.pem to DestPath
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
    return
  fi

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
    fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
    basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
    srcdir=$(dirname ${SourceFileNameTemplate} )
    filelist=$(ls ${srcdir}/${OPID}_${basename}_*.${fileext} 2>/dev/null)
    rm -rf ${DestPath}/${basename}_*.${fileext} 
    rm -rf ${DestPath}/${basename}_*.md5 
    for i in ${filelist}
    do
        fct_echo "Info: Check ${i}"
        destfile=$(basename $i |sed "s/^${OPID}_//")
        DestFile=${DestPath}/${destfile}
        md5file=$(echo "${destfile}" |sed "s/\.${fileext}$//")
        md5file="${DestPath}/${md5file}.md5"
        fct_echo "Info: Copy ${i} to ${DestFile}"
        cp -pf ${i} ${DestFile}
        fsync ${DestFile}
        md5sum ${DestFile} >${md5file}
        fsync ${md5file}
    done
  fi
  fct_echo "fct_change_IntermediateCA_certs_of_opid : Done"
}


fct_change_opid()
{
  #P1: config file
  local OPID nbr i DestFile  DefaultSourceFile OperatorUnique SourceFile filename srcdir
  
  OPID=
  ri_host get OperatorID &>/dev/null
  if [ $? -eq 0 ];then
    OPID=$(ri_host get OperatorID|awk '{print $2}')
  fi

  
  nbr=$(cat $1 |jq '.CertParams.InitCertFileList|length')
  	if [ "R$nbr" != "R" ] && [ "$nbr" != "null" ];then
  	  i=0
  	  while [ $i -lt $nbr ]
  	  do
  	    
        DestFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DestFile'|sed 's/"//g')
  	    DefaultSourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].DefaultSourceFile'|sed 's/"//g')
  	    OperatorUnique=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].OperatorUnique'|sed 's/"//g')
  	    SourceFile=$(cat $1 |jq '.CertParams.InitCertFileList['$i'].SourceFile'|sed 's/"//g')
  	    #echo "$DestFile  $DefaultSourceFile $OperatorUnique $SourceFile"
  	    if [ "$OperatorUnique" != "true" ];then
  	      i=$(( $i + 1))
  	      continue
  	    fi
  	    
  	    if [ "R$DestFile" = "R" ]||[ "$DestFile" = "null" ];then
  	      i=$(( $i + 1))
  	      continue
  	    else
          fct_check_dir ${DestFile}
        fi
  	    if  [ "R${OPID}" != "R" ];then
  	       filename=$(basename ${SourceFile})
  	       srcdir=$(dirname ${SourceFile})
  	       if  [ -f ${srcdir}/${OPID}_${filename} ];then
  	         echo "Copy ${srcdir}/${OPID}_${filename} to ${DestFile}"
  	         cp -pf ${srcdir}/${OPID}_${filename} ${DestFile}
  	         fsync ${DestFile}
  	       fi
  	    fi
  	     
  	    i=$(( $i + 1))
  	  done
  	fi
}
fct_generate_device_chain_cert()
{
  #P1: config file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_generate_device_chain_cert : Starting"
  
  #Copy OPID_deviceintermediateCA_N.pem to DestPath
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  DestDeviceFile=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestDeviceFile'|sed 's/"//g')
  DestDeviceChainFile=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestDeviceChainFile'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
  	fct_echo "Error: DestPath is not defined"
    return
  fi
  if [ "R${DestDeviceFile}" = "R" ]||[ "${DestDeviceFile}" = "null" ]||[ ! -h ${DestPath}/${DestDeviceFile} ];then
  	fct_echo "Error: DestDeviceFile is not defined or ${DestPath}/${DestDeviceFile} is missing"
    return
  fi
  if [ "R${DestDeviceChainFile}" = "R" ]||[ "${DestDeviceChainFile}" = "null" ];then
  	fct_echo "Error: DestDeviceChainFile is not defined"
    return
  fi

  rm -f ${DestPath}/${DestDeviceChainFile} &>/dev/null
  
  fct_echo "Info: Copy ${DestPath}/${DestDeviceFile} to ${DestPath}/${DestDeviceChainFile}"
  cp -pf ${DestPath}/${DestDeviceFile} ${DestPath}/${DestDeviceChainFile}

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
      fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
      basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
      filelist=$(ls ${DestPath}/${basename}_*.${fileext} 2>/dev/null)
      for i in ${filelist}
      do
          fct_echo "Info: Append ${i} to ${DestPath}/${DestDeviceChainFile}"
          cat ${i} >> ${DestPath}/${DestDeviceChainFile}
      done
  fi
  fct_echo "fct_generate_device_chain_cert : Done"
}
fct_update_device_chain_cert()
{
  #P1: config file
  #P2: Dest cert file
  local OPID  SourceFileNameTemplate fileext basename srcdir filelist i destfile DestFile md5file DestFilemd5 recordedmd5 sourcefilemd5
  
  fct_echo "fct_update_device_chain_cert : Starting"
  
  
  SourceFileNameTemplate=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.SourceFileNameTemplate'|sed 's/"//g')
  DestPath=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestPath'|sed 's/"//g')
  DestDeviceFile=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestDeviceFile'|sed 's/"//g')
  DestDeviceChainFile=$(cat $1 |jq '.CertParams.DeviceIntermediateCACertFileList.DestDeviceChainFile'|sed 's/"//g')
  
  if [ "R${DestPath}" = "R" ]||[ "${DestPath}" = "null" ];then
  	fct_echo "Error: DestPath is not defined"
    return
  fi
  if [ "R${DestDeviceFile}" = "R" ]||[ "${DestDeviceFile}" = "null" ]||[ ! -h ${DestPath}/${DestDeviceFile} ];then
  	fct_echo "Error: DestDeviceFile is not defined or ${DestPath}/${DestDeviceFile} is missing"
    return
  fi
  if [ "R${DestDeviceChainFile}" = "R" ]||[ "${DestDeviceChainFile}" = "null" ];then
  	fct_echo "Error: DestDeviceChainFile is not defined"
    return
  fi
  
  if [ "$2" != "${DestPath}/${DestDeviceFile}" ];then
  	fct_echo "Info: $2 is not device cert file, skip to update device chain cert file"
    return
  fi
  rm -f ${DestPath}/${DestDeviceChainFile} &>/dev/null
  
  fct_echo "Info: Copy ${DestPath}/${DestDeviceFile} to ${DestPath}/${DestDeviceChainFile}"
  cp -pf ${DestPath}/${DestDeviceFile} ${DestPath}/${DestDeviceChainFile}

  if [ "R${SourceFileNameTemplate}" != "R" ] && [ "${SourceFileNameTemplate}" != "null" ];then
      fileext=$(echo "${SourceFileNameTemplate}" |awk -F. '{print $NF}')
      basename=$(basename "${SourceFileNameTemplate}" |sed "s/\.${fileext}$//")
      filelist=$(ls ${DestPath}/${basename}_*.${fileext} 2>/dev/null)
      for i in ${filelist}
      do
          fct_echo "Info: Append ${i} to ${DestPath}/${DestDeviceChainFile}"
          cat ${i} >> ${DestPath}/${DestDeviceChainFile}
      done
  fi
  fct_echo "fct_update_device_chain_cert : Done"
}
fct_delete_empty_files()
{
  #P1: Dest directory
  #P2: file type
  fct_echo "fct_delete_empty_files : Starting"
  local file
  for file in `ls $1/*.$2 2>/dev/null`
  do
    if [ ! -s $file ];then
      fct_echo "Info : Delete empty file - $file"
      rm -rf $file
    fi
  done
  fct_echo "fct_delete_empty_files : Done"
}
fct_delete_zero_files()
{
  #P1: Dest directory
  #P2: file type
  fct_echo "fct_delete_zero_files : Starting"
  local file content
  for file in `ls $1/*.$2 2>/dev/null`
  do
  	content=$(strings $file)
    if [ "R${content}" = "R" ];then
      fct_echo "Info : Delete zero file - $file"
      rm -rf $file
    fi
  done
  fct_echo "fct_delete_zero_files : Done"
}

fct_check_empty_files()
{
  #P1: Dest directory
  #P2: file type
  local file
  for file in `ls $1/*.$2 2>/dev/null`
  do
    if [ ! -s $file ];then
      fct_echo "Error : Empty file - $file"
      NEED_FACTORYRESET=1
    fi
  done
}
fct_check_zero_files()
{
  #P1: Dest directory
  #P2: file type
  local file content
  for file in `ls $1/*.$2 2>/dev/null`
  do
  	content=$(strings $file)
    if [ "R${content}" = "R" ];then
      fct_echo "Error : Zero file - $file"
      NEED_FACTORYRESET=1
    fi
  done
}
fct_cert_integrity()
{
  #P1: Dest directory
  #P2: file type
  local file content
  for file in `ls $1/*.$2 2>/dev/null`
  do
  	echo $file |grep -E "key|internalkey|webkey|webdhparam|key\.pem" &>/dev/null
  	[ $? -eq 0 ] && continue
  	openssl x509 -noout -text -in $file &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo "Error : Cert file integrity - $file"
      NEED_FACTORYRESET=1
    fi
  done
}
fct_check_one_cert_integrity()
{
  #P1: cert file
  local file content
  openssl x509 -noout -text -in $1 &>/dev/null
  if [ $? -ne 0 ];then
    fct_echo "Error : Cert file integrity - $1"
    return 1
  fi
  return 0
}

fct_delete_wrong_cert()
{
  #P1: Dest directory
  #P2: file type
  fct_echo "fct_delete_wrong_cert : Starting"
  local file content
  for file in `ls $1/*.$2 2>/dev/null`
  do
  	echo $file |grep -E "key|internalkey|webkey|webdhparam|key\.pem" &>/dev/null
  	[ $? -eq 0 ] && continue
  	openssl x509 -noout -text -in $file &>/dev/null
    if [ $? -ne 0 ];then
      fct_echo "Error : Cert file integrity - $file"
      rm -rf $file
    fi
  done
  fct_echo "fct_delete_wrong_cert : Done"
}
fct_create_memorydisk()
{	
	#$1: memory disk size -MB
	#$2: mount dir
	local realdir
	if [ ! -d $2 ];then
	  fct_echo  "Info: Create Memory Disk ..."  
	  mkdir -p $2
	  mount  -t tmpfs -o size=$1M  tmpfs $2
	  if [ $? -ne 0 ];then
	    fct_echo "Failure: Mount tmpfs failure, exit!"
	    exit 1
	  fi
	  chmod 755 $2
	else
	  	realdir=$(readlink -f $2)
		  grep -s "tmpfs ${realdir} tmpfs" /proc/mounts > /dev/null  
		  if [ $? -ne 0 ];then
		    fct_echo  "Info: Create Memory Disk ..."
		  	mount  -t tmpfs -o size=$1M  tmpfs $2
		    if [ $? -ne 0 ];then
		      fct_echo "Failure: Mount tmpfs failure, exit!"
		      exit 1
		    fi
		    chmod 755 $2
		  fi
	fi
}	

fct_check_factory_file_integrity()
{
  fct_echo Check Factory File Integrity : Starting!
  local nbr HOME FILE_LIST i file basefile
  HOME=/swr/backup
  FILE_LIST=(cert.pem key.pem rf.qcn wifi.cal opid master_key)
  
  [ ! -d ${HOME}/factory ] &&  rm -rf ${HOME}/factory

  
  if [ ! -d ${HOME}/factory ] && [ -d /configs/factory ];then
    fct_echo "Info: Copy files from /configs/factory to ${HOME} !"
    cp -r /configs/factory ${HOME}
  fi

  if [ -d ${HOME}/factory ] && [ ! -d /configs/factory ];then
    fct_echo "Info: Copy files from ${HOME}/factory to /configs !"
    cp -r ${HOME}/factory /configs
  fi

#  #Check downloaded cert files in /configs/cert directory
#  for file in `ls /configs/cert/*cert.pem 2>/dev/null`
#  do
#  		fct_check_one_cert_integrity ${file}
#  		if [ $? -ne 0 ];then
#  			fct_echo "Info: Delete corrupted file - ${file} !"
#  			rm -f ${file}
#  		fi
#  done

#  #Check cert files in backup directory
#  if [ -f ${HOME}/factory/cert.pem ];then
#    fct_check_one_cert_integrity ${HOME}/factory/cert.pem
#    if [ $? -ne 0 ];then
#    	fct_echo "Info: Delete corrupted file - ${HOME}/factory/cert.pem !"
#    	rm -f ${HOME}/factory/cert.pem
#    fi
#  fi

  #Check cert files in factory directory 
  file=/configs/factory/cert.pem
  if [ -f ${file} ];then
  		fct_check_one_cert_integrity ${file}
  		if [ $? -ne 0 ];then
  			if [ -f ${HOME}/factory/cert.pem ];then 
  				  fct_echo "Info: Copy file from ${HOME}/factory/cert.pem to /configs/factory  !"
  				  cp -f ${HOME}/factory/cert.pem /configs/factory
  				  fsync /configs/factory/cert.pem
  			fi
  		fi
  fi


  nbr=`echo ${#FILE_LIST[@]}`
  for (( i = 0; i < $nbr ; i ++ ))
  do

    #copy from factory directory if files in backup directory are missing
    if [ ! -f ${HOME}/factory/${FILE_LIST[i]} ] ;then
        if [ -f /configs/factory/${FILE_LIST[i]} ] && [ -s /configs/factory/${FILE_LIST[i]} ];then  #file is not empty
          fct_echo "Info: Copy files from /configs/factory/${FILE_LIST[i]}  to ${HOME}/factory  !"
          cp -f /configs/factory/${FILE_LIST[i]} ${HOME}/factory
        fi
    fi
  	
  	#copy from factory directory if files in backup directory are empty
    if [ -f ${HOME}/factory/${FILE_LIST[i]} ] && [ ! -s ${HOME}/factory/${FILE_LIST[i]} ] ;then   #file is empty
        if [ -f /configs/factory/${FILE_LIST[i]} ] && [ -s /configs/factory/${FILE_LIST[i]} ];then    #file is not empty
          fct_echo "Info: Copy files from /configs/factory/${FILE_LIST[i]}  to ${HOME}/factory  !"
          cp -f /configs/factory/${FILE_LIST[i]} ${HOME}/factory
        fi
    fi
 

   #copy from backup directory if files in factory directory are missing
    if [ ! -f /configs/factory/${FILE_LIST[i]} ] ;then
        if [ -f ${HOME}/factory/${FILE_LIST[i]} ] && [ -s ${HOME}/factory/${FILE_LIST[i]} ];then  #file is not empty
          fct_echo "Info: Copy files from ${HOME}/factory/${FILE_LIST[i]}  to /configs/factory  !"
          cp -f ${HOME}/factory/${FILE_LIST[i]} /configs/factory
        fi
    fi
  	
  	#copy from backup directory if files in factory directory are empty
    if [ -f /configs/factory/${FILE_LIST[i]} ] && [ ! -s /configs/factory/${FILE_LIST[i]} ] ;then   #file is empty
        if [ -f ${HOME}/factory/${FILE_LIST[i]} ] && [ -s ${HOME}/factory/${FILE_LIST[i]} ];then    #file is not empty
          fct_echo "Info: Copy files from ${HOME}/factory/${FILE_LIST[i]}  to /configs/factory  !"
          cp -f ${HOME}/factory/${FILE_LIST[i]} /configs/factory
        fi
    fi
    
  done  

  [ ! -d ${HOME}/db ] && mkdir -p ${HOME}/db

  if [ -f /configs/config_encryption.cfg ] && [ -s /configs/config_encryption.cfg ] ;then   #file is not empty
    fct_echo "Info: Copy files from /configs/config_encryption.cfg  to ${HOME}/db !"
    cp -f /configs/config_encryption.cfg ${HOME}/db
  fi
  
  if [ -f /configs/config_encryption.cfg.bak ] && [ -s /configs/config_encryption.cfg.bak ] ;then   #file is not empty
    fct_echo "Info: Copy files from /configs/config_encryption.cfg.bak  to ${HOME}/db !"
    cp -f /configs/config_encryption.cfg.bak ${HOME}/db
  fi

  if [ -f /configs/config_encryption.cfg ] && [ ! -s /configs/config_encryption.cfg ] ;then    #file is empty
    if [ -f /configs/config_encryption.cfg.bak ] && [ ! -s /configs/config_encryption.cfg.bak ] ;then    #file is empty
      if [ -f ${HOME}/db/config_encryption.cfg ];then
        fct_echo "Info: Copy files from ${HOME}/db/config_encryption.cfg  to /configs  !"
        cp -f ${HOME}/db/config_encryption.cfg /configs
      fi
    fi
  fi

  if [ ! -f /configs/config_encryption.cfg ] ;then    
    if [ -f /configs/config_encryption.cfg.bak ] && [ ! -s /configs/config_encryption.cfg.bak ] ;then    #file is empty
      if [ -f ${HOME}/db/config_encryption.cfg ];then
        fct_echo "Info: Main DB file is missing, Copy files from ${HOME}/db/config_encryption.cfg  to /configs  !"
        cp -f ${HOME}/db/config_encryption.cfg /configs
      fi
    fi
  fi
  fct_echo Check Factory File Integrity : Done!
}
fct_sync_certs_to_backup_dir()
{
  	if [ -d /backup ];then
  		[ ! -d /backup/cert ] && mkdir -m 750 -p /backup/cert
  		cp -pu /configs/cert/* /backup/cert
	fi
}	
############main#################
LOGFILE=/tmp/init_script.log
CONFIG=/etc/hb/HB_Config.json
DESTCERTDIR=/configs/download
SOURCECERTDIR=/etc/cert
DEVICECERT=/configs/download/cert.pem

#CONFIG=/tmp/t1
exec 1>>${LOGFILE} 2>&1

[ ! -f ${LOGFILE} ] && touch ${LOGFILE}
chmod 600 ${LOGFILE}

if [ ! -f ${CONFIG} ];then
  fct_echo "Failure: ${CONFIG} does not exist,exit!"
  exit 1
fi
if [ $# -eq 0 ];then
  echo "Usage: $0 CheckCert|ChangeOPID|UpdateCert Cert_file"
  exit 1
else
#  NEED_FACTORYRESET=0
#  fct_check_empty_files ${SOURCECERTDIR} pem
#  fct_check_zero_files ${SOURCECERTDIR} pem
#  fct_check_empty_files /etc fo
#  fct_cert_integrity ${SOURCECERTDIR} pem
#  if [ ${NEED_FACTORYRESET} -eq 1 ];then
#    fct_echo "Info: Please make factory reset to recover files!"
#  fi

  fct_delete_empty_files /configs/cert pem
  fct_delete_empty_files /swr/backup/factory pem
  
  fct_delete_zero_files /configs/cert pem
  fct_delete_zero_files /swr/backup/factory pem
  
  fct_delete_wrong_cert /configs/cert pem
  fct_delete_wrong_cert /swr/backup/factory pem
  
  if [ "$1" = "CheckCert" ];then
  	[ ! -d /configs/cert ] && mkdir -p /configs/cert && chmod 755 /configs/cert
  	
  	fct_check_factory_file_integrity
  	
  	#Don't create memory disk since it has impact on files downloaded from BOENG server
#  	fct_create_memorydisk 5 ${DESTCERTDIR}
  	
  	#Delete all working files
  	#rm -f ${DESTCERTDIR}/*.pem ${DESTCERTDIR}/*.md5 ${DESTCERTDIR}/*.fo 
  	
    #Check InitCertFileList in json
    fct_check_certs ${CONFIG}
    
    #Check DeviceIntermediateCACertFileList in json
    fct_check_IntermediateCA_certs ${CONFIG}
    
    #Generate device cert with chain included.
    fct_generate_device_chain_cert ${CONFIG}
    sync
    sync
  elif [ "$1" = "UpdateCert" ];then
  	if [ $# -ne 2 ];then
  		fct_echo "Error: Wrong input - $@"
  	  exit 1
  	else
  	  if [ "R$2" = "" ];then
  		  fct_echo "Error: Wrong input - $@"
  	    exit 1
  	  fi
  	fi
  	fct_echo "Info: Update cert file - $@"
  	fct_update_cert ${CONFIG} $2
  	fct_update_IntermediateCA_certs ${CONFIG}
  	fct_update_device_chain_cert ${CONFIG} $2
  	fct_sync_certs_to_backup_dir 
  elif [ "$1" = "ChangeOPID" ];then
  	:
    #Check InitCertFileList in json(OperatorUnique=true)
#    fct_change_certs_of_opid ${CONFIG}
    
    #Check DeviceIntermediateCACertFileList in json(OperatorUnique=true)
#    fct_change_IntermediateCA_certs_of_opid ${CONFIG}
#    sync
#    sync
  else
    echo "Usage: $0 CheckCert|ChangeOPID"
    exit 1
  fi
fi
