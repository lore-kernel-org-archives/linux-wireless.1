Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540690;
	b=QTonAClzE4rEjEVpNJu0f502zZh8FwUGOYtB2PbLH0kPCKBMag8wD+2+H0QGTlR8uUSS
	 4h3vjZQbVvKSXNCt9VtlXh8rhMZM18Z7r/CpGwo+ScPYs//dj97l2mv4uQd4EXNQilgY7
	 CyI6U8jDxh0Vapj8WG8e/bfd2GiI+ufxLUcAjo0m+p8+WP6zuPpsAroaJ1VY/vsZCSjII
	 vkLTRgffomNG5FEPyw3bJHVj7DcgqskoRC5MbsaGzFVGakPGRXXYmtD8OUGEXcu6nePb4
	 ScRItowfy6FUQmOzrNDphiJ9Z/15JWTbFZ2OFvqV2btA5OIXV5zZUFCYm5sWgkPxzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=+vkP7xhhx7DjLoYe2ijAv8HI1XQUCbXTLfK26A+ldXc=;
	b=E9Hz/jMSz77eK4acRBSt+7XpQJwY1QYSpwEoBZvVj+CdCzFI+zmtqms9+gnQBfDlrtaH
	 diAs/6vqETM+vaq4ZnJAxYKBKgv6ubKlp2bxJjAvATbqr/BWfyhkuOCXSj1iyno9CQbFR
	 NCfmklyXj2+glQOHvQ3NTF0E7KaxgNhvkQq1gLH7vZRWrkMtE6sEhWZnkWWB0nVNKdd91
	 CmMANTFnoJPER4StiRD1n++2D6M3YLoc3mPqIZEgrKAntqYXau6vtDlWHQyBYRbGju4o3
	 K64kHRr+X9QqywBIzouqkgLtR7dOH8Ks5UnwdT8aJnb1Mua5tmmIaSwS2SMP+RN4VxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BF6fb+k0;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9A7606A334
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9A7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BF6fb+k0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540691; x=1829076691;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3fkQ+vh0NgzR2NJLSTWHGZhu+50W1zdoX+rissBSjqg=;
  b=BF6fb+k0lBzQAFPg9luMAJPvYshdNSZIwE5WQgJ4cO8IpCUGtWiQvW40
   mFfOBtj8riqcKw+1u3PAkXyustT8XYj5rZwJ+C5G9nGR+ZErABdqehcWM
   ETRyFPIibos4oZWWIzVdOMFWZEkGXckeO3Wan6QaKMrWmmHJ6Gwa6Tdir
   feIhV/13Sl8U5W3WdvkmKLqNTmYgPk2QRf+WiJqcqyt12s1ZJZYcNJBdb
   0H/nK2OCI+SKGWUtfi9sbDxRDcORpHvMTGnsPNBgnrYWwXzm5y3k8C6CC
   e6qZ1uqke9fc9u6c5oWTSra3o6likB3qFTwh/nZZmaefRsyEtLAp4TWeV
   w==;
X-CSE-ConnectionGUID: rVYJaLglS4q1f2do2hrL4A==
X-CSE-MsgGUID: aXEh6k4LSgKz7+6gCPiWTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813879"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813879"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:31 -0800
X-CSE-ConnectionGUID: qgJmv28USLar7MPw93eJxw==
X-CSE-MsgGUID: 11hkz0WWTb2ync0OSRphKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305910"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:29 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Avinash Bhatt <avinash.bhatt@intel.com>
Subject: [PATCH iwlwifi-next 08/14] wifi: iwlwifi: regulatory: add LARI config v16 support
Date: Thu, 17 Dec 2026 22:53:00 +0200
Message-Id: <20261217225050.b8e6a5a68e43.I6046b5a09ed2783743e70531437aec6c8dc65fa5@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

From: Avinash Bhatt <avinash.bhatt@intel.com>

Firmware API v16 of LARI_CONFIG_CHANGE replaces the config bitmap with
the raw DSM function 1 value and appends config_override_mask and
config_override_bitmap for host overrides of BIOS values.

Add the new fields to the command definition and send the raw DSM 1
value for v16. We currently don't use the overrides, so the firmware
uses the BIOS values.

Signed-off-by: Avinash Bhatt <avinash.bhatt@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/nvm-reg.h   | 20 +++++++++++--
 .../wireless/intel/iwlwifi/mld/regulatory.c   | 28 +++++++++++++++----
 2 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/nvm-reg.h b/drivers/net/wireless/intel/iwlwifi/fw/api/nvm-reg.h
