Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572419;
	b=LwlR46PGJaVFxysSL8Kte6d9tabQ/YgzE2kd9btYUcrbRegiJFTlRLQQymI/mShgWQqb
	 eFjHGh5QSDZDHorvPF35vbs1/NXSs+/3euDCMMS2L8sQqInV10jHnMZ+H2T1/cJXiXydc
	 4gg1TUeZHByHMAvpcNz5lyajGS+2UL2+DYXj/nPvpWoxtqkTlYt2h8K0Uq1Zipo3gQJcY
	 Lxw/CTddaA+5ffvHa0WyOP8v66wqPes70m7TosZnuWLtIR4mXDubSktH5ZPXDqJSB4ed7
	 JAcMoCVwijmNPqfLFOJ/lqeV/mmF1Ca7TvId3AIt2qANY37L1KEdorDAbrcFwfORi1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572419;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=5weFgYe38zPyUNv6x2y6AEImFJ3URbD70MOtEUId+zY=;
	b=zNj8B/muJXoGKM9RuEF6g1n/iWh2jo2I/FMZMt9qa1j0hrPNU9h3oVffc9+V/wFrf8bt
	 LVhzOkT1+oTQdbT9IYCxr009De9skfkyjAH7rC9yIRiQvmoX86EKswHXR8pDDhgjhCBBc
	 kBJvpWzpB6OqDJhqWCAoqmfGSPhwkTDPXjDajoq2qh2ZS2Hy3joH3C5kFi0POHT615n+B
	 yx0jpHdUkn9BzPRftrETHz1Xaax58oN7XvPTrxlgWUFNICQp1nkO1Lq50SEodOOxSHjuT
	 mR1qxip5nf5qNOBrb/vS3ueis0iUGJpHva62tKqgh1nFFf4m6+u4h1tIhKcA5F6fkDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNgzSiui;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63ED606A334
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63ED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jNgzSiui
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572418; x=1828108418;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5weFgYe38zPyUNv6x2y6AEImFJ3URbD70MOtEUId+zY=;
  b=jNgzSiuiEhqlk2j0jHPSwFwHze3h/u6lFAzUpxPuu88/mYMfcHuUM4ev
   HrHHj9+Z9h2Df2hiXHC7ttIvxZI3ml+RXFKMsnUFp6w9QbwNgLi7M+glW
   k5wxwClEh7jdh4PlBoztA4Xci4X0/OrGS2pVnlhTVRbhMDYpRc7r8rqG2
   dbKHJ0SdWwvWiusucZgw0KCVvkPNJ86qtewUgcgfcDoUJvEbsGXm3QbvY
   y+zmIsrKesskRVbBCrzUwVQ+biDI/6lHGvpMgftbSJdUBk9mnMxkRshxW
   9Z50ldw9i9H1cS5oyvYIe55vLa6h2//UwHne8LQshdVafCkzkimS9meMI
   w==;
X-CSE-ConnectionGUID: yAMrWKkhRGSN11pBsLoMww==
X-CSE-MsgGUID: SpHJOlukQ2iGn5c8+rxe0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503066"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503066"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:38 -0800
X-CSE-ConnectionGUID: tJ9E8gy4T/SgJzuwbJbyqQ==
X-CSE-MsgGUID: U8c/gGMPQoKs7b49rzqbKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140320"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:37 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: mld: stop supporting MAC_PM_POWER_TABLE version 2
Date: Sun,  6 Dec 2026 17:55:12 +0200
Message-Id: <20261206175328.b227c6b1df59.I034f63ef681d16e036c2796cb9442a2ba4968a36@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses version 3 of MAC_PM_POWER_TABLE.
No supported firmware uses version 2 anymore, so remove it, along with
the constants that only it used.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/mld/constants.h    |   7 -
 .../net/wireless/intel/iwlwifi/mld/power.c    | 173 +-----------------
 2 files changed, 4 insertions(+), 176 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/constants.h b/drivers/net/wireless/intel/iwlwifi/mld/constants.h
index bfd5398510ee..0b57e4afed2b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/constants.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/constants.h
@@ -20,13 +20,6 @@
 #define IWL_MLD_SHORT_PS_TX_DATA_TIMEOUT	(2 * 1024) /* defined in TU */
 #define IWL_MLD_SHORT_PS_RX_DATA_TIMEOUT	(40 * 1024) /* defined in TU */
 
