@{
    # ==============================================================
    #  Configuracion unica del laboratorio de Alta Disponibilidad
    #  SQL Server 2022 - Always On Availability Groups (2 nodos + testigo)
    #  Proyecto Sistemas Operativos I - UPT 2026
    # ==============================================================
    Dominio          = 'ad-ha.test'
    DominioNetBIOS   = 'AD-HA'
    Red              = '192.168.20'     # red de servidores (diseno Unidad II)
    RedReplica       = '192.168.40'     # red aislada de replicacion
    Mascara          = 24
    Puerta           = ''              # red interna aislada: sin puerta de enlace

    Nodos = @{
        'DC-SRV01' = @{ IP = '192.168.20.10'; Rol = 'Controlador de dominio, DNS, testigo de quorum, cliente de pruebas' }
        'SQL-SRV01' = @{ IP = '192.168.20.21'; IPReplica = '192.168.40.21'; Rol = 'Replica principal inicial (SQL Server 2022)' }
        'SQL-SRV02' = @{ IP = '192.168.20.22'; IPReplica = '192.168.40.22'; Rol = 'Replica secundaria inicial (SQL Server 2022)' }
    }

    Cluster          = 'CL-SQLHA'
    ClusterIP        = '192.168.20.30'
    Testigo          = '\\DC-SRV01\Witness'
    CarpetaRespaldos = '\\DC-SRV01\Backups'

    AG               = 'AG_OPERACIONES'
    Listener         = 'LST-SQLHA'
    ListenerIP       = '192.168.20.40'
    ListenerPuerto   = 1433
    PuertoEndpoint   = 5022
    TamanoBaseMB     = 1000             # datos de referencia (~1 GB)
    RTOObjetivoSeg   = 120
    P95ObjetivoMs    = 500
    BaseDatos        = 'BD_Operaciones'

    CuentaServicio   = 'sqlsvc'        # AD-HA\sqlsvc ejecuta el motor y el agente
    MemoriaMaxSQLMB  = 2048            # max server memory por nodo (VM de 4 GB)

    # Carpeta compartida de VirtualBox (host: D:\PROYECTO-FINAL\implementacion)
    Compartida       = '\\VBOXSVR\HALAB'
}
