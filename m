Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572417;
	b=ewlz7BQriPFUghgH5XxRe21d8ICo6vDgM8xi79qKdkd+s3KI9NAEQms1qN2LJmbux462
	 jvXGJE+EJEQMQ++Cqbyf+nFtmDBY7Nfb+21ttAR5iPjypaDrCQgxGWcEHlixkoG1QB+ti
	 zwMUWvC0XTrvBBisJ+Pw1milyqmBI2fSobhz0oZWycIlYbVKWvCClh5bvrtlXRSRLWEmU
	 WUulaUzBXpEulnwoikcRxxI+NIWxp54vF4Kes2zgu3eXyc/AK23Qzy89pLJugxO9/M0rZ
	 +JwnzPyLyR5YL0OrBkxa9L8Bh4aJLW+i1o1eZoOFOag74skyWLIly1exuNpepsvpanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=+1JV2vjCGY6/V9fObVI9eHRuu51tf7dqIDDCwRTqNNU=;
	b=tqH+gCTgR5ABQ3yESfEsi0pFP4NBzIzQI/hfx2pzYLNkqhGe9IoQvUcguUF8PdyiLXKY
	 HhbBpXfymYTxUbcHLHOUoPTxhpAasPeZbUNsqHoesSnEsmkUB4UcloiTDtYecH/n6nHxY
	 BpOZ1sc5wpkIOTq23tINXOiUI7QdQdoR7bRJ0uh90f8/Z9B//7sP1UU7magoJwm1Mrrq9
	 M/QSb6YQyhcUUKaz+CXmC1YGJdIIh1/8X5FepRgfcBNS6D5xiqYwYjWktr4dY8CczE1eg
	 NYK5MnyHhEezlxgr9PAZT4vc0wa26fmB6e2DnbxoYDPstvAvD5M+1ywnoipOgZ18tYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZSqiaLC;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BB1606A32F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZSqiaLC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572417; x=1828108417;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+1JV2vjCGY6/V9fObVI9eHRuu51tf7dqIDDCwRTqNNU=;
  b=kZSqiaLCD0gWqNeaTZ8ll7kZw1usJjueqy8D/u9EiK3zNkLCK+0O/Xes
   M6jmTT8LhWcofaAEnfrpc/WE+1U5nBJvcDHavAm20US7p+oi0IMXMTcmA
   ECxdtXy49/mlTEv1xeboi0H16rxNPa3H102Wd8uc8zQ0wHHeZ3uNUY4d8
   7kVhMqynrD0uz4te8++HfWITS0dvy/6x0qXqFcQcJAPcV/9Et0nPlhgA4
   KQOkQ9CWfMTWQhqt0aRDX9dYx2DfKiu6eVeOFPzX4HBTAJDv7PdOxjIT5
   kR9RkewHLf5WFVbiN4+3Ydq8IGmEeFYQP+vZiw7S+YrwcOkwV3982Ht7S
   Q==;
X-CSE-ConnectionGUID: AqmNpjKoTlCfJP3vg07YUw==
X-CSE-MsgGUID: 5GU0uLcmRN29igl016Q1Hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503065"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503065"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:37 -0800
X-CSE-ConnectionGUID: w39jpfbfTweY9ORzac6pEA==
X-CSE-MsgGUID: O4/NHEx9Q1mPt8k/tO3zPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140316"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:36 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: mld: stop supporting REDUCE_TX_POWER_CMD version 10
Date: Sun,  6 Dec 2026 17:55:11 +0200
Message-Id: <20261206175328.db6acb41adf5.I17da81d73766dff34a8a7f2e3158e6fbdb290ece@changeid>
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
mode is now core107, which uses versions 11 and 12 of
REDUCE_TX_POWER_CMD.
No supported firmware uses version 10 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/power.c    |  3 --
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 29 +++++--------------
 2 files changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/power.c b/drivers/net/wireless/intel/iwlwifi/mld/power.c
index 6fcbb1a2e8a8..f81949686af9 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/power.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/power.c
@@ -527,9 +527,6 @@ int iwl_mld_set_tx_power(struct iwl_mld *mld,
 	};
 	int len = sizeof(cmd.common) + sizeof(cmd.v12);
 
-	if (iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 10) == 10)
-		len = sizeof(cmd.common) + sizeof(cmd.v10);
-
 	if (WARN_ON(!mld_link))
 		return -ENODEV;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index e9d7a23fda3c..3907b38d726f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -155,42 +155,29 @@ iwl_mld_config_sar_concurrent_profile(struct iwl_mld *mld, int prof_a,
 	struct iwl_dev_tx_power_cmd cmd = {
 		.common.set_mode = cpu_to_le32(IWL_TX_POWER_MODE_SET_CHAINS),
 	};
-	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, REDUCE_TX_POWER_CMD, 10);
-	int num_subbands;
-	int cmd_size;
+	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, REDUCE_TX_POWER_CMD, 0);
 	int ret;
 
-	switch (cmd_ver) {
-	case 10:
-		cmd.v10.flags = cpu_to_le32(mld->fwrt.reduced_power_flags);
-		cmd_size = sizeof(cmd.common) + sizeof(cmd.v10);
-		num_subbands = IWL_NUM_SUB_BANDS_V2;
-		break;
-	case 11:
-	case 12:
-		cmd.v12.flags = cpu_to_le32(mld->fwrt.reduced_power_flags);
-		cmd_size = sizeof(cmd.common) + sizeof(cmd.v12);
-		num_subbands = IWL_NUM_SUB_BANDS_V3;
-		break;
-	default:
+	/* v11 and v12 use the same command layout */
+	if (cmd_ver != 11 && cmd_ver != 12) {
 		WARN_ONCE(1, "Bad version for REDUCE_TX_POWER_CMD: %d\n",
 			  cmd_ver);
 		return -EOPNOTSUPP;
 	}
 
+	cmd.v12.flags = cpu_to_le32(mld->fwrt.reduced_power_flags);
+
 	/* TODO: CDB - support IWL_NUM_CHAIN_TABLES_V2 */
-	/* v10 and v12 have the same position for per_chain */
-	BUILD_BUG_ON(offsetof(typeof(cmd), v12.per_chain) !=
-		     offsetof(typeof(cmd), v10.per_chain));
 	ret = iwl_sar_fill_profile(&mld->fwrt, &cmd.v12.per_chain[0][0][0],
-				   IWL_NUM_CHAIN_TABLES, num_subbands,
+				   IWL_NUM_CHAIN_TABLES, IWL_NUM_SUB_BANDS_V3,
 				   prof_a, prof_b,
 				   mld->fwrt.sar_profiles, false);
 	/* return on error or if the profile is disabled (positive number) */
 	if (ret)
 		return ret;
 
-	return iwl_mld_send_cmd_pdu(mld, REDUCE_TX_POWER_CMD, &cmd, cmd_size);
+	return iwl_mld_send_cmd_pdu(mld, REDUCE_TX_POWER_CMD, &cmd,
+				    sizeof(cmd.common) + sizeof(cmd.v12));
 }
 
 static int iwl_mld_config_sar_standalone_profile(struct iwl_mld *mld,
-- 
2.34.1

