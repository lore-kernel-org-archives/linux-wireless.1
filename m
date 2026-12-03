Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329588;
	b=zEPIqD3sd7y/UDngxacYzrstBsJHC21gs0oMwDekYMGDP7lTuEbwifVwGumM+11UFi8u
	 P1Dz357W5stFFmqtJ5iyuExvYOmD+NsRjhDBhBzl+DW98sO2ZlzHXHI2vDNhbUinp+JQA
	 vashtTiYvgLvlJqDdDXiBmJy5fzCmVL/8TqfT8aEpu6VfgD1IHFguiqtrkkmdKbFppNUT
	 GMZJNrkJ+DBumPPeo2e40sBi+2zJFtGI/2R1GBLDAnozv+qnjpQX33RBP1+9xuw4qsXzd
	 kyNTe+asPe3FY+PZ9Yeg/0oh7qjH0q5/OOTyr1cTJwkgUYhnq8eYgliHw3ZmzulDm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329588;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=zcbFQ/wc0xlcHdxugg9j6PAjl/lqDyq0V+cW4xxvsUA=;
	b=vvRIsBjXJ8KLUn9f94oLTepa5WzKwtIRy76OINx+XECRX6vclL5y3YGUInmKjze/hBP7
	 j/7yYPvplvk4J4lFh/D3hiy4U2cBhYqESCPzuF8ANN6A1IIYxCCRAOXcTWitantclD7ZZ
	 Mq978RTKXWpMtYXrHEojszuj5+i2OBmr6uOtud/hsAbPtTuZNGEa3xz6PDThHaN8PeDKl
	 Gfg9V2pPuf5FBA1RFoIhGESXj9zbz5aaFTWl/b99ADprmh4vqBN04IEsh3XdmWbF8o4Nj
	 bPTNlQsMEvqVqVrIwFHhc+WHUrdkr/xfdpNjjLfPBHUOh8nXt6I1lWBr1cv8xt2sC9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeksRQ6p;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A6E606A6B1
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A6E606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeksRQ6p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329588; x=1827865588;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zcbFQ/wc0xlcHdxugg9j6PAjl/lqDyq0V+cW4xxvsUA=;
  b=CeksRQ6ps2rTVcR7Vt1ttDOUggiVJX8Ud8STSAPLcLLBOAK6nUtOd9FS
   4BUMQnpmuJa0qa/7RC6oBqEMaGHthcH7nnHY2np6HFZj2R83+Grj8QwY9
   cEdl5qRR2Hg40RNlc/bp6/A1B4gYDirtsGqstigCv85rl5LlKZK4/Rbdv
   9hzVJUk7dNfrSHwZJ034jbIqgvA45eHV+SpRWZEPs6kyCSdXisGc6TRbP
   EdQ4O8NzT1R+POocneHNDQd5yDr7fE2y2LrFjOlWzQXJMhR4sYrsvXmTD
   giJdZ1tluDaa6/C1sZ0q3wAABTtIvkKguEanrJkDVjzIWB5CqtNoDquO5
   g==;
X-CSE-ConnectionGUID: qLck7cdkTyqu2y12I9T8Gw==
X-CSE-MsgGUID: 5Lhv3dPfQPmQ3z2AYicRcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160147"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160147"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:28 -0800
X-CSE-ConnectionGUID: cQSb7TZBRkKF9F6NS9wqXw==
X-CSE-MsgGUID: 8L5HET0TS4aihgEyzdiywQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554616"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:27 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: support mandatory external FSEQ images for SCP2 platforms
Date: Thu,  3 Dec 2026 22:28:02 +0200
Message-Id: <20261203202814.2625864-4-miriam.rachel.korenblit@intel.com>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

External FSEQ is required because SCP2/SCP2F platforms do not use a
suitable internal FSEQ image. The correct image is platform-specific
and must be supplied separately. In particular, NVL and RZL platforms
require different FSEQ images even when they share the same CNVI ID.
Read the PDGC (Platform and Device General Configuration) from BIOS and
use the PDGC to differentiate between the 2 platforms to select the
matching external FSEQ image.

Add the mandatory external FSEQ firmware capability bit. Reject firmware
that requires an external FSEQ image without advertising external FSEQ
support, or that still contains an internal FSEQ image (indicated by
either the FSEQ version TLV or the binary FSEQ version TLV).

When external FSEQ is mandatory, fail loading if the required external
image is unavailable and use the external image regardless of its
version. Preserve existing FSEQ loading behavior for non-SCP2/SCP2F
platforms.

Assisted-by: LLM
Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/file.h | 12 +++-
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c | 58 ++++++++++++++++----
 2 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/file.h b/drivers/net/wireless/intel/iwlwifi/fw/file.h
