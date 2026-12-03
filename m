Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329587;
	b=P4ZGhnxd4hi7Ft/zNVaVlfZ7SKXGppwKsoQumzrJ7aqT/VNPs1QaHFBsjQoYuPdeDbsI
	 KfWGqTguus7lKYMZcadgOcDkFDVEltyU7CTlut9N6nOmX1oiOUYhn8nfQ45yltXtffdtl
	 cxBFwzLZOTfSCIt4sE6n2ZkNYQNvSDxUL26IqrX9b+H4UdfoEMvLGRTk5eNLLu7id/uxX
	 FL51a++xcxLLH6SL11FVaKle9gANaIT+Z3/F+7MJ/xqYnyz36A176mzY+nw2ra06aqw1d
	 etoQSsaHoXMsf1SoUKvCZZa3f/joDyrNmdZbJ012MEobusrwhqOiiRU/Qsz/2PXTTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=deNF0YPDegooqr1NxTSKkhaSL+nr4geaUj6xPYSbPIQ=;
	b=Cm/RxuEZeKVY65+h+uw1uXsyFoZICP5nwYZBNHEet98lnSplstB4fop51p6p/5h6c1nT
	 x33pI6DfPOwsRvsVU2S6xB1AlCBVXP/9j9BiKKb+EJPLQSF2QtuFcQmswrL9lRC+LEToD
	 dvqfanNxcBc6qQjW8R7afQwa8WlG/wlTL44xmU7amN5jgTLOF4erWTmNHtxC/yjquEI4k
	 4SGXVnrwFdftm73pXfk9vaRbRbVSdjMf4TVANkJp5Ed6vQ3ZdO6ori+ZztQsbM64fv5fP
	 7xHpnXkqgqemkhqAZocO0911UVh7VePQ/y9i4TWy7U+CEWRtemkGgj1dDy0el/VCRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P/XvyFl2";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89503606A6A7
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89503606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/XvyFl2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329587; x=1827865587;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=deNF0YPDegooqr1NxTSKkhaSL+nr4geaUj6xPYSbPIQ=;
  b=P/XvyFl28p3q1uK2ESLEyfgkAR/pT1lT9isiQUULZ5VneyQjrh0PmANQ
   K+9WeFSF/uG58hdRX4kk25lPEZAp5jypxp7kzbyOUQNQ9WiEP1JE+h4ab
   wnCiuNsS4xjazoEK50BsrDbVZaUCxmz2jxppSo3NuWp56tJtRgv1dVS02
   cE3vRbHeRRGfaoqFinaxOX5/18+48vPaqWgzbr1/YnnObHIYjdJoByPYT
   cP7HIvZBPez2fPOAQvIF/WA9FV+6jRpNV63k/un3DcOseBh3srg2aJJfz
   HsSYOHv5PyKpjLmvn7kOweh6gKllTyt04pVnwz6WPkfWBdyOr2PKQ2dlJ
   w==;
X-CSE-ConnectionGUID: WlUlVRKSTJ+VxHgHcmGeEw==
X-CSE-MsgGUID: kOnVmm5ISiS7HO7jzMNjzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160145"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160145"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:27 -0800
X-CSE-ConnectionGUID: 0zDNnargSZGvnxixWV2Rfw==
X-CSE-MsgGUID: ASqGdDwkT4O9S9FNBr4fFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554613"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:25 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: load external FSEQ if present/needed
Date: Thu,  3 Dec 2026 22:28:01 +0200
Message-Id: <20261203202814.2625864-3-miriam.rachel.korenblit@intel.com>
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

From: Johannes Berg <johannes.berg@intel.com>

The FSEQ image is in parts run on and in parts used for talking
to the TOP, a HW component shared between Bluetooth and WiFi,
and thus compatible versions are needed. On older hardware this
was done by never changing any APIs, but with more BT features
that's no longer going to be feasible.

Therefore, there's now a need to load an external FSEQ image
file that contains BT and WiFi portions, and is combined with
the identical versions. It will be used instead of an internal
FSEQ image (built into the regular firmware image) whenever it
has a different major version, or the same major version with
a newer minor version.

Support both versions of the FSEQ binary version TLV. For the
newer one, which carries a MAC ID, only take the version that
matches the device's MAC ID from the firmware file, and reject
an external FSEQ image whose MAC ID doesn't match.

This image is provided to the device, where firmware can load
it, via the context info, which is extended with new section
pointers for it.

