Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673071;
	b=v9dUoM42yFV6QtKiyltDe8vDE6QVslkXYsK8aY6I8qWJf/UMOKak0IiCMLoEDNOpiOCQ
	 TmEhK4stIc1YE9+yz1fX8HyVBkzjs89b3H2uGYEmAuXPY5E8RQhv2G2zt7zFd6fOWdGs6
	 PT4P8ehCXlg/fx7j45d1RU0kVO9RaKxwSuTHvIA//ZrzOTi0j17NPkxtTebReHmpLaAAk
	 /rjuO6MyV+NwTkg9dB9LgBJ1dQEypVLqHJCb+VSm/hirBVAcu5WUYkKxKdibjS4qT9Z2u
	 OP7rx5LRZ6mp0UfCqDFrLfXDWEPvG2wvLqf8sN8PH66ty0iDtaR9iww3sc7qpEGW/iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673071;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=5RlFMD5kG097PJdaY0I+NzOtcxh0ZDTL/EC8feHba64=;
	b=lrIvFTc15ZQzEK0zlWprlt0GxILtZ14I44f6mFPpN52ecG+i3H5ae63wrQdLdz0+8PTK
	 du6oYQrjmD0MpSzW6Qt5+58VwvWmO6W3HQ5wo0CP0aDhDFMVT+zZqYjMqpKGErd6vi/ZB
	 OoAWeIETPq5gejqkU1BCUVOej5lUjch5vfS3O/ToXeVhEJT9K604ku3L4mhGzDPBcD14n
	 q00QiJVc0sCLennnXpDuZZGYYWFC4c06YS3OXQVb0X/wiJJeuEvfK47WBNRDqzgnmQmxf
	 Mc1i7x29HV/yN6zj6XJiXclAssO1JrJNs4zIfy7bOYpDDanPG6fYQQXzfU4ROqRLI2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N4kiSCa3;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1195606A338
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1195606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N4kiSCa3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673070; x=1828209070;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5RlFMD5kG097PJdaY0I+NzOtcxh0ZDTL/EC8feHba64=;
  b=N4kiSCa3CuDhkzfMKPMBGk6rhdRZypauexfrT+1blqqXMokWc2Fc/Tp1
   Jopc4kVjfKV4uuQNqai2xnaW8FC4PzjfImxZ5b8Jm0pB3/qoGthZzpavg
   vJdWnon4580lM0WWw1XLKlxINWG0l9vNxdVIB+1SvjkmKy/K4JzAQhicp
   SBBF/H41tLiwd1dW3b6Z3lEbOmL7HYJVsvckOwZkQnX5AesYFJB5o7NyB
   1Ymg69Cb59ql4fvISNGPrDWbw5XMgPE5y+BLmMx2av4SVCithjvHTcPRZ
   aiSXZ2C++uPPRxu2e/bRdy2rs1EeNy6IVUbn6CP3srS664/1mAwIAQWUC
   Q==;
X-CSE-ConnectionGUID: eIvDyKbnR7mC/bcfN1/yMA==
X-CSE-MsgGUID: 3QHl8PY+QzeaK/qW/q4g0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605485"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605485"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:09 -0800
X-CSE-ConnectionGUID: 4xDlC64VROe1dxiIG/BZ0A==
X-CSE-MsgGUID: +0KOhj9LTPeeHDl+kXvdpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240243"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:57 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: mld: fix 2 MHz narrow RU checks
Date: Mon,  7 Dec 2026 21:51:29 +0200
Message-Id: <20261207214940.04d71fc7c00d.I55106600c5785a8492bd24c24af10d3aeea7b83f@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

The check is in the wrong place: it's applied for all
active links even of a TDLS station when that's added,
which makes no sense at all. It also doesn't even need
to be done per station, we can just iterate the vif
links instead, and then it should be applied when a
link is newly activated. Fix these issues.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 140 +++++++++---------
 1 file changed, 70 insertions(+), 70 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index d09088c3f950..8f4d2c2cede3 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -1135,6 +1135,70 @@ static bool iwl_mld_can_activate_link(struct iwl_mld *mld,
 	return link_sta && link_sta->in_fw;
 }
 
