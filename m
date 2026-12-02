Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240774;
	b=msmEr08bKI2YOaY8Va3yaLYik0wlF7ik79evobGC0pW5r3bT8caQEwDbF7NgkTPW57Ao
	 ZCJ9Nut2AQPcVNBBsEDkVvdE+S8Frohl5pEdvlPZP56mQwr/Bj3nERa1ZKPmdFW1DIWDJ
	 Rvg2Gq/XW2tos0bqz6Cj/hm21+hyHUwWCusRDoQkVUP1M4+KvZz9nXylDgWl4mpZ/HPjn
	 b8+Ft+pR03FFrQIuYcvjpNvA5lxDfEFmIdGwYz6ZcX3Yd05BCBVG3axgutHgFxgAAvf8j
	 cAXWQsMccRVqnh8OwHuhvqPk1M+5Av2BebJY08KxijWmZUwQCd1ECzeBRwIRT2FopHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240774;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=mFbarUnT5Cth2Pm+/avfUF8Tapw+bzryQe20C1rCbTA=;
	b=hgcz/v6GunAxYPyc2ERsAnNaNpGHLiIGL0ueiaVZZWApWR1KMiHM6Z/a1FlcXV0J4vAU
	 svqOhlqkrzAH/Wi3xStWcduPpf9MQOoTg17Beb73zE051blyLQUYl1j9OAoGbFrkD0Pxv
	 8TyryX3Qpsp9TwgHzvIH4S4BY8DEzCf0mi72TyNUfBhnRTBKYwaL+BkHmNNiMIThTss1a
	 1XVio9CL53krBD/xt3Pe6m42OdmdQCXDOddlFh6U/XPt+VGXKIJS5O7oXIu+LBrZBm03q
	 7gINvAq2NzNZu+UjwnK+CetbB318cnbDlGzRypP5choQ4E4t7X/5Nj+XyqeqkORM8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmJqrtE7;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A21F606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A21F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmJqrtE7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240775; x=1827776775;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mFbarUnT5Cth2Pm+/avfUF8Tapw+bzryQe20C1rCbTA=;
  b=mmJqrtE7Nl0I+uI0zPdBo+Sx+MJpSJAH8M4LexXjvAitM7TgLu7ugFtw
   AsAlzv6GKOdwYudXFLUamFZn9UFv9kEaXVL7oMjGuqZ/wF6icAUfPmWpl
   L0zODyEMsYhbhOk2rVhTkTjRhzz7Qz11yp1HyeIZwUqabiipJ20gOZcgL
   crDyX6QhEzrmxvOb9ppicS5NY24dQ/Rg/rOUlWrVKdNNvxKEYIf9eXuAf
   sUgIV9Btw7fjnUT3qk1jW+nW63MWQb/Q+xdVHTr4XUeLFbPE4X9pOKXbL
   t6nNxGMBUaoH7l6azLYbMdo4JtYXpa+rBX3DJXHaDrJX68d4ElGtr80hf
   Q==;
X-CSE-ConnectionGUID: PYLjU8xBQ3O8b4IZXUOgTQ==
X-CSE-MsgGUID: 1+BqZe8URCWHGOkYE/d00Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182848"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182848"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:01 -0800
X-CSE-ConnectionGUID: 0D2gwsTBSWm9szjL/fs40A==
X-CSE-MsgGUID: zewQRWOnQaCuuXNFljZ8bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396181"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:00 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH v3 iwlwifi-next 02/15] wifi: iwlwifi: mld: enable Control Integrity Protocol support
Date: Wed,  2 Dec 2026 21:13:36 +0200
Message-Id: <20261202211131.db006108421a.Iefa46c4cd4ae5256f496ad4454898fb9f76da260@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
References: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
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

On new enough hardware, the feature can be enabled. However, it is not
yet fully supported so hide it behind a debug configuration. Also add an
option to tell the firmware to use UHR trigger frames (which can be
protected) instead of RTS for the initial Control frames (IFS).

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/mac80211.c   | 17 +++++++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/sta.c    | 12 ++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index a7530e01f8c0..821cd2d2a73b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -304,6 +304,18 @@ static void iwl_mld_hw_set_nan(struct iwl_mld *mld)
 	hw->wiphy->nan_capa.phy.he = mld->nvm_data->nan_phy_capa.he;
 }
 
+static bool iwl_mld_is_cip_supported(struct iwl_mld *mld)
+{
+	if (CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) != IWL_CFG_RF_TYPE_PE)
+		return false;
+
+	/*
+	 * There is no D3 rekey support for the CIGTK,
+	 * this can be enabled once the firmware fully supports the feature.
+	 */
+	return false;
+}
+
 static void iwl_mac_hw_set_wiphy(struct iwl_mld *mld)
 {
 	struct ieee80211_hw *hw = mld->hw;
@@ -432,6 +444,11 @@ static void iwl_mac_hw_set_wiphy(struct iwl_mld *mld)
 	mld->ext_capab[0].ext_mld_capa_and_ops =
 		IEEE80211_UHR_ML_EXT_MLD_CAPA_ML_PM;
 
+	if (iwl_mld_is_cip_supported(mld)) {
+		/* The hardware does not need any delays */
+		mld->ext_capab[0].cip_supported = true;
+		mld->ext_capab[0].cip_capabilities = 0;
+	}
 }
 
 static void iwl_mac_hw_set_misc(struct iwl_mld *mld)
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 6122a7dab811..cfdf7c1baaaf 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -509,6 +509,18 @@ int iwl_mld_add_modify_sta_cmd(struct iwl_mld *mld,
 	if (sta->mfp || mld_sta->sta_state < IEEE80211_STA_AUTHORIZED)
 		cmd.mfp = cpu_to_le32(1);
 
+	if (sta->cip) {
+		/* Always add padding when soliciting protected frames */
+		cmd.mic_prep_pad_delay =
+			u8_get_bits(link_sta->cip_cap,
+				    IEEE80211_CIP_CAP_MIC_PADDING);
+
+		/* But skip adding it inside our own protected frames */
+		if (!(link_sta->cip_cap &
+		      IEEE80211_CIP_CAP_PROTECTED_CTRL_FRAME_ONLY))
+			cmd.mic_compute_pad_delay = cmd.mic_prep_pad_delay;
+	}
+
 	switch (link_sta->rx_nss) {
 	case 1:
 		cmd.mimo = cpu_to_le32(0);
-- 
2.34.1

