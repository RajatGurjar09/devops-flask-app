Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  # Port forwarding: VM → Windows
  config.vm.network "forwarded_port", guest: 8080, host: 8080
  config.vm.network "forwarded_port", guest: 5000, host: 5000

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "2048"
    vb.cpus = 2
  end

  # Auto-install DevOps tools
  config.vm.provision "shell", inline: <<-SHELL
    sudo apt update
    sudo apt install -y docker.io git curl
    sudo systemctl enable docker
    sudo systemctl start docker
  SHELL
end