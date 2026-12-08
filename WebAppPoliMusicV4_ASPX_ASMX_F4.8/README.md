# PoliMusic V4: SOAP + XML

Esta carpeta agrega dos proyectos .NET Framework 4.8, sin modificar las versiones anteriores:

- `WebServicePoliMusicV4`: servicio SOAP ASMX que consulta `TBL_SONG` y expone `ReadDataSet`, `Read`, `Create`, `Update` y `Delete`.
- `WebAppPoliMusicV4`: aplicación Web Forms que consume `Read` y `ReadDataSet`, muestra ambos GridView y permite reproducir las rutas de audio desde `SongFiles`.

## Configuración y ejecución

1. Abra `PoliMusicV4.slnx` en Visual Studio con la carga de trabajo de ASP.NET y .NET Framework 4.8.
2. En `WebServicePoliMusicV4/Web.config`, configure `BDD_PoliMusicConnectionString` para su instancia de SQL Server. La cadena predeterminada usa autenticación integrada; no contiene credenciales.
3. El servicio está configurado para IIS Express en `http://localhost:51961/WebServiceSong.asmx`. El consumidor usa esa dirección en `WebAppPoliMusicV4/Web.config` (`SongServiceUrl`); si cambia el puerto del servicio, actualice ambas configuraciones.
4. Inicie primero `WebServicePoliMusicV4` y luego `WebAppPoliMusicV4`. La página consumidora es `Song.aspx`.
5. Para SOAP UI, importe `http://localhost:51961/WebServiceSong.asmx?WSDL`.

El nombre de la aplicación en `Site.Master` conserva el nombre ya usado por el proyecto anterior (`Dennis.Morales`); puede personalizarse para la evidencia del curso.

Para el comprimido de entrega del laboratorio, excluya las carpetas `bin`, `obj`, `SongFiles`, `PlaylistImages` y `UserImages`, según las instrucciones del curso.
