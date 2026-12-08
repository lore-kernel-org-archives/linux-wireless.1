Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716037;
	b=gLRGFTnRZ5GvYoR74vBJM+jQ6uO55IxiCJCJke+3SlK4YnTjgXHs3yPimHCrA9R/JScI
	 X4Pz0XuHb+60xVssWzngwX+Bk7PYq+NShi9EXFA0qGk3fXxt0zr2EqpcKG4zcGnolxgTM
	 rk+2QInHsiXWBjZsaW6pb/BrBZ67PV61cCsXe8aR3nsnJJIfwgNllZ9W4gfzKV+5i4BUm
	 tszwvcZN2yZgM/CIPrrmRxs3oqhLM99WSALamPvHQeDYuYrO3xXaAoWVG6Wj99QB0zgsD
	 HqttrGDskCAzDhBTlcfZeZuBEwaO/ovtG+BtVFg2ynsYlRGi0DW13fN2rS9fnJUFBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=yrfQmzrESNvRuleLsLPnncJeWXcOZVXZV+qxW+4flkU=;
	b=0nZDcWTo8PQuka2GKWDc7gha90gEp/3nAGnMsbfgF+ces+fLpVRpzvE4DelIB893rhz+
	 MZ4/q4qpUzMHHIL8ahtiMpzRMo4y7uef1bo2pjxtU+jYUx6UDuoxrNKKDBjibeVkOuc82
	 vYSGL0zCGvc8jc9G+ntJahRqfW6dTpOuRNNbP6pMEiyaGn1zywuNDMdP+LdRndkgs1R8m
	 x8XZqzslPRI57oythhmhGx4rsrNqQlRlUSHZ18hTZPrHp6Nsegq/tWhKKd3QV3RxW6CsL
	 czd/MUP2QMslqJEci1jRfOd4afZ1rvRfSNznCtK9h78C8lrfYShLB9M2aS+wEhC5JFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDzizCXP;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677F1606A338
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677F1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDzizCXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716037; x=1828252037;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0vRnjWGXVZZc1jxjrF3+wZ2c6kjaVMIHaQC+tM36lYk=;
  b=IDzizCXPg5xQZIe5JkqLZIHuvUAjbEZOJeOv4CyPTSghpbiJ3/OHPz3m
   qCVUTBvZcy4RTmKDOzelvReqMPZsbc4uwOreJKyQnrTjVhQ9qyNK39Tj9
   YtVxDbhc2PAiDdCZVflzKn27Y8O6uSY1BGN4C7HXn7yjUnEMHL5tIQW7Q
   EGdc6Hzd/uMswutjZMQc7omrN3IiO/9lwbqBHXFeoq5YvRgST3XrAwYO4
   6Ok7qL1M6tw2p78XaDy8YpI8H2U9KKmkFKjYlEClWOusaOF58NQcB5kRC
   80BNj0H1Rexd0OsPxyJmGtQjuSAPTP/ErTuoTFs57daJRUtr8AnnyAqiG
   A==;
X-CSE-ConnectionGUID: PW9iazm3QSGWXLc1YU/sJg==
X-CSE-MsgGUID: mWHNDs9NSdOsrhwe7yhaiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232291"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232291"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:17 -0800
X-CSE-ConnectionGUID: 6FEo/KUjSvim994LtaK3Eg==
X-CSE-MsgGUID: kYCsm4fzSViFHV+XJf+xMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716258"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:16 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: mvm: clear vif_id_to_mac on add_interface failure
Date: Tue,  8 Dec 2026 09:48:48 +0200
Message-Id: <20261208094658.d9c9bfdf9272.If231648a3cda862f66cd64c4d253596529fd1865@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Israel (74) Limited
Content-Transfer-Encoding: 8bit

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

When add_interface fails after publishing the vif in vif_id_to_mac[],
mac80211 does not call remove_interface, so the slot keeps pointing
at a vif that is freed later. A firmware notification referencing that
id then dereferences freed memory.

Clear the slot on the failure paths in both the MVM and MVM-MLD flows.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c     | 10 ++++++++--
 drivers/net/wireless/intel/iwlwifi/mvm/mld-mac80211.c |  5 ++++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
index cb54528fc2c4..ab2071311594 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
@@ -1721,7 +1721,7 @@ static int iwl_mvm_mac_add_interface(struct ieee80211_hw *hw,
 	/* Allocate resources for the MAC context, and add it to the fw  */
 	ret = iwl_mvm_mac_ctxt_init(mvm, vif);
 	if (ret)
-		goto out;
+		goto out_unlock;
 
 	rcu_assign_pointer(mvm->vif_id_to_mac[mvmvif->id], vif);
 
@@ -1748,7 +1748,7 @@ static int iwl_mvm_mac_add_interface(struct ieee80211_hw *hw,
 
 	ret = iwl_mvm_mac_ctxt_add(mvm, vif);
 	if (ret)
-		goto out_unlock;
+		goto out_clear_vif;
 
 	ret = iwl_mvm_power_update_mac(mvm);
 	if (ret)
@@ -1793,11 +1793,17 @@ static int iwl_mvm_mac_add_interface(struct ieee80211_hw *hw,
 		     vif->type == NL80211_IFTYPE_ADHOC))
 		ret = iwl_mvm_alloc_bcast_mcast_sta(mvm, vif);
 
+	if (ret)
+		goto out_clear_vif;
+
 	goto out_unlock;
 
  out_remove_mac:
 	mvmvif->deflink.phy_ctxt = NULL;
 	iwl_mvm_mac_ctxt_remove(mvm, vif);
+ out_clear_vif:
+	/* mac80211 won't call remove_interface if add_interface fails */
+	RCU_INIT_POINTER(mvm->vif_id_to_mac[mvmvif->id], NULL);
  out_unlock:
 	mutex_unlock(&mvm->mutex);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mld-mac80211.c b/drivers/net/wireless/intel/iwlwifi/mvm/mld-mac80211.c
index 5d1815528ac0..7ddbeb62883e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mld-mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mld-mac80211.c
@@ -46,7 +46,7 @@ static int iwl_mvm_mld_mac_add_interface(struct ieee80211_hw *hw,
 
 	ret = iwl_mvm_mld_mac_ctxt_add(mvm, vif);
 	if (ret)
-		return ret;
+		goto out_clear_vif;
 
 	/* beacon filtering */
 	ret = iwl_mvm_disable_beacon_filter(mvm, vif);
@@ -106,6 +106,9 @@ static int iwl_mvm_mld_mac_add_interface(struct ieee80211_hw *hw,
  out_remove_mac:
 	mvmvif->link[0] = NULL;
 	iwl_mvm_mld_mac_ctxt_remove(mvm, vif);
+ out_clear_vif:
+	/* mac80211 won't call remove_interface if add_interface fails */
+	RCU_INIT_POINTER(mvm->vif_id_to_mac[mvmvif->id], NULL);
 	return ret;
 }
 
-- 
2.34.1

