1. If you want to simply build and run a container, you will first need to run

docker build -t url-shortener .                                   

After this, to actually run it, you will need to run the command

docker run -d --name url-shortener -p localhost:3000 url-shortener

2. To run using ansible, you will need to configure hosts.yml to include the internal ip's of the vms you with for this program to run on

3. To execute the playbook, you need to run  ansible-playbook --private-key ~/.ssh/int deploy.yml

Though, the private key portion should be altered to match your own situation


4. To verify the program is running correctly, you should ssh into the VM and run 

curl -i http://localhost:3000/

It should return a 200 OK response and a html of the frontend


Chatgpt was used largely to assist me with the creation of the docker file and the playbook. I also used to identify my many MANY crashes when trying to get the playbook working. I am not sure if I need to provide the link to the conversation or not but I figured I'd give it just in case

https://chatgpt.com/share/6b188e23-26b0-83ea-9bae-a37eef7596af