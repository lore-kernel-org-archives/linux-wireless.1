Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540679;
	b=aWGAuptVRb4cGEbGFux2swWYOW8Pm0TwNYTUmKcXoEOqPsC2ZMioxwp1Db9Q3KwJjeK3
	 ZgE2Vs7Oizv6Bpp2UgCCGDWdQjOZ/vkiLSfpt/d2z2OnpmxM97QKkkeMhMyeMXhvM3hGj
	 B0YziART3MxGCF9q5z03oKj2wQyD8+38RpqZXbAtPiVJkvRoE9CZ0fnzMs5sVEGAXczQo
	 YczuQD+2QG9c1OyHAmyMO7qaISQFsmuPzhWpklRfTija+8+UWMtVYYXAjiokHAEzxV1ZE
	 SY+ss+/GYgrUeS5tld/O1VKyfR39UEvvtF9waSISZGnZPzEzKNPToBJFmOhJc30zO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540679;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=72wSSJ2rNPKQfMwg9fgK6t1l7W8J40NCebl5enjktUo=;
	b=pMPF7jYz7fUVrr4QtfvCVGCDsao4Jsr8mZFZIQpAmcmOdMIBsTdLDTwIPTHlt58X7A1v
	 WsRNN51AUdeC6c5GldEJUWmiMV1mKq9I9bwhVZBml3SghhvBlkG0+W2Ykylyr3tH6JDCN
	 Xab3we8D/vd+HqT8Zo6r4fOYNuaONfyXJgSwlCtc0UKaeTNsGggSCSngmDEnz22ahOYvX
	 +PfMjGQUgfKX7fgAgBIeUHiEcq7LgmLgvYE8OvOFtx1/AQmRYK+lXGtJJb0P1iqW1q56g
	 wOLV1w3YRJCq6u0s0TRxtpTHk4cmnCcTNBbQWeSPdrkkjVgi8QTSrrXiiTPYW+wXTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPMKNalD;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF95606A33A
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF95606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPMKNalD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540680; x=1829076680;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MzDsjcUmg+X62ji1eqhi64HDir+M+9Cylz4F6FCR4oE=;
  b=cPMKNalDKdDJaFmX24NWRfh58IEUAN6lspUwbLlgSxaHtWX7h9pBBtGj
   nPt1B6DzZUW7474h9UZevkPGRsgCeoZUcF3HH7hsLX5EzOQzn8CNFkCYy
   uTMN/7UKmT9QpzqRoeZBSByS2dXyDzygvtWI+QoPhJSR+38tDlTMh3oBl
   pU9B51dFAoZczMnTmmgyOPhbw3cxVjO34KpA4wjGW4uBTJyk0MniIJHMG
   PFPtnn1g5WPxUns6SYia3Ld/hbtzpENjUG/MEJeAUG9ptQMueAl1aLVUO
   g1yB65gKiXds0kS0cYC58rgNohQuLW7ao+4oHBbUld7p7AAysdY+/M9GH
   g==;
X-CSE-ConnectionGUID: bj2VCb8LTrO0bCrZxIUajQ==
X-CSE-MsgGUID: +yUJ5ertRvCFiMTiUGbU4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813869"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813869"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:20 -0800
X-CSE-ConnectionGUID: icmJGVqkSXSv56ur1bE9Og==
X-CSE-MsgGUID: JknEq1vhRpaRN3UOIl1tVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305856"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:18 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 02/14] wifi: iwlwifi: mld: refactor some TLC functions
Date: Thu, 17 Dec 2026 22:52:54 +0200
Message-Id: <20261217225050.0620bb3fe014.I192a07aa7c139e8676d795e88ce5b0b45dd789d5@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

From: Johannes Berg <johannes.berg@intel.com>

Refactor some TLC functions to be able to use them later
separately to get data and build a command without sending
it to the firmware.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c | 151 ++++++++++++-------
 1 file changed, 95 insertions(+), 56 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index 51a2be17e393..dcf7d27d2330 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -533,33 +533,45 @@ iwl_mld_fill_supp_rates(struct iwl_mld *mld,
 	}
 }
 
