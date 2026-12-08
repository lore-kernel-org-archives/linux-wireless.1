Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716033;
	b=mGYr20WJicmRqWoS+WFkZJg1+A30SFfnKrA+Vxwex3U40AF6hoRSq2raRpcdASUkAfMV
	 83kVsauzRUZLx0150Fr21TVgW1ntVfgSb4TPgmLCA3vziqaQpiy4JTTnPy3x8aqyTYOd6
	 nnh5fWj06N03t4CVjMe27AtUCtXE9AhclTooCiszXDR24CShspYHrTXfKn5wtdjXTw8O9
	 IeU0kOaxKufT3c1ChThxqc57NJo1sOfkuNV8/F4dkFN0+j0/vmsO0qS7TfrOV2keeMHbt
	 9pxX5TjXXdTp4CkDqwGxlrlSSfEzvnz18RAhOP9zwG/5xA4/ICBQeX1NptkXgicSSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716033;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=8KXfYJbQZ7QhHSFlCic1lo1FsDIIHZesK2pXy5qvUPs=;
	b=o6ODE/CBFNiPbDgNOUwapk+sfTtTg4O07XzIHTqZ+FafSHzgAMYI5w7BJR4z31d+uOQJ
	 7A+FeSC5aZuDFliCk/OChNCGdtHS5geMKze0Ad3qqY+0QRy8wgckVkAq4mOKh9eENdP34
	 fe6ApO5onnQP+MjaIIUivYncgO+RQRdsnDhAEtmF4vhy+rBOZi+n5SufFATYWGOUTiBwD
	 Yeh54XMFaze7wD/8+JVdI+1THrhbHHe9geV9g3NDbvc0nX8ljZiwYXaos615pNnFd9yAh
	 96FfS1K4rKYGD3fXTJVPP0Zf+SSge7EmZS1Tsf7prpDsV0qL3XTL9d8C0WhWI5ZaHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PhSTQZ5t;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085F9606A334
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PhSTQZ5t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716033; x=1828252033;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aeY6iRJKK5NDM3dPlDSEGU+kuJqYevGSO51fVLhXgvw=;
  b=PhSTQZ5t2LT5MR6IedJz2KjRnyJLFMexTQIVqI+BJ0G9+Bozx6bmq9aF
   wB+3/bXeNVGzxnju/w+oU1KrmnLcEI4N8oQZFm3A4T9nbHE9PFbcmAyKe
   vwYXFxMer1ygz8WEKu5Nk6ZOrSUoovF9APF8zvvPprH8FLPY4EbN9iHZd
   5dDc25xNPUfq49/TTfqyFZ/h+pzt5xuAYUcbBYdYlYwOSYcmZ69a6be+k
   qMa4VOQDdakqKKPAo3fv/+Tge79U9PQcgVbzDKS2jatQ1bHsF7ssnJUJx
   sUN7pwnLXCZUk1gy7PazKo5TP0iUr58/C9U+bbAZ9IKSW810asYMz+gsP
   g==;
X-CSE-ConnectionGUID: wOOfRZguSEe7Zp6MkTfu7Q==
X-CSE-MsgGUID: 2SVqZBmzRROReOiAJ2hf3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232286"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232286"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:13 -0800
X-CSE-ConnectionGUID: kr7oR/viRNmMPUi7jZtErA==
X-CSE-MsgGUID: iITBooBUQDS/28G7Tb9C4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716243"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:12 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: mld: enable DPS/NPCA only from debugfs
Date: Tue,  8 Dec 2026 09:48:45 +0200
Message-Id: <20261208094658.2262dcbe2e1e.I75924afaf4404f81a0473e585742aaa541729fc8@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

The driver currently has no UHR mode manager, and the FW
crashes if we enable DPS and NPCA at the same time, which
we would if an AP advertises both.

Remove all of the modes by default for now, until we have
a manager for it, but for testing allow requesting them
through debugfs. Note the debugfs isn't checked much, so
it could crash the firmware (as other files already can)
if the modes are enabled at the wrong time, etc.

Assisted-by: LLM
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  | 55 +++++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/link.c | 67 +++++++++++++++++--
 drivers/net/wireless/intel/iwlwifi/mld/link.h | 13 ++++
 3 files changed, 129 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
