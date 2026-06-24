/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.entities.AssetAuditLog;

/**
 *
 * @author NKULULEKO
 */
@Stateless
public class AssetAuditLogFacade extends AbstractFacade<AssetAuditLog> implements AssetAuditLogFacadeLocal {

    @PersistenceContext(unitName = "TUTrackEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public AssetAuditLogFacade() {
        super(AssetAuditLog.class);
    }

    @Override
    public List<AssetAuditLog> findAllLogs() {
        Query query = em.createQuery("SELECT l FROM AssetAuditLog l "
                                    + "WHERE l.actionDate IS NOT NULL "
                                    + "ORDER BY l.actionDate DESC");
        List<AssetAuditLog> logs = query.getResultList();
        return logs;
    }
    
    
    @Override
    public List<AssetAuditLog> findLogsByAsset(Long assetId) {

        Query query = em.createQuery(
            "SELECT l FROM AssetAuditLog l " +
            "WHERE l.asset.id = :assetId " +
            "ORDER BY l.actionDate DESC"
        );

        query.setParameter("assetId", assetId);

        return query.getResultList();
    }
}
