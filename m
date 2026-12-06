Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572424;
	b=Uo4Wt8SXzeY6ALfQcrBMxWssNI+5zOUNMWUet1Os76uH0NUcy+fWF0KaeZ9FoxaaqCfh
	 2O/lcK+29n2t9AOxhWkiJ2NWKl72KGXU2ba/I5wjpurOrmf1Uxsboy3iJ7IwCWT7T4zvH
	 Z4aDaKCzCKLdU2FbwjVRnCP+FqnALUwT9gmZbt9Pb1ZpKwn7uSxpq1O8pNtQhVX2UDzgI
	 mttFB9YkO4yp7G86Yb/wO//sk7haGdvRnlYBv0bwksnV3/ZxmQVpNLYu/qd04AwIn9/U6
	 0nkhDl5ORO0URGR2ygkWtvok84SZFa39MtmZzvgNS/IlYtPGvzMNYtCizhLqDm53StQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572424;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=WR9ObHfwiL4rmqaCooWXQAZly1s0yEQIGN194qTTw7A=;
	b=IRhDVmwOUt8uEg3sXlBn1eD+r2Y65o9qG18DFD6WmVdDLqA7MGido53faCRN837y0L2C
	 XupO+jRFbMw3Kr/54YLkrHS/0PkF26AkWOp0QvqJzH6LN5Sugs9Xr0ZK/caysSNOWj4k7
	 4/14zlR5rf4RNy4nBH7V0/IyqbLd0EIjsDOVuChgdBqmIsVBk7ouzW143tVajKI6lNOL0
	 jTMrKrVmsA2IFYo2tKNUOHD2Z9xqpBfFKq/0a5wcne4rbcktKAcVfyDu0Y7+JwVVJsnN5
	 L7iDw6Lb1n57TRLgR0JVMXsBV44CUGQgOWs/bkCxPTFkxpMV4DZ5GGG0gijkoJRVXHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UhE/l6Ty";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A46B606A326
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A46B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UhE/l6Ty
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572424; x=1828108424;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WR9ObHfwiL4rmqaCooWXQAZly1s0yEQIGN194qTTw7A=;
  b=UhE/l6TyUtvMoslzAYY6CfTvQQKP2TdiTUOM++W9g7rEmIMqkg/aOdjy
   +gUDqAweqHvtnwLa8jLINTt8DVOleEG6z42NQIf77f7udUI8rjePdzj2v
   gV/IGQDjVcuLqZBmN/hIS4LLNCPHkNkLk7sDN1OMmE4Yn10kEvNgmmeM5
   XspveN4GTqcMTGDmIISPAA88Fm5yziEc5TsquNo7B3ZgWoDeTnJQsROav
   IE+eYA/37at01kH6zrYriUKb3J6c0XsYSOf+DUSDiLt7hJjitaXJ+SX+5
   WQvZl/AMAE29bk0gbep7jujSaGdYoDoAfSPwWNXNoOBWiWFLeoxQXDtlD
   w==;
X-CSE-ConnectionGUID: SCvpQJ2zRxKR7bNO2VMIMQ==
X-CSE-MsgGUID: 7ZsH/rodQX2oYCgpugM/tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503076"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503076"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:44 -0800
X-CSE-ConnectionGUID: TAczjqWHSn6j+GApACz1xw==
X-CSE-MsgGUID: ZA5Dcau5SMCTrbC1HGzovQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140351"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:43 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 14/15] wifi: iwlwifi: mld: stop supporting PER_PLATFORM_ANT_GAIN_CMD version 7
Date: Sun,  6 Dec 2026 17:55:17 +0200
Message-Id: <20261206175328.4f7827e6caaa.Icb1d6d53672f5e28f0479b106e480149bd1a98a8@changeid>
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
mode is now core107, which uses version 8 of PER_PLATFORM_ANT_GAIN_CMD.
No supported firmware uses version 7 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 68 ++++---------------
 1 file changed, 15 insertions(+), 53 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index 185fd40f9de3..b01b2dd2edb4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -256,25 +256,15 @@ static int iwl_mld_ppag_send_cmd(struct iwl_mld *mld)
 {
 	struct iwl_fw_runtime *fwrt = &mld->fwrt;
 	union iwl_ppag_table_cmd cmd = {
-		/* v7 and v8 have the same layout for the ppag_config_info */
 		.v8.ppag_config_info.hdr.table_source = fwrt->ppag_bios_source,
 		.v8.ppag_config_info.hdr.table_revision = fwrt->ppag_bios_rev,
 		.v8.ppag_config_info.value = cpu_to_le32(fwrt->ppag_flags),
 	};
 	u32 cmd_id = WIDE_ID(PHY_OPS_GROUP, PER_PLATFORM_ANT_GAIN_CMD);
-	int cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 1);
-	int cmd_len = sizeof(cmd.v8);
+	enum bios_source bios_source = fwrt->ppag_bios_source;
 	u8 cmd_bios_rev;
 	int ret;
 
