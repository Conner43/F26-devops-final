1. If you want to simply build and run a container, you will first need to run

docker build -t url-shortener .                                   

After this, to actually run it, you will need to run the command

docker run -d --name url-shortener -p localhost:3000 url-shortener

2. To run using ansible, you will need to congigure hosts.yml to include the internal ip's of the vms you with for this program to run on

3. To execute the playbook, you need to run  ansible-playbook --private-key ~/.ssh/int deploy.yml

Though, the private key portion should be altered to match your own situation


4. To verify the program is running correctly, you should ssh into the VM and run 

curl -i http://localhost:3000/

It should rturn a 200 OK response and a html of the frontend