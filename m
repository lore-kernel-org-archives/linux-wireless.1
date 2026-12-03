Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329600;
	b=QkLo9DXz+OWijhUIdmM9VgkXXUmW6HsvmChkzWBvQbktj/AzdU6ZHx0vg4BK1nj4nKVS
	 XiII++pqnwmCIteuGo84nSf7JM/WB6t31x/zlCvstYGfiZ3/gNtsk0kcuX09NJ2OeMmNA
	 ic+++vzQ3mt/pACge16JNIVrUHBFGRqFesoC7eUvDe7LZbuqN11z9L36+Fno/vrxMpgFt
	 z+LtJ0Sd25jYT5jID7rMt3/riUjdKpyRNHUCIn1s+zbgZXG3YvmPgJg5wC3s73LCkp96O
	 YG3Ba8M+Dpt1f68WjoRFyoH9k9JTT98V7SpgrXKJoUEPXdVXwDMOPvdY69yP87dYvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=1F/S7KrDsIXPDRVYBzRsKtxDUmax3zrpAPD/IZLVlVQ=;
	b=fkYh5wCag5pd1/5A/44nv3b9vhOMfeRud/z62NGoo99QuxYt/8pCoTuqOwXLEtsiSFc0
	 abNkjyui7LibHwNMPwDHBu8rtNitqPz1l9lWaCP7001xgJBHFjsHsorcSCNNFZTI82zjN
	 4Drso6jsgiC34bVk4+bkSg//XE17Fk1FCJo9bGbA0RMFE6mrfY0wG/4b2fGI19E9F0wdu
	 OqqdvOQL6EayS9u7byudRVPZIAgIbxPTiwUCvvIeskKyNDCPPMbwfxYMMF3ps0y0dp/5B
	 LDXGvm0LrmXgzIgAUGAguDnSUWuwigQdargrMW4nWe01sb/hiCFcjuDBMMNRAlIsPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ntA3Ww+p;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5DC606A683
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ntA3Ww+p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329601; x=1827865601;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1F/S7KrDsIXPDRVYBzRsKtxDUmax3zrpAPD/IZLVlVQ=;
  b=ntA3Ww+pmPCkaTZh/JC+utkHVnD6Fa5ORfG1/W5PgVFfwv1u8ZO7h2Dt
   /pv7v5XErLgiZJ3XX3QrxD7j9yuHiBJ7BMeH8pflaAqLN1PD1T+VFPWir
   +C084ag8ioiPrRVF2OTqs7pnD+7OlkXdk3T8NFcbkKk9i53VCB+Uimr/+
   pMKUBlQ6hLWaD5zeWD+oXT7/fsFfAfs643Co6Ck+xVRrLDWyQ1x0bkvEK
   C+D4bgPsmKpFuU5N9CiK8Z/b1GEDcjS8j2Qo/TDVEbETVQ2NomeYAHq4l
   blSPN93djCrmm8Ze1lPr7GQF6AuOIzH5hr9wHCDCqOFWLccKn+E4twy0d
   Q==;
X-CSE-ConnectionGUID: UNS0glM7TA20QnA+LwlPMQ==
X-CSE-MsgGUID: fQu2zmwNR2WJV4ijXABziA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160173"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160173"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:41 -0800
X-CSE-ConnectionGUID: 1e1kppRMQDqYZkoLpS9aOw==
X-CSE-MsgGUID: IK00VBCtRIakdmXMQld6JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554654"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:40 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: dbg: apply the debug config only when the FW isn't running
Date: Thu,  3 Dec 2026 22:28:11 +0200
Message-Id: <20261203222627.c758ccedd1d8.I2376118dfbadee666a018870bf8b8fe1ae743980@changeid>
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

iwl_dbg_tlv_apply_config writes device registers and memory.
The FW protects those while it's running, and opens them to the
host only on assert, so that the driver can continue the debug recording
after it collected the dump. The FW's default TLVs use it only the EARLY,
FW_ASSERT and FW_HW_ERROR time points accordingly.

Apply the configuration only at those time points, and reject such TLVs
for any other timepoint.

Assisted-by: LLM
Fixes: e2d53d10ef66 ("iwlwifi: yoyo: Avoid using dram data if allocation failed")
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index 6636c21f3704..53aa1e09ac28 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -317,8 +317,9 @@ static int iwl_dbg_tlv_config_set(struct iwl_trans *trans,
 	tp = le32_to_cpu(conf_set->time_point);
 	type = le32_to_cpu(conf_set->set_type);
 
-	if (tp <= IWL_FW_INI_TIME_POINT_INVALID ||
-	    tp >= IWL_FW_INI_TIME_POINT_NUM) {
+	if (tp != IWL_FW_INI_TIME_POINT_EARLY &&
+	    tp != IWL_FW_INI_TIME_POINT_FW_ASSERT &&
+	    tp != IWL_FW_INI_TIME_POINT_FW_HW_ERROR) {
 		IWL_DEBUG_FW(trans,
 			     "WRT: Invalid time point %u for config set TLV\n", tp);
 		return -EINVAL;
@@ -1426,7 +1427,6 @@ void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
 		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
 				       NULL);
-		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	case IWL_FW_INI_TIME_POINT_PERIODIC:
 		iwl_dbg_tlv_set_periodic_trigs(fwrt);
@@ -1438,13 +1438,19 @@ void _iwl_dbg_tlv_time_point(struct iwl_fw_runtime *fwrt,
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
 		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
 				       iwl_dbg_tlv_check_fw_pkt);
+		break;
+	case IWL_FW_INI_TIME_POINT_FW_ASSERT:
+	case IWL_FW_INI_TIME_POINT_FW_HW_ERROR:
+		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
+		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
+				       NULL);
+		/* the FW is halted, so its registers may be written */
 		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	default:
 		iwl_dbg_tlv_send_hcmds(fwrt, hcmd_list);
 		iwl_dbg_tlv_tp_trigger(fwrt, sync_dump, trig_list, tp_data,
 				       NULL);
-		iwl_dbg_tlv_apply_config(fwrt, conf_list);
 		break;
 	}
 }
-- 
2.34.1

