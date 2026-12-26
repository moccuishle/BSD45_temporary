set confirm off
set height 0
set width 200
file /mnt/tmp/runtime_wks
info functions InitializeIPC
info functions InitializeDebugStore
info functions InitThreadManager
info functions SystemDomain.*Attach
info functions InitializeDebugger
info functions SetupThread
info functions InitJITHelpers
info functions ECall.*Init
info functions SyncBlockCache
info functions ExecutionManager
info functions HostCodeHeap
info functions COMNlsInfo
info functions Security.*Start
info functions LoadSystemAssemblies
info functions SetupSharedStatics
info functions SafeHandle
info functions VirtualCallStub
echo G75_END\n
