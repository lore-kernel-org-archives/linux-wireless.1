Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540685;
	b=g2H9QacO4bdUQXP5hCFUM++cANge/f0upP+KcQv80WfU1JKi/t3O0nQFYKs0SM2No9N4
	 FHF+fm8ffZbwu68XvdXgIdRYtj0JctJLshC0Q7YsFgLOdCJbRCB/A+67BTXkWlTrV2Lva
	 RHGMRCuSKG3C8jiUTlbwHuBPVsKGMco6xcuqM9nXHPWND4mzx1dYYszeq5K1YY8VQg56o
	 l92yzGAYxBJ7Qbs19O7uwdPNvzJO4QeT4hQoBuUIf7dsBNLrwF17AjKNaSGO8WYfvHk29
	 iOoLAZFD9rRVZPl0s+KeqRkqvAoQRgx1cdQx9MYG1s3mNu8nJYRnJm8yrGTarCwDoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=kLU5Otgd4wCuvKLcM08un3+Y8NuieIL4V18OPQJetac=;
	b=Lbm38COVt8PDIzuF0Qfudy+K2sUGdVymYuwKbx78V77ZaPax3wC0M2GCoUJL1zPmrHka
	 7ETzXsy9dxs1H4hoPf3gzXnBPZOV/KRfn2JYhcpkXQEsLSaStGi3NpvJqc2ebZjQAu7Ft
	 CebOga1xTNCGKMmpGK6lTKCh+xx86972HhoTw59Ka3T3UPVX7o0bpekqGneP6SYAx+A4u
	 9/BCbDjdkfyx44mVmPcxO+1CfqRYDCBIx/R+ksvb7+GvgRjCaCxTQY9WPwxHIoge/7Lzc
	 uQ2Wjp/ih8P2IslC8p6pnwRJe4SQogurDCK285At+e6evoF0EbzgMn8pA4ALvV+HKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PIz5wz3/";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA54B606A32F
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA54B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PIz5wz3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540685; x=1829076685;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H/fHUZL730nXiRnxOdxc0Cc8AHvwgVvB+lLc12J8F+U=;
  b=PIz5wz3/ZcISvERAyW2JyPLpxMKXFoaXeKQXyz2u1REfK1g0W5GgvlVP
   k2d/RVHwLtk+ysfAtC9O+JgO2xcjalBZ/MTal+wIXgOJPnJgHV/ZlKTV8
   hebNLn+djH7/VCTFcbHUP+fgEooyyyg4mjQ1l3ZJejVAxLVNHt53jee9S
   +7rG16kAylhrL0xV2xK8sgIvnA/n9ZmPnr1+V9p43AD5FkhxMXWKBMvLc
   TXvXRKvQJZvgp7uAJUgs7FN1qnM2+O53kWL9Ux+AXyT9SO7dGTcwF2F+C
   AIVrDRFKopWi2DktVPW32E75m+cEw8srJn+8dfhgwReRf2Q8REctYamyM
   Q==;
X-CSE-ConnectionGUID: 8w8dzz+rSkaBHbkkscwzEg==
X-CSE-MsgGUID: i+dsW7G6RzWbJT6ba4cdlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813873"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813873"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:25 -0800
X-CSE-ConnectionGUID: kX067H7QTje2SHBCm294eg==
X-CSE-MsgGUID: AmJL5EpISoSwU+uRKzGo5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305888"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:23 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 05/14] wifi: iwlwifi: mld: separate NAN data vif removal
Date: Thu, 17 Dec 2026 22:52:57 +0200
Message-Id: <20261217225050.bef00790c5a6.I248fe3f799353fbfe80835259955ca8c42dc12b6@changeid>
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
updates to the NAN MAC in the interface callers and reserve vif
removal for interfaces with a firmware MAC.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/iface.c    |  8 +++-----
 drivers/net/wireless/intel/iwlwifi/mld/iface.h    |  2 ++
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c | 10 ++++++++--
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index 4bea1e357a3b..794f1ea89504 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -545,8 +545,8 @@ iwl_mld_init_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
 	iwl_mld_init_internal_sta(&mld_vif->aux_sta);
 }
 
-static int iwl_mld_update_nan_mac(struct iwl_mld *mld,
-				  struct ieee80211_vif *ndi_being_added)
+int iwl_mld_update_nan_mac(struct iwl_mld *mld,
+			   struct ieee80211_vif *ndi_being_added)
 {
 	struct ieee80211_vif *vif = mld->nan_device_vif;
 	struct iwl_mld_vif *mld_vif;
@@ -622,10 +622,8 @@ void iwl_mld_rm_vif(struct iwl_mld *mld, struct ieee80211_vif *vif)
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (vif->type == NL80211_IFTYPE_NAN_DATA) {
-		iwl_mld_update_nan_mac(mld, NULL);
+	if (WARN_ON(vif->type == NL80211_IFTYPE_NAN_DATA))
 		return;
-	}
 
 	if (!iwl_mld_vif_fw_id_valid(mld_vif))
 		return;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.h b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
index 677d1e717e04..76925e0d628b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.h
@@ -277,6 +277,8 @@ int iwl_mld_mac_fw_action(struct iwl_mld *mld, struct ieee80211_vif *vif,
 			  u32 action);
 int iwl_mld_add_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
 int iwl_mld_add_nan_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
+int iwl_mld_update_nan_mac(struct iwl_mld *mld,
+			   struct ieee80211_vif *ndi_being_added);
 void iwl_mld_rm_vif(struct iwl_mld *mld, struct ieee80211_vif *vif);
 void iwl_mld_set_vif_associated(struct iwl_mld *mld,
 				struct ieee80211_vif *vif);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 4789cfa29515..ba95f1752dff 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -746,7 +746,10 @@ int iwl_mld_mac80211_add_interface(struct ieee80211_hw *hw,
 	return 0;
 
 err:
-	iwl_mld_rm_vif(mld, vif);
+	if (vif->type == NL80211_IFTYPE_NAN_DATA)
+		iwl_mld_update_nan_mac(mld, NULL);
+	else
+		iwl_mld_rm_vif(mld, vif);
 	return ret;
 }
 
@@ -787,7 +790,10 @@ void iwl_mld_mac80211_remove_interface(struct ieee80211_hw *hw,
 	iwl_mld_vif_from_mac80211(vif)->dbgfs_slink = NULL;
 #endif
 
-	iwl_mld_rm_vif(mld, vif);
+	if (vif->type == NL80211_IFTYPE_NAN_DATA)
+		iwl_mld_update_nan_mac(mld, NULL);
+	else
+		iwl_mld_rm_vif(mld, vif);
 
 	mld->monitor.phy.valid = false;
 }
-- 
2.34.1

