Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540689;
	b=20ucZzrmbJ1NMeinETf5yfZ86Yzvv/Q4xTH3iSD+7z4Tw4ClRjwXcPPXYWuXuqdkSBaJ
	 6Rnxald8Lwl/WfyYzTwLXXhaGHcxqFbiH+uOtva/hBD5Ub5/SOIGv/t/wIGRO7CWQzGij
	 YRC6iR66r3s5UsV0bQ7fglZrmCv0tzKE4228rbyNbvLUhDOSnRC3wBGrtY2mbElHmr2Zy
	 +hbucmh/yrXG8F5KpBIMXcvw0TLwzpsr9EVrUa8PmZFPnrHtac0hrn6ijLnlgDQxZgk6J
	 5TRra//1ecGEsLpiRP8MSUx5bSULVQvr6NqCqy66NBV98Q8w0c52kva+hmodB5zopGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=sTPz0xmvF3mFUuYpufVw4Lo2VDTlmt1U61ggf4P+Mj4=;
	b=xeNWjHVHpXT4fj74/1OPYXSTUE7lYQkhKR/COUjp9GRMjGpto1NOY6vO3S/xKE57mwfY
	 PD7AIzad8h0giRwoQemB5pxaG6QhU1t5Ibp2eEZsejk4WAIrrpdO6n44c4LogUoCg9EXC
	 R39Z1J4eMPOobAnWQpUD+80U4xewvfaBLlGEk45u4KQcNojN4YY3iiAtYX2wcSMZX6T14
	 KoLCt7mL7R5O8EhFrrpjjCcGq41UVuTo/gz1RaE8Pjfnln+/1p1mWlighFiM2oQDwmZwv
	 O0E3DlNtP/a9WDfBdBI02G65biLIyCAaBJarsVUP9G/vgK78nNpUC9wcgLO62iYU+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOt1WGqF;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC0E606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOt1WGqF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540690; x=1829076690;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ztpa1XufB7sGr+88orVh+WpJzUaoCfUyMKccAC0UGZI=;
  b=QOt1WGqFkj7TdRVuq+ECQ8miJEuvjM3ggGwKwmUCrRNUyHe5Zp6vp45F
   40Gh75HuRAVrv0UUjtRp/oVRhENBXsIXcGU4Ji1GGIFllv92IGfeD/j4W
   YvoKHfblg+ZWMzXqEfAsjv7k7Qmjv1Ll9tipzZGn7Q8mYE3UpwdGG2E15
   RsHF0zcKjSnR89Jv0G+Ie15rxeuN0/lLg8iNdV+xa2nxfK+qolIOM66vY
   fIo1whUx9tn1sh8q1nyR/l/C6RKKa6DiWm5ilSC9dqxgSS0Zb5Su0lvI/
   Z+ltkua+flFFiTON52P74CDaiFkoe1qfCasSmFOJzRtalfyCAmYtCs5xH
   g==;
X-CSE-ConnectionGUID: cXWbGpnLRNedZwkEa8L88A==
X-CSE-MsgGUID: YkoeLMcSRrWRrW6ynQtIiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813877"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813877"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:29 -0800
X-CSE-ConnectionGUID: OXQdqVTYR3Ch6ZHUDsnPHg==
X-CSE-MsgGUID: OTHhrbgyS2qGD9Sb/o5vfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305903"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:26 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 07/14] wifi: iwlwifi: mld: free host state when restart fails
Date: Thu, 17 Dec 2026 22:52:59 +0200
Message-Id: <20261217225050.b1cc790cbf15.I8bf91bf0434560d79f04b86b79a26915c404eb0a@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

When the firmware fails to start during a HW restart, mac80211 marks
the interfaces, stations and channel contexts as no longer in the driver
and tears them down without calling the driver. The driver keeps some
host state across a restart that is normally released only by those
callbacks: the EMLSR and MLO scan works of the vif, the MLO links and
link stations, the station's dup_data and mpdu_counters, the PTK PN
data, the debugfs symlink and the monitor RX_INCLUDES_FCS flag.