index 47fe1dc9d835..4a026b6bd174 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/nvm-reg.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/nvm-reg.h
@@ -687,7 +687,10 @@ struct iwl_lari_config_change_cmd_v8 {
 /**
  * struct iwl_lari_config_change_cmd - change LARI configuration
  * @config_bitmap: Bitmap of the config commands. Each bit will trigger a
- *	different predefined FW config operation.
+ *	different predefined FW config operation. Up to version 15.
+ * @oem_config_dsm1_bitmap: Bitmap of ETSI SRD channels state. Since
+ *	version 16. 0: active, 1: passive, 2: disabled.
+ * @reserved1: reserved
  * @oem_uhb_allow_bitmap: Bitmap of UHB enabled MCC sets.
  * @oem_11ax_allow_bitmap: Bitmap of 11ax allowed MCCs. There are two bits
  *	per country, one to indicate whether to override and the other to
@@ -726,9 +729,18 @@ struct iwl_lari_config_change_cmd_v8 {
  * @reserved: reserved
  * @oem_supported_dsm_bitmap: DSM function 0 bitmap describing supported
  *	DSM function indices
+ * @config_override_mask: host overrides of BIOS values. Currently not used.
+ * @config_override_bitmap: values of the host overrides. Currently not used.
  */
 struct iwl_lari_config_change_cmd {
-	__le32 config_bitmap;
+	union {
+		__le32 config_bitmap;
+		/* since version 16 */
+		struct {
+			u8 oem_config_dsm1_bitmap;
+			u8 reserved1[3];
+		} __packed;
+	};
 	__le32 oem_uhb_allow_bitmap;
 	__le32 oem_11ax_allow_bitmap;
 	__le32 oem_unii4_allow_bitmap;
@@ -751,11 +763,15 @@ struct iwl_lari_config_change_cmd {
 	__le32 reserved[10];
 	/* since version 15 */
 	__le32 oem_supported_dsm_bitmap;
+	/* All the below are since version 16 */
+	__le32 config_override_mask;
+	__le32 config_override_bitmap;
 } __packed;
 /* LARI_CHANGE_CONF_CMD_S_VER_12
  * LARI_CHANGE_CONF_CMD_S_VER_13
  * LARI_CHANGE_CONF_CMD_S_VER_14
  * LARI_CHANGE_CONF_CMD_S_VER_15
+ * LARI_CHANGE_CONF_CMD_S_VER_16
  */
 
 /* Activate UNII-1 (5.2GHz) for World Wide */
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
index 6f7e9f5d9f04..1db56b4998d7 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/regulatory.c
@@ -15,8 +15,11 @@
 static ssize_t iwl_mld_get_lari_config_cmd_size(u8 cmd_ver)
 {
 	switch (cmd_ver) {
-	case 15:
+	case 16:
 		return sizeof(struct iwl_lari_config_change_cmd);
+	case 15:
+		return offsetof(struct iwl_lari_config_change_cmd,
+				config_override_mask);
 	case 14:
 		return offsetof(struct iwl_lari_config_change_cmd,
 				oem_supported_dsm_bitmap);
@@ -328,9 +331,7 @@ static __le32 iwl_mld_get_lari_config_bitmap(struct iwl_fw_runtime *fwrt)
 void iwl_mld_configure_lari(struct iwl_mld *mld)
 {
 	struct iwl_fw_runtime *fwrt = &mld->fwrt;
-	struct iwl_lari_config_change_cmd cmd = {
-		.config_bitmap = iwl_mld_get_lari_config_bitmap(fwrt),
-	};
+	struct iwl_lari_config_change_cmd cmd = {};
 	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw,
 					   WIDE_ID(REGULATORY_AND_NVM_GROUP,
 						   LARI_CONFIG_CHANGE), 0);
@@ -341,6 +342,14 @@ void iwl_mld_configure_lari(struct iwl_mld *mld)
 	if (cmd_len < 0)
 		return;
 
+	if (cmd_ver >= 16) {
+		ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_DISABLE_SRD, &value);
+		if (!ret)
+			cmd.oem_config_dsm1_bitmap = value;
+	} else {
+		cmd.config_bitmap = iwl_mld_get_lari_config_bitmap(fwrt);
+	}
+
 	ret = iwl_bios_get_dsm(fwrt, DSM_FUNC_11AX_ENABLEMENT, &value);
 	if (!ret)
 		cmd.oem_11ax_allow_bitmap = cpu_to_le32(value);
@@ -416,9 +425,16 @@ void iwl_mld_configure_lari(struct iwl_mld *mld)
 	cmd.bios_hdr.table_source = fwrt->dsm_source;
 	cmd.bios_hdr.table_revision = fwrt->dsm_revision;
 
+	if (cmd_ver >= 16)
+		IWL_DEBUG_RADIO(mld,
+				"sending LARI_CONFIG_CHANGE, oem_config_dsm1_bitmap=0x%x\n",
+				cmd.oem_config_dsm1_bitmap);
+	else
+		IWL_DEBUG_RADIO(mld,
+				"sending LARI_CONFIG_CHANGE, config_bitmap=0x%x\n",
+				le32_to_cpu(cmd.config_bitmap));
 	IWL_DEBUG_RADIO(mld,
-			"sending LARI_CONFIG_CHANGE, config_bitmap=0x%x, oem_11ax_allow_bitmap=0x%x\n",
-			le32_to_cpu(cmd.config_bitmap),
+			"sending LARI_CONFIG_CHANGE, oem_11ax_allow_bitmap=0x%x\n",
 			le32_to_cpu(cmd.oem_11ax_allow_bitmap));
 	IWL_DEBUG_RADIO(mld,
 			"sending LARI_CONFIG_CHANGE, oem_unii4_allow_bitmap=0x%x, chan_state_active_bitmap=0x%x\n",
-- 
2.34.1

