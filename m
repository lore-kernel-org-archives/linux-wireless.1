Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917358;
	b=x/A9YFr3amfllAauNlgiq50hJ5cG7kCe25PBmFTgGQYXjCSVC+V/MyvTyo3SFe+94f9q
	 dIve+Wg39eqj/vwmJQdNJZYY+7KHHHNR85Y5Qho7G46Xmt22QsFT1+ckllOPmVqyMHW1K
	 9ucxdpZ4knh9G1BtUGTWqOE6zNi/6v49L0zlLDNHOcNyZs2zA/cbbPe8iUeLbaa8FNo7J
	 HgRHMUynv760xfEWNLMAzJ3XQwNTFg52hMuG4j8H5Hm212H/i0LDaGJaoNPeQF4/wXNCu
	 zHgLf8Rz/2JuO5hcFv/Py7ImW7MJsuu7qSvs3JX72k0sbKjJOtEuj/h1DW/08u454Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917358;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=dwPf5TOAwjv2pWd5SS8X3o4PaXT1OrLcKh9v1VKGPQY=;
	b=hDh/CEc4fNWqF+BkyekZLIz0hIwSg975NMiF67HTYW8nZG5ipGisfon5csCGKeFwdlXN
	 KLU/zoBIuv7BKRU6loLUuwXF1X2rej7uoKOr77qYhb/wY4xJMUygLOrtuD7pVI2HMyNIz
	 bjnpBHUruzUB7ytNK6FwX+M7M1y6/i+am556JJfZWt3cSqwrQqb4EutuTT3TfLCZGmZet
	 nZPEsYDQl70YycG/5/52js5zC47HSVRNE6D23rkVS+PCaJL2JVZpRTn9aTWwQhn0RPvzF
	 YRoldkoEMBfEITM+iERtU4ti9oLbpViBCFBGNOHJENuZtEo6wMg5y7SxR/Vyk5Yl1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMMY6eIk;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2FE606A32D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMMY6eIk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917358; x=1828453358;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dwPf5TOAwjv2pWd5SS8X3o4PaXT1OrLcKh9v1VKGPQY=;
  b=dMMY6eIkpcdL4Lgi4tqbscrkfuhkMRwUoB2H7pKO+NFAEf32RUWLVyDD
   jbhe3j6Z9GPMylOaevQ2OpHgn+mrCwCa7kEHhiuP0jUX103gieFjDrTBT
   0haTBoI2BanlTJ80DSHz3S58sgwMOZ8B41aaToJsLQ2el4EMChGeoYaB2
   G0RwGHvQi307e+Hr8rJ2U4OK6kc1g/bYLeZb2GIOvedQbdryyWQaddZDo
   l1Q+hxhfWDDoLq76rFQwNwDGtKYj/TwqjF6XU324gBs/bktkwk8iF0Imo
   Wo9FGr/RhshTauamPfgonR4kKm+zhBEe7kzRcjs424kIlNUlL4wU3LOKH
   w==;
X-CSE-ConnectionGUID: bmRS13SzS7izlX2leeMt/A==
X-CSE-MsgGUID: P4BYmEIPSy+MUOxtmnuKlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831542"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831542"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:37 -0800
X-CSE-ConnectionGUID: x4xtZycXR7i7hiSEDwlpcQ==
X-CSE-MsgGUID: Ri8lfH3uQEiOOWqwbT6Cxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097445"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:35 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: mvm: always clear the sta pointer upon sta removal
Date: Thu, 10 Dec 2026 17:44:12 +0200
Message-Id: <20261210174221.d677e9c1b389.I55fdc46e3be54833ff6712c8a7dcd8db03f9f2ae@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
References: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

iwl_mvm_[mld_]rm_sta() returns early on drain/flush/queue-wait failures
without clearing fw_id_to_mac_id[]. fw_id_to_mac_id[] and
fw_id_to_link_sta[] kept pointing to a freed sta, which can lead to a
use-after-free.
Instead of returning early, just continue the flow to update the
driver's structures.

While at it, make iwl_mvm_mld_add_sta() and iwl_mvm_mld_rm_sta()
non-MLO: iwlmvm never uses MLO, so handle the default link only instead
of iterating over the active links.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mvm/mld-sta.c  | 125 +++---------------
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c  |  29 ++--
 2 files changed, 26 insertions(+), 128 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c b/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
index 483656d39bcc..b4e78ea92737 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c
@@ -509,23 +509,6 @@ void iwl_mvm_mld_free_sta_link(struct iwl_mvm *mvm,
 		kfree_rcu(mvm_sta_link, rcu_head);
 }
 
