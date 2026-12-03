Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329602;
	b=PT4qI5MntAGbqPUlqt8xdr+ikoDkE62Bp1HQ0GC/CzQJQSUyjJlt2Tuc9gfuDQz7IzES
	 RSU/ToNwh3yVOiAcjYvlDvbcodGM1wRz1XB/TxU2pgISQaDJrswyh9QlomSgjQtGzOT5K
	 QK42bIFM7/TL7QHn8SMAiZRwRnPcBJNO6NUJTxNc7tbKpw6KwnkayiNa5rA1GsFpB9YfL
	 vtKSQYLtq3XxySOsKFSiFBU3Aq2mEHgByZ0IAhGb68GsKHcb4yiBVdvQaQqhMD3IsmKCy
	 cUV1sZt09bFL0C4GY4d72KQfLECQCiY5yKhp7dYRpVnD6/serPIVFjvb0pzemV5EcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=lpZ4tvO5Ih1unQrJuCCjTdAGA+aPgVuw/oHaHzUvMN0=;
	b=QxwSsNnT/eong84VUEM1Yw69ZX05WwWI4hFFmZXc3NzVQotp6XkPIJAZ7b92X1B5l9zj
	 eUh266AUdaEH46318e3ySrjRIbs99FLSFuWZK9t/thvqFFafUldnaMPQoDSFRMzCKFARG
	 HUm1pF3ovC7v0Et3gQgHVkl2UxusAwivjaBe/zP91O5uNeyB1bNJ811+qPXIVnLChN0In
	 1UJ1FkAJ0UWtVsuqXNhw9eVX6o//kFmfqrfHeXiM+7fD8mEFdI687+y42DTS9r4LJsSCo
	 X+RQUhqiXg5BqpDx80IYtdB2EfPGG1qShpKGLzUQ08vm7403nIA9qp8+kdzKLSZ441Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nGPdrzlS;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD85F606A687
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD85F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nGPdrzlS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329602; x=1827865602;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lpZ4tvO5Ih1unQrJuCCjTdAGA+aPgVuw/oHaHzUvMN0=;
  b=nGPdrzlSzGIN3pTy/GPrlS36jgBzOsCLDnqFaoF+ONlOrTw/uVBxb2IO
   MlqZp1NIOsyAbqPtx2T2aqbvSPDyCfeaq9Muo4zR30nZj8EjPS3fihE7J
   VyrSLWKSxFDfmrd8GYvU8F4cQQktf94vkJT+xMepb6dPwajREKiBE3FS4
   rmp/oZQFdlOG/gpQ1G2aNVEsx9H+MIxq1YvTn7iYiqtmgEHrOk8KtYLJm
   Qip+GGFgLDvitaiqCnLQok7Mrfp+6hC2CMBYLcl/KVtpEQohL+Wzml6VK
   cK8gsyZ6LG4fF0Ba1ZRHGdNEDZAOECEVauXqcvUrPBBnOb4GcT3njDnxA
   g==;
X-CSE-ConnectionGUID: YRlRyYUuTze0MA51sWdDJg==
X-CSE-MsgGUID: 4jM+GLLITKezwcKdiFDaFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160177"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160177"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:42 -0800
X-CSE-ConnectionGUID: rNnlhFOGTX6v9OU285FOwg==
X-CSE-MsgGUID: cLDCs0VFTH+Y5NfD4Lq7DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554658"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:41 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: mld: validate the iwl_wowlan_info_notif
Date: Thu,  3 Dec 2026 22:28:12 +0200
Message-Id: <20261203222628.a457df3ef42b.I954d35a7aac88415d7d0fa6305a32fb9d8dfac2e@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
References: <20261203202814.2625864-1-miriam.rachel.korenblit@intel.com>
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

We are assuming that the FW will send a valid key entry for the group keys
there were installed to it, regardless of whether or not there was a
rekey.

If the FW is buggy, we will not update mac80211's PN of the IGTK/BIGTK and
therefore be exposed to replay attack. While BIGTK handled in the device,
the PN of the IGTK is checked by mac80211 (this is pretty much harmless
since there are very few frames that are protected via IGTK).

Validate that for each key that was installed to the FW, there is a
corresponding valid entry in the notif.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/d3.c   | 93 +++++++++++++++++++
 .../net/wireless/intel/iwlwifi/mld/iface.c    |  8 +-
 2 files changed, 97 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index 53b3aba3e37e..23467981433d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -50,6 +50,12 @@ struct iwl_mld_rsc_resume_iter_data {
 	int queue;
 };
 
