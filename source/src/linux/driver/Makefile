obj-m += iqvlinux.o
iqvlinux-y := nalioctldrv.o linuxnaldriver.o linuxdriveros_i.o linuxdriverpci_i.o linuxdriverdevice_i.o linuxdrivermemory_i.o
ccflags-y += -DNAL_LINUX -DNAL_DRIVER -DLINUX -O2 -pipe -Wall -Wframe-larger-than=8192
ccflags-y += -I$(src)/../../../inc -I$(src)/../../../inc/linux
