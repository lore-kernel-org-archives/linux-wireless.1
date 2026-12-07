Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673070;
	b=X6R5bpiIDMwjtdiQ70Z3sC4K/hFhwSR0QZ6I4kHL3wHVGFXTfxk/Uawr+3dPENYgMMlf
	 fFw4ctkubQ428y98vDqWluU5DWym3Bd39JxEEeBI7rPK/whaHsxGl5IZj5YF+fzsY36ak
	 UhiAx1fPeGujXdmcn3GiCJNMtsJ/dJvsfXUZEA2NZ0UlNwtaqetEjB8KlL6OILelFLSZz
	 K8GEqUxxO6pfQRcRBz1B86+yIS5AgDnTKnsFiwmgHtBkmU2fY5bEyWyRv/IgkhK8u03Ov
	 tlY4lyK3jPuStsmyOjB8ZnLC+pKiK0jVnDPt+XJPthIxzI+vo/KiAHj/KlZCLi7zwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=lcSrOLqu8uLCiMCxQxUJvE+IZdziE/fCM+Q96uU+3h4=;
	b=n1nefwjCg+M/Hrrie5LXO+xHGJTY2smDcZMjcK4zAQFOfA8gNx7d6tTaNhek2eQmSnP3
	 yC/R+YG1Vzu7/b6UXpnfcph/6ZfDbhaOy74d09o4gExAvTEL+YM2vx1fK4sHXFA2i0CZq
	 Gkjph2v3nnSCSPHUzToBDdv9Kc4H407R8BQMqUh8UEhQJsRhaftEETIR2dcVNjqD5prjK
	 gMSYtL6mdIl9dYFFKfcOLsi8VrWZnv/s3yNCn+UfYJySpH6L6z3H4C1WXzFlbyJC21cWO
	 lCHkhVri1sRYPI6Dv7a6MO2smauEP3qUtlInKhsDbK4vP+5/GngmwFtjeSC7jbkpbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZQwqYknf;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5F0606A680
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5F0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZQwqYknf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673070; x=1828209070;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lcSrOLqu8uLCiMCxQxUJvE+IZdziE/fCM+Q96uU+3h4=;
  b=ZQwqYknfxsku1yKkj8E3XnFzZg1nCSWyglGiC+XqSfqY4D9izhOTSf9N
   elBQ1DmqdXQWiWVIyRTn072CpRL7IjYwS3gaZ4Se6+RcG1/wDv1g/ELWm
   e1ca9qcwoAfy1XGaYupLFcbds/NueMVd/IaYlRKeMkmxDWXpxlhfAqH9W
   oQT1E4ulib/IozMIGF8A8SsgYbT6lhiHNM/4yNqRmNxoIAdz6StqGVZNm
   m9hkOLKm/Tgcl2fGTi0qP2rGTto97rW0LVGpSlPJhwPwrRlo5FWOrVSQi
   Nnbd3qVRE50aCSzx5jI5Z40xD9Vp3/NIW9OeKrWUZ8sztwWhe2zWNM1WL
   Q==;
X-CSE-ConnectionGUID: tJLNbnSeS7yu54OaKVBfZQ==
X-CSE-MsgGUID: 1jC1sH+7THqGzOd9ZKCznA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605484"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605484"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:08 -0800
X-CSE-ConnectionGUID: XAq/g7gHRke6rIcjWxVH/Q==
X-CSE-MsgGUID: bzn2WA0+RCyR/fJmL4pNlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240241"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:55 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: mld: use link_sta->link_conf
Date: Mon,  7 Dec 2026 21:51:28 +0200
Message-Id: <20261207214940.df6eeda3805b.I82cc2f121e4ed15aba76869c3cff9c3e2abc3412@changeid>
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

During SMD transition, the station entry for the target AP
MLD will be created while still on the current AP MLD, and
that could (likely will) have overlapping link IDs, so the
code that looks up vif->link_conf[link_id] won't work.

Since mac80211 maintains link_sta->link_conf now, use that
instead, also skipping stations belonging to a different
link when updating TLC.

