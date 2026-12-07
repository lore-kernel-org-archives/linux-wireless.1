Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673071;
	b=mVUk8I1wqCmdocGuWasXWsd2+OzqcebFZF9ITm0niOWvVAlOha27fK+rFuyrwhk+cOGi
	 2ZrZu2f9om4LNIYg1NXP3x1iixaVK84K5+7l+Y/FS9/Gw8IOKwvpxoNNQ0Bz9Jv3pEUYM
	 p/SYKwhffaykVtFC5Mvs4KQ9DOnguNTslcKWLEd3sDbVLTlNhmZ8hBe12RGOm/3hQ10lt
	 bbhqZT/XH5OBjg7cb/JTMrRvFZFC+kyOfjQJCa2XtN3bkji4AgjyOlVKQupAfs5Db1cP8
	 HM7SBGMbPj0/9ru5pb9rklNHoSWWN3BLPUC1YeDMnPPaX/B/JA5yphW+oEdgV2In3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673071;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=ElKSQua+y7Ps4PHZY/2T+dZw3qN9AJf6nc0dhVEcLhI=;
	b=28n5n9WRuYBTYNMB5b5l1n5CdOCiNFjbOkyqlQ817x2REkEjxaMisLQ91knBa8d+OZdO
	 tHFFFmCChA88qn7xtnE7BignQcPYdr4bzdprO4FH6tSLUdhrNPPhDO0ylPxrelN0hT85a
	 INvrLGEbMVlygaCWE4Njm9rqxsfpQm7UkxM8IS26K+J8wadRJkKHIlr4e0mZVlT8S0J7F
	 HMwPNJRwbGqCnRB/fY+I6mi9hpk1/HNV92csdc1e8jSCvWj1PMMXfPkEEXqz/brEDELtD
	 kHVS4e1OV1GzkZXO7i4p+IWvrbVkzzZ58Z3oSxjuzuc4c3PgSXc/zR2KwXMy/0MsuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i74dWZMd;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B18606A68D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B18606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i74dWZMd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673071; x=1828209071;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ElKSQua+y7Ps4PHZY/2T+dZw3qN9AJf6nc0dhVEcLhI=;
  b=i74dWZMd37xF3E7YncOvaqW6dDfkEJIMuLZ8sE8bPPf8bqqVQwYj4rFs
   pOh3Ec7oTMoyGgyoLGcbrSDgbcyvIjmdUlPABXXzXR4Y1LvFVKB4OPgU1
   KOQd/J9LgCWwQQtqBPU5s9NAAt28V0plb/ZHex2SacTmYoEanDyrVMvrx
   NuFSTOSPK3Lzvw2W3MipH58EDyVq4HlucpAD9sA0vJilUwkqnYBNjAQk2
   waB5WAWHkl2BRb335RDo0WjOZd12enjqZLs5gvup8dR+KwkDYEFQA/GrF
   NQnZw3AyIUKYjgtu8YleMA6RYasnoiPp36PYBnINyg1LfR5WQXEwqcxmt
   g==;
X-CSE-ConnectionGUID: mFjG40K4S6aYLUkSGeqjEw==
X-CSE-MsgGUID: DFzL7U5oRAGY1tlO+rnETA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605486"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605486"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:09 -0800
X-CSE-ConnectionGUID: l2hPdchKQ8aS2RB8RWxYOg==
X-CSE-MsgGUID: ZXKOrI4HRUCAxZVw+lJqeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240246"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:58 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: mld: keep sniffer configuration over HW restarts
Date: Mon,  7 Dec 2026 21:51:30 +0200
Message-Id: <20261207214940.e5496949d7ad.Idbd3713c68fea18ee4d134ed17e597e9d789f814@changeid>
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

From: Benjamin Berg <benjamin.berg@intel.com>

Should a HW restart happen, then it is useful for the sniffer
configuration to be persisted. As such, do not zero the whole
structure and also reconfigure the AID and BSSID when monitor
mode is configured.