index 3a986b394dd8..4e47b593f30e 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/file.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/file.h
@@ -453,6 +453,7 @@ typedef unsigned int __bitwise iwl_ucode_tlv_capa_t;
  *	capability is obsolete since raw DSM values are accepted by default.
  * @IWL_UCODE_TLV_CAPA_NAN_SYNC_SUPPORT: Supports NAN synchronization
  * @IWL_UCODE_TLV_CAPA_ASSOC_ENC_SUPPORT: firmware supports association frame encryption
+ * @IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_MANDATORY: firmware requires an external FSEQ image
  *
  * @NUM_IWL_UCODE_TLV_CAPA: number of bits used
  */
@@ -558,6 +559,7 @@ enum iwl_ucode_tlv_capa {
 	IWL_UCODE_TLV_CAPA_FW_ACCEPTS_RAW_DSM_TABLE 	= (__force iwl_ucode_tlv_capa_t)(4 * 32 + 1),
 	IWL_UCODE_TLV_CAPA_NAN_SYNC_SUPPORT		= (__force iwl_ucode_tlv_capa_t)(4 * 32 + 2),
 	IWL_UCODE_TLV_CAPA_ASSOC_ENC_SUPPORT		= (__force iwl_ucode_tlv_capa_t)(4 * 32 + 4),
+	IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_MANDATORY	= (__force iwl_ucode_tlv_capa_t)(4 * 32 + 5),
 	NUM_IWL_UCODE_TLV_CAPA
 /*
  * This construction make both sparse (which cannot increment the previous
@@ -1072,9 +1074,15 @@ struct iwl_fw_fseq_bin_version_v1 {
 	__le32 major, minor;
 }; /* FW_TLV_FSEQ_BIN_VERSION_S */
 
+/**
+ * struct iwl_fw_fseq_bin_version - FSEQ binary version
+ * @cnvi_id: CNVI ID, with platform configuration in bit 16
+ * @cnvr_id: CNVR ID; currently always zero
+ * @major: major version
+ * @minor: minor version
+ */
 struct iwl_fw_fseq_bin_version {
-	/* rf_id is currently unused and always zero */
-	__le32 mac_id, rf_id, major, minor;
+	__le32 cnvi_id, cnvr_id, major, minor;
 }; /* FW_TLV_FSEQ_BIN_VERSION_S */
 
 static inline size_t _iwl_tlv_array_len(const struct iwl_ucode_tlv *tlv,
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index d0209ca3f8c5..b664f542c710 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -16,6 +16,7 @@
 #include "iwl-trans.h"
 #include "iwl-op-mode.h"
 #include "iwl-agn-hw.h"
+#include "fw/regulatory.h"
 #include "fw/img.h"
 #include "iwl-dbg-tlv.h"
 #include "iwl-config.h"
@@ -811,6 +812,7 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 	char buildstr[25];
 	u32 build, paging_mem_size;
 	int num_of_cpus;
+	bool internal_fseq = false;
 	bool usniffer_req = false;
 	size_t aligned_tlv_len;
 
@@ -1318,6 +1320,7 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 
 			if (tlv_len != sizeof(*fseq_ver))
 				goto invalid_tlv_len;
+			internal_fseq = true;
 			IWL_DEBUG_INFO(drv,
 				       "TLV_FW_FSEQ_VERSION: %.32s (sha1: %.20s)\n",
 				       fseq_ver->version, fseq_ver->sha1);
@@ -1334,9 +1337,11 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 				const struct iwl_fw_fseq_bin_version *fseq;
 				u32 cnvi_id = drv->trans->info.hw_cnv_id;
 				u32 mac_id = CNVI_AUX_MISC_CHIP_PROD_TYPE(cnvi_id);
+				u32 fseq_cnvi_id;
 
 				fseq = (const void *)tlv_data;
-				if (mac_id == le32_to_cpu(fseq->mac_id)) {
+				fseq_cnvi_id = le32_to_cpu(fseq->cnvi_id);
+				if (mac_id == CNVI_AUX_MISC_CHIP_PROD_TYPE(fseq_cnvi_id)) {
 					pieces->fseq_ver.major =
 						le32_to_cpu(fseq->major);
 					pieces->fseq_ver.minor =
@@ -1345,6 +1350,7 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 			} else {
 				goto invalid_tlv_len;
 			}
+			internal_fseq = true;
 			break;
 		case IWL_UCODE_TLV_FW_NUM_STATIONS:
 			if (tlv_len != sizeof(u32))
@@ -1520,6 +1526,20 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 		return -EINVAL;
 	}
 
+	if (fw_has_capa(capa, IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_MANDATORY)) {
+		if (!fw_has_capa(capa, IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_SUPPORT)) {
+			IWL_ERR(drv,
+				"firmware advertises mandatory external FSEQ without external FSEQ support\n");
+			return -EINVAL;
+		}
+
+		if (internal_fseq) {
+			IWL_ERR(drv,
+				"firmware advertises mandatory external FSEQ with internal FSEQ\n");
+			return -EINVAL;
+		}
+	}
+
 	if (len) {
 		IWL_ERR(drv, "invalid TLV after parsing: %zd\n", len);
 		iwl_print_hex_dump(drv, IWL_DL_FW, data, len);
@@ -1674,29 +1694,39 @@ static int iwl_drv_load_fseq_image(struct iwl_trans *trans, struct iwl_fw *fw,
 				   struct iwl_firmware_pieces *pieces)
 	__context_unsafe("FIXME: the CNVR_AUX_MISC_CHIP access might be broken")
 {
+	bool mandatory_fseq = fw_has_capa(&fw->ucode_capa,
+					  IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_MANDATORY);
+	u32 fseq_major = pieces->fseq_ver.major;
+	u32 fseq_minor = pieces->fseq_ver.minor;
 	struct fw_img_parsing fseq_pieces = {};
 	const struct iwl_fseq_file *fseq;
 	const struct iwl_ucode_tlv *tlv;
 	const struct firmware *fseq_fw;
-	u32 fseq_major = pieces->fseq_ver.major;
-	u32 fseq_minor = pieces->fseq_ver.minor;
 	u32 tlv_len, tlv_type, len;
 	const u8 *tlv_data, *data;
 	u32 cnvi_id, cnvr_id;
 	u32 aligned_tlv_len;
 	char filename[100];
+	u32 pdgc = 0;
 	int err;
 
-#define FSEQ_ID(v)	(CNVI_AUX_MISC_CHIP_MAC_STEP(v) << 12 | \
-			 CNVI_AUX_MISC_CHIP_PROD_TYPE(v))
+#define FSEQ_ID(v, extra)	((extra) << 16 | \
+				 CNVI_AUX_MISC_CHIP_MAC_STEP(v) << 12 | \
+				 CNVI_AUX_MISC_CHIP_PROD_TYPE(v))
 
 	cnvi_id = trans->info.hw_cnv_id;
 	cnvr_id = iwl_trans_read_prph_no_grab(trans, CNVR_AUX_MISC_CHIP);
+	/* some platforms with SC need differentiation */
+	if (trans->mac_cfg->device_family == IWL_DEVICE_FAMILY_SC)
+		iwl_bios_get_pdgc(trans, &pdgc);
 	scnprintf(filename, sizeof(filename), IWL_FSEQ_FILE,
-		  FSEQ_ID(cnvi_id), FSEQ_ID(cnvr_id));
+		  FSEQ_ID(cnvi_id, pdgc), FSEQ_ID(cnvr_id, 0));
 
-	if (firmware_request_nowarn(&fseq_fw, filename, trans->dev))
-		return 0;
+	err = mandatory_fseq ?
+		request_firmware(&fseq_fw, filename, trans->dev) :
+		firmware_request_nowarn(&fseq_fw, filename, trans->dev);
+	if (err)
+		return mandatory_fseq ? -ENOENT : 0;
 
 	if (fseq_fw->size < sizeof(*fseq)) {
 		IWL_ERR(trans, "invalid FSEQ file size\n");
@@ -1777,13 +1807,15 @@ static int iwl_drv_load_fseq_image(struct iwl_trans *trans, struct iwl_fw *fw,
 			} else if (tlv_len == sizeof(struct iwl_fw_fseq_bin_version)) {
 				u32 mac_id = CNVI_AUX_MISC_CHIP_PROD_TYPE(cnvi_id);
 				const struct iwl_fw_fseq_bin_version *ver;
+				u32 fseq_cnvi_id;
 
 				ver = (const void *)tlv_data;
-				if (mac_id != le32_to_cpu(ver->mac_id)) {
+				fseq_cnvi_id = le32_to_cpu(ver->cnvi_id);
+				if (mac_id != CNVI_AUX_MISC_CHIP_PROD_TYPE(fseq_cnvi_id)) {
 					IWL_ERR(trans,
 						"Invalid FSEQ MAC ID (0x%x vs 0x%x)\n",
 						mac_id,
-						le32_to_cpu(ver->mac_id));
+						CNVI_AUX_MISC_CHIP_PROD_TYPE(fseq_cnvi_id));
 					err = -EINVAL;
 					goto out;
 				}
@@ -1813,8 +1845,10 @@ static int iwl_drv_load_fseq_image(struct iwl_trans *trans, struct iwl_fw *fw,
 		goto out;
 	}
 
-	/* use external image if major version is different or minor is newer */
-	if (fseq_major == pieces->fseq_ver.major &&
+	/* always use the external image when it is mandatory, otherwise only
+	 * if major version differs or minor is newer
+	 */
+	if (!mandatory_fseq && fseq_major == pieces->fseq_ver.major &&
 	    fseq_minor <= pieces->fseq_ver.minor) {
 		err = 0;
 		goto out;
-- 
2.34.1

