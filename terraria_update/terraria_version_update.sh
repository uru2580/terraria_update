# !/bin/bash

server_file=terraria-server-${1}.zip
server_file_url=https://terraria.org/api/download/pc-dedicated-server/${server_file}

echo "server_file = ${server_file}"
echo "server_file_url = ${server_file_url}"

cd ${HOME}
mkdir -p work

user_work_dir=${HOME}/work
new_ver_dir=${user_work_dir}/${1}

cd ${user_work_dir}
wget ${server_file_url}

if [ $? -ne 0 ]; then
  echo "Failed to download the update file."
  echo "Update file：${server_file}"
  exit 1
else
  echo "Update file has been successfully downloaded."
  echo "Update file：${server_file}"
fi

unzip ./${server_file}

cd /opt/terraria/server/1450/Linux
cp ${new_ver_dir}/Linux/FNA.dll ./
cp ${new_ver_dir}/Linux/TerrariaServer.exe ./
cp ${new_ver_dir}/Linux/lib64/libFAudio.so.0 ./lib64/
cp ${new_ver_dir}/Linux/lib64/libFNA3D.so.0 ./lib64/
cp ${new_ver_dir}/Linux/lib64/libSDL3.so.0 ./lib64/

echo "Update complete. Please restart the server."

if [ -d "${user_work_dir}" ]; then
  echo "remove dir ${user_work_dir}"
  rm -rf ${user_work_dir}
fi