-	BUILD_BUG_ON(offsetof(typeof(cmd), v8.ppag_config_info.hdr) !=
-		     offsetof(typeof(cmd), v7.ppag_config_info.hdr));
-	BUILD_BUG_ON(offsetof(typeof(cmd), v8.gain) !=
-		     offsetof(typeof(cmd), v7.gain));
-
-	BUILD_BUG_ON(ARRAY_SIZE(cmd.v7.gain) > ARRAY_SIZE(fwrt->ppag_chains));
-	BUILD_BUG_ON(ARRAY_SIZE(cmd.v7.gain[0]) >
-		     ARRAY_SIZE(fwrt->ppag_chains[0].subbands));
 	BUILD_BUG_ON(ARRAY_SIZE(cmd.v8.gain) > ARRAY_SIZE(fwrt->ppag_chains));
 	BUILD_BUG_ON(ARRAY_SIZE(cmd.v8.gain[0]) >
 		     ARRAY_SIZE(fwrt->ppag_chains[0].subbands));
@@ -283,49 +273,21 @@ static int iwl_mld_ppag_send_cmd(struct iwl_mld *mld)
 			"PPAG MODE bits going to be sent: %d\n",
 			fwrt->ppag_flags);
 
-	/* Since ver 7 will be deprecated at some point, don't bother making
-	 * this code generic for both ver 7 and ver 8: duplicate the code.
-	 */
-	if (cmd_ver == 7) {
-		for (int chain = 0; chain < ARRAY_SIZE(cmd.v7.gain); chain++) {
-			for (int subband = 0;
-			     subband < ARRAY_SIZE(cmd.v7.gain[0]);
-			     subband++) {
-				cmd.v7.gain[chain][subband] =
-					fwrt->ppag_chains[chain].subbands[subband];
-				IWL_DEBUG_RADIO(fwrt,
-						"PPAG table: chain[%d] band[%d]: gain = %d\n",
-						chain, subband,
-						cmd.v7.gain[chain][subband]);
-			}
+	for (int chain = 0; chain < ARRAY_SIZE(cmd.v8.gain); chain++) {
+		for (int subband = 0;
+		     subband < ARRAY_SIZE(cmd.v8.gain[0]);
+		     subband++) {
+			cmd.v8.gain[chain][subband] =
+				fwrt->ppag_chains[chain].subbands[subband];
+			IWL_DEBUG_RADIO(fwrt,
+					"PPAG table: chain[%d] band[%d]: gain = %d\n",
+					chain, subband,
+					cmd.v8.gain[chain][subband]);
 		}
-		cmd_len = sizeof(cmd.v7);
-		cmd_bios_rev =
-			iwl_fw_lookup_cmd_bios_supported_revision(fwrt->fw,
-								  fwrt->ppag_bios_source,
-								  cmd_id, 4);
-	} else if (cmd_ver == 8) {
-		for (int chain = 0; chain < ARRAY_SIZE(cmd.v8.gain); chain++) {
-			for (int subband = 0;
-			     subband < ARRAY_SIZE(cmd.v8.gain[0]);
-			     subband++) {
-				cmd.v8.gain[chain][subband] =
-					fwrt->ppag_chains[chain].subbands[subband];
-				IWL_DEBUG_RADIO(fwrt,
-						"PPAG table: chain[%d] band[%d]: gain = %d\n",
-						chain, subband,
-						cmd.v8.gain[chain][subband]);
-			}
-		}
-		cmd_bios_rev =
-			iwl_fw_lookup_cmd_bios_supported_revision(fwrt->fw,
-								  fwrt->ppag_bios_source,
-								  cmd_id, 5);
-	} else {
-		WARN(1, "Bad version for PER_PLATFORM_ANT_GAIN_CMD %d\n",
-		     cmd_ver);
-		return -EINVAL;
 	}
+	cmd_bios_rev =
+		iwl_fw_lookup_cmd_bios_supported_revision(fwrt->fw, bios_source,
+							  cmd_id, 5);
 
 	if (cmd_bios_rev < fwrt->ppag_bios_rev) {
 		IWL_ERR(mld,
@@ -335,7 +297,7 @@ static int iwl_mld_ppag_send_cmd(struct iwl_mld *mld)
 	}
 
 	IWL_DEBUG_RADIO(mld, "Sending PER_PLATFORM_ANT_GAIN_CMD\n");
-	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, &cmd, cmd_len);
+	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, &cmd, sizeof(cmd.v8));
 	if (ret < 0)
 		IWL_ERR(mld, "failed to send PER_PLATFORM_ANT_GAIN_CMD (%d)\n",
 			ret);
-- 
2.34.1