As a result, mac80211 zeroes the vif private data while the works'
timers may still be armed, corrupting the timer wheel, or frees it on
a subsequent reprobe, leading to a use-after-free. The rest of the
state is leaked and fw_id_to_link_sta keeps pointing to freed memory.

Cancel pending vif works during interface removal. If firmware startup
fails during a restart, release the remaining state using the existing
removal paths. The transport rejects their commands while driver cleanup
continues.

This does not cover failures later in reconfiguration, such as failure
to re-add an interface after firmware startup succeeds. Some retained
host state may still be left behind when mac80211 gives up on
reconfiguration. Address this in a future patch.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/iface.c    |   7 +
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 181 +++++++++++-------
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  |   6 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.h  |   3 +
 4 files changed, 130 insertions(+), 67 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index a14a3c98a527..9d166586e0a9 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -621,6 +621,13 @@ void iwl_mld_rm_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
 	if (WARN_ON(vif->type == NL80211_IFTYPE_NAN_DATA))
 		return;
 
+	wiphy_work_cancel(mld->wiphy, &mld_vif->emlsr.unblock_tpt_wk);
+	wiphy_delayed_work_cancel(mld->wiphy, &mld_vif->emlsr.check_tpt_wk);
+	wiphy_delayed_work_cancel(mld->wiphy, &mld_vif->emlsr.prevent_done_wk);
+	wiphy_delayed_work_cancel(mld->wiphy,
+				  &mld_vif->emlsr.tmp_non_bss_done_wk);
+	wiphy_delayed_work_cancel(mld->wiphy, &mld_vif->mlo_scan_start_wk);
+
 	if (!iwl_mld_vif_fw_id_valid(mld_vif))
 		return;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 473319172fa4..866d8c3c6819 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -582,67 +582,6 @@ void iwl_mld_restart_cleanup(struct iwl_mld *mld)
 	iwl_mld_ftm_restart_cleanup(mld);
 }
 
