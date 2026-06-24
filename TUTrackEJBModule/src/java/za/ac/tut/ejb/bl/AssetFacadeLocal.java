/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.Asset;

/**
 *
 * @author NKULULEKO
 */
@Local
public interface AssetFacadeLocal {

    void create(Asset asset);

    void edit(Asset asset);

    void remove(Asset asset);

    Asset find(Object id);
    
    List<Asset> findAssetType(String assetType);
    
    List<Asset> findAssetTypeStatus(String assetType, String assetStatus);

    List<Asset> findAll();

    List<Asset> findRange(int[] range);

    int count();
    
    Asset findAssetBySerialNumber(String serialNumber);
    
    List<Asset> findAvailableAssets();
    
    List<Asset> findAssetsNearingEndOfLife();
    
    public String calculateLifecycleStatus(Asset asset);
    
}
