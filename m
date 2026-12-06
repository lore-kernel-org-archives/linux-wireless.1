Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572423;
	b=eU14KPk8GaEebzmsDqe/FBOi56KpxjqSlspgEIZAZS9DQYQ22sA0xj+D8DKwTKmAQbD0
	 FaNToufnXRKg5cuEgyCKzuKmAXhTwEF+aagic0QJP0aAPz5rpXNqy+HcGSCKUlPd511LU
	 Vza0J3lXguLH7eEGSU5831AY8NQxfHsf3ROYA+MU8pdkCUadtn/bEQmHfD/4icX0I1Ndo
	 u9tG06WmGPvAEdXrSPGO1aq6JkWEhLGIPQiz/nT/X9RctEFGPnq+7U4X9B4/V9j+8CJYL
	 KSl6AGKYBxhBuTgaknVFsx8pqpNuH+4iQTa4TjmBePCTLnZ63nB4L2p/brlU8DjUeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=HAS5iKXDReZT2lHEtkIA4vLtAdBkwkQT2NVDx//WXkE=;
	b=vwzn2jD+f8e6UpojltTP4UbkVIrtDuZHlS66Q3lRC2j65os8VPbPvOsb+Uqm1gI6oCYB
	 +kAVbqfrGIrti4aOsVwG8S/Jn9O3Del6WDfaU0bGk4dgOJc3x9jUpTEceu0wctJOL6mAT
	 Xjz2wXKYH1YPv44GD/hAGmUPwuhG3UIdZhN+QoLidkCIqC79F7fs6n6JKsxug10Z1bGtU
	 FER+sRnjAYMaDzCBEhzOoVGMnkUEvLj8XITkgqilzQxYqlh0T2VSKUx6qngDoDUtXGEkw
	 5DGNXlJuCw1g49/b67S/6bpgEmLOw7pIF560apdS66r9/Io2ssiqxcIKvRCuvmYCfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKkW1J+E;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340DF606A32F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKkW1J+E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572423; x=1828108423;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HAS5iKXDReZT2lHEtkIA4vLtAdBkwkQT2NVDx//WXkE=;
  b=LKkW1J+Ek2BcgBV8AMqpbazttbDLOU0gUFY44edhovAYIraGWorjE7nJ
   8AC18nkVG2AqtP8AqIe9WjbIYwYfrdUePzjMbHG0OtFDtfXuK13JSXIhZ
   qs9/+RLoy/qFtEEn6hdMWlqxiX8PB6l5NhXpRJPJiHusqfWEvK8T2McW7
   bmdTNwiz8PwzL4jTUj6fRHyKGZfZV0Fulob23EM3Wd6Tnxv3ryzSf3bRc
   4GpGo96GXCRZzHLVE492nzaWtfTMLtDV2oNPZKgF6+oKFFkts+qVd5ehe
   BNBcvqg0fegVyA88RUqpY6N7TfMPaITPc1FNOXcxDZNFH6Edkm7gvk53O
   Q==;
X-CSE-ConnectionGUID: gSjRpNxbQE+DPQkOK5Ih3Q==
X-CSE-MsgGUID: 6H7GXfDqQT62ow3gcW2eVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503074"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503074"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:43 -0800
X-CSE-ConnectionGUID: yXg/s4OgSWmQAVNI56p4TQ==
X-CSE-MsgGUID: QCUhKIfLSHKq1E2rXB5kwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140344"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:42 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: mld: stop supporting PER_CHAIN_LIMIT_OFFSET_CMD version 5
Date: Sun,  6 Dec 2026 17:55:16 +0200
Message-Id: <20261206175328.f2882e3e05bf.I352436d1dd9598de38c6523a00913b8405fda389@changeid>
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
mode is now core107, which uses version 6 of PER_CHAIN_LIMIT_OFFSET_CMD.
No supported firmware uses version 5 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 33 ++++---------------
 1 file changed, 6 insertions(+), 27 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index 3907b38d726f..185fd40f9de3 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -107,37 +107,16 @@ void iwl_mld_get_bios_tables(struct iwl_mld *mld)
 static int iwl_mld_geo_sar_init(struct iwl_mld *mld)
 {
 	u32 cmd_id = WIDE_ID(PHY_OPS_GROUP, PER_CHAIN_LIMIT_OFFSET_CMD);
-	/* Only set to South Korea if the table revision is 1 */
-	u8 sk = mld->fwrt.geo_rev == 1 ? 1 : 0;
 	union iwl_geo_tx_power_profiles_cmd cmd = {
-		.v5.ops = cpu_to_le32(IWL_PER_CHAIN_OFFSET_SET_TABLES),
+		.v6.ops = cpu_to_le32(IWL_PER_CHAIN_OFFSET_SET_TABLES),
+		.v6.bios_hdr.table_revision = mld->fwrt.geo_rev,
+		.v6.bios_hdr.table_source = mld->fwrt.geo_bios_source,
 	};
-	u32 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 0);
-	int n_subbands;
-	int cmd_size;
 	int ret;
 
-	switch (cmd_ver) {
-	case 5:
-		n_subbands = ARRAY_SIZE(cmd.v5.table[0]);
-		cmd.v5.table_revision = cpu_to_le32(sk);
-		cmd_size = sizeof(cmd.v5);
-		break;
-	case 6:
-		n_subbands = ARRAY_SIZE(cmd.v6.table[0]);
-		cmd.v6.bios_hdr.table_revision = mld->fwrt.geo_rev;
-		cmd.v6.bios_hdr.table_source = mld->fwrt.geo_bios_source;
-		cmd_size = sizeof(cmd.v6);
-		break;
-	default:
-		WARN(false, "unsupported version: %d", cmd_ver);
-		return -EINVAL;
-	}
-
-	BUILD_BUG_ON(offsetof(typeof(cmd), v6.table) !=
-		     offsetof(typeof(cmd), v5.table));
 	ret = iwl_sar_geo_fill_table(&mld->fwrt, &cmd.v6.table[0][0],
-				     n_subbands, BIOS_GEO_MAX_PROFILE_NUM);
+				     ARRAY_SIZE(cmd.v6.table[0]),
+				     BIOS_GEO_MAX_PROFILE_NUM);
 
 	/* It is a valid scenario to not support SAR, or miss wgds table,
 	 * but in that case there is no need to send the command.
@@ -145,7 +124,7 @@ static int iwl_mld_geo_sar_init(struct iwl_mld *mld)
 	if (ret)
 		return 0;
 
-	return iwl_mld_send_cmd_pdu(mld, cmd_id, &cmd, cmd_size);
+	return iwl_mld_send_cmd_pdu(mld, cmd_id, &cmd, sizeof(cmd.v6));
 }
 
 static int
-- 
2.34.1

