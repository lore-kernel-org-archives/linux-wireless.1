Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917368;
	b=EKJWWXZE/fHePkjMguDD6q9gTq/mQdEhE7gayXnxStVDrDbjlQIBsTAptovZ4vCnzoeI
	 +L/zLYOks/gF3nG8p1eWWbjFMKIFmclcUfZmlqfWKjT7alKlfDWYzgXVRdwYcGgrgbIhr
	 VoEA6mLMwRQ++7IBv1PpakTieWEutaT188DfLAiXDNtZMDvuSOS+gy7rAO1HcYadCyODl
	 OMyylnOddR9KoBxzm5g35z0lSXACg5KthKAkYEMxh8vkPeIm/X1SN01VO3o+Td1u9uMBA
	 D/y+xANYlqbSsM2UscSE2DQ+MTiBp88VgmjgT78iQv0B6PQc27QuwL19OffPWPT3egA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=xpRLP7ir8C0iM7NO2bSy4WaAgcG7JnvbAcsYkoqoQXI=;
	b=R7RKmmDb9VYVIIRGZE+VtLpmayNBKPwJM2ODR+WUZli8DajLRygggcgBRvRQtyf0BHNI
	 q7gURYfsCzlHrB3ELN5EMguACKDhEvbWuxim/es17daHLr5tYaqhTg9EBJ5vTozFz1Ui+
	 TmzTC6SASnwBDpX+xc26jNoolM7UgugKTfN7nrVph+CuINKk8N/aQ6BKJl4XRmddIq4rg
	 M6CYoctl6GCu19427aZkAXYYJBcLZCyQMyTl3vRhGXkZIWnxpvB73gHLHYRjI1BNvToMD
	 wifxZxyiQIAszYsMXSen9G5XmNouWbtnKkT5U3VzhxlFieda3UJ1Y36bfqlpB/ozQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y5YsKyHZ;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820EC606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y5YsKyHZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917367; x=1828453367;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xpRLP7ir8C0iM7NO2bSy4WaAgcG7JnvbAcsYkoqoQXI=;
  b=Y5YsKyHZqrfdpsBE8my4Cu4cyiuDYF8jNVWKBoneKqroJjPHLX5nG8AV
   mcVMlrjgokGLvThn/gly1op6KM3hwjFHr0fl7nNR188zjv5jpNKWJN/eC
   sIY5Xj2GNWBfynFw8VeRR/Onnx/cCOuI3vHX2UyzGwdPL5ftc7PlJFbFw
   DaZ8YOj2xjQTkhd627Ud4cyElLNGUeH03SbhCPRYX42IMNmYr59sjKLxm
   sCuX9O7mwZlQ5W9R6R2qqnAMpJ/8JnuVHqAdr+ED4ldUY2l3Naz+kPh70
   nUSMtYeN5+O22V5O0Z1tYo/z4IBf3jtDaeMHF+KcXeuzS1Jx7r3gJiQGP
   w==;
X-CSE-ConnectionGUID: mRBoypi9TtqOmAU+yldhEg==
X-CSE-MsgGUID: iTDZYeZzSIC5ibj797yCZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831572"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831572"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:47 -0800
X-CSE-ConnectionGUID: X7HZJcOOQSKuRYpTnsjOHQ==
X-CSE-MsgGUID: eH+/TU63RLOop4BlLhKqsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097468"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:46 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	nathan errera <nathan.errera@intel.com>
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: mld: nan: add discovery channel links to the bcast sta
Date: Thu, 10 Dec 2026 17:44:19 +0200
Message-Id: <20261210174221.17a3e361ec01.I0bb6ccb54193d8a4d235af5034aff38a74a0583c@changeid>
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

From: nathan errera <nathan.errera@intel.com>

Starting with version 3 of the NAN configuration command, the FW can
reuse the NAN links on the NAN discovery channels for the NAN
synchronization activities (DWs, discovery beacons and scan), instead
of using the auxiliary link. This prevents a needless context switch
to the auxiliary link, as well as unneeded ULW frames to the peers.

For this, the NAN broadcast station needs to point to the NAN links
that are on one of the NAN discovery channels. Keep its link mask up
to date whenever NAN links are added or removed, and when the 5 GHz
NAN discovery channel changes, as the 2.4 GHz one is always channel 6.

Signed-off-by: nathan errera <nathan.errera@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/iface.h    |  2 +
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  | 59 ++++++++++++++++++-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  | 12 ++++
 drivers/net/wireless/intel/iwlwifi/mld/sta.h  |  4 ++
 4 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.h b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
