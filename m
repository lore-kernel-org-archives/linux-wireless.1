Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673056;
	b=rJ72st6jB2S1LJ6DrnafiZsTALteNWFArShXUxG5N+IB53sPFqnYbDA6FNnmc63nPCg2
	 8VA6DGYnCFfByPtUaYUu1MSBYegVUgh2YcNKFp/myFLqFRp9k2CPTJnPuZiJ1oEFBZXWb
	 TD6hQJrWhwVNT51aq/t185To5Hnl9pJ8DYM51OnDOurkyYmasmN4Ym+XgfKeJwtGJNQNw
	 mb63G2S1kw9nw7Wn0Uo7dkvFrPHlJk49iQYbSKlU2XeccUiwhPfNWXw4K+wPUGtXscy8w
	 0RaLtYNa6ac1PMUftaK0lPd7HoCzT2BYjZghbyXbmfHzJxm3CBut+IGCy9aFVY4JkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673056;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=+z+KsR5QQU0DJUS1y/yOoxfNsU1BfWibSt0My0Cw87k=;
	b=ysTQq6GiRshYwL4FLTKp+utV0U2r62RXzGbzQKNfap6B6LVKUfmbd8tayRnBmslTC2v4
	 Vz847YlML1B8wAnFe8AauqOEaO/MSu1dCkdV1tLeU5RYV7N4elOSuJAiJ3v0BZavtsc9s
	 6WQ2s7yPssnmEpjQZgmvcmL23ybdn5fF+CSXzhfRfX2vRLQCFXyi1rzLMLT4N/4i7Q1jG
	 68ODNRE5X+ldIXaq6Gqs4hTCOdklnX/8faVy9GyoZBLznwfxMi5YaJ/8OcUdv3IMboRZa
	 Y4sleUFBpZbcN5QsGZOar5HywTJpRmPIuzx7phcI7BAh3pw9Y8kzxOZHRkh1DKu1XIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SZgBMW00;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1574606A33E
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1574606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SZgBMW00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673057; x=1828209057;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+z+KsR5QQU0DJUS1y/yOoxfNsU1BfWibSt0My0Cw87k=;
  b=SZgBMW00PGIiCHdyjy7CUI6Ab3sZmshMX8W7tY9ycdRUBXf6U3trS/M7
   NGRFLFD34DPJV1slGTSyrFkxsfnxoJdHgTxyqMfi9TpH955NavVyJqbwp
   q3ETC75seT/J7GxariAoD5OnTmVQkar/4mVLjpBpafGS0nxxF1UjY/Uv5
   NugpZmu2mtshd6KJQgrnvqJ/Px72VVGwQ2Fg3F1AoeRt7/8zqMopsGh3O
   Ijnw68qvAwRN5DTtsko1ALArbe4CgbGV28RkmJFIupWShfJY0G6Epaoq2
   O4dWXPL2/GDo8hhViDFX/9Fw1PDa/dE8ck+9mqaDE1Vpcf6+kv1U17FJ9
   w==;
X-CSE-ConnectionGUID: tIDm0QEuS/uVCO3I/aVa7w==
X-CSE-MsgGUID: 1E4bAkHoReynwBtPi5OBrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605468"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605468"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: VMZBomJCQZu2IMRPqZJHvw==
X-CSE-MsgGUID: jbN6IOKSTqS/I2Gue2KsOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240226"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:49 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: mld: stop supporting NAN_CFG_CMD version 1
Date: Mon,  7 Dec 2026 21:51:24 +0200
Message-Id: <20261207214940.4364826ed91c.I51fe72a3a5cfc2330798390fc2043afe1e6f8be6@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
References: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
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

The oldest firmware core supported by devices that use the iwlmld
op mode is now core107, which uses version 2 of NAN_CFG_CMD.
No supported firmware uses version 1 anymore, so remove it. NAN now
always uses the dedicated NAN stations instead of the auxiliary
station.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/key.c  | 18 -----
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 20 ++----
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  | 67 +++----------------
 drivers/net/wireless/intel/iwlwifi/mld/nan.h  |  2 -
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |  3 -
 5 files changed, 16 insertions(+), 94 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/key.c b/drivers/net/wireless/intel/iwlwifi/mld/key.c