-static
-int iwl_mld_mac80211_start(struct ieee80211_hw *hw)
-{
-	struct iwl_mld *mld = IWL_MAC80211_GET_MLD(hw);
-	bool in_d3 = false;
-	int ret = 0;
-
-	lockdep_assert_wiphy(mld->wiphy);
-
-#ifdef CONFIG_PM_SLEEP
-	/* Unless the host goes into hibernate the FW always stays on and
-	 * the d3_resume flow is used. When wowlan is configured, mac80211
-	 * would call it's resume callback and the wowlan_resume flow
-	 * would be used.
-	 */
-
-	in_d3 = mld->fw_status.in_d3;
-	if (in_d3) {
-		/* mac80211 already cleaned up the state, no need for cleanup */
-		ret = iwl_mld_no_wowlan_resume(mld);
-		if (ret) {
-			iwl_mld_stop_fw(mld);
-			/* We're not really restarting in the sense of
-			 * in_hw_restart even if we got an error during
-			 * this. We'll just start again below and have
-			 * nothing to recover, mac80211 will do anyway.
-			 */
-			mld->fw_status.in_hw_restart = false;
-		}
-	}
-#endif /* CONFIG_PM_SLEEP */
-
-	if (mld->fw_status.in_hw_restart) {
-		iwl_mld_stop_fw(mld);
-		iwl_mld_restart_cleanup(mld);
-	}
-
-	if (!in_d3 || ret) {
-		ret = iwl_mld_start_fw(mld);
-		if (ret)
-			goto error;
-	}
-
-	mld->scan.last_start_time_jiffies = jiffies;
-
-	iwl_dbg_tlv_time_point(&mld->fwrt, IWL_FW_INI_TIME_POINT_POST_INIT,
-			       NULL);
-	iwl_dbg_tlv_time_point(&mld->fwrt, IWL_FW_INI_TIME_POINT_PERIODIC,
-			       NULL);
-
-	return 0;
-
-error:
-	/* If we failed to restart the hw, there is nothing useful
-	 * we can do but indicate we are no longer in restart.
-	 */
-	mld->fw_status.in_hw_restart = false;
-
-	return ret;
-}
-
 static
 void iwl_mld_mac80211_stop(struct ieee80211_hw *hw, bool suspend)
 {
@@ -758,6 +697,7 @@ static
 void iwl_mld_mac80211_remove_interface(struct ieee80211_hw *hw,
 				       struct ieee80211_vif *vif)
 {
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 	struct iwl_mld *mld = IWL_MAC80211_GET_MLD(hw);
 
 	lockdep_assert_wiphy(mld->wiphy);
@@ -779,7 +719,6 @@ void iwl_mld_mac80211_remove_interface(struct ieee80211_hw *hw,
 	} else if (vif->type != NL80211_IFTYPE_NAN_DATA) {
 		iwl_mld_remove_link(mld, &vif->bss_conf);
 	} else {
-		struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 		struct iwl_mld_int_sta *sta = &mld_vif->nan.mcast_data_sta;
 
 		if (sta->sta_id != IWL_INVALID_STA)
@@ -787,8 +726,8 @@ void iwl_mld_mac80211_remove_interface(struct ieee80211_hw *hw,
 	}
 
 #ifdef CONFIG_IWLWIFI_DEBUGFS
-	debugfs_remove(iwl_mld_vif_from_mac80211(vif)->dbgfs_slink);
-	iwl_mld_vif_from_mac80211(vif)->dbgfs_slink = NULL;
+	debugfs_remove(mld_vif->dbgfs_slink);
+	mld_vif->dbgfs_slink = NULL;
 #endif
 
 	if (vif->type == NL80211_IFTYPE_NAN_DATA)
@@ -2419,6 +2358,120 @@ static int iwl_mld_mac80211_set_key(struct ieee80211_hw *hw,
 	return ret;
 }
 
+static void iwl_mld_restart_failed_key_iter(struct ieee80211_hw *hw,
+					    struct ieee80211_vif *vif,
+					    struct ieee80211_sta *sta,
+					    struct ieee80211_key_conf *key,
+					    void *data)
+{
+	/* The keys are no longer in the FW, this only frees the host state */
+	iwl_mld_set_key_remove(IWL_MAC80211_GET_MLD(hw), vif, sta, key);
+}
+
+static void iwl_mld_restart_failed_vif_iter(void *data, u8 *mac,
+					    struct ieee80211_vif *vif)
+{
+	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
+	struct iwl_mld *mld = data;
+
+	if (vif->type == NL80211_IFTYPE_NAN) {
+		struct iwl_mld_nan_link *nan_link;
+
+		for_each_mld_nan_valid_link(mld_vif, nan_link)
+			iwl_mld_nan_link_remove(mld, nan_link, nan_link->fw_id);
+	} else if (vif->type != NL80211_IFTYPE_NAN_DATA) {
+		struct iwl_mld_link *mld_link;
+
+		for_each_mld_vif_valid_link(mld_vif, mld_link) {
+			struct ieee80211_bss_conf *link_conf =
+				link_conf_dereference_protected(vif, link_id);
+
+			if (WARN_ON(!link_conf))
+				continue;
+
+			iwl_mld_remove_link(mld, link_conf);
+		}
+	}
+
+	iwl_mld_mac80211_remove_interface(mld->hw, vif);
+}
+
+/* mac80211 drops its objects without telling us when the restart fails */
+static void iwl_mld_restart_failed_cleanup(struct iwl_mld *mld)
+{
+	struct ieee80211_sta *sta;
+
+	ieee80211_iter_keys(mld->hw, NULL, iwl_mld_restart_failed_key_iter,
+			    NULL);
+	for_each_station(sta, mld->hw)
+		iwl_mld_remove_sta(mld, sta);
+	ieee80211_iterate_interfaces(mld->hw, IEEE80211_IFACE_ITER_ACTIVE,
+				     iwl_mld_restart_failed_vif_iter, mld);
+}
+
+static
+int iwl_mld_mac80211_start(struct ieee80211_hw *hw)
+{
+	struct iwl_mld *mld = IWL_MAC80211_GET_MLD(hw);
+	bool in_d3 = false;
+	int ret = 0;
+
+	lockdep_assert_wiphy(mld->wiphy);
+
+#ifdef CONFIG_PM_SLEEP
+	/* Unless the host goes into hibernate the FW always stays on and
+	 * the d3_resume flow is used. When wowlan is configured, mac80211
+	 * would call it's resume callback and the wowlan_resume flow
+	 * would be used.
+	 */
+
+	in_d3 = mld->fw_status.in_d3;
+	if (in_d3) {
+		/* mac80211 already cleaned up the state, no need for cleanup */
+		ret = iwl_mld_no_wowlan_resume(mld);
+		if (ret) {
+			iwl_mld_stop_fw(mld);
+			/* We're not really restarting in the sense of
+			 * in_hw_restart even if we got an error during
+			 * this. We'll just start again below and have
+			 * nothing to recover, mac80211 will do anyway.
+			 */
+			mld->fw_status.in_hw_restart = false;
+		}
+	}
+#endif /* CONFIG_PM_SLEEP */
+
+	if (mld->fw_status.in_hw_restart) {
+		iwl_mld_stop_fw(mld);
+		iwl_mld_restart_cleanup(mld);
+	}
+
+	if (!in_d3 || ret) {
+		ret = iwl_mld_start_fw(mld);
+		if (ret)
+			goto error;
+	}
+
+	mld->scan.last_start_time_jiffies = jiffies;
+
+	iwl_dbg_tlv_time_point(&mld->fwrt, IWL_FW_INI_TIME_POINT_POST_INIT,
+			       NULL);
+	iwl_dbg_tlv_time_point(&mld->fwrt, IWL_FW_INI_TIME_POINT_PERIODIC,
+			       NULL);
+
+	return 0;
+
+error:
+	/* If we failed to restart the hw, there is nothing useful
+	 * we can do but indicate we are no longer in restart.
+	 */
+	if (mld->fw_status.in_hw_restart)
+		iwl_mld_restart_failed_cleanup(mld);
+	mld->fw_status.in_hw_restart = false;
+
+	return ret;
+}
+
 static int
 iwl_mld_pre_channel_switch(struct ieee80211_hw *hw,
 			   struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 80f576f7d638..31ae45f6d0a8 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -615,9 +615,9 @@ static int iwl_mld_nan_link_set_active(struct iwl_mld *mld,
 	return 0;
 }
 
-static void iwl_mld_nan_link_remove(struct iwl_mld *mld,
-				    struct iwl_mld_nan_link *nan_link,
-				    u32 link_id)
+void iwl_mld_nan_link_remove(struct iwl_mld *mld,
+			     struct iwl_mld_nan_link *nan_link,
+			     u32 link_id)
 {
 	struct iwl_link_config_cmd cmd = {
 		.link_id = cpu_to_le32(link_id),
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.h b/drivers/net/wireless/intel/iwlwifi/mld/nan.h
index 8077f8b0004f..5d4233fbe16d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.h
@@ -27,6 +27,9 @@ static inline void iwl_mld_cleanup_nan_link(struct iwl_mld_nan_link *nan_link)
 }
 
 bool iwl_mld_nan_supported(struct iwl_mld *mld);
+void iwl_mld_nan_link_remove(struct iwl_mld *mld,
+			     struct iwl_mld_nan_link *nan_link,
+			     u32 link_id);
 int iwl_mld_start_nan(struct ieee80211_hw *hw,
 		      struct ieee80211_vif *vif,
 		      struct cfg80211_nan_conf *conf);
-- 
2.34.1

