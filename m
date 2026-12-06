Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572415;
	b=LpkbjIEhlfonXN2h60RVc7ndihKUnyELyUw9BdSNV7xhml9IwLFBuKRJOedCPVLVpNtO
	 s/2fPEdKdoyaqqcJKARJXfHjBVuOtWziYxwieYtsK2y9dXD/y8i4eDSAjDmsaBY5IAkw1
	 Uf6nUZ8cJ5EeRNMZ3rNmFHysa9qyWqAMmC6ZnV0NWwjLBFViReBzBvXOuHIUsv8rD66jL
	 iCk7oAAmb6dYebSmoRjgWEyLJ8SQnIrZ7uT/RH2sH6JtdeQe4bCa2FYqSanmeYN9fXNsX
	 AIRSwUTHiDINRRbM6ERg4zLmafNEN8TdMYPbxC3L2yphjpicXul0z/DshNzhKpdoAcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=gkic40SaNoU7q2Tb21i7rIMmCx4WdQ53UW4poiFTrtE=;
	b=Pz50pxuh/mW4Yv/lDvrADn+2Vp77QRqShvNEI0HwMTFSOFOTKuuLDv86ZZuVSjLfT2AH
	 ql3iZln0wHsHT7fymFS0XXUmGiaQn53sHy/zK7v/wWuC0uZFkAXE04128fETgwDcJUPtT
	 yNy05WXJa4GyGmf1NNF5Mrltj3H9KJ0OrOh42b6Z7cOAFmWFJTjKRffQFZtLKUySkPPti
	 UQ0X/vY32FIdV3f0UaDbUObJdALrVrFWkBgwgqjOcrNAFCSx6MZ9whFYvuPRBrnxKOXea
	 qaaNzmOqIgV9+/E4mSA+/aOB3eRM5xPxXEJVwqVlq19AK02fgad0BR+tA0DvgZm+ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kXs5egeD;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C1A606A326
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C1A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kXs5egeD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572415; x=1828108415;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gkic40SaNoU7q2Tb21i7rIMmCx4WdQ53UW4poiFTrtE=;
  b=kXs5egeDieM9Xb9YnNtn1QTtCdbqxpMBAJQDEUY6yoEL6iFAmNjaJlKY
   56lGFylnsrzUCpJqtdnUpYn2tEguXQ9WIqHOefEV+qcWX75Fr/R4fmS43
   vTOltCoE+hwfbuymPuY+A1ryJnvp7YPH7Cxm9q2Xg0+soKtuMULiXsOTy
   JJOVZUdeXphA9Ek+tu1I3wx4Tf2uHzyCw1QOxbr3oLeuo6vtTtfFzjekP
   VvDhxPPqSYT6u6A/bg7NX8XpAEbvuKUcjAGxFJZJjTWYzTIBYHak9/Upg
   4AtYPdetaRffnfi5p11PtGk4MLTKpcTLlUI73fBVp/rJS0LHXNYYDc/Tz
   g==;
X-CSE-ConnectionGUID: 7ccVyM0DTvqtxeoxUWkuHg==
X-CSE-MsgGUID: IsbNKNOVRq6izEA2L0Ql+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503063"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503063"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:34 -0800
X-CSE-ConnectionGUID: K/3FWZIaT2+HXlmcfI3PkQ==
X-CSE-MsgGUID: 6eyTGwqnTUyZrd1stNol9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140306"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:34 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: mld: stop supporting SCAN_REQ_UMAC version 17
Date: Sun,  6 Dec 2026 17:55:09 +0200
Message-Id: <20261206175328.1474593e2d04.I252ffd121c88a47c2af3f23fdde4acce674be843@changeid>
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
mode is now core107, which uses version 18 of SCAN_REQ_UMAC.
No supported firmware uses version 17 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/scan.c | 42 +------------------
 1 file changed, 1 insertion(+), 41 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/scan.c b/drivers/net/wireless/intel/iwlwifi/mld/scan.c
index b942ac1e7ccc..929a0bacfb8a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/scan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/scan.c
@@ -1232,47 +1232,9 @@ static int iwl_mld_scan_umac_v18(struct iwl_mld *mld, struct ieee80211_vif *vif,
 	return uid;
 }
 
-static int iwl_mld_scan_umac_v17(struct iwl_mld *mld, struct ieee80211_vif *vif,
-				 struct iwl_mld_scan_params *params,
-				 enum iwl_mld_scan_status scan_status,
-				 int uid, u32 ooc_priority, bool low_latency)
-{
-	struct iwl_scan_req_umac_v17 *cmd = mld->scan.cmd;
-	struct iwl_scan_req_params_ptrs scan_ptrs = {
-		.general_params = &cmd->scan_params.general_params,
-		.probe_params = &cmd->scan_params.probe_params,
-
-		/* struct iwl_scan_channel_params_v8 and struct
-		 * iwl_scan_channel_params_v7 are almost identical. The only
-		 * difference is that the newer version allows configuration of
-		 * more channels. So casting here is ok as long as we ensure
-		 * that we don't exceed the max number of channels supported by
-		 * the older version (see the WARN_ON below).
-		 */
-		.channel_params = (struct iwl_scan_channel_params_v8 *)
-			&cmd->scan_params.channel_params,
-		.periodic_params = &cmd->scan_params.periodic_params
-	};
-	int ret;
-
-	if (WARN_ON(params->n_channels > SCAN_MAX_NUM_CHANS_V3))
-		return -EINVAL;
-
-	cmd->uid = cpu_to_le32(uid);
-	cmd->ooc_priority = cpu_to_le32(ooc_priority);
-
-	ret = iwl_mld_scan_umac_common(mld, vif, params, &scan_ptrs,
-				       scan_status, low_latency);
-	if (ret)
-		return ret;
-
-	return uid;
-}
-
 static const struct iwl_scan_umac_handler iwl_scan_umac_handlers[] = {
 	/* set the newest version first to shorten the list traverse time */
 	IWL_SCAN_UMAC_HANDLER(18),
-	IWL_SCAN_UMAC_HANDLER(17),
 };
 
 static int
@@ -2184,9 +2146,7 @@ int iwl_mld_alloc_scan_cmd(struct iwl_mld *mld)
 						IWL_FW_CMD_VER_UNKNOWN);
 	size_t scan_cmd_size;
 
-	if (scan_cmd_ver == 17) {
-		scan_cmd_size = sizeof(struct iwl_scan_req_umac_v17);
-	} else if (scan_cmd_ver == 18) {
+	if (scan_cmd_ver == 18) {
 		scan_cmd_size = sizeof(struct iwl_scan_req_umac_v18);
 	} else {
 		IWL_ERR(mld, "Unexpected scan cmd version %d\n", scan_cmd_ver);
-- 
2.34.1