+static void iwl_mld_check_he_obss_narrow_bw_ru_iter(struct wiphy *wiphy,
+						    struct cfg80211_bss *bss,
+						    void *_data)
+{
+	bool *tolerated = _data;
+	const struct cfg80211_bss_ies *ies;
+	const struct element *elem;
+
+	rcu_read_lock();
+	ies = rcu_dereference(bss->ies);
+	elem = cfg80211_find_elem(WLAN_EID_EXT_CAPABILITY, ies->data,
+				  ies->len);
+
+	if (!elem || elem->datalen < 11 ||
+	    !(elem->data[10] &
+	      WLAN_EXT_CAPA10_OBSS_NARROW_BW_RU_TOLERANCE_SUPPORT)) {
+		*tolerated = false;
+	}
+	rcu_read_unlock();
+}
+
+static void
+iwl_mld_check_he_obss_narrow_bw_ru(struct iwl_mld *mld,
+				   struct ieee80211_bss_conf *link_conf)
+{
+	struct iwl_mld_link *mld_link =
+		iwl_mld_link_from_mac80211(link_conf);
+	bool tolerated = true;
+
+	if (WARN_ON(!mld_link))
+		return;
+
+	if (WARN_ON_ONCE(!link_conf->chanreq.oper.chan))
+		return;
+
+	if (!(link_conf->chanreq.oper.chan->flags & IEEE80211_CHAN_RADAR))
+		tolerated = true;
+	else
+		cfg80211_bss_iter(mld->wiphy, &link_conf->chanreq.oper,
+				  iwl_mld_check_he_obss_narrow_bw_ru_iter,
+				  &tolerated);
+
+	if (mld_link->he_ru_2mhz_block == !tolerated)
+		return;
+
+	/* If there is at least one AP on radar channel that cannot
+	 * tolerate 26-tone RU UL OFDMA transmissions using HE TB PPDU.
+	 */
+	mld_link->he_ru_2mhz_block = !tolerated;
+
+	iwl_mld_change_link_in_fw(mld, link_conf,
+				  LINK_CONTEXT_MODIFY_HE_PARAMS);
+}
+
+static void iwl_mld_link_set_2mhz_block(struct iwl_mld *mld,
+					struct ieee80211_vif *vif)
+{
+	struct ieee80211_bss_conf *link_conf;
+	unsigned int link_id;
+
+	for_each_vif_active_link(vif, link_conf, link_id)
+		iwl_mld_check_he_obss_narrow_bw_ru(mld, link_conf);
+}
+
 static
 int iwl_mld_assign_vif_chanctx(struct ieee80211_hw *hw,
 			       struct ieee80211_vif *vif,
@@ -1229,8 +1293,10 @@ int iwl_mld_assign_vif_chanctx(struct ieee80211_hw *hw,
 			goto err;
 	}
 
-	if (vif->type == NL80211_IFTYPE_STATION)
+	if (vif->type == NL80211_IFTYPE_STATION) {
 		iwl_mld_send_ap_tx_power_constraint_cmd(mld, vif, link);
+		iwl_mld_check_he_obss_narrow_bw_ru(mld, link);
+	}
 
 	if (vif->type == NL80211_IFTYPE_MONITOR) {
 		ret = iwl_mld_add_mon_sta(mld, vif, link);
@@ -1457,6 +1523,9 @@ void iwl_mld_mac80211_vif_cfg_changed(struct ieee80211_hw *hw,
 		return;
 
 	if (changes & BSS_CHANGED_ASSOC) {
+		if (vif->cfg.assoc)
+			iwl_mld_link_set_2mhz_block(mld, vif);
+
 		ret = iwl_mld_mac_fw_action(mld, vif, FW_CTXT_ACTION_MODIFY);
 		if (ret)
 			IWL_ERR(mld, "failed to update context\n");
@@ -1704,72 +1773,6 @@ int iwl_mld_tdls_sta_count(struct iwl_mld *mld)
 	return count;
 }
 
-static void iwl_mld_check_he_obss_narrow_bw_ru_iter(struct wiphy *wiphy,
-						    struct cfg80211_bss *bss,
-						    void *_data)
-{
-	bool *tolerated = _data;
-	const struct cfg80211_bss_ies *ies;
-	const struct element *elem;
-
-	rcu_read_lock();
-	ies = rcu_dereference(bss->ies);
-	elem = cfg80211_find_elem(WLAN_EID_EXT_CAPABILITY, ies->data,
-				  ies->len);
-
-	if (!elem || elem->datalen < 11 ||
-	    !(elem->data[10] &
-	      WLAN_EXT_CAPA10_OBSS_NARROW_BW_RU_TOLERANCE_SUPPORT)) {
-		*tolerated = false;
-	}
-	rcu_read_unlock();
-}
-
-static void
-iwl_mld_check_he_obss_narrow_bw_ru(struct iwl_mld *mld,
-				   struct iwl_mld_link *mld_link,
-				   struct ieee80211_bss_conf *link_conf)
-{
-	bool tolerated = true;
-
-	if (WARN_ON_ONCE(!link_conf->chanreq.oper.chan))
-		return;
-
-	if (!(link_conf->chanreq.oper.chan->flags & IEEE80211_CHAN_RADAR)) {
-		mld_link->he_ru_2mhz_block = false;
-		return;
-	}
-
-	cfg80211_bss_iter(mld->wiphy, &link_conf->chanreq.oper,
-			  iwl_mld_check_he_obss_narrow_bw_ru_iter, &tolerated);
-
-	/* If there is at least one AP on radar channel that cannot
-	 * tolerate 26-tone RU UL OFDMA transmissions using HE TB PPDU.
-	 */
-	mld_link->he_ru_2mhz_block = !tolerated;
-}
-
-static void iwl_mld_link_set_2mhz_block(struct iwl_mld *mld,
-					struct ieee80211_vif *vif,
-					struct ieee80211_sta *sta)
-{
-	struct ieee80211_link_sta *link_sta;
-	unsigned int link_id;
-
-	for_each_sta_active_link(sta, link_sta, link_id) {
-		struct ieee80211_bss_conf *link_conf = link_sta->link_conf;
-		struct iwl_mld_link *mld_link =
-			iwl_mld_link_from_mac80211(link_conf);
-
-		if (WARN_ON(!mld_link))
-			continue;
-
-		if (link_sta->he_cap.has_he)
-			iwl_mld_check_he_obss_narrow_bw_ru(mld, mld_link,
-							   link_conf);
-	}
-}
-
 static int iwl_mld_move_sta_state_up(struct iwl_mld *mld,
 				     struct ieee80211_vif *vif,
 				     struct ieee80211_sta *sta,
@@ -1832,9 +1835,6 @@ static int iwl_mld_move_sta_state_up(struct iwl_mld *mld,
 		   new_state == IEEE80211_STA_ASSOC) {
 		ret = iwl_mld_update_all_link_stations(mld, sta);
 
-		if (vif->type == NL80211_IFTYPE_STATION)
-			iwl_mld_link_set_2mhz_block(mld, vif, sta);
-
 		if (sta->tdls) {
 			/*
 			 * update MAC since wifi generation flags may change,
-- 
2.34.1