-#define IWL_MLD_UAPSD_RX_DATA_TIMEOUT		(50 * USEC_PER_MSEC)
-#define IWL_MLD_UAPSD_TX_DATA_TIMEOUT		(50 * USEC_PER_MSEC)
-
-#define IWL_MLD_PS_SNOOZE_INTERVAL		25
-#define IWL_MLD_PS_SNOOZE_INTERVAL		25
-#define IWL_MLD_PS_SNOOZE_WINDOW		50
-
 #define IWL_MLD_PS_SNOOZE_HEAVY_TX_THLD_PACKETS	30
 #define IWL_MLD_PS_SNOOZE_HEAVY_RX_THLD_PACKETS	20
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/power.c b/drivers/net/wireless/intel/iwlwifi/mld/power.c
index f81949686af9..56dbfad8e8a5 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/power.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/power.c
@@ -88,68 +88,6 @@ static bool iwl_mld_power_is_radar(struct iwl_mld *mld,
 	return chanctx_conf->def.chan->flags & IEEE80211_CHAN_RADAR;
 }
 
-static void iwl_mld_power_configure_uapsd_v2(struct iwl_mld *mld,
-					     struct iwl_mld_link *link,
-					     struct iwl_mac_power_cmd_v2 *cmd,
-					     bool ps_poll)
-{
-	bool tid_found = false;
-
-	cmd->rx_data_timeout_uapsd =
-		cpu_to_le32(IWL_MLD_UAPSD_RX_DATA_TIMEOUT);
-	cmd->tx_data_timeout_uapsd =
-		cpu_to_le32(IWL_MLD_UAPSD_TX_DATA_TIMEOUT);
-
-	 /* set advanced pm flag with no uapsd ACs to enable ps-poll */
-	if (ps_poll) {
-		cmd->flags |= cpu_to_le16(POWER_FLAGS_ADVANCE_PM_ENA_MSK);
-		return;
-	}
-
-	for (enum ieee80211_ac_numbers ac = IEEE80211_AC_VO;
-	     ac <= IEEE80211_AC_BK;
-	     ac++) {
-		if (!link->queue_params[ac].uapsd)
-			continue;
-
-		cmd->flags |=
-			cpu_to_le16(POWER_FLAGS_ADVANCE_PM_ENA_MSK |
-				    POWER_FLAGS_UAPSD_MISBEHAVING_ENA_MSK);
-
-		cmd->uapsd_ac_flags |= BIT(ac);
-
-		/* QNDP TID - the highest TID with no admission control */
-		if (!tid_found && !link->queue_params[ac].acm) {
-			tid_found = true;
-			switch (ac) {
-			case IEEE80211_AC_VO:
-				cmd->qndp_tid = 6;
-				break;
-			case IEEE80211_AC_VI:
-				cmd->qndp_tid = 5;
-				break;
-			case IEEE80211_AC_BE:
-				cmd->qndp_tid = 0;
-				break;
-			case IEEE80211_AC_BK:
-				cmd->qndp_tid = 1;
-				break;
-			}
-		}
-	}
-
-	if (cmd->uapsd_ac_flags == (BIT(IEEE80211_AC_VO) |
-				    BIT(IEEE80211_AC_VI) |
-				    BIT(IEEE80211_AC_BE) |
-				    BIT(IEEE80211_AC_BK))) {
-		cmd->flags |= cpu_to_le16(POWER_FLAGS_SNOOZE_ENA_MSK);
-		cmd->snooze_interval = cpu_to_le16(IWL_MLD_PS_SNOOZE_INTERVAL);
-		cmd->snooze_window = cpu_to_le16(IWL_MLD_PS_SNOOZE_WINDOW);
-	}
-
-	cmd->uapsd_max_sp = mld->hw->uapsd_max_sp_len;
-}
-
 static void iwl_mld_power_configure_uapsd(struct iwl_mld *mld,
 					  struct iwl_mld_link *link,
 					  struct iwl_mac_power_cmd *cmd,
@@ -220,97 +158,6 @@ iwl_mld_power_config_skip_dtim(struct iwl_mld *mld,
 }
 
 #define POWER_KEEP_ALIVE_PERIOD_SEC    25
-static void iwl_mld_power_build_cmd_v2(struct iwl_mld *mld,
-				       struct ieee80211_vif *vif,
-				       struct iwl_mac_power_cmd_v2 *cmd,
-				       bool d3)
-{
-	int dtimper, bi;
-	int keep_alive;
-	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
-	struct ieee80211_bss_conf *link_conf = &vif->bss_conf;
-	struct iwl_mld_link *link = &mld_vif->deflink;
-	bool ps_poll = false;
-
-	cmd->id_and_color = cpu_to_le32(mld_vif->fw_id);
-
-	if (ieee80211_vif_is_mld(vif)) {
-		int link_id;
-
-		if (WARN_ON(!vif->active_links))
-			return;
-
-		/* The firmware consumes one single configuration for the vif
-		 * and can't differentiate between links, just pick the lowest
-		 * link_id's configuration and use that.
-		 */
-		link_id = __ffs(vif->active_links);
-		link_conf = link_conf_dereference_check(vif, link_id);
-		link = iwl_mld_link_dereference_check(mld_vif, link_id);
-
-		if (WARN_ON(!link_conf || !link))
-			return;
-	}
-	dtimper = link_conf->dtim_period;
-	bi = link_conf->beacon_int;
-
-	/* Regardless of power management state the driver must set
-	 * keep alive period. FW will use it for sending keep alive NDPs
-	 * immediately after association. Check that keep alive period
-	 * is at least 3 * DTIM
-	 */
-	keep_alive = DIV_ROUND_UP(ieee80211_tu_to_usec(3 * dtimper * bi),
-				  USEC_PER_SEC);
-	keep_alive = max(keep_alive, POWER_KEEP_ALIVE_PERIOD_SEC);
-	cmd->keep_alive_seconds = cpu_to_le16(keep_alive);
-
-	if (iwlmld_mod_params.power_scheme != IWL_POWER_SCHEME_CAM)
-		cmd->flags |= cpu_to_le16(POWER_FLAGS_POWER_SAVE_ENA_MSK);
-
-	if (!vif->cfg.ps || iwl_mld_tdls_sta_count(mld) > 0)
-		return;
-
-	cmd->flags |= cpu_to_le16(POWER_FLAGS_POWER_MANAGEMENT_ENA_MSK);
-	cmd->flags |= cpu_to_le16(POWER_FLAGS_ENABLE_SMPS_MSK);
-
-	/* firmware supports LPRX for beacons at rate 1 Mbps or 6 Mbps only */
-	if (link_conf->beacon_rate &&
-	    (link_conf->beacon_rate->bitrate == 10 ||
-	     link_conf->beacon_rate->bitrate == 60)) {
-		cmd->flags |= cpu_to_le16(POWER_FLAGS_LPRX_ENA_MSK);
-		cmd->lprx_rssi_threshold = POWER_LPRX_RSSI_THRESHOLD;
-	}
-
-	if (d3) {
-		iwl_mld_power_config_skip_dtim(mld, link_conf,
-					       &cmd->skip_dtim_periods,
-					       &cmd->flags);
-		cmd->rx_data_timeout =
-			cpu_to_le32(IWL_MLD_WOWLAN_PS_RX_DATA_TIMEOUT);
-		cmd->tx_data_timeout =
-			cpu_to_le32(IWL_MLD_WOWLAN_PS_TX_DATA_TIMEOUT);
-	} else if (iwl_mld_vif_low_latency(mld_vif) && vif->p2p) {
-		cmd->tx_data_timeout =
-			cpu_to_le32(IWL_MLD_SHORT_PS_TX_DATA_TIMEOUT);
-		cmd->rx_data_timeout =
-			cpu_to_le32(IWL_MLD_SHORT_PS_RX_DATA_TIMEOUT);
-	} else {
-		cmd->rx_data_timeout =
-			cpu_to_le32(IWL_MLD_DEFAULT_PS_RX_DATA_TIMEOUT);
-		cmd->tx_data_timeout =
-			cpu_to_le32(IWL_MLD_DEFAULT_PS_TX_DATA_TIMEOUT);
-	}
-
-	/* uAPSD is only enabled for specific certifications. For those cases,
-	 * mac80211 will allow uAPSD. Always call iwl_mld_power_configure_uapsd
-	 * which will look at what mac80211 is saying.
-	 */
-#ifdef CONFIG_IWLWIFI_DEBUGFS
-	ps_poll = mld_vif->use_ps_poll;
-#endif
-	iwl_mld_power_configure_uapsd_v2(mld, link, cmd, ps_poll);
-}
-
 static void iwl_mld_power_build_cmd(struct iwl_mld *mld,
 				    struct ieee80211_vif *vif,
 				    struct iwl_mac_power_cmd *cmd,
@@ -403,23 +250,11 @@ static void iwl_mld_power_build_cmd(struct iwl_mld *mld,
 int iwl_mld_update_mac_power(struct iwl_mld *mld, struct ieee80211_vif *vif,
 			     bool d3)
 {
-	int cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, MAC_PM_POWER_TABLE, 0);
-
-	if (cmd_ver >= 3) {
-		struct iwl_mac_power_cmd cmd = {};
+	struct iwl_mac_power_cmd cmd = {};
 
-		iwl_mld_power_build_cmd(mld, vif, &cmd, d3);
-		return iwl_mld_send_cmd_with_flags_pdu(mld,
-						       MAC_PM_POWER_TABLE, 0,
-						       &cmd, sizeof(cmd));
-	} else {
-		struct iwl_mac_power_cmd_v2 cmd = {};
-
-		iwl_mld_power_build_cmd_v2(mld, vif, &cmd, d3);
-		return iwl_mld_send_cmd_with_flags_pdu(mld,
-						       MAC_PM_POWER_TABLE, 0,
-						       &cmd, sizeof(cmd));
-	}
+	iwl_mld_power_build_cmd(mld, vif, &cmd, d3);
+	return iwl_mld_send_cmd_with_flags_pdu(mld, MAC_PM_POWER_TABLE, 0,
+					       &cmd, sizeof(cmd));
 }
 
 static void
-- 
2.34.1