Also update the kunit tests to set it, now that we need it.

Assisted-by: LLM
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 16 +++--------
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  4 +--
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  | 28 +++++++++++++------
 .../wireless/intel/iwlwifi/mld/tests/utils.c  |  1 +
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c  |  9 +++---
 5 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index e9925430a52c..d09088c3f950 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -1757,12 +1757,11 @@ static void iwl_mld_link_set_2mhz_block(struct iwl_mld *mld,
 	unsigned int link_id;
 
 	for_each_sta_active_link(sta, link_sta, link_id) {
-		struct ieee80211_bss_conf *link_conf =
-			link_conf_dereference_protected(vif, link_id);
+		struct ieee80211_bss_conf *link_conf = link_sta->link_conf;
 		struct iwl_mld_link *mld_link =
 			iwl_mld_link_from_mac80211(link_conf);
 
-		if (WARN_ON(!link_conf || !mld_link))
+		if (WARN_ON(!mld_link))
 			continue;
 
 		if (link_sta->he_cap.has_he)
@@ -2116,15 +2115,8 @@ static void iwl_mld_sta_rc_update(struct ieee80211_hw *hw,
 
 	if (changed & (IEEE80211_RC_BW_CHANGED |
 		       IEEE80211_RC_SUPP_RATES_CHANGED |
-		       IEEE80211_RC_NSS_CHANGED)) {
-		struct ieee80211_bss_conf *link =
-			link_conf_dereference_check(vif, link_sta->link_id);
-
-		if (WARN_ON(!link))
-			return;
-
-		iwl_mld_config_tlc_link(mld, vif, link, link_sta);
-	}
+		       IEEE80211_RC_NSS_CHANGED))
+		iwl_mld_config_tlc_link(mld, vif, link_sta->link_conf, link_sta);
 }
 
 #ifdef CONFIG_PM_SLEEP
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 35a7a5b1fe6d..dc0f38789a86 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2421,7 +2421,6 @@ static int iwl_mld_rx_mgmt_prot(struct ieee80211_link_sta *link_sta,
 	struct iwl_mld_link *link;
 	struct wireless_dev *wdev;
 	struct iwl_mld_sta *mld_sta;
-	struct iwl_mld_vif *mld_vif;
 	u8 keyidx;
 	struct ieee80211_key_conf *key;
 	const u8 *frame = (void *)hdr;
@@ -2445,7 +2444,6 @@ static int iwl_mld_rx_mgmt_prot(struct ieee80211_link_sta *link_sta,
 		return -1;
 
 	mld_sta = iwl_mld_sta_from_mac80211(link_sta->sta);
-	mld_vif = iwl_mld_vif_from_mac80211(mld_sta->vif);
 
 	/* key mismatch - will also report !MIC_OK but we shouldn't count it */
 	if (!(mpdu_status & IWL_RX_MPDU_STATUS_KEY_VALID))
@@ -2458,7 +2456,7 @@ static int iwl_mld_rx_mgmt_prot(struct ieee80211_link_sta *link_sta,
 		return 0;
 	}
 
-	link = rcu_dereference(mld_vif->link[link_sta->link_id]);
+	link = iwl_mld_link_from_mac80211(link_sta->link_conf);
 	if (WARN_ON_ONCE(!link))
 		return -1;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index c5db200267b4..845a427aa571 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -446,6 +446,20 @@ static u32 iwl_mld_get_nan_link_mask(struct iwl_mld *mld)
 	return link_mask;
 }
 
+static int iwl_mld_link_conf_to_fw_id(struct iwl_mld *mld,
+				      struct ieee80211_bss_conf *link_conf)
+{
+	if (WARN_ON(!link_conf))
+		return -EINVAL;
+
+	for (int i = 0; i < ARRAY_SIZE(mld->fw_id_to_bss_conf); i++) {
+		if (rcu_access_pointer(mld->fw_id_to_bss_conf[i]) == link_conf)
+			return i;
+	}
+
+	return -ENOENT;
+}
+
 int iwl_mld_add_modify_sta_cmd(struct iwl_mld *mld,
 			      struct ieee80211_link_sta *link_sta)
 {
@@ -470,17 +484,13 @@ int iwl_mld_add_modify_sta_cmd(struct iwl_mld *mld,
 
 		link_mask = iwl_mld_get_nan_link_mask(mld);
 	} else {
-		struct ieee80211_bss_conf *link;
-		struct iwl_mld_link *mld_link;
-
-		link = link_conf_dereference_protected(mld_sta->vif,
-						       link_sta->link_id);
-		mld_link = iwl_mld_link_from_mac80211(link);
+		struct ieee80211_bss_conf *link = link_sta->link_conf;
+		int fw_link_id = iwl_mld_link_conf_to_fw_id(mld, link);
 
-		if (WARN_ON(!link || !mld_link))
+		if (WARN_ON(fw_link_id < 0))
 			return -EINVAL;
 
-		link_mask = BIT(mld_link->fw_id);
+		link_mask = BIT(fw_link_id);
 		is_6ghz = link->chanreq.oper.chan->band == NL80211_BAND_6GHZ;
 	}
 
@@ -971,7 +981,7 @@ static void iwl_mld_count_mpdu(struct ieee80211_link_sta *link_sta, int queue,
 		return;
 
 	mld_vif = iwl_mld_vif_from_mac80211(mld_sta->vif);
-	mld_link = iwl_mld_link_dereference_check(mld_vif, link_sta->link_id);
+	mld_link = iwl_mld_link_from_mac80211(link_sta->link_conf);
 
 	if (WARN_ON_ONCE(!mld_link))
 		return;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tests/utils.c b/drivers/net/wireless/intel/iwlwifi/mld/tests/utils.c
index fdeab7082e78..1e215f853e02 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tests/utils.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tests/utils.c
@@ -215,6 +215,7 @@ static void iwlmld_kunit_add_link_sta(struct ieee80211_sta *sta,
 	rcu_assign_pointer(sta->link[link_id], link_sta);
 
 	link_sta->sta = sta;
+	link_sta->link_conf = rcu_access_pointer(mld_sta->vif->link_conf[link_id]);
 
 	/* and the iwl_mld_link_sta */
 	ret = iwl_mld_allocate_link_sta_fw_id(mld, &fw_id, link_sta);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
index 0e448b24a6a5..af28c3bd5c90 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tlc.c
@@ -683,7 +683,7 @@ void iwl_mld_tlc_update_phy(struct iwl_mld *mld, struct ieee80211_vif *vif,
 			continue;
 
 		link_sta = link_sta_dereference_protected(sta, link_id);
-		if (!link_sta)
+		if (!link_sta || link_sta->link_conf != link_conf)
 			continue;
 
 		mld_link_sta = iwl_mld_link_sta_dereference_check(mld_sta,
@@ -845,7 +845,8 @@ void iwl_mld_config_tlc(struct iwl_mld *mld, struct ieee80211_vif *vif,
 		struct ieee80211_link_sta *link_sta =
 			link_sta_dereference_check(sta, link_id);
 
-		if (!link || !link_sta)
+		/* during SMD transition, the STA might be on the other links */
+		if (!link || !link_sta || link_sta->link_conf != link)
 			continue;
 
 		iwl_mld_config_tlc_link(mld, vif, link, link_sta);
@@ -899,9 +900,7 @@ iwl_mld_get_amsdu_size_of_tid(struct iwl_mld *mld,
 	if (hweight16(sta->valid_links) <= 1 &&
 	    vif->type != NL80211_IFTYPE_NAN_DATA) {
 		enum nl80211_band band;
-		struct ieee80211_bss_conf *link =
-			wiphy_dereference(mld->wiphy,
-					  vif->link_conf[link_sta->link_id]);
+		struct ieee80211_bss_conf *link = link_sta->link_conf;
 
 		if (WARN_ON(!link || !link->chanreq.oper.chan))
 			band = NL80211_BAND_2GHZ;
-- 
2.34.1