index 5ee5e0ed0350..50f1c770c34f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/key.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/key.c
@@ -79,12 +79,6 @@ static u32 iwl_mld_get_key_sta_mask(struct iwl_mld *mld,
 	lockdep_assert_wiphy(mld->wiphy);
 
 	if (vif->type == NL80211_IFTYPE_NAN_DATA && !sta) {
-		/* Older firmware versions do not support transmission of
-		 * multicast data frames.
-		 */
-		if (!iwl_mld_nan_use_nan_stations(mld))
-			return 0;
-
 		if (WARN_ON(mld_vif->nan.mcast_data_sta.sta_id ==
 			    IWL_INVALID_STA))
 			return 0;
@@ -93,12 +87,6 @@ static u32 iwl_mld_get_key_sta_mask(struct iwl_mld *mld,
 	}
 
 	if (vif->type == NL80211_IFTYPE_NAN && !sta) {
-		/* Older firmware versions do not support installation of
-		 * IGTK/BIGTK keys.
-		 */
-		if (!iwl_mld_nan_use_nan_stations(mld))
-			return 0;
-
 		if (WARN_ON(mld_vif->nan.bcast_sta.sta_id == IWL_INVALID_STA ||
 			    mld_vif->nan.mgmt_sta.sta_id == IWL_INVALID_STA))
 			return 0;
@@ -304,12 +292,6 @@ int iwl_mld_add_key(struct iwl_mld *mld,
 	lockdep_assert_wiphy(mld->wiphy);
 
 	if (!sta_mask) {
-		/* for NAN (GTK) indicate SW-only, it's not used at all */
-		if (vif->type == NL80211_IFTYPE_NAN_DATA && !sta &&
-		    !iwl_mld_nan_use_nan_stations(mld))
-			return 1;
-
-		/* otherwise that's not valid */
 		IWL_WARN(mld, "empty STA mask for key %d\n", key->keyidx);
 		return -EINVAL;
 	}
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index df1179b4c881..9daad4c0d84e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -684,23 +684,17 @@ int iwl_mld_mac80211_add_interface(struct ieee80211_hw *hw,
 		return ret;
 
 	if (vif->type == NL80211_IFTYPE_NAN_DATA) {
+		struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+		struct iwl_mld_int_sta *sta = &mld_vif->nan.mcast_data_sta;
+
 		if (WARN_ON(!mld->nan_device_vif)) {
 			ret = -EINVAL;
 			goto err;
 		}
 
-		if (iwl_mld_nan_use_nan_stations(mld)) {
-			struct iwl_mld_vif *mld_vif =
-				iwl_mld_vif_from_mac80211(vif);
-			struct iwl_mld_int_sta *sta =
-				&mld_vif->nan.mcast_data_sta;
-
-			ret = iwl_mld_add_nan_mcast_data_sta(mld,
-							     vif->addr,
-							     sta);
-			if (ret)
-				goto err;
-		}
+		ret = iwl_mld_add_nan_mcast_data_sta(mld, vif->addr, sta);
+		if (ret)
+			goto err;
 
 		return 0;
 	}
@@ -775,7 +769,7 @@ void iwl_mld_mac80211_remove_interface(struct ieee80211_hw *hw,
 		mld->nan_device_vif = NULL;
 	} else if (vif->type != NL80211_IFTYPE_NAN_DATA) {
 		iwl_mld_remove_link(mld, &vif->bss_conf);
-	} else if (iwl_mld_nan_use_nan_stations(mld)) {
+	} else {
 		struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 		struct iwl_mld_int_sta *sta = &mld_vif->nan.mcast_data_sta;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 9f9a675e1371..1c4d10e85575 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -19,15 +19,9 @@
 
 bool iwl_mld_nan_supported(struct iwl_mld *mld)
 {
-	const struct iwl_fw *fw = mld->fw;
-
-	if (fw_has_capa(&fw->ucode_capa, IWL_UCODE_TLV_CAPA_NAN_SYNC_SUPPORT) &&
-	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_SCHEDULE_CMD), 0) >= 1 &&
-	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(MAC_CONF_GROUP, NAN_PEER_CMD), 0) >= 1 &&
-	    iwl_fw_lookup_cmd_ver(fw, WIDE_ID(DATA_PATH_GROUP, TLC_MNG_CONFIG_CMD), 0) >= 6 &&
-		mld->nvm_data->nan_phy_capa.ht.ht_supported)
-		return true;
-	return false;
+	return fw_has_capa(&mld->fw->ucode_capa,
+			   IWL_UCODE_TLV_CAPA_NAN_SYNC_SUPPORT) &&
+	       mld->nvm_data->nan_phy_capa.ht.ht_supported;
 }
 
 static int iwl_mld_nan_send_config_cmd(struct iwl_mld *mld,
@@ -50,41 +44,12 @@ static int iwl_mld_nan_send_config_cmd(struct iwl_mld *mld,
 	return iwl_mld_send_cmd(mld, &hcmd);
 }
 
-bool iwl_mld_nan_use_nan_stations(struct iwl_mld *mld)
-{
-	/*
-	 * If the FW supports version 1 of the NAN config command, it means that
-	 * it needs to receive the station ID of the auxiliary station in the
-	 * NAN configuration command. Otherwise, use the NAN dedicated station
-	 * types.
-	 */
-	return iwl_fw_lookup_cmd_ver(mld->fw,
-				     WIDE_ID(MAC_CONF_GROUP,
-					     NAN_CFG_CMD), 1) != 1;
-}
-
-static const struct iwl_mld_int_sta *
-iwl_mld_nan_get_mgmt_sta(struct iwl_mld *mld, struct ieee80211_vif *vif)
+int iwl_mld_nan_get_mgmt_queue(struct iwl_mld *mld, struct ieee80211_vif *vif)
 {
 	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
-	const struct iwl_mld_int_sta *sta;
-
-	if (iwl_mld_nan_use_nan_stations(mld))
-		sta = &mld_vif->nan.mgmt_sta;
-	else
-		sta = &mld_vif->aux_sta;
+	const struct iwl_mld_int_sta *sta = &mld_vif->nan.mgmt_sta;
 
 	if (WARN_ON(sta->sta_id == IWL_INVALID_STA))
-		return NULL;
-
-	return sta;
-}
-
-int iwl_mld_nan_get_mgmt_queue(struct iwl_mld *mld, struct ieee80211_vif *vif)
-{
-	const struct iwl_mld_int_sta *sta = iwl_mld_nan_get_mgmt_sta(mld, vif);
-
-	if (!sta)
 		return IWL_MLD_INVALID_QUEUE;
 
 	return sta->queue_id;
@@ -92,9 +57,10 @@ int iwl_mld_nan_get_mgmt_queue(struct iwl_mld *mld, struct ieee80211_vif *vif)
 
 static void iwl_mld_nan_flush(struct iwl_mld *mld, struct ieee80211_vif *vif)
 {
-	const struct iwl_mld_int_sta *sta = iwl_mld_nan_get_mgmt_sta(mld, vif);
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+	const struct iwl_mld_int_sta *sta = &mld_vif->nan.mgmt_sta;
 
-	if (!sta)
+	if (WARN_ON(sta->sta_id == IWL_INVALID_STA))
 		return;
 
 	if (WARN_ON(sta->queue_id == IWL_MLD_INVALID_QUEUE))
@@ -127,11 +93,6 @@ static void iwl_mld_nan_remove_stations(struct iwl_mld *mld,
 
 	iwl_mld_nan_flush(mld, vif);
 
-	if (!iwl_mld_nan_use_nan_stations(mld)) {
-		iwl_mld_remove_aux_sta(mld, vif);
-		return;
-	}
-
 	iwl_mld_remove_nan_bcast_sta(mld, &mld_vif->nan.bcast_sta);
 	iwl_mld_remove_nan_mgmt_sta(mld, &mld_vif->nan.mgmt_sta);
 }
@@ -142,9 +103,6 @@ static int iwl_mld_nan_add_stations(struct iwl_mld *mld,
 	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 	int ret;
 
-	if (!iwl_mld_nan_use_nan_stations(mld))
-		return iwl_mld_add_aux_sta(mld, &mld_vif->aux_sta);
-
 	ret = iwl_mld_add_nan_bcast_sta(mld, &mld_vif->nan.bcast_sta);
 	if (ret)
 		return ret;
@@ -161,7 +119,6 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 			      struct cfg80211_nan_conf *conf,
 			      enum iwl_ctxt_action action)
 {
-	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 	struct iwl_nan_config_cmd cmd = {
 		.action = cpu_to_le32(action),
 	};
@@ -232,12 +189,6 @@ static int iwl_mld_nan_config(struct iwl_mld *mld,
 			       conf->vendor_elems_len);
 	}
 
-	/* FW needs to know about the station ID only with version 1 of the
-	 * NAN configuration command
-	 */
-	if (!iwl_mld_nan_use_nan_stations(mld))
-		cmd.sta_id = mld_vif->aux_sta.sta_id;
-
 	return iwl_mld_nan_send_config_cmd(mld, &cmd, data,
 					   conf->extra_nan_attrs_len +
 					   conf->vendor_elems_len);
@@ -862,7 +813,7 @@ void iwl_mld_nan_vif_cfg_changed(struct iwl_mld *mld,
 		 * In recovery - the station will be added later in
 		 * drv_add_interface
 		 */
-		if (iwl_mld_nan_use_nan_stations(mld) && !mld->fw_status.in_hw_restart) {
+		if (!mld->fw_status.in_hw_restart) {
 			struct ieee80211_vif *iter;
 
 			for_each_active_interface(iter, mld->hw)
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.h b/drivers/net/wireless/intel/iwlwifi/mld/nan.h
index 5411bca52cde..8077f8b0004f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.h
@@ -65,6 +65,4 @@ int iwl_mld_mac802111_nan_peer_sched_changed(struct ieee80211_hw *hw,
 
 int iwl_mld_nan_get_mgmt_queue(struct iwl_mld *mld, struct ieee80211_vif *vif);
 
-bool iwl_mld_nan_use_nan_stations(struct iwl_mld *mld);
-
 #endif /* __iwl_mld_nan_h__ */
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 6c3b6a28b5bc..32df7f7228c2 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -869,9 +869,6 @@ iwl_mld_get_tx_queue_id(struct iwl_mld *mld, struct ieee80211_txq *txq,
 	case NL80211_IFTYPE_NAN_DATA:
 		WARN_ON(!ieee80211_is_data(fc));
 
-		if (!iwl_mld_nan_use_nan_stations(mld))
-			break;
-
 		mld_vif = iwl_mld_vif_from_mac80211(info->control.vif);
 		return mld_vif->nan.mcast_data_sta.queue_id;
 	default:
-- 
2.34.1

