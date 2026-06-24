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
import za.ac.tut.entities.AssetIssue;

/**
 *
 * @author NKULULEKO
 */
@Stateless
public class AssetIssueFacade extends AbstractFacade<AssetIssue> implements AssetIssueFacadeLocal {

    @PersistenceContext(unitName = "TUTrackEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public AssetIssueFacade() {
        super(AssetIssue.class);
    }

    @Override
    public List<AssetIssue> findIssuedAssets() {
        Query query = em.createQuery("SELECT ai FROM AssetIssue ai WHERE ai.returnDate IS NULL");
        List<AssetIssue> assetIssue = query.getResultList();
        return assetIssue;
    }
    
}
