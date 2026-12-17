Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540686;
	b=AFWWDyv1HgpE45lQ0NzP2nHHs7p2+AITgFWNHlhKJiDbSvURvjdQMOXZ8p0+Jgb05DXn
	 VaCPwwAG6+rPMszS9yUB39pSj6YEmJXOIGpsR5tZPq3OzkOX95ie7dZHv9hM0cE+VR26K
	 P44Aihbqv6NxU505V9Q5DtVmmq/QNivfHUCGrwWOoEbeetfXDBC7Z8ig0WXwocCA/G97x
	 WLXpwOYPVX0A3usaMtx3lpYbcjIb8yfNRwFM712kaRWFmC/65XqZZNenkD9gNFvxOPbO7
	 f4MVxTlqIJtS+ljOpW9gKUJ318OyGyhKgfDFFQ6WEdIkpy0T2QOPTL3+D233vWPqg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540686;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=2hJI4L1xcRhSUMnuW8BqDgyBQVtJ1p90gIPlzrmu9Xg=;
	b=w5RiM/n2XN8o31EVVhU9WJTAQ5j35fuGWjXnBZOWC1HbadnMzwHs3UXLbs2Ev+yLZpJp
	 RS0M/sevrIGrjA9Bhv615Bt4JN7Z/tTu33ipMGeTqg6CHCL3rwGcuPXIQzOJNvaunTb/V
	 IBd6WBnyh3UjluyzKjKdZC8A08u7JoAl+p9Y6k6/heq8hYiyKXXz3LeG9CuMu4Uv2XRNo
	 BSOLCWQfzuzOPEVbKmnh1yBK/cpqlvGSZeMAPWPXt9pp0JBPPNANvaA+QQPGv/tc6o9Wa
	 eJwkfujWIHEXQVCKEtP1EL23vpDOjrqFTu+DORhbEC18Fa1o2TVEkVaodEKpa4qcerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="B7EkJN/x";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4A7606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7EkJN/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540687; x=1829076687;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+f4GamWGxz/Rl+AstsVF+p5xc3z8rgRWA/rIDfHCFmY=;
  b=B7EkJN/x8QUzLVi/7MeZ6Cye4cg85q7Qo+/TWRIGSgBcX3dT04fQ6Y/J
   RpEdpD6FJepkuna8hoJKWeMvV+9kXJOF76xs2+Q3iyaMeOZDerVNCwBxv
   m9hgZOLvPAju1jrUhiQifSNaRlC9IO0iq8AiWq4t6UTBf29Hk8t9C58m3
   d79gGRzLvQ+/W60ZocUc9mkZYxBkfBa0AEHZGiYThMXzSBJbfy1dHpLNr
   6JZ/7u30pyLCvccJnAHKFyBMJjn3zSJ0kGX1s957IWSKf35jR+kaGEQUP
   nb5b9Ta2GcVcAYMVLY/gT2mTexe0NhnOcHQ60KGJ7kHro4pe9lP/RBgae
   g==;
X-CSE-ConnectionGUID: fQ1gz2PWRaC9x8eOhYcMEA==
X-CSE-MsgGUID: k4pU1nITQii2JMMziWnT4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813875"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813875"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:27 -0800
X-CSE-ConnectionGUID: BqIpInfzR3qf3m941Qvo9w==
X-CSE-MsgGUID: 4zwGw3kwTS2KsW7x5dp20Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305892"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:25 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 06/14] wifi: iwlwifi: mld: separate NAN data vif addition
Date: Thu, 17 Dec 2026 22:52:58 +0200
Message-Id: <20261217225050.fdd68a50591e.Iecbf893427f3d57e6ca54e4e54e01132cee44a5b@changeid>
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

