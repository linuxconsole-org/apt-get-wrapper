all: list.txt	
test:
	PATH=${PWD/bin}:${PATH} QUIET=ON ${PWD}/bin/apt-get install a2ps
	# PATH=${PATH}:${HOME}/.local/usr/bin LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${HOME}/.local/lib/x86_64-linux-gnu:${HOME}/.local/usr/lib/x86_64-linux-gnu a2ps

test-vim:
	PATH=${PWD/bin}:${PATH} QUIET=ON ${PWD}/bin/apt-get install libgpm2
	PATH=${PWD/bin}:${PATH} QUIET=ON ${PWD}/bin/apt-get install libselinux1
	PATH=${PWD/bin}:${PATH} QUIET=ON ${PWD}/bin/apt-get install libsodium23
	PATH=${PWD/bin}:${PATH} QUIET=ON ${PWD}/bin/apt-get install vim
	PATH=${PATH}:${HOME}/.local/usr/bin LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${HOME}/.local/lib/x86_64-linux-gnu:${HOME}/.local/usr/lib/x86_64-linux-gnu: ${HOME}/.local/usr/bin/vim.basic --version
	PATH=${PATH}:${HOME}/.local/usr/bin LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${HOME}/.local/lib/x86_64-linux-gnu:${HOME}/.local/usr/lib/x86_64-linux-gnu: ${HOME}/.local/usr/bin/vim.basic

test-nmap:
	QUIET=ON ${PWD}/bin/apt-get install libblas3
	QUIET=ON ${PWD}/bin/apt-get install lua-lpeg
	QUIET=ON ${PWD}/bin/apt-get install libpcap0.8
	QUIET=ON ${PWD}/bin/apt-get install liblinear4
	QUIET=ON ${PWD}/bin/apt-get install nmap
	QUIET=ON ${PWD}/bin/apt-get install liblua5.3-0
	PATH=${PATH}:${HOME}/.local/usr/bin LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${HOME}/.local/usr/lib/x86_64-linux-gnu/blas/:${HOME}/.local/lib/x86_64-linux-gnu:${HOME}/.local/usr/lib/x86_64-linux-gnu: ${HOME}/.local/usr/bin/nmap --version
	PATH=${PATH}:${HOME}/.local/usr/bin LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${HOME}/.local/usr/lib/x86_64-linux-gnu/blas/:${HOME}/.local/lib/x86_64-linux-gnu:${HOME}/.local/usr/lib/x86_64-linux-gnu: ${HOME}/.local/usr/bin/nmap  -sn 192.168.1.0/24

clean:
	echo clean
	rm -fR ${HOME}/.local/*

list.txt:
	docker compose up -d

list-trixe.txt:
	docker compose up extract-deb-url-trixie