+static void iwl_mld_build_tlc_cmd(struct iwl_mld *mld,
+				  struct ieee80211_vif *vif,
+				  struct iwl_mld_sta *mld_sta,
+				  struct iwl_mld_tlc_sta_capa *capa,
+				  u32 fw_sta_mask, u32 phy_id,
+				  struct iwl_tlc_config_cmd *cmd)
+{
+	cmd->sta_mask = cpu_to_le32(fw_sta_mask);
+	cmd->phy_id = cpu_to_le32(phy_id);
+
+	/* For AP mode, use 20 MHz until the STA is authorized */
+	cmd->max_ch_width = mld_sta->sta_state > IEEE80211_STA_ASSOC ?
+		iwl_mld_fw_bw_from_sta_bw(capa->bandwidth) :
+		IWL_TLC_MNG_CH_WIDTH_20MHZ;
+	cmd->chains = iwl_mld_get_fw_chains(mld);
+	cmd->sgi_ch_width_supp = iwl_mld_get_fw_sgi(capa);
+	cmd->max_mpdu_len = cpu_to_le16(capa->max_amsdu_len);
+
+	iwl_mld_fill_supp_rates(mld, vif, capa, cmd);
+
+	cmd->flags = iwl_mld_get_tlc_cmd_flags(mld, vif, capa, cmd->mode,
+					       cmd->max_ch_width);
+}
+
 static void iwl_mld_send_tlc_cmd(struct iwl_mld *mld,
 				 struct ieee80211_vif *vif,
 				 struct iwl_mld_sta *mld_sta,
 				 int fw_sta_mask, int phy_id,
 				 struct iwl_mld_tlc_sta_capa *capa)
 {
-	struct iwl_tlc_config_cmd cmd = {
-		/* For AP mode, use 20 MHz until the STA is authorized */
-		.max_ch_width = mld_sta->sta_state > IEEE80211_STA_ASSOC ?
-			iwl_mld_fw_bw_from_sta_bw(capa->bandwidth) :
-			IWL_TLC_MNG_CH_WIDTH_20MHZ,
-		.chains = iwl_mld_get_fw_chains(mld),
-		.sgi_ch_width_supp = iwl_mld_get_fw_sgi(capa),
-		.max_mpdu_len = cpu_to_le16(capa->max_amsdu_len),
-	};
+	struct iwl_tlc_config_cmd cmd = {};
 	u32 cmd_id = WIDE_ID(DATA_PATH_GROUP, TLC_MNG_CONFIG_CMD);
 	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 0);
 	void *cmd_ptr;
 	u8 cmd_size;
 	int ret;
 
-	cmd.sta_mask = cpu_to_le32(fw_sta_mask);
-	cmd.phy_id = cpu_to_le32(phy_id);
-
-	iwl_mld_fill_supp_rates(mld, vif, capa, &cmd);
-	cmd.flags = iwl_mld_get_tlc_cmd_flags(mld, vif, capa, cmd.mode,
-					      cmd.max_ch_width);
+	iwl_mld_build_tlc_cmd(mld, vif, mld_sta, capa,
+			      fw_sta_mask, phy_id, &cmd);
 
 	if (cmd_ver == 6) {
 		cmd_ptr = &cmd;
@@ -607,6 +619,32 @@ int iwl_mld_send_tlc_dhc(struct iwl_mld *mld, u8 sta_id, u32 type, u32 data)
 	return ret;
 }
 
+static void
+iwl_mld_tlc_capa_from_link_sta(struct iwl_mld *mld,
+			       struct ieee80211_chanctx_conf *chan_ctx,
+			       struct ieee80211_link_sta *link_sta,
+			       struct iwl_mld_tlc_sta_capa *capa)
+{
+	struct cfg80211_chan_def *chandef =
+		&iwl_mld_phy_from_mac80211(chan_ctx)->chandef;
+	struct ieee80211_supported_band *sband =
+		mld->hw->wiphy->bands[chandef->chan->band];
+	unsigned long rates_bitmap;
+	int i;
+
+	/* non HT rates */
+	rates_bitmap = link_sta->supp_rates[sband->band];
+	for_each_set_bit(i, &rates_bitmap, BITS_PER_LONG)
+		capa->non_ht_rates |= BIT(sband->bitrates[i].hw_value);
+
+	capa->max_amsdu_len = link_sta->agg.max_amsdu_len;
+	capa->ht_cap = &link_sta->ht_cap;
+	capa->vht_cap = &link_sta->vht_cap;
+	capa->he_cap = &link_sta->he_cap;
+	capa->eht_cap = &link_sta->eht_cap;
+	capa->uhr_cap = &link_sta->uhr_cap;
+}
+
 static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 				     struct ieee80211_vif *vif,
 				     struct ieee80211_chanctx_conf *chan_ctx,