Refactor the code and data structures to make this cleaner.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 51 +++++++++++++--
 drivers/net/wireless/intel/iwlwifi/mld/mld.h  | 65 +++++++++++--------
 2 files changed, 84 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 8f4d2c2cede3..3f458f919c2a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -1199,6 +1199,52 @@ static void iwl_mld_link_set_2mhz_block(struct iwl_mld *mld,
 		iwl_mld_check_he_obss_narrow_bw_ru(mld, link_conf);
 }
 
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+static void iwl_mld_reconfig_sniffer(struct iwl_mld *mld)
+{
+	struct iwl_he_monitor_cmd he_mon_cmd = {};
+	int ret;
+
+	if (!mld->monitor.cur_aid &&
+	    is_zero_ether_addr(mld->monitor.cur_bssid))
+		return;
+
+	he_mon_cmd.aid = mld->monitor.cur_aid;
+	memcpy(he_mon_cmd.bssid, mld->monitor.cur_bssid, ETH_ALEN);
+
+	ret = iwl_mld_send_cmd_pdu(mld,
+				   WIDE_ID(DATA_PATH_GROUP,
+					   HE_AIR_SNIFFER_CONFIG_CMD),
+				   &he_mon_cmd);
+	if (ret)
+		IWL_ERR(mld, "failed to reconfigure sniffer (%d)\n", ret);
+}
+#else
+static void iwl_mld_reconfig_sniffer(struct iwl_mld *mld)
+{
+}
+#endif
+
+static int iwl_mld_setup_monitor_link(struct iwl_mld *mld,
+				     struct ieee80211_vif *vif,
+				     struct ieee80211_bss_conf *link)
+{
+	int ret;
+
+	ret = iwl_mld_add_mon_sta(mld, vif, link);
+	if (ret)
+		return ret;
+
+	mld->monitor.p80 =
+		iwl_mld_chandef_get_primary_80(&vif->bss_conf.chanreq.oper);
+
+	/* the FW needs the monitor link to be activated for this */
+	if (mld->fw_status.in_hw_restart)
+		iwl_mld_reconfig_sniffer(mld);
+
+	return 0;
+}
+
 static
 int iwl_mld_assign_vif_chanctx(struct ieee80211_hw *hw,
 			       struct ieee80211_vif *vif,
@@ -1299,12 +1345,9 @@ int iwl_mld_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (vif->type == NL80211_IFTYPE_MONITOR) {
-		ret = iwl_mld_add_mon_sta(mld, vif, link);
+		ret = iwl_mld_setup_monitor_link(mld, vif, link);
 		if (ret)
 			goto deactivate_link;
-
-		mld->monitor.p80 =
-			iwl_mld_chandef_get_primary_80(&vif->bss_conf.chanreq.oper);
 	}
 
 	return 0;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.h b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
index b50f97d336a5..4ada4c5f8c43 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.h
@@ -100,6 +100,40 @@
 
 #define IWL_MLD_MAX_ADDRESSES		5
 
+/**
+ * struct iwl_mld_monitor - monitor related data
+ *
+ * @on: does a monitor vif exist (singleton hence bool)
+ * @ampdu_ref: the id of the A-MPDU for sniffer
+ * @ampdu_toggle: the state of the previous packet to track A-MPDU
+ * @p80: primary channel position relative to he whole bandwidth, in
+ *	steps of 80 MHz
+ * @phy: PHY data information
+ * @phy.data: PHY data (&struct iwl_rx_phy_air_sniffer_ntfy) received
+ * @phy.valid: PHY data is valid (was received)
+ * @phy.used: PHY data was used by an RX
+ * @cur_aid: current association id tracked by the sniffer
+ * @cur_bssid: current bssid tracked by the sniffer
+ * @ptp_time: set the Rx mactime using the device's PTP clock time
+ */
+struct iwl_mld_monitor {
+	struct_group(zeroed_on_hw_restart,
+		bool on;
+		u32 ampdu_ref;
+		bool ampdu_toggle;
+		u8 p80;
+		struct {
+			struct iwl_rx_phy_air_sniffer_ntfy data;
+			u8 valid:1, used:1;
+		} phy;
+	);
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+	__le16 cur_aid;
+	u8 cur_bssid[ETH_ALEN];
+	bool ptp_time;
+#endif
+};
+
 /**
  * struct iwl_mld - MLD op mode
  *
@@ -112,19 +146,7 @@
  * @used_phy_ids: a bitmap of the phy IDs used. If a bit is set, it means
  *	that the index of this bit is already used as a PHY id.
  * @num_igtks: the number if iGTKs that were sent to the FW.
- * @monitor: monitor related data
- * @monitor.on: does a monitor vif exist (singleton hence bool)
- * @monitor.ampdu_ref: the id of the A-MPDU for sniffer
- * @monitor.ampdu_toggle: the state of the previous packet to track A-MPDU
- * @monitor.cur_aid: current association id tracked by the sniffer
- * @monitor.cur_bssid: current bssid tracked by the sniffer
- * @monitor.ptp_time: set the Rx mactime using the device's PTP clock time
- * @monitor.p80: primary channel position relative to he whole bandwidth, in
- *	steps of 80 MHz
- * @monitor.phy: PHY data information
- * @monitor.phy.data: PHY data (&struct iwl_rx_phy_air_sniffer_ntfy) received
- * @monitor.phy.valid: PHY data is valid (was received)
- * @monitor.phy.used: PHY data was used by an RX
+ * @monitor: monitor related data (&struct iwl_mld_monitor)
  * @fw_id_to_link_sta: maps a fw id of a sta to the corresponding
  *	ieee80211_link_sta. This is not cleaned up on restart since we want to
  *	preserve the fw sta ids during a restart (for SN/PN restoring).
@@ -210,21 +232,6 @@ struct iwl_mld {
 		struct ieee80211_txq __rcu *fw_id_to_txq[IWL_MAX_TVQM_QUEUES];
 		u8 used_phy_ids: NUM_PHY_CTX;
 		u8 num_igtks;
-		struct {
-			bool on;
-			u32 ampdu_ref;
-			bool ampdu_toggle;
-			u8 p80;
-			struct {
-				struct iwl_rx_phy_air_sniffer_ntfy data;
-				u8 valid:1, used:1;
-			} phy;
-#ifdef CONFIG_IWLWIFI_DEBUGFS
-			__le16 cur_aid;
-			u8 cur_bssid[ETH_ALEN];
-			bool ptp_time;
-#endif
-		} monitor;
 #ifdef CONFIG_PM_SLEEP
 		bool netdetect;
 #endif /* CONFIG_PM_SLEEP */
@@ -232,6 +239,7 @@ struct iwl_mld {
 		bool bt_is_active;
 		struct ieee80211_vif *nan_device_vif;
 	);
+	struct iwl_mld_monitor monitor;
 	struct ieee80211_link_sta __rcu *fw_id_to_link_sta[IWL_STATION_COUNT_MAX];
 	/* And here fields that survive a fw restart */
 	struct device *dev;
@@ -326,6 +334,7 @@ iwl_cleanup_mld(struct iwl_mld *mld)
 {
 	CLEANUP_STRUCT(mld);
 	CLEANUP_STRUCT(&mld->scan);
+	CLEANUP_STRUCT(&mld->monitor);
 
 #ifdef CONFIG_PM_SLEEP
 	mld->fw_status.in_d3 = false;
-- 
2.34.1

