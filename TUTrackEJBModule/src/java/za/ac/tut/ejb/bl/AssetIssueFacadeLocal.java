/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.AssetIssue;

/**
 *
 * @author NKULULEKO
 */
@Local
public interface AssetIssueFacadeLocal {

    void create(AssetIssue assetIssue);

    void edit(AssetIssue assetIssue);

    void remove(AssetIssue assetIssue);

    AssetIssue find(Object id);

    List<AssetIssue> findAll();

    List<AssetIssue> findRange(int[] range);

    int count();
    
    public List<AssetIssue> findIssuedAssets();
    
}