NAN data interfaces do not have a firmware MAC of their own. Handle
the NAN MAC update in the interface caller and reserve vif addition
for interfaces with a firmware MAC, like it was done for removal.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/iface.c    | 10 ++-----
 .../net/wireless/intel/iwlwifi/mld/iface.h    |  1 +
 .../net/wireless/intel/iwlwifi/mld/mac80211.c | 29 ++++++++++---------
 3 files changed, 19 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index 794f1ea89504..a14a3c98a527 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -506,8 +506,7 @@ static void iwl_mld_mlo_scan_start_wk(struct wiphy *wiphy,
 IWL_MLD_ALLOC_FN_STATIC(vif, vif)
 
 /* Constructor function for struct iwl_mld_vif */
-static void
-iwl_mld_init_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
+void iwl_mld_init_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
 {
 	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 
@@ -570,16 +569,13 @@ int iwl_mld_add_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	iwl_mld_init_vif(mld, vif);
+	if (WARN_ON(vif->type == NL80211_IFTYPE_NAN_DATA))
+		return -EINVAL;
 
 	/* NAN MACs are added to FW only when a schedule is set */
 	if (vif->type == NL80211_IFTYPE_NAN)
 		return 0;
 
-	/* NAN_DATA interface type is not known to FW, but we need to update NAN MAC */
-	if (vif->type == NL80211_IFTYPE_NAN_DATA)
-		return iwl_mld_update_nan_mac(mld, vif);
-
 	ret = iwl_mld_allocate_vif_fw_id(mld, &mld_vif->fw_id, vif);
 	if (ret)
 		return ret;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.h b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
index 76925e0d628b..4446e3174a1d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
@@ -275,6 +275,7 @@ iwl_mld_link_from_mac80211(struct ieee80211_bss_conf *bss_conf)
 void iwl_mld_cleanup_vif(void *data, u8 *mac, struct ieee80211_vif *vif);
 int iwl_mld_mac_fw_action(struct iwl_mld *mld, struct ieee80211_vif *vif,
 			  u32 action);
+void iwl_mld_init_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
 int iwl_mld_add_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
 int iwl_mld_add_nan_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
 int iwl_mld_update_nan_mac(struct iwl_mld *mld,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index ba95f1752dff..473319172fa4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -683,27 +683,31 @@ int iwl_mld_mac80211_add_interface(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	/* Construct mld_vif, add it to fw, and map its ID to ieee80211_vif */
-	ret = iwl_mld_add_vif(mld, vif);
-	if (ret)
-		return ret;
+	iwl_mld_init_vif(mld, vif);
 
 	if (vif->type == NL80211_IFTYPE_NAN_DATA) {
 		struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(vif);
 		struct iwl_mld_int_sta *sta = &mld_vif->nan.mcast_data_sta;
 
-		if (WARN_ON(!mld->nan_device_vif)) {
-			ret = -EINVAL;
-			goto err;
-		}
+		if (WARN_ON(!mld->nan_device_vif))
+			return -EINVAL;
+
+		/* NAN_DATA is not known to FW, only update the NAN MAC */
+		ret = iwl_mld_update_nan_mac(mld, vif);
+		if (ret)
+			return ret;
 
 		ret = iwl_mld_add_nan_mcast_data_sta(mld, vif->addr, sta);
 		if (ret)
-			goto err;
+			iwl_mld_update_nan_mac(mld, NULL);
 
-		return 0;
+		return ret;
 	}
 
+	ret = iwl_mld_add_vif(mld, vif);
+	if (ret)
+		return ret;
+
 	/*
 	 * Add the default link, but not if this is an MLD vif as that implies
 	 * the HW is restarting and it will be configured by change_vif_links.
@@ -746,10 +750,7 @@ int iwl_mld_mac80211_add_interface(struct ieee80211_hw *hw,
 	return 0;
 
 err:
-	if (vif->type == NL80211_IFTYPE_NAN_DATA)
-		iwl_mld_update_nan_mac(mld, NULL);
-	else
-		iwl_mld_rm_vif(mld, vif);
+	iwl_mld_rm_vif(mld, vif);
 	return ret;
 }
 
-- 
2.34.1