index bc6f45ff76f8..677d1e717e04 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
@@ -162,6 +162,7 @@ struct iwl_mld_emlsr {
  * @nan.mcast_data_sta: internal station used for multicast NAN Data frames.
  * @nan.tx_igtk: TX IGTK key for NAN, tracked separately since NAN does not
  *	use the vif links.
+ * @nan.hb_chan: the 5 GHz NAN channel as configured to the FW, or %NULL
  */
 struct iwl_mld_vif {
 	/* Add here fields that need clean up on restart */
@@ -192,6 +193,7 @@ struct iwl_mld_vif {
 		struct iwl_mld_int_sta mgmt_sta;
 		struct iwl_mld_int_sta mcast_data_sta;
 		struct ieee80211_key_conf *tx_igtk;
+		struct ieee80211_channel *hb_chan;
 	} nan;
 
 	struct iwl_mld_emlsr emlsr;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 4c05d11777d3..65203c3a7d67 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -137,9 +137,11 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 			      struct cfg80211_nan_conf *conf,
 			      enum iwl_ctxt_action action)
 {
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 	struct iwl_nan_config_cmd cmd = {
 		.action = cpu_to_le32(action),
 	};
+	int ret;
 
 	lockdep_assert_wiphy(mld->wiphy);
 
@@ -189,8 +191,47 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 
 	cmd.nan_attr_len = cpu_to_le32(conf->extra_nan_attrs_len);
 
-	return iwl_mld_nan_send_config_cmd(mld, &cmd, conf->extra_nan_attrs,
-					   conf->extra_nan_attrs_len);
+	ret = iwl_mld_nan_send_config_cmd(mld, &cmd, conf->extra_nan_attrs,
+					  conf->extra_nan_attrs_len);
+	if (!ret)
+		mld_vif->nan.hb_chan = conf->band_cfgs[NL80211_BAND_5GHZ].chan;
+
+	return ret;
+}
+
+static bool
+iwl_mld_nan_link_on_disc_chan(const struct iwl_mld_vif *mld_vif,
+			      const struct iwl_mld_nan_link *nan_link)
+{
+	struct ieee80211_channel *chan;
+
+	if (!nan_link->chanctx)
+		return false;
+
+	chan = nan_link->chanctx->def.chan;
+
+	return chan->center_freq == 2437 ||
+	       chan == mld_vif->nan.hb_chan;
+}
+
+static void iwl_mld_nan_update_bcast_sta_links(struct iwl_mld *mld,
+					       struct ieee80211_vif *vif)
+{
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+	struct iwl_mld_nan_link *nan_link;
+	u32 link_mask = 0;
+
+	if (iwl_fw_lookup_cmd_ver(mld->fw, WIDE_ID(MAC_CONF_GROUP, NAN_CFG_CMD),
+				  0) != 3 ||
+	    WARN_ON(mld_vif->nan.bcast_sta.sta_id == IWL_INVALID_STA))
+		return;
+
+	for_each_mld_nan_valid_link(mld_vif, nan_link) {
+		if (iwl_mld_nan_link_on_disc_chan(mld_vif, nan_link))
+			link_mask |= BIT(nan_link->fw_id);
+	}
+
+	iwl_mld_update_nan_bcast_sta(mld, &mld_vif->nan.bcast_sta, link_mask);
 }
 
 int iwl_mld_start_nan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
@@ -230,7 +271,10 @@ int iwl_mld_nan_change_config(struct ieee80211_hw *hw,
 			      struct cfg80211_nan_conf *conf,
 			      u32 changes)
 {
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+	struct ieee80211_channel *old_hb_chan = mld_vif->nan.hb_chan;
 	struct iwl_mld *mld = IWL_MAC80211_GET_MLD(hw);
+	int ret;
 
 	IWL_DEBUG_MAC80211(mld, "NAN: change: changes=0x%x, bands=0x%x\n",
 			   changes, conf->bands);
@@ -239,7 +283,14 @@ int iwl_mld_nan_change_config(struct ieee80211_hw *hw,
 	 * complete configuration, and mac80211 always provides the complete
 	 * configuration.
 	 */
-	return iwl_mld_nan_config(mld, vif, conf, FW_CTXT_ACTION_MODIFY);
+	ret = iwl_mld_nan_config(mld, vif, conf, FW_CTXT_ACTION_MODIFY);
+	if (ret)
+		return ret;
+
+	if (mld_vif->nan.hb_chan != old_hb_chan)
+		iwl_mld_nan_update_bcast_sta_links(mld, vif);
+
+	return 0;
 }
 
 int iwl_mld_stop_nan(struct ieee80211_hw *hw,
@@ -783,6 +834,8 @@ void iwl_mld_nan_vif_cfg_changed(struct iwl_mld *mld,
 				iwl_mld_config_tlc(mld, mld_sta->vif, sta);
 		}
 
+		iwl_mld_nan_update_bcast_sta_links(mld, vif);
+
 		/*
 		 * Iterate over all the NAN Data interfaces and update the links
 		 * for the internal multicast data station.
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 845a427aa571..b766ebe8666c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -1507,6 +1507,18 @@ int iwl_mld_update_nan_mcast_data_sta(struct iwl_mld *mld,
 	return 0;
 }
 
+int iwl_mld_update_nan_bcast_sta(struct iwl_mld *mld,
+				 const struct iwl_mld_int_sta *sta,
+				 u32 link_mask)
+{
+	const u8 bcast_addr[] = {0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF};
+
+	if (WARN_ON(sta->sta_type != STATION_TYPE_NAN_BCAST))
+		return -EINVAL;
+
+	return iwl_mld_set_internal_sta_to_fw(mld, sta, link_mask, bcast_addr);
+}
+
 void iwl_mld_remove_nan_bcast_sta(struct iwl_mld *mld,
 				  struct iwl_mld_int_sta *sta)
 {
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.h b/drivers/net/wireless/intel/iwlwifi/mld/sta.h
index 98d693235c66..d508907a32db 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.h
@@ -291,6 +291,10 @@ int iwl_mld_update_nan_mcast_data_sta(struct iwl_mld *mld,
 				      const u8 *ndi_addr,
 				      struct iwl_mld_int_sta *sta);
 
+int iwl_mld_update_nan_bcast_sta(struct iwl_mld *mld,
+				 const struct iwl_mld_int_sta *sta,
+				 u32 link_mask);
+
 void iwl_mld_remove_nan_bcast_sta(struct iwl_mld *mld,
 				  struct iwl_mld_int_sta *sta);
 
-- 
2.34.1

