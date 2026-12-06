Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572420;
	b=E0rq8CprV3TvVTJBGsKxy7uBbFI8Ek4bxrQYwTzdWkkjGeNSJN0DaryCFdD+eh3KrCIN
	 OZshwiezQX20oRN9yEqlDbUDor8q9JJtJ/vuDDeZGcqMdqYVHufD9flZpDjYYLH3W7psJ
	 WqWDk1G3pW4jsgj849kgOegsxAAzb/gXe/qHM3cInHFTfy42jzG3j7tv+e6DZbv4NqB7r
	 C6MxHmKYZpGnTbKh+52yvpDLoQGGjce/+loqBuESQZs8BVV9scabfl05x64RhqCaeS4je
	 ogMI7yVj63tKtZzYBe1ckjzsfOHnwMabn2dtqq3xNDZNTu8MPxz7LI27g0Dnvu6w9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Wt+IIIWgNdbmTlZHYl7C4NTJRfvkIZkkmDYnBBaBrFU=;
	b=b5OZaoMgdd7/7Hswq9IANGJ6WB8VAt0cewqs2j5XY/YKd/T+1uETNQlrcJnOtvNZwOW3
	 l9uTacvR7ynOwIbOUga3GeiHxQbWYLMNaFxsmqzXDytD2dun4oiVDl8FsyB9GLStbAEuD
	 pWFMbi4xKQhJVXqYOaLkCabBKoM5ls4oR3mtl77FTfVwJDUL8rM9BIeL1qJBCjNcuwa29
	 CE6ywEA3uBKnfbUPURI5ozS4FLQKDEWLtFcixpCemldUzsNXeJyrdAVILyYoN//oKiajV
	 +SLmCtdmN+e/TNk5yZSoZ6uu8SdRrhUrg5zH+2epvgHNmR3o+urfMKUnR4BEeXa7FNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="V/5T40Hz";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2543606A326
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2543606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V/5T40Hz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572419; x=1828108419;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Wt+IIIWgNdbmTlZHYl7C4NTJRfvkIZkkmDYnBBaBrFU=;
  b=V/5T40HzD1bwZ1z8g7Gadvh0qZ2HZOY/YQVO50cg3kbZ3Z+ZTuxh5aGL
   hvQorMtfg/ijQPtp5p7qgUIQU/EyluBn7w3VWg8qf1vGqwipUFL0VlB7d
   FoVfncE09Nzy0P76YAwn4IQ9AGTmlz9DP4Eadv8HiMkDn1ZA3SuZQcrmy
   5e0hYn7aAOuO01OAmEMP8uLIszsNyVN9e6IjdH++igOowwjHnYXuKM2w7
   BbyqMRuQKae+ab7KVDR0dVPSeolQ82xjeVnEgLJ7MPPyeEkezayrsQUIA
   PYbzQubwmKZnQSw4buSfTk1NLgO6mzXqLtO+beBtW7Jo/+PTlTkaaQ9Yn
   g==;
X-CSE-ConnectionGUID: NLTYWKleR36hVKRvOwj0VQ==
X-CSE-MsgGUID: 5eWqNaEMTvu+InV6qIvvZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503070"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503070"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:39 -0800
X-CSE-ConnectionGUID: G0mZBFQtRxSwIXo6RO4I/Q==
X-CSE-MsgGUID: gDbCLcYGQgOwcnilzQOnWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140327"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:39 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: mld: stop supporting MCC_UPDATE_CMD response version 8
Date: Sun,  6 Dec 2026 17:55:13 +0200
Message-Id: <20261206175328.b2054cfea989.Iae43585b667f0f5d4ed4a7a35b2e52589937ea36@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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
mode is now core107, which uses version 10 of the MCC_UPDATE_CMD
response.
No supported firmware uses an older version anymore, so remove the
driver puncturing policy that was applied for those versions. With
version 10, the firmware reports the puncturing status itself.

iwl_puncturing_is_allowed_in_bios() has no other users, so remove it
as well.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/regulatory.c    | 16 ---------------
 .../wireless/intel/iwlwifi/fw/regulatory.h    |  1 -
 drivers/net/wireless/intel/iwlwifi/mld/mcc.c  | 20 -------------------
 3 files changed, 37 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
index 7acdd2d78564..fd65c4730733 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
@@ -438,22 +438,6 @@ int iwl_bios_get_dsm(struct iwl_fw_runtime *fwrt, enum iwl_dsm_funcs func,
 }
 IWL_EXPORT_SYMBOL(iwl_bios_get_dsm);
 
-bool iwl_puncturing_is_allowed_in_bios(u32 puncturing, u16 mcc)
-{
-	/* Some kind of regulatory mess means we need to currently disallow
-	 * puncturing in the US and Canada unless enabled in BIOS.
-	 */
-	switch (mcc) {
-	case IWL_MCC_US:
-		return puncturing & IWL_UEFI_CNV_PUNCTURING_USA_EN_MSK;
-	case IWL_MCC_CANADA:
-		return puncturing & IWL_UEFI_CNV_PUNCTURING_CANADA_EN_MSK;
-	default:
-		return true;
-	}
-}
-IWL_EXPORT_SYMBOL(iwl_puncturing_is_allowed_in_bios);
-
 bool iwl_rfi_is_enabled_in_bios(struct iwl_fw_runtime *fwrt)
 {
 	/* default behaviour is disabled */
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
index e25f241110fa..81a85e46956a 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
@@ -258,7 +258,6 @@ static inline u32 iwl_bios_get_ppag_flags(const u32 ppag_modes,
 						 IWL_PPAG_REV3_MASK);
 }
 
-bool iwl_puncturing_is_allowed_in_bios(u32 puncturing, u16 mcc);
 
 #define IWL_DSBR_FW_MODIFIED_URM_MASK	BIT(8)
 #define IWL_DSBR_PERMANENT_URM_MASK	BIT(9)
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mcc.c b/drivers/net/wireless/intel/iwlwifi/mld/mcc.c
index b4657e82468c..59f9fc8f909b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mcc.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mcc.c
@@ -144,26 +144,6 @@ iwl_mld_get_regdomain(struct iwl_mld *mld,
 	else if (puncturing_status == IWL_PUNCTURING_STATUS_DISABLED)
 		ieee80211_hw_set(mld->hw, DISALLOW_PUNCTURING);
 
-	if (resp_ver >= 10)
-		goto out;
-
-	/* FM follows BIOS/MCC policy, WH disallows puncturing only in US/CA. */
-	if (CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) == IWL_CFG_RF_TYPE_FM) {
-		if (!iwl_puncturing_is_allowed_in_bios(mld->fwrt.bios_puncturing,
-						       mcc))
-			ieee80211_hw_set(mld->hw, DISALLOW_PUNCTURING);
-		else
-			__clear_bit(IEEE80211_HW_DISALLOW_PUNCTURING,
-				    mld->hw->flags);
-	} else if (CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) ==
-		   IWL_CFG_RF_TYPE_WH) {
-		if (mcc == IWL_MCC_US || mcc == IWL_MCC_CANADA)
-			ieee80211_hw_set(mld->hw, DISALLOW_PUNCTURING);
-		else
-			__clear_bit(IEEE80211_HW_DISALLOW_PUNCTURING,
-				    mld->hw->flags);
-	}
-
 out:
 	kfree(resp);
 	return regd;
-- 
2.34.1

