/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.Calendar;
import java.util.Date;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.entities.Asset;

/**
 *
 * @author NKULULEKO
 */
@Stateless
public class AssetFacade extends AbstractFacade<Asset> implements AssetFacadeLocal {

    @PersistenceContext(unitName = "TUTrackEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public AssetFacade() {
        super(Asset.class);
    }

    @Override
    public List<Asset> findAssetType(String assetType) {
        Query query = em.createQuery("SELECT a FROM Asset a");
        List<Asset> assets = query.getResultList();
        return assets;
    }
    
    @Override
    public List<Asset> findAssetTypeStatus(String assetType, String assetStatus) {
        Query query = em.createQuery("SELECT a FROM Asset a WHERE a.assetType = :assetType "
                + "AND a.status= :assetStatus");
        query.setParameter("assetType", assetType);
        query.setParameter("assetStatus", assetStatus);
        List<Asset> assets = query.getResultList();
        return assets;
    }
    

    @Override
    public List<Asset> findAvailableAssets() {
        Query query = em.createQuery("SELECT a FROM Asset a WHERE a.status = :status");
        query.setParameter("status", "Available");
        return query.getResultList();
    }

    @Override
    public List<Asset> findAssetsNearingEndOfLife() {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.YEAR, 1);

        Date warningDate = cal.getTime();

        Query query = em.createQuery("SELECT a FROM Asset a WHERE a.expiryDate <= :warningDate");
        query.setParameter("warningDate", warningDate);
        return query.getResultList();
    }
    
    @Override
    public String calculateLifecycleStatus(Asset asset) {

        Date today = new Date();

        if (asset.getExpiryDate() == null) {
            return "UNKNOWN";
        }

        long diff = asset.getExpiryDate().getTime() - today.getTime();
        long daysLeft = diff / (1000 * 60 * 60 * 24);

        if (daysLeft < 0) {
            return "EXPIRED";
        } else if (daysLeft <= 365) {
            return "CRITICAL";
        } else if (daysLeft <= 730) {
            return "WARNING";
        } else {
            return "HEALTHY";
        }
    }

    @Override
    public Asset findAssetBySerialNumber(String serialNumber) {
        Query query = em.createQuery("SELECT a FROM Asset a WHERE a.serialNumber = :serialNumber");
        query.setParameter("serialNumber", serialNumber);
        List<Asset> assets = query.getResultList();
        
        if (assets.isEmpty()) {
            return null;
        }
        return assets.get(0);
    }

    
}
