Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673055;
	b=F1+9wQsw651ER/iNlWzB7vjZ/huWoEEKFZH1pQdPb83shp2+rindo+QAaIrHLzc2Yt5e
	 nMQSUQnKPAO2KIVyYFdg8/fOzH8hVbTtR+skhWztkOFANuhQNxB6CUzlr7AjkD5gF8/GI
	 /r5bovln00NzEmEIqUymmsFP9MSpVRYVQOsOUJvV+jNjzTvDF9AvqwLjK8Q72/Zqj3X+i
	 UfogOsjCvsLL9MbCviQgux2jpSL9ec3D24tmaxxaJRvsOBE9geAMIrJ/INsm1WdxkOOP0
	 DVk3l8cxJTRdNofz8S+qDW4Cc+DmCbsLsft6znz+EAsfz8Yxg5W3l4lwtqkS8u22iAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=8wnZ8qOxkeD4aG5FPlfZdX/x3PAoD7Ezt2Ma9fbaYKA=;
	b=5RuHBi9cV+SRiyl3GqF5IbjS98QAYnEjNRmHEnvsYiMOMnZF8UbdntE5E38+8zvsUlKR
	 J6bB0korNvOjZjYdRvW4bW9iUVGNmhQsaXY5cRvwxOXaX0RSJ+Zhw8t6hF1kT881/gjuJ
	 bntwOWwwxZu31nOd0Qx3s6+W7MHD/6Y0L2JXPoUMlJlhfvKcLWTS9nj/Ch5vyYoMc0T0V
	 ziyO76iEMJDEfXXJAixGiluuyKkeVsZ5wv9/3bUhz7hnDtnkzrC0owKs16VO2ie53xlrx
	 gzl9g6G9sr1OcX/+nP/EU/s8NsYE4JEC3a/XxmM+JX8SrixGzeHul9z+PhsPGTmvkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKKpPig8;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97002606A338
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97002606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKKpPig8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673055; x=1828209055;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8wnZ8qOxkeD4aG5FPlfZdX/x3PAoD7Ezt2Ma9fbaYKA=;
  b=bKKpPig832vF4Kyy0WcJbDN6lA3aos9hddl3mKz25crTZJVvVCHJwTdh
   2QDynyY14fgeMeaP/u8LzuM2HKiTsHkG4XNUgHNeJkKblx9pxjkkQI8WZ
   33K/JQykzQDKbi5PAPABfWdI5+zuERxguwVg3jMYywcXQAwIDgZVBZyin
   PaooPUv7vWAEh/RaeIoTYBxkfLsZocCQVHfAyqivYLBpskjLVweY35kOO
   DyVmiA2cqCJGKUsPUjb4NfD42lrpsczI5Qf/TOuXSb3+8ZAQIHMxi1r55
   slODRgljDx+69zBChbAVtiGao12FHxUIyXNL/O2FpJyjAhUzGwuTMb9PI
   Q==;
X-CSE-ConnectionGUID: bYCCUbmiTJ+5bXNCNGcqaA==
X-CSE-MsgGUID: Ic87288dQXehacWmd3Cjeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605464"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605464"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: tntuc/aQQb2cBu85o9G69w==
X-CSE-MsgGUID: dJ6QSInuRfWbVaKCy3rXVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240217"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:44 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: mld: stop supporting LARI_CONFIG_CHANGE versions 12 and 13
Date: Mon,  7 Dec 2026 21:51:20 +0200
Message-Id: <20261207214940.050c5bf93d88.I4505f8c0b3794d33d11a2b01e436772b741a36fd@changeid>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses versions 14 and 15 of
LARI_CONFIG_CHANGE.
No supported firmware uses versions 12 or 13 anymore, so remove them.
All remaining versions accept raw DSM values, so the masking of the DSM
values is no longer needed either.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 40 +++----------------
 1 file changed, 6 insertions(+), 34 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index b01b2dd2edb4..470d0298d064 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -20,12 +20,6 @@ static ssize_t iwl_mld_get_lari_config_cmd_size(u8 cmd_ver)
 	case 14:
 		return offsetof(struct iwl_lari_config_change_cmd,
 				oem_supported_dsm_bitmap);
-	case 13:
-		return offsetof(struct iwl_lari_config_change_cmd,
-				oem_uhb_allow_extension_bitmap);
-	case 12:
-		return offsetof(struct iwl_lari_config_change_cmd,
-				oem_11bn_allow_bitmap);
 	default:
 		WARN(true, "unsupported version: %d", cmd_ver);
 		return -EINVAL;
@@ -339,14 +333,7 @@ void iwl_mld_configure_lari(struct iwl_mld *mld)
 	};
 	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw,
 					   WIDE_ID(REGULATORY_AND_NVM_GROUP,
-						   LARI_CONFIG_CHANGE), 12);
-	/*
-	 * For LARI_CONFIG_CHANGE command version 13 and above, firmware accepts
-	 * raw DSM values by default and this TLV is no longer needed.
-	 */
-	bool has_raw_dsm_capa = cmd_ver >= 13 ||
-		fw_has_capa(&fwrt->fw->ucode_capa,
-			    IWL_UCODE_TLV_CAPA_FW_ACCEPTS_RAW_DSM_TABLE);
+						   LARI_CONFIG_CHANGE), 0);
 	ssize_t cmd_len = iwl_mld_get_lari_config_cmd_size(cmd_ver);
 	int ret;
 	u32 value;
@@ -355,44 +342,29 @@ void iwl_mld_configure_lari(struct iwl_mld *mld)
 		return;
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_11AX_ENABLEMENT, &value);
-	if (!ret) {
-		if (!has_raw_dsm_capa)
-			value &= DSM_11AX_ALLOW_BITMAP;
+	if (!ret)
 		cmd.oem_11ax_allow_bitmap = cpu_to_le32(value);
-	}
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_ENABLE_UNII4_CHAN, &value);
-	if (!ret) {
-		if (!has_raw_dsm_capa)
-			value &= DSM_UNII4_ALLOW_BITMAP;
+	if (!ret)
 		cmd.oem_unii4_allow_bitmap = cpu_to_le32(value);
-	}
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_ACTIVATE_CHANNEL, &value);
-	if (!ret) {
-		if (!has_raw_dsm_capa)
-			value &= CHAN_STATE_ACTIVE_BITMAP_CMD_V12;
+	if (!ret)
 		cmd.chan_state_active_bitmap = cpu_to_le32(value);
-	}
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_ENABLE_6E, &value);
 	if (!ret)
 		cmd.oem_uhb_allow_bitmap = cpu_to_le32(value);
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_FORCE_DISABLE_CHANNELS, &value);
-	if (!ret) {
-		if (!has_raw_dsm_capa)
-			value &= DSM_FORCE_DISABLE_CHANNELS_ALLOWED_BITMAP;
+	if (!ret)
 		cmd.force_disable_channels_bitmap = cpu_to_le32(value);
-	}
 
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_ENERGY_DETECTION_THRESHOLD,
 			       &value);
-	if (!ret) {
-		if (!has_raw_dsm_capa)
-			value &= DSM_EDT_ALLOWED_BITMAP;
+	if (!ret)
 		cmd.edt_bitmap = cpu_to_le32(value);
-	}
 
 	ret = iwl_bios_get_wbem(fwrt, &value);
 	if (!ret) {
-- 
2.34.1

