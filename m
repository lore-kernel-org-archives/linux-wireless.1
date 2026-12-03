Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329598;
	b=e2Ho+XstHtEa3AHotqLHTqD/EqdpDZ5gmTOtKeOmlK7/1/a2QAHT+UctPxoXM2aJuiEx
	 zhxiMytDHXAap7Ql+qOyfDAHFH7HuGVOMeVS3dHQv2xwLMxw2zpmKEgKVf44EQAUBP/bj
	 u0fn+IOtirA3jpJ7Wq9alzGXtz8SVA4YXAufn84NRsglWmTX79iLn0M6wefQ2kYSxGEAy
	 F/bEOXLkyvlo7Uk8s2AuRGj3oH2ejl+E42hoEYup3CBUO7V6lDE4tIK2JbUrgL3BlUKrh
	 fSpfKF869aWiEf9yFSuo58pkDqHeWDMTpLYuqHhnMqzyZVQpJYMrVed99NppI+mqeew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Qav/5djbPoWFQyUU3XDSySpS+hUriARXtUulsUoy0T8=;
	b=yT3BIwA25kjmJD342jhzoiz8/GCwgzoD4E4VbZLj3Lt3GC57YEdAmzGdN8U0ZFLIk3DL
	 Rnwq2n1KdX51CJhlsMAy20XUS98d5LOrwppU0+FI059zNwCBqM2qcGC5SIX+kVt5IvZPV
	 seKN2Cw99pTapo11RLx5ibYAUMTEbOOQDGAQLlkfXBIzqGM5LHB5bQAPfYjcfO9pnBTil
	 FvtK96uiOlwioGjdWZay6rl+1pL8su1nrvssen+JAFZWk7cz/oeWlMLnOKBrpv7llaoFA
	 b7ys2AK9yIz76pXOntT/yOwCbKFQsA7lxHC4+eDuKR86PqwZHy9UzX5iwpfBZax3Erg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmVmF717;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ADF606A6A9
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ADF606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmVmF717
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329598; x=1827865598;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Qav/5djbPoWFQyUU3XDSySpS+hUriARXtUulsUoy0T8=;
  b=mmVmF717rJg6X9iKgkNNJHZf/+RunDCgTU+D4cg2V2xZJ28xpcnMTdjZ
   LWF7drAyeDQiuH6EDbvRHD0rAYH8e4EEShqGPF7znyJkvb2oW8htfLrWj
   8Upv2NXEZ/W9Cb6blUdiknFlkU3//0H3C7/RzWkB3xnzxpSqPeOaXt29S
   kOSgOF0xxG1cK7E3LyTQn0x0yxRENzkxhKmULgVSwQV0Rt/u81ufdvQk5
   FKTY6k2ChE9oeuRP2PpVHx3jF+oBwuc6MLw5fvgvDqq5Q+cuOZtXdeXhU
   A7DChllPYV9+wZS2BZuM/ThBFUEFLKckzpRuoRJ1vWXswOQp373YIBY7l
   w==;
X-CSE-ConnectionGUID: OMCPvQteTFCLdRPUI4X4tQ==
X-CSE-MsgGUID: 0pIFcmQJQ7SKMewwbHRnmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160169"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160169"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:38 -0800
X-CSE-ConnectionGUID: yjbcCTHzR5CxODM7F445Zg==
X-CSE-MsgGUID: QVBoWsfUTmKtwk3Co1NtsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554647"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:37 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: ctx-info: align structure layout to the FW
Date: Thu,  3 Dec 2026 22:28:09 +0200
Message-Id: <20261203222627.05bb536b70fb.I35e5176fc4c50dda7e46c5ae45ea6875041729a3@changeid>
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

PERIPH_SCRATCH_CTRL_CFG_S has 12 reserved bytes, which we don't have in
the equivalent iwl_prph_scratch_ctrl_cfg. Instead, we have in
iwl_prph_scratch (the container of iwl_prph_scratch_ctrl_cfg), those 12
bytes in fields that don't exist in the FW's equivalent.
Move those 12 bytes to where they belong, to match the FW's layout.

Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h b/drivers/net/wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h
index dd2ca1949735..8decff2e28fd 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h
@@ -197,6 +197,7 @@ struct iwl_prph_scratch_step_cfg {
  * @rbd_cfg: default RX queue configuration
  * @reduce_power_cfg: UEFI power reduction table
  * @step_cfg: step configuration
+ * @reserved: reserved
  */
 struct iwl_prph_scratch_ctrl_cfg {
 	struct iwl_prph_scratch_version version;
@@ -206,6 +207,7 @@ struct iwl_prph_scratch_ctrl_cfg {
 	struct iwl_prph_scratch_rbd_cfg rbd_cfg;
 	struct iwl_prph_scratch_uefi_cfg reduce_power_cfg;
 	struct iwl_prph_scratch_step_cfg step_cfg;
+	u8 reserved[12];
 } __packed; /* PERIPH_SCRATCH_CTRL_CFG_S */
 
 /**
@@ -299,15 +301,11 @@ struct iwl_context_info_dram_fseq {
  * struct iwl_prph_scratch - peripheral scratch mapping
  * @ctrl_cfg: control and configuration of prph scratch
  * @dram: firmware images addresses in DRAM
- * @fseq_override: FSEQ override parameters
- * @step_analog_params: STEP analog calibration values
  * @reserved: reserved
  */
 struct iwl_prph_scratch {
 	struct iwl_prph_scratch_ctrl_cfg ctrl_cfg;
-	__le32 fseq_override;
-	__le32 step_analog_params;
-	__le32 reserved[8];
+	__le32 reserved[7];
 	struct iwl_context_info_dram_fseq dram;
 } __packed; /* PERIPH_SCRATCH_S */
 
-- 
2.34.1