index e8ff2d531c22..d15f7171d2db 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
@@ -1005,6 +1005,58 @@ static ssize_t iwl_dbgfs_link_fw_id_read(struct ieee80211_bss_conf *link_conf,
 
 LINK_DEBUGFS_READ_FILE_OPS(fw_id, 64);
 
+static ssize_t
+iwl_dbgfs_link_uhr_modes_read(struct ieee80211_bss_conf *link_conf,
+			      size_t count, char *buf)
+{
+	struct iwl_mld_link *mld_link;
+
+	mld_link = iwl_mld_link_from_mac80211(link_conf);
+	if (!mld_link)
+		return -ENOLINK;
+
+	return scnprintf(buf, count, "requested=0x%x\neffective=0x%x\n",
+			 mld_link->uhr_modes_force,
+			 iwl_mld_link_uhr_modes_wanted(link_conf));
+}
+
+static ssize_t iwl_dbgfs_link_uhr_modes_write(struct iwl_mld *mld, char *buf,
+					      size_t count, void *data)
+{
+	struct ieee80211_bss_conf *link_conf = data;
+	struct iwl_mld_link *mld_link = iwl_mld_link_from_mac80211(link_conf);
+	u16 modes;
+	int ret;
+
+	if (!mld_link)
+		return -ENOLINK;
+
+	if (kstrtou16(buf, 0, &modes) ||
+	    modes & ~(IWL_MLD_UHR_MODE_DPS | IWL_MLD_UHR_MODE_NPCA))
+		return -EINVAL;
+
+	if (hweight16(modes) > 1)
+		return -EOPNOTSUPP;
+
+	if (modes == mld_link->uhr_modes_force)
+		return count;
+
+	if (modes && mld_link->uhr_modes_force)
+		return -EBUSY;
+
+	mld_link->uhr_modes_force = modes;
+
+	if (!mld_link->active)
+		return count;
+
+	ret = iwl_mld_change_link_in_fw(mld, link_conf,
+					LINK_CONTEXT_MODIFY_UHR_PARAMS);
+
+	return ret ?: count;
+}
+
+WIPHY_DEBUGFS_READ_WRITE_FILE_OPS(link_uhr_modes, 256, bss_conf);
+
 void iwl_mld_add_link_debugfs(struct ieee80211_hw *hw,
 			      struct ieee80211_vif *vif,
 			      struct ieee80211_bss_conf *link_conf,
@@ -1027,6 +1079,9 @@ void iwl_mld_add_link_debugfs(struct ieee80211_hw *hw,
 	}
 
 	LINK_DEBUGFS_ADD_FILE(fw_id, mld_link_dir, 0400);
+
+	if (vif->type == NL80211_IFTYPE_STATION)
+		LINK_DEBUGFS_ADD_FILE(uhr_modes, mld_link_dir, 0600);
 }
 
 static ssize_t _iwl_dbgfs_fixed_rate_write(struct iwl_mld *mld, char *buf,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.c b/drivers/net/wireless/intel/iwlwifi/mld/link.c
index c7d50ba30b36..bcc20feeb098 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.c
@@ -264,6 +264,57 @@ static bool iwl_mld_fill_mu_edca(struct iwl_mld *mld,
 	return true;
 }
 
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+static bool iwl_mld_link_can_use_dps(struct ieee80211_bss_conf *link)
+{
+	struct ieee80211_vif *vif = link->vif;
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+	struct ieee80211_link_sta *link_sta;
+
+	if (!mld_vif->ap_sta)
+		return false;
+
+	/*
+	 * Link programming during SMD Transition might get here when
+	 * adding the new links, but the AP STA is still the old one,
+	 * so check if the link is live (i.e. current AP MLD) to not
+	 * confuse the two, and say it's not supported for now.
+	 */
+	if (rcu_access_pointer(vif->link_conf[link->link_id]) != link)
+		return false;
+
+	link_sta = link_sta_dereference_check(mld_vif->ap_sta, link->link_id);
+
+	return link_sta && link_sta->uhr_cap.has_uhr &&
+	       link_sta->uhr_cap.mac.mac_cap[0] &
+			IEEE80211_UHR_MAC_CAP0_DPS_ASSIST_SUPP;
+}
+
+/*
+ * The firmware enables/disables NPCA and DPS with the AP when the
+ * UHR params are changed in the link command. Only use them via
+ * debugfs since we don't have a manager yet.
+ */
+u16 iwl_mld_link_uhr_modes_wanted(struct ieee80211_bss_conf *link)
+{
+	struct iwl_mld_link *mld_link = iwl_mld_link_from_mac80211(link);
+
+	if (link->vif->type != NL80211_IFTYPE_STATION || !link->uhr_support ||
+	    !mld_link)
+		return 0;
+
+	/* only use the forced mode if it's available */
+	return mld_link->uhr_modes_force &
+	       ((iwl_mld_link_npca_enabled(link) ? IWL_MLD_UHR_MODE_NPCA : 0) |
+		(iwl_mld_link_can_use_dps(link) ? IWL_MLD_UHR_MODE_DPS : 0));
+}
+#else
+u16 iwl_mld_link_uhr_modes_wanted(struct ieee80211_bss_conf *link)
+{
+	return 0;
+}
+#endif
+
 int
 iwl_mld_change_link_in_fw(struct iwl_mld *mld, struct ieee80211_bss_conf *link,
 			  u32 changes)
@@ -273,6 +324,7 @@ iwl_mld_change_link_in_fw(struct iwl_mld *mld, struct ieee80211_bss_conf *link,
 	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 	struct ieee80211_chanctx_conf *chan_ctx;
 	struct iwl_link_config_cmd cmd = {};
+	u16 uhr_modes = 0;
 	u32 flags = 0;
 
 	lockdep_assert_wiphy(mld->wiphy);
@@ -345,11 +397,6 @@ iwl_mld_change_link_in_fw(struct iwl_mld *mld, struct ieee80211_bss_conf *link,
 		    IEEE80211_HE_MAC_CAP5_OM_CTRL_UL_MU_DATA_DIS_RX)
 			cmd.ul_mu_data_disable = 1;
 
-		if (link_sta->uhr_cap.has_uhr &&
-		    link_sta->uhr_cap.mac.mac_cap[0] &
-				IEEE80211_UHR_MAC_CAP0_DPS_ASSIST_SUPP)
-			flags |= LINK_FLG_DPS;
-
 		if (link_sta->uhr_cap.has_uhr &&
 		    link_sta->uhr_cap.mac.mac_cap[1] &
 				IEEE80211_UHR_MAC_CAP1_DUO_SUPP)
@@ -390,7 +437,15 @@ iwl_mld_change_link_in_fw(struct iwl_mld *mld, struct ieee80211_bss_conf *link,
 	if (WARN_ON(changes & LINK_CONTEXT_MODIFY_EHT_PARAMS))
 		changes &= ~LINK_CONTEXT_MODIFY_EHT_PARAMS;
 
-	if (link->uhr_support && link->npca.enabled) {
+	if (vif->type == NL80211_IFTYPE_STATION)
+		uhr_modes = iwl_mld_link_uhr_modes_wanted(link);
+	else if (iwl_mld_link_npca_enabled(link))
+		uhr_modes = IWL_MLD_UHR_MODE_NPCA;
+
+	if (uhr_modes & IWL_MLD_UHR_MODE_DPS)
+		flags |= LINK_FLG_DPS;
+
+	if (uhr_modes & IWL_MLD_UHR_MODE_NPCA) {
 		flags |= LINK_FLG_NPCA;
 		if (link->npca.moplen)
 			cmd.npca_params.flags |= IWL_NPCA_FLAG_MAC_HDR_BASED;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.h b/drivers/net/wireless/intel/iwlwifi/mld/link.h
index 7b56819d45fe..b0cae7c155e4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.h
@@ -30,6 +30,9 @@ struct iwl_probe_resp_data {
 	int noa_len;
 };
 
+#define IWL_MLD_UHR_MODE_DPS	BIT(IEEE80211_UHR_MODE_CHANGE_MODE_ID_DPS)
+#define IWL_MLD_UHR_MODE_NPCA	BIT(IEEE80211_UHR_MODE_CHANGE_MODE_ID_NPCA)
+
 /**
  * struct iwl_mld_link - link configuration parameters
  *
@@ -62,6 +65,7 @@ struct iwl_probe_resp_data {
  *	inserted into probe response.
  * @chan_load_lvl: current channel load level for a link, computed based on
  *	channel load by others on a link.
+ * @uhr_modes_force: UHR mode ID bitmap to use if available (debugfs)
  */
 struct iwl_mld_link {
 	struct rcu_head rcu_head;
@@ -79,6 +83,9 @@ struct iwl_mld_link {
 		enum iwl_mld_link_chan_load_level chan_load_lvl;
 	);
 	/* And here fields that survive a fw restart */
+#ifdef CONFIG_IWLWIFI_DEBUGFS
+	u16 uhr_modes_force;
+#endif
 	struct iwl_mld_int_sta bcast_sta;
 	struct iwl_mld_int_sta mcast_sta;
 	struct iwl_mld_int_sta mon_sta;
@@ -111,6 +118,11 @@ iwl_mld_cleanup_link(struct iwl_mld *mld, struct iwl_mld_link *link)
 		iwl_mld_free_internal_sta(mld, &link->mon_sta);
 }
 
+static inline bool iwl_mld_link_npca_enabled(struct ieee80211_bss_conf *link)
+{
+	return link->uhr_support && link->npca.enabled;
+}
+
 /* Convert a percentage from [0,100] to [0,255] */
 #define NORMALIZE_PERCENT_TO_255(percentage) ((percentage) * 256 / 100)
 
@@ -131,6 +143,7 @@ void iwl_mld_deactivate_link(struct iwl_mld *mld,
 			     struct ieee80211_bss_conf *link);
 int iwl_mld_change_link_in_fw(struct iwl_mld *mld,
 			      struct ieee80211_bss_conf *link, u32 changes);
+u16 iwl_mld_link_uhr_modes_wanted(struct ieee80211_bss_conf *link);
 void iwl_mld_handle_missed_beacon_notif(struct iwl_mld *mld,
 					struct iwl_rx_packet *pkt);
 bool iwl_mld_cancel_missed_beacon_notif(struct iwl_mld *mld,
-- 
2.34.1