Assisted-by: GitHubCopilot:GPT-5.3-Codex
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/img.h   |   5 +
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c  | 198 ++++++++++++++++++
 .../net/wireless/intel/iwlwifi/iwl-trans.h    |   5 +
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   1 +
 .../intel/iwlwifi/pcie/ctxt-info-v2.c         |  75 ++++++-
 .../wireless/intel/iwlwifi/pcie/internal.h    |   9 +
 6 files changed, 292 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/img.h b/drivers/net/wireless/intel/iwlwifi/fw/img.h
index 95b45a253641..35ffa8bb806b 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/img.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/img.h
@@ -218,6 +218,11 @@ struct iwl_fw {
 	size_t iml_len;
 	u8 *iml;
 
+	/**
+	 * @fseq: external FSEQ image, if loaded
+	 */
+	struct fw_img fseq;
+
 	struct iwl_ucode_capabilities ucode_capa;
 	bool enhance_sensitivity_table;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index 0982e60842b1..d0209ca3f8c5 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -20,6 +20,7 @@
 #include "iwl-dbg-tlv.h"
 #include "iwl-config.h"
 #include "iwl-modparams.h"
+#include "iwl-prph.h"
 #include "fw/api/alive.h"
 #include "fw/api/mac.h"
 #include "fw/api/mac-cfg.h"
@@ -143,6 +144,7 @@ static void iwl_dealloc_ucode(struct iwl_drv *drv)
 
 	for (i = 0; i < IWL_UCODE_TYPE_MAX; i++)
 		iwl_free_fw_img(drv, drv->fw.img + i);
+	iwl_free_fw_img(drv, &drv->fw.fseq);
 
 	/* clear the data for the aborted load case */
 	memset(&drv->fw, 0, sizeof(drv->fw));
@@ -429,6 +431,9 @@ struct iwl_firmware_pieces {
 	size_t dbg_trigger_tlv_len[FW_DBG_TRIGGER_MAX];
 	struct iwl_fw_dbg_mem_seg_tlv *dbg_mem_tlv;
 	size_t n_mem_tlv;
+	struct {
+		u32 major, minor;
+	} fseq_ver;
 };
 
 static void alloc_sec_data(struct iwl_firmware_pieces *pieces,
@@ -1318,6 +1323,29 @@ static int iwl_parse_tlv_firmware(struct iwl_drv *drv,
 				       fseq_ver->version, fseq_ver->sha1);
 			}
 			break;
+		case IWL_UCODE_TLV_FSEQ_BIN_VERSION:
+			if (tlv_len == sizeof(struct iwl_fw_fseq_bin_version_v1)) {
+				const struct iwl_fw_fseq_bin_version_v1 *fseq;
+
+				fseq = (const void *)tlv_data;
+				pieces->fseq_ver.major = le32_to_cpu(fseq->major);
+				pieces->fseq_ver.minor = le32_to_cpu(fseq->minor);
+			} else if (tlv_len == sizeof(struct iwl_fw_fseq_bin_version)) {
+				const struct iwl_fw_fseq_bin_version *fseq;
+				u32 cnvi_id = drv->trans->info.hw_cnv_id;
+				u32 mac_id = CNVI_AUX_MISC_CHIP_PROD_TYPE(cnvi_id);
+
+				fseq = (const void *)tlv_data;
+				if (mac_id == le32_to_cpu(fseq->mac_id)) {
+					pieces->fseq_ver.major =
+						le32_to_cpu(fseq->major);
+					pieces->fseq_ver.minor =
+						le32_to_cpu(fseq->minor);
+				}
+			} else {
+				goto invalid_tlv_len;
+			}
+			break;
 		case IWL_UCODE_TLV_FW_NUM_STATIONS:
 			if (tlv_len != sizeof(u32))
 				goto invalid_tlv_len;
@@ -1642,6 +1670,171 @@ static void _iwl_op_mode_stop(struct iwl_drv *drv)
 	}
 }
 