+struct iwl_mld_validate_keys_iter_data {
+	struct iwl_mld *mld;
+	const struct iwl_wowlan_info_notif *notif;
+	bool missing_key_status;
+};
+
 struct iwl_mld_suspend_key_iter_data {
 	struct iwl_wowlan_rsc_tsc_params_cmd *rsc;
 	bool have_rsc;
@@ -672,6 +678,90 @@ static bool iwl_mld_validate_wowlan_notif_size(struct iwl_mld *mld, u32 len,
 	return true;
 }
 
+static void
+iwl_mld_validate_keys_iter(struct ieee80211_hw *hw,
+			   struct ieee80211_vif *vif,
+			   struct ieee80211_sta *sta,
+			   struct ieee80211_key_conf *key,
+			   void *_data)
+{
+	struct iwl_mld_validate_keys_iter_data *data = _data;
+	const struct iwl_wowlan_igtk_status *keys;
+	u8 min_key_idx;
+	int num_keys;
+
+	if (key->hw_key_idx == STA_KEY_IDX_INVALID ||
+	    key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
+		return;
+
+	if (key->keyidx == 4 || key->keyidx == 5) {
+		/* only one igtk should be passed by FW */
+		keys = &data->notif->igtk[0];
+		num_keys = 1;
+		min_key_idx = WOWLAN_IGTK_MIN_INDEX;
+	} else if (key->keyidx == 6 || key->keyidx == 7) {
+		keys = data->notif->bigtk;
+		num_keys = WOWLAN_BIGTK_KEYS_NUM;
+		min_key_idx = WOWLAN_BIGTK_MIN_INDEX;
+	} else if (iwl_mld_is_cigtk(key)) {
+		keys = data->notif->cigtk;
+		num_keys = WOWLAN_CIGTK_KEYS_NUM;
+		min_key_idx = 0;
+	} else if (key->keyidx >= 0 && key->keyidx <= 3) {
+		/* The sequences are sent in RSC_NOTIF, so we don't care */
+		return;
+	} else {
+		WARN_ON(1);
+		return;
+	}
+
+	for (int i = 0; i < num_keys; i++) {
+		u32 idx =
+			u32_get_bits(keys[i].key_flags,
+				     IWL_WOWLAN_IGTK_BIGTK_IDX_MASK) + min_key_idx;
+
+		if (keys[i].key_status == IWL_WOWLAN_NOTIF_NO_KEY)
+			continue;
+
+		if (idx == key->keyidx)
+			return;
+
+		/* There is only one slot for IGTK, so if the ID changed -
+		 * it must be because of a rekey.
+		 */
+		if ((key->keyidx == 4 || key->keyidx == 5) && (idx == 4 || idx == 5) &&
+		    keys[i].key_status == IWL_WOWLAN_STATUS_NEW_KEY)
+			return;
+	}
+
+	IWL_FW_CHECK_FAILED(data->mld,
+			    "No status for key idx %d in wowlan_info_notif\n",
+			    key->keyidx);
+	data->missing_key_status = true;
+}
+
+static bool
+iwl_mld_validate_keys_status(struct iwl_mld *mld,
+			     const struct iwl_wowlan_info_notif *notif)
+{
+	struct iwl_mld_validate_keys_iter_data data = {
+		.mld = mld,
+		.notif = notif,
+	};
+	struct ieee80211_vif *bss_vif;
+
+	guard(rcu)();
+
+	bss_vif = iwl_mld_get_bss_vif(mld);
+	if (WARN_ON(!bss_vif))
+		return false;
+
+	ieee80211_iter_keys_atomic(mld->hw, bss_vif,
+				   iwl_mld_validate_keys_iter, &data);
+
+	return !data.missing_key_status;
+}
+
 static bool
 iwl_mld_handle_wowlan_info_notif(struct iwl_mld *mld,
 				 struct iwl_mld_wowlan_status *wowlan_status,
@@ -744,6 +834,9 @@ iwl_mld_handle_wowlan_info_notif(struct iwl_mld *mld,
 			 notif->tid_offloaded_tx))
 		return true;
 
+	if (!iwl_mld_validate_keys_status(mld, notif))
+		return true;
+
 	iwl_mld_convert_gtk_resume_data(mld, wowlan_status, notif->gtk,
 					&notif->gtk[0].sc, rsc_notif_ver);
 	if (rsc_notif_ver == IWL_FW_CMD_VER_UNKNOWN)
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index 1d66f106e7bd..b652dccb1299 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -675,10 +675,10 @@ u8 iwl_mld_get_fw_bss_vifs_ids(struct iwl_mld *mld)
 {
 	u8 fw_id_bitmap = 0;
 
-	ieee80211_iterate_active_interfaces_mtx(mld->hw,
-						IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER,
-						iwl_mld_get_fw_id_bss_bitmap_iter,
-						&fw_id_bitmap);
+	ieee80211_iterate_active_interfaces_atomic(mld->hw,
+						   IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER,
+						   iwl_mld_get_fw_id_bss_bitmap_iter,
+						   &fw_id_bitmap);
 
 	return fw_id_bitmap;
 }
-- 
2.34.1