-static void iwl_mvm_mld_sta_rm_all_sta_links(struct iwl_mvm *mvm,
-					     struct iwl_mvm_sta *mvm_sta)
-{
-	unsigned int link_id;
-
-	for (link_id = 0; link_id < ARRAY_SIZE(mvm_sta->link); link_id++) {
-		struct iwl_mvm_link_sta *link =
-			rcu_dereference_protected(mvm_sta->link[link_id],
-						  lockdep_is_held(&mvm->mutex));
-
-		if (!link)
-			continue;
-
-		iwl_mvm_mld_free_sta_link(mvm, mvm_sta, link, link_id);
-	}
-}
-
 static int iwl_mvm_mld_alloc_sta_link(struct iwl_mvm *mvm,
 				      struct ieee80211_vif *vif,
 				      struct ieee80211_sta *sta,
@@ -561,34 +544,6 @@ static int iwl_mvm_mld_alloc_sta_link(struct iwl_mvm *mvm,
 	return 0;
 }
 
-/* allocate all the links of a sta, called when the station is first added */
-static int iwl_mvm_mld_alloc_sta_links(struct iwl_mvm *mvm,
-				       struct ieee80211_vif *vif,
-				       struct ieee80211_sta *sta)
-{
-	struct iwl_mvm_sta *mvm_sta = iwl_mvm_sta_from_mac80211(sta);
-	struct ieee80211_link_sta *link_sta;
-	unsigned int link_id;
-	int ret;
-
-	lockdep_assert_held(&mvm->mutex);
-
-	for_each_sta_active_link(sta, link_sta, link_id) {
-		if (WARN_ON(mvm_sta->link[link_id]))
-			continue;
-
-		ret = iwl_mvm_mld_alloc_sta_link(mvm, vif, sta, link_id);
-		if (ret)
-			goto err;
-	}
-
-	return 0;
-
-err:
-	iwl_mvm_mld_sta_rm_all_sta_links(mvm, mvm_sta);
-	return ret;
-}
-
 static void iwl_mvm_mld_set_ap_sta_id(struct ieee80211_sta *sta,
 				      struct iwl_mvm_vif_link_info *vif_link,
 				      struct iwl_mvm_link_sta *sta_link)
@@ -657,15 +612,12 @@ int iwl_mvm_mld_add_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 {
 	struct iwl_mvm_vif *mvm_vif = iwl_mvm_vif_from_mac80211(vif);
 	struct iwl_mvm_sta *mvm_sta = iwl_mvm_sta_from_mac80211(sta);
-	unsigned long link_sta_added_to_fw = 0;
-	struct ieee80211_link_sta *link_sta;
-	int ret = 0;
-	unsigned int link_id;
+	int ret;
 
 	lockdep_assert_held(&mvm->mutex);
 
 	if (!test_bit(IWL_MVM_STATUS_IN_HW_RESTART, &mvm->status)) {
-		ret = iwl_mvm_mld_alloc_sta_links(mvm, vif, sta);
+		ret = iwl_mvm_mld_alloc_sta_link(mvm, vif, sta, 0);
 		if (ret)
 			return ret;
 
@@ -685,44 +637,18 @@ int iwl_mvm_mld_add_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	if (ret)
 		goto err;
 
-	for_each_sta_active_link(sta, link_sta, link_id) {
-		struct ieee80211_bss_conf *link_conf =
-			link_conf_dereference_protected(vif, link_id);
-		struct iwl_mvm_link_sta *mvm_link_sta =
-			rcu_dereference_protected(mvm_sta->link[link_id],
-						  lockdep_is_held(&mvm->mutex));
-
-		if (WARN_ON(!link_conf || !mvm_link_sta)) {
-			ret = -EINVAL;
-			goto err;
-		}
-
-		ret = iwl_mvm_mld_cfg_sta(mvm, sta, vif, link_sta, link_conf,
-					  mvm_link_sta);
-		if (ret)
-			goto err;
-
-		link_sta_added_to_fw |= BIT(link_id);
+	ret = iwl_mvm_mld_cfg_sta(mvm, sta, vif, &sta->deflink, &vif->bss_conf,
+				  &mvm_sta->deflink);
+	if (ret)
+		goto err;
 
-		if (vif->type == NL80211_IFTYPE_STATION)
-			iwl_mvm_mld_set_ap_sta_id(sta, mvm_vif->link[link_id],
-						  mvm_link_sta);
-	}
+	if (vif->type == NL80211_IFTYPE_STATION)
+		iwl_mvm_mld_set_ap_sta_id(sta, &mvm_vif->deflink,
+					  &mvm_sta->deflink);
 	return 0;
 
 err:
-	/* remove all already allocated stations in FW */
-	for_each_set_bit(link_id, &link_sta_added_to_fw,
-			 IEEE80211_MLD_MAX_NUM_LINKS) {
-		struct iwl_mvm_link_sta *mvm_link_sta =
-			rcu_dereference_protected(mvm_sta->link[link_id],
-						  lockdep_is_held(&mvm->mutex));
-
-		iwl_mvm_mld_rm_sta_from_fw(mvm, mvm_link_sta->sta_id);
-	}
-
-	/* free all sta resources in the driver */
-	iwl_mvm_mld_sta_rm_all_sta_links(mvm, mvm_sta);
+	iwl_mvm_mld_free_sta_link(mvm, mvm_sta, &mvm_sta->deflink, 0);
 	return ret;
 }
 
@@ -789,43 +715,22 @@ int iwl_mvm_mld_rm_sta(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 		       struct ieee80211_sta *sta)
 {
 	struct iwl_mvm_sta *mvm_sta = iwl_mvm_sta_from_mac80211(sta);
-	struct ieee80211_link_sta *link_sta;
-	unsigned int link_id;
 	int ret;
 
 	lockdep_assert_held(&mvm->mutex);
 
 	/* flush its queues here since we are freeing mvm_sta */
-	for_each_sta_active_link(sta, link_sta, link_id) {
-		struct iwl_mvm_link_sta *mvm_link_sta =
-			rcu_dereference_protected(mvm_sta->link[link_id],
-						  lockdep_is_held(&mvm->mutex));
+	iwl_mvm_flush_sta_tids(mvm, mvm_sta->deflink.sta_id, 0xffff);
 
-		if (WARN_ON(!mvm_link_sta))
-			return -EINVAL;
-
-		ret = iwl_mvm_flush_sta_tids(mvm, mvm_link_sta->sta_id,
-					     0xffff);
-		if (ret)
-			return ret;
-	}
-
-	ret = iwl_mvm_wait_sta_queues_empty(mvm, mvm_sta);
-	if (ret)
-		return ret;
+	iwl_mvm_wait_sta_queues_empty(mvm, mvm_sta);
 
 	iwl_mvm_mld_disable_sta_queues(mvm, vif, sta);
 
-	for_each_sta_active_link(sta, link_sta, link_id) {
-		struct iwl_mvm_link_sta *mvm_link_sta =
-			rcu_dereference_protected(mvm_sta->link[link_id],
-						  lockdep_is_held(&mvm->mutex));
-		iwl_mvm_sta_del(mvm, vif, sta, link_sta);
+	iwl_mvm_sta_del(mvm, vif, sta, &sta->deflink);
 
-		ret = iwl_mvm_mld_rm_sta_from_fw(mvm, mvm_link_sta->sta_id);
+	ret = iwl_mvm_mld_rm_sta_from_fw(mvm, mvm_sta->deflink.sta_id);
 
-		iwl_mvm_mld_free_sta_link(mvm, mvm_sta, mvm_link_sta, link_id);
-	}
+	iwl_mvm_mld_free_sta_link(mvm, mvm_sta, &mvm_sta->deflink, 0);
 
 	return ret;
 }
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
index db8a4273d632..68c2fed484a9 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
@@ -2165,27 +2165,21 @@ int iwl_mvm_rm_sta(struct iwl_mvm *mvm,
 
 	lockdep_assert_held(&mvm->mutex);
 
-	ret = iwl_mvm_drain_sta(mvm, mvm_sta, true);
-	if (ret)
-		return ret;
+	iwl_mvm_drain_sta(mvm, mvm_sta, true);
 
 	/* flush its queues here since we are freeing mvm_sta */
-	ret = iwl_mvm_flush_sta(mvm, mvm_sta->deflink.sta_id,
-				mvm_sta->tfd_queue_msk);
-	if (ret)
-		return ret;
+	iwl_mvm_flush_sta(mvm, mvm_sta->deflink.sta_id,
+			  mvm_sta->tfd_queue_msk);
 	if (iwl_mvm_has_new_tx_api(mvm)) {
-		ret = iwl_mvm_wait_sta_queues_empty(mvm, mvm_sta);
+		iwl_mvm_wait_sta_queues_empty(mvm, mvm_sta);
 	} else {
 		u32 q_mask = mvm_sta->tfd_queue_msk;
 
-		ret = iwl_trans_wait_tx_queues_empty(mvm->trans,
-						     q_mask);
+		iwl_trans_wait_tx_queues_empty(mvm->trans,
+					       q_mask);
 	}
-	if (ret)
-		return ret;
 
-	ret = iwl_mvm_drain_sta(mvm, mvm_sta, false);
+	iwl_mvm_drain_sta(mvm, mvm_sta, false);
 
 	iwl_mvm_disable_sta_queues(mvm, vif, sta);
 
@@ -2200,11 +2194,10 @@ int iwl_mvm_rm_sta(struct iwl_mvm *mvm,
 		 * should be manually marked as free again
 		 */
 		status = &mvm->queue_info[reserved_txq].status;
-		if (WARN((*status != IWL_MVM_QUEUE_RESERVED) &&
-			 (*status != IWL_MVM_QUEUE_FREE),
-			 "sta_id %d reserved txq %d status %d",
-			 mvm_sta->deflink.sta_id, reserved_txq, *status))
-			return -EINVAL;
+		WARN((*status != IWL_MVM_QUEUE_RESERVED) &&
+		     (*status != IWL_MVM_QUEUE_FREE),
+		     "sta_id %d reserved txq %d status %d",
+		     mvm_sta->deflink.sta_id, reserved_txq, *status);
 
 		*status = IWL_MVM_QUEUE_FREE;
 	}
-- 
2.34.1