@@ -615,11 +653,6 @@ static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 				     struct iwl_mld_tlc_sta_capa *capa)
 {
 	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(link_sta->sta);
-	struct ieee80211_supported_band *sband;
-	struct cfg80211_chan_def *chandef;
-	unsigned long rates_bitmap;
-	enum nl80211_band band;
-	int i;
 
 	/*
 	 * Note: Due to NAN, the chan_ctx here might not be the same as the
@@ -631,10 +664,6 @@ static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 	if (WARN_ON(!chan_ctx))
 		return;
 
-	chandef = &iwl_mld_phy_from_mac80211(chan_ctx)->chandef;
-	band = chandef->chan->band;
-	sband = mld->hw->wiphy->bands[band];
-
 	/* Before we have information about a station, configure the A-MSDU RC
 	 * limit such that iwlmd and mac80211 would not be allowed to build
 	 * A-MSDUs.
@@ -644,17 +673,7 @@ static void _iwl_mld_config_tlc_link(struct iwl_mld *mld,
 		ieee80211_sta_recalc_aggregates(link_sta->sta);
 	}
 
-	/* non HT rates */
-	rates_bitmap = link_sta->supp_rates[sband->band];
-	for_each_set_bit(i, &rates_bitmap, BITS_PER_LONG)
-		capa->non_ht_rates |= BIT(sband->bitrates[i].hw_value);
-
-	capa->max_amsdu_len = link_sta->agg.max_amsdu_len;
-	capa->ht_cap = &link_sta->ht_cap;
-	capa->vht_cap = &link_sta->vht_cap;
-	capa->he_cap = &link_sta->he_cap;
-	capa->eht_cap = &link_sta->eht_cap;
-	capa->uhr_cap = &link_sta->uhr_cap;
+	iwl_mld_tlc_capa_from_link_sta(mld, chan_ctx, link_sta, capa);
 
 	iwl_mld_send_tlc_cmd(mld, vif, mld_sta, fw_sta_mask,
 			     iwl_mld_phy_from_mac80211(chan_ctx)->fw_id,
@@ -787,18 +806,52 @@ static void iwl_mld_config_tlc_nan(struct iwl_mld *mld,
 	}
 }
 
+static int
+iwl_mld_tlc_capa_from_link(struct iwl_mld *mld, struct ieee80211_vif *vif,
+			   struct ieee80211_bss_conf *link_conf,
+			   struct ieee80211_link_sta *link_sta,
+			   struct ieee80211_chanctx_conf **chan_ctx,
+			   struct iwl_mld_tlc_sta_capa *capa)
+{
+	struct ieee80211_supported_band *sband;
+	struct cfg80211_chan_def *chandef;
+	struct iwl_mld_link *mld_link;
+	enum nl80211_band band;
+
+	if (!link_conf)
+		return -EINVAL;
+
+	mld_link = iwl_mld_link_from_mac80211(link_conf);
+	if (!mld_link)
+		return -EINVAL;
+
+	*chan_ctx = rcu_dereference_wiphy(mld->wiphy, mld_link->chan_ctx);
+	if (!*chan_ctx)
+		return -EINVAL;
+
+	chandef = &iwl_mld_phy_from_mac80211(*chan_ctx)->chandef;
+	band = chandef->chan->band;
+	sband = mld->hw->wiphy->bands[band];
+
+	capa->smps_mode = link_sta->smps_mode;
+	capa->rx_nss = link_sta->rx_nss;
+	capa->bandwidth = ieee80211_chan_width_to_rx_bw(chandef->width);
+	capa->bandwidth = min(capa->bandwidth, link_sta->bandwidth);
+	capa->own_he_cap = ieee80211_get_he_iftype_cap_vif(sband, vif);
+	capa->own_eht_cap = ieee80211_get_eht_iftype_cap_vif(sband, vif);
+	capa->own_uhr_cap = ieee80211_get_uhr_iftype_cap_vif(sband, vif);
+
+	return 0;
+}
+
 void iwl_mld_config_tlc_link(struct iwl_mld *mld,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *link_conf,
 			     struct ieee80211_link_sta *link_sta)
 {
-	struct iwl_mld_link *mld_link = iwl_mld_link_from_mac80211(link_conf);
 	int fw_sta_id = iwl_mld_fw_sta_id_from_link_sta(mld, link_sta);
 	struct ieee80211_chanctx_conf *chan_ctx;
-	struct ieee80211_supported_band *sband;
 	struct iwl_mld_tlc_sta_capa capa = {};
-	struct cfg80211_chan_def *chandef;
-	enum nl80211_band band;
 
 	if (fw_sta_id < 0)
 		return;
@@ -811,25 +864,11 @@ void iwl_mld_config_tlc_link(struct iwl_mld *mld,
 		return;
 	}
 
-	if (WARN_ON_ONCE(!mld_link))
-		return;
-
-	chan_ctx = rcu_dereference_wiphy(mld->wiphy, mld_link->chan_ctx);
-	if (WARN_ON_ONCE(!chan_ctx))
+	if (WARN_ON_ONCE(iwl_mld_tlc_capa_from_link(mld, vif, link_conf,
+						    link_sta, &chan_ctx,
+						    &capa)))
 		return;
 
-	chandef = &iwl_mld_phy_from_mac80211(chan_ctx)->chandef;
-	band = chandef->chan->band;
-	sband = mld->hw->wiphy->bands[band];
-
-	capa.smps_mode = link_sta->smps_mode;
-	capa.rx_nss = link_sta->rx_nss;
-	capa.bandwidth = ieee80211_chan_width_to_rx_bw(chandef->width);
-	capa.bandwidth = min(capa.bandwidth, link_sta->bandwidth);
-	capa.own_he_cap = ieee80211_get_he_iftype_cap_vif(sband, vif);
-	capa.own_eht_cap = ieee80211_get_eht_iftype_cap_vif(sband, vif);
-	capa.own_uhr_cap = ieee80211_get_uhr_iftype_cap_vif(sband, vif);
-
 	_iwl_mld_config_tlc_link(mld, vif, chan_ctx, BIT(fw_sta_id),
 				 link_sta, &capa);
 }
-- 
2.34.1