+static int iwl_drv_load_fseq_image(struct iwl_trans *trans, struct iwl_fw *fw,
+				   struct iwl_firmware_pieces *pieces)
+	__context_unsafe("FIXME: the CNVR_AUX_MISC_CHIP access might be broken")
+{
+	struct fw_img_parsing fseq_pieces = {};
+	const struct iwl_fseq_file *fseq;
+	const struct iwl_ucode_tlv *tlv;
+	const struct firmware *fseq_fw;
+	u32 fseq_major = pieces->fseq_ver.major;
+	u32 fseq_minor = pieces->fseq_ver.minor;
+	u32 tlv_len, tlv_type, len;
+	const u8 *tlv_data, *data;
+	u32 cnvi_id, cnvr_id;
+	u32 aligned_tlv_len;
+	char filename[100];
+	int err;
+
+#define FSEQ_ID(v)	(CNVI_AUX_MISC_CHIP_MAC_STEP(v) << 12 | \
+			 CNVI_AUX_MISC_CHIP_PROD_TYPE(v))
+
+	cnvi_id = trans->info.hw_cnv_id;
+	cnvr_id = iwl_trans_read_prph_no_grab(trans, CNVR_AUX_MISC_CHIP);
+	scnprintf(filename, sizeof(filename), IWL_FSEQ_FILE,
+		  FSEQ_ID(cnvi_id), FSEQ_ID(cnvr_id));
+
+	if (firmware_request_nowarn(&fseq_fw, filename, trans->dev))
+		return 0;
+
+	if (fseq_fw->size < sizeof(*fseq)) {
+		IWL_ERR(trans, "invalid FSEQ file size\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	fseq = (const void *)fseq_fw->data;
+
+	if (memcmp(fseq->magic, IWL_FSEQ_MAGIC, sizeof(fseq->magic))) {
+		IWL_ERR(trans, "invalid image magic\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (le32_to_cpu(fseq->bt_len) > 10 * 1024 * 1024 ||
+	    le32_to_cpu(fseq->wifi_len) > 10 * 1024 * 1024 ||
+	    fseq_fw->size < sizeof(*fseq) +
+			    le32_to_cpu(fseq->bt_len) +
+			    le32_to_cpu(fseq->wifi_len)) {
+		IWL_ERR(trans, "invalid image sizes or file size\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	len = le32_to_cpu(fseq->wifi_len);
+	data = fseq->data + le32_to_cpu(fseq->bt_len);
+
+	while (len >= sizeof(*tlv)) {
+		len -= sizeof(*tlv);
+
+		tlv = (const void *)data;
+		tlv_len = le32_to_cpu(tlv->length);
+		tlv_type = le32_to_cpu(tlv->type);
+		tlv_data = tlv->data;
+
+		if (len < tlv_len) {
+			IWL_ERR(trans, "invalid TLV len: %u/%u\n",
+				len, tlv_len);
+			err = -EINVAL;
+			goto out;
+		}
+
+		aligned_tlv_len = ALIGN(tlv_len, 4);
+		if (len < aligned_tlv_len) {
+			IWL_ERR(trans, "invalid aligned TLV len: %u/%u\n",
+				len, aligned_tlv_len);
+			err = -EINVAL;
+			goto out;
+		}
+
+		len -= aligned_tlv_len;
+		data += sizeof(*tlv) + aligned_tlv_len;
+
+		switch (tlv_type) {
+		case IWL_UCODE_TLV_SEC_RT:
+			iwl_store_ucode_sec(&fseq_pieces, tlv_data, tlv_len);
+			break;
+		case IWL_UCODE_TLV_FW_FSEQ_VERSION: {
+			const struct {
+				u8 version[32];
+				u8 sha1[20];
+			} *fseq_ver = (const void *)tlv_data;
+
+			if (tlv_len != sizeof(*fseq_ver))
+				goto invalid_tlv_len;
+			IWL_INFO(trans, "External FSEQ Version: %.32s\n",
+				 fseq_ver->version);
+			}
+			break;
+		case IWL_UCODE_TLV_FSEQ_BIN_VERSION:
+			if (tlv_len == sizeof(struct iwl_fw_fseq_bin_version_v1)) {
+				const struct iwl_fw_fseq_bin_version_v1 *ver;
+
+				ver = (const void *)tlv_data;
+				fseq_major = le32_to_cpu(ver->major);
+				fseq_minor = le32_to_cpu(ver->minor);
+			} else if (tlv_len == sizeof(struct iwl_fw_fseq_bin_version)) {
+				u32 mac_id = CNVI_AUX_MISC_CHIP_PROD_TYPE(cnvi_id);
+				const struct iwl_fw_fseq_bin_version *ver;
+
+				ver = (const void *)tlv_data;
+				if (mac_id != le32_to_cpu(ver->mac_id)) {
+					IWL_ERR(trans,
+						"Invalid FSEQ MAC ID (0x%x vs 0x%x)\n",
+						mac_id,
+						le32_to_cpu(ver->mac_id));
+					err = -EINVAL;
+					goto out;
+				}
+				fseq_major = le32_to_cpu(ver->major);
+				fseq_minor = le32_to_cpu(ver->minor);
+			} else {
+				goto invalid_tlv_len;
+			}
+			break;
+		default:
+			IWL_DEBUG_INFO(trans, "unknown FSEQ image TLV: %d\n",
+				       tlv_type);
+			break;
+		}
+	}
+
+	if (len) {
+		IWL_ERR(trans, "bad FSEQ image parsing remainder: %u\n", len);
+		iwl_print_hex_dump(trans, IWL_DL_FW, data, len);
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (!fseq_pieces.sec_counter) {
+		IWL_ERR(trans, "FSEQ image file without sections\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	/* use external image if major version is different or minor is newer */
+	if (fseq_major == pieces->fseq_ver.major &&
+	    fseq_minor <= pieces->fseq_ver.minor) {
+		err = 0;
+		goto out;
+	}
+
+	IWL_INFO(trans, "Using external FSEQ %.16s\n", fseq->version);
+
+	err = iwl_alloc_ucode_mem(&fw->fseq, &fseq_pieces);
+	goto out;
+
+ invalid_tlv_len:
+	err = -EINVAL;
+	IWL_ERR(trans, "TLV %d has invalid size: %u\n", tlv_type, tlv_len);
+	iwl_print_hex_dump(trans, IWL_DL_FW, tlv_data, tlv_len);
+ out:
+	kfree(fseq_pieces.sec);
+	release_firmware(fseq_fw);
+	return err;
+}
+
 /*
  * iwl_req_fw_callback - callback when firmware was loaded
  *
@@ -1895,6 +2088,11 @@ static void iwl_req_fw_callback(const struct firmware *ucode_raw, void *context)
 	/* We have our copies now, allow OS release its copies */
 	release_firmware(ucode_raw);
 
+	if (fw_has_capa(&fw->ucode_capa,
+			IWL_UCODE_TLV_CAPA_EXT_FSEQ_IMAGE_SUPPORT) &&
+	    iwl_drv_load_fseq_image(drv->trans, fw, pieces))
+		goto out_unbind;
+
 	iwl_dbg_tlv_load_bin(drv->trans->dev, drv->trans);
 
 	mutex_lock(&iwlwifi_opmode_table_mtx);
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
index 0bb455cf92cd..7e88c3f01763 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
@@ -434,6 +434,11 @@ struct iwl_trans_config {
 
 	u32 mbx_addr_0_step;
 	u32 mbx_addr_1_step;
+
+	/**
+	 * @fseq_img: external FSEQ image
+	 */
+	const struct fw_img *fseq_img;
 };
 
 struct iwl_trans_dump_data {
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 57ff811964bd..d3b1ff01cd55 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -383,6 +383,7 @@ iwl_mld_configure_trans(struct iwl_op_mode *op_mode)
 				      0);
 	trans->conf.cb_data_offs = offsetof(struct ieee80211_tx_info,
 					    driver_data[2]);
+	trans->conf.fseq_img = &mld->fw->fseq;
 	BUILD_BUG_ON(sizeof(no_reclaim_cmds) >
 		     sizeof(trans->conf.no_reclaim_cmds));
 	memcpy(trans->conf.no_reclaim_cmds, no_reclaim_cmds,
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
index 0009a05511af..d76fd8f91ebd 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
@@ -98,6 +98,65 @@ iwl_pcie_ctxt_info_dbg_enable(struct iwl_trans *trans,
 		*control_flags |= IWL_PRPH_SCRATCH_EARLY_DEBUG_EN | dbg_flags;
 }
 
+static void iwl_trans_pcie_free_fseq(struct iwl_trans *trans,
+				     struct iwl_prph_scratch *prph_scratch)
+{
+	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
+
+	if (prph_scratch) {
+		for (int i = 0; i < ARRAY_SIZE(prph_scratch->dram.fseq_img); i++)
+			prph_scratch->dram.fseq_img[i] = 0;
+	}
+
+	for (int i = 0; i < trans_pcie->fseq_count; i++) {
+		struct iwl_dram_data *fseq = &trans_pcie->fseq[i];
+
+		if (!fseq->block)
+			continue;
+
+		dma_free_coherent(trans->dev, fseq->size, fseq->block,
+				  fseq->physical);
+	}
+	trans_pcie->fseq_count = 0;
+	kfree(trans_pcie->fseq);
+	trans_pcie->fseq = NULL;
+}
+
+static int iwl_trans_pcie_set_fseq(struct iwl_trans *trans,
+				   const struct fw_img *img,
+				   struct iwl_prph_scratch *prph_scratch)
+{
+	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
+
+	if (WARN_ON_ONCE(trans_pcie->fseq_count))
+		iwl_trans_pcie_free_fseq(trans, prph_scratch);
+
+	if (img->num_sec >= ARRAY_SIZE(prph_scratch->dram.fseq_img))
+		return -EINVAL;
+
+	trans_pcie->fseq = kcalloc(img->num_sec, sizeof(*trans_pcie->fseq),
+				   GFP_KERNEL);
+	if (!trans_pcie->fseq)
+		return -ENOMEM;
+	trans_pcie->fseq_count = img->num_sec;
+
+	for (int i = 0; i < img->num_sec; i++) {
+		struct iwl_dram_data *fseq = &trans_pcie->fseq[i];
+		int err;
+
+		err = iwl_pcie_ctxt_info_alloc_dma(trans, img->sec[i].data,
+						   img->sec[i].len, fseq);
+		if (err) {
+			iwl_trans_pcie_free_fseq(trans, prph_scratch);
+			return err;
+		}
+
+		prph_scratch->dram.fseq_img[i] = cpu_to_le64(fseq->physical);
+	}
+
+	return 0;
+}
+
 int iwl_pcie_ctxt_info_v2_alloc(struct iwl_trans *trans,
 				const struct iwl_fw *fw,
 				const struct fw_img *img)
@@ -190,7 +249,6 @@ int iwl_pcie_ctxt_info_v2_alloc(struct iwl_trans *trans,
 	iwl_pcie_ctxt_info_dbg_enable(trans, &prph_sc_ctrl->hwm_cfg,
 				      &control_flags);
 	prph_sc_ctrl->control.control_flags = cpu_to_le32(control_flags);
-	prph_sc_ctrl->control.control_flags_ext = cpu_to_le32(control_flags_ext);
 
 	/* initialize the Step equalizer data */
 	prph_sc_ctrl->step_cfg.mbx_addr_0 =
@@ -203,6 +261,17 @@ int iwl_pcie_ctxt_info_v2_alloc(struct iwl_trans *trans,
 	if (ret)
 		goto err_free_prph_scratch;
 
+	if (trans->conf.fseq_img && trans->conf.fseq_img->num_sec) {
+		ret = iwl_trans_pcie_set_fseq(trans, trans->conf.fseq_img,
+					      prph_scratch);
+		if (ret)
+			goto err_free_prph_scratch;
+
+		control_flags_ext |= IWL_PRPH_SCRATCH_EXT_EXT_FSEQ;
+	}
+
+	prph_sc_ctrl->control.control_flags_ext = cpu_to_le32(control_flags_ext);
+
 	/* Allocate prph information
 	 * currently we don't assign to the prph info anything, but it would get
 	 * assigned later
@@ -298,6 +367,7 @@ int iwl_pcie_ctxt_info_v2_alloc(struct iwl_trans *trans,
 	trans_pcie->prph_info = NULL;
 
 err_free_prph_scratch:
+	iwl_trans_pcie_free_fseq(trans, prph_scratch);
 	dma_free_coherent(trans->dev,
 			  sizeof(*prph_scratch),
 			prph_scratch,
@@ -338,6 +408,9 @@ void iwl_pcie_ctxt_info_v2_free(struct iwl_trans *trans, bool alive)
 
 	iwl_pcie_ctxt_info_free_fw_img(trans);
 
+	/* free the FSEQ image, no longer needed after alive */
+	iwl_trans_pcie_free_fseq(trans, trans_pcie->prph_scratch);
+
 	if (alive)
 		return;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/internal.h b/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
index 1440ba9adffd..28b2f670db90 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
@@ -519,6 +519,15 @@ struct iwl_trans_pcie {
 	struct iwl_dram_regions pnvm_data;
 	struct iwl_dram_regions reduced_tables_data;
 
+	/**
+	 * @fseq: allocated FSEQ image sections, if applicable
+	 */
+	struct iwl_dram_data *fseq;
+	/**
+	 * @fseq_count: number of allocated FSEQ image sections
+	 */
+	int fseq_count;
+
 	struct iwl_txq *txq_memory;
 
 	/* PCI bus related data */
-- 
2.34.1

