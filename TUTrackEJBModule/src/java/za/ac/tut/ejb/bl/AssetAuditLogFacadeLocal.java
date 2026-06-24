/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.AssetAuditLog;

/**
 *
 * @author NKULULEKO
 */
@Local
public interface AssetAuditLogFacadeLocal {

    void create(AssetAuditLog assetAuditLog);

    void edit(AssetAuditLog assetAuditLog);

    void remove(AssetAuditLog assetAuditLog);

    AssetAuditLog find(Object id);

    List<AssetAuditLog> findAll();

    List<AssetAuditLog> findRange(int[] range);

    int count();
    
    public List<AssetAuditLog> findAllLogs();
    
    public List<AssetAuditLog> findLogsByAsset(Long assetId);
    
}
