Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540695;
	b=dYtI8K6ruD+FzepHHKm+8Fgf/MBlzJkb8tp7KAbwyoFKS7zbBiikpD6RkSincRdtNspA
	 /jNIWrg6oxANRpIFnTZBnqTYQA+B9pS9K7hh/dtgaKmV6WHdWZllYJ3rBU2PdKcxsv6+v
	 mubhoQk2bzwRBCBMyIRNVlZxl9MaUHxxkgOQAn/NeYBeNr1Ms5m/mRHw/duVZG3hX4Rda
	 XlOKzZXiFSPHcfFlFqgBfFsmqpNQXdEUp+tiJwVl4FO5VOx8Fw7pM56eSdZYDpkOYrcFV
	 Lsfnclw5UYmU8VvKXWso5j60YTqVSM1IvrrWNo5GhduesBMGpEX7munmAPPGJjWiCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540695;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=xV4D6qGlmg6cpdd+L92YFsoBNbwzz3mpctTo7DSXf4A=;
	b=4vQZMEXE0DyfYQEZ5Ul2gdUAL6+e2K/PHfz8y2BAQFgcASNX2uuNbn2I7oQgF3451LVw
	 OgH5wW+v/6jV2fvkZleUKq+euNxNv8ia9IYIOWvz7JEEcCWM/eRg1K/SgD7ui/BlPf4j6
	 RUXUyVShcCmnR1xcYBx/48pawfFK8zEdD6uOrDhNS4Je978JT6kvQDmzU9H/NOD3Z7xnZ
	 OrQI4K9ZNWt6qRX4R4Uwkkdg6zHlQyNeyZ5HkmhPTz1ibPD8k5olbbbgM3EJ2JpYpBE6B
	 B5U1mU4qGPeAPaAkfnnro2mf5SUG9lKT0zqs4QEnwD0hmHZFmBnWVcvkG3juv3hETVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8psr8rJ;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057A6606A332
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8psr8rJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540696; x=1829076696;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RkTEtT0DNzvxLJbE5wNfsJ/Kph199RLMDUAziNd41xw=;
  b=c8psr8rJ+aJWIdIy6tZ+QFTs3HS0OndaDIGkyBE9NpJmnN+7MLILnJQJ
   lG5ytS55ZFSldaEuixB3tSuPxCaea8AmaeHk/0ui6DnuhVCKdqAX6tNUz
   6qYiS8ap+1+bdC2omZ4c6Wz+PgBLCuLUY9Ev8xqWwHcm+FQZXHQPe8s09
   DNaXtCQE4dh2M6GkbzFoguOlnxNbF3G9OinOpotsPYtxZITgUFLYqZQe/
   BgDhD5nqXgvPk5OiMNi3yd7E46WHRMo0Btx8D707ZGwxkSLTOJnt3f2nv
   E/pVhjU0eU20BpQFW4JAMHyamUJuc2gF0HyawYESnAOAIJvpKQHz1pmBq
   g==;
X-CSE-ConnectionGUID: p3AaxBeFS0qoQkuYvdb/pg==
X-CSE-MsgGUID: KTN1DtaXSHKDWUvFlFXB6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813887"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813887"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:35 -0800
X-CSE-ConnectionGUID: NZUNDY+LRf2FTqMf8GeGDw==
X-CSE-MsgGUID: tSTs9DAYTwifmSpk7c7YqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305941"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:33 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 11/14] wifi: iwlwifi: add support for EG and SC3
Date: Thu, 17 Dec 2026 22:53:03 +0200
Message-Id: <20261217225050.7a621a40a654.Id962a7ba213cb6bb5735e833b300bf7ba6205bd3@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

This is a new radio / MAC.
EG is the radio, and SC3 is the MAC.
For now, make EG look like PE and SC3 looks like SC2 exactly.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/Makefile          | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c       | 7 +++++++
 drivers/net/wireless/intel/iwlwifi/iwl-config.h      | 4 ++++
 drivers/net/wireless/intel/iwlwifi/iwl-csr.h         | 1 +
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c         | 6 ++++++
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h        | 1 +
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c    | 3 ++-
 drivers/net/wireless/intel/iwlwifi/pcie/drv.c        | 5 +++++
 drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c | 3 +++
 drivers/net/wireless/intel/iwlwifi/pcie/trans.c      | 3 +++
 10 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c

diff --git a/drivers/net/wireless/intel/iwlwifi/Makefile b/drivers/net/wireless/intel/iwlwifi/Makefile
index b9d0f8a643d9..2d54887fe676 100644
--- a/drivers/net/wireless/intel/iwlwifi/Makefile
+++ b/drivers/net/wireless/intel/iwlwifi/Makefile
@@ -25,7 +25,7 @@ iwlwifi-$(CONFIG_IWLMVM) += cfg/bz.o cfg/sc.o
 iwlwifi-$(CONFIG_IWLMLD) += cfg/bz.o cfg/sc.o cfg/dr.o
 # RF configurations
 iwlwifi-$(CONFIG_IWLMVM) += cfg/rf-jf.o cfg/rf-hr.o cfg/rf-gf.o
-iwlwifi-$(CONFIG_IWLMLD) += cfg/rf-fm.o cfg/rf-wh.o cfg/rf-pe.o
+iwlwifi-$(CONFIG_IWLMLD) += cfg/rf-fm.o cfg/rf-wh.o cfg/rf-pe.o cfg/rf-eg.o
 
 iwlwifi-objs		+= iwl-dbg-tlv.o
 iwlwifi-objs		+= iwl-trans.o
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c b/drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c
new file mode 100644
index 000000000000..b5693fdf9fab
--- /dev/null
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/rf-eg.c
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
+/*
+ * Copyright (C) 2026 Intel Corporation
+ */
+#include "iwl-config.h"
+
+const char iwl_bn211_name[] = "Intel(R) Wi-Fi 8 BN211";
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-config.h b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
index 3ac7f000ede4..39658bf3c65e 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-config.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
@@ -481,6 +481,7 @@ struct iwl_rf_cfg {
 #define IWL_CFG_MAC_TYPE_BZ_W		0x4B
 #define IWL_CFG_MAC_TYPE_BR		0x4C
 #define IWL_CFG_MAC_TYPE_DR		0x4D
+#define IWL_CFG_MAC_TYPE_SC3		0x51
 
 #define IWL_CFG_RF_TYPE_JF2		0x105
 #define IWL_CFG_RF_TYPE_JF1		0x108
@@ -490,6 +491,7 @@ struct iwl_rf_cfg {
 #define IWL_CFG_RF_TYPE_FM		0x112
 #define IWL_CFG_RF_TYPE_WH		0x113
 #define IWL_CFG_RF_TYPE_PE		0x114
+#define IWL_CFG_RF_TYPE_EG		0x115
 
 #define IWL_CFG_RF_ID_TH		0x1
 #define IWL_CFG_RF_ID_TH1		0x1
@@ -694,6 +696,7 @@ extern const char iwl_killer_bn1850i_name[];
 extern const char iwl_bn201_name[];
 extern const char iwl_bn203_name[];
 extern const char iwl_be223_name[];
+extern const char iwl_bn211_name[];
 extern const char iwl_ax221_name[];
 #if IS_ENABLED(CONFIG_IWLDVM)
 extern const struct iwl_rf_cfg iwl5300_agn_cfg;
@@ -754,6 +757,7 @@ extern const struct iwl_rf_cfg iwl_rf_fm_160mhz;
 extern const struct iwl_rf_cfg iwl_rf_wh_non_eht;
 extern const struct iwl_rf_cfg iwl_rf_pe;
 #define iwl_rf_pe_no_uhr iwl_rf_fm
+#define iwl_rf_eg iwl_rf_pe
 #endif /* CONFIG_IWLMLD */
 
 #endif /* __IWL_CONFIG_H__ */
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-csr.h b/drivers/net/wireless/intel/iwlwifi/iwl-csr.h
index 11f2b31f6df7..8d8f7887328d 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-csr.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-csr.h
@@ -367,6 +367,7 @@ enum {
 #define CSR_HW_RF_ID_TYPE_FM		(0x00112000)
 #define CSR_HW_RF_ID_TYPE_WP		(0x00113000)
 #define CSR_HW_RF_ID_TYPE_PE		(0x00114000)
+#define CSR_HW_RF_ID_TYPE_EG		(0x00115000)
 
 /* HW_RF CHIP STEP  */
 #define CSR_HW_RF_STEP(_val) (((_val) >> 8) & 0xF)
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
index 79d82980021b..8fb3ba798528 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-drv.c
@@ -245,6 +245,9 @@ const char *iwl_drv_get_fwname_pre(struct iwl_trans *trans, char *buf)
 	case IWL_CFG_MAC_TYPE_SC2F:
 		mac = "sc2";
 		break;
+	case IWL_CFG_MAC_TYPE_SC3:
+		mac = "sc3";
+		break;
 	case IWL_CFG_MAC_TYPE_BR:
 		mac = "br";
 		break;
@@ -281,6 +284,9 @@ const char *iwl_drv_get_fwname_pre(struct iwl_trans *trans, char *buf)
 	case IWL_CFG_RF_TYPE_PE:
 		rf = "pe";
 		break;
+	case IWL_CFG_RF_TYPE_EG:
+		rf = "eg";
+		break;
 	default:
 		return "unknown-rf";
 	}
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-prph.h b/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
index 66d23bcbda4d..2b0e6d965df6 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-prph.h
@@ -469,6 +469,7 @@ enum {
 #define REG_CRF_ID_TYPE_FM			0x910
 #define REG_CRF_ID_TYPE_WHP			0xA10
 #define REG_CRF_ID_TYPE_PE			0xA30
+#define REG_CRF_ID_TYPE_EG			0xA70
 
 #define HPM_DEBUG			0xA03440
 #define PERSISTENCE_BIT			BIT(12)
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
index 866d8c3c6819..ee6b0df4657a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mac80211.c
@@ -312,7 +312,8 @@ static void iwl_mld_hw_set_nan(struct iwl_mld *mld)
 
 static bool iwl_mld_is_cip_supported(struct iwl_mld *mld)
 {
-	if (CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) != IWL_CFG_RF_TYPE_PE)
+	if (CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) != IWL_CFG_RF_TYPE_PE &&
+	    CSR_HW_RFID_TYPE(mld->trans->info.hw_rf_id) != IWL_CFG_RF_TYPE_EG)
 		return false;
 
 	/*
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/drv.c b/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
index 24012005ccb8..7bf495dede56 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
@@ -549,6 +549,8 @@ VISIBLE_IF_IWLWIFI_KUNIT const struct pci_device_id iwl_hw_card_ids[] = {
 	{IWL_PCI_DEVICE(0x6E70, PCI_ANY_ID, iwl_sc_mac_cfg)},
 	{IWL_PCI_DEVICE(0xD240, PCI_ANY_ID, iwl_sc_mac_cfg)},
 	{IWL_PCI_DEVICE(0x9327, PCI_ANY_ID, iwl_sc_mac_cfg)},
+	{IWL_PCI_DEVICE(0x9527, PCI_ANY_ID, iwl_sc_mac_cfg)},
+	{IWL_PCI_DEVICE(0xA527, PCI_ANY_ID, iwl_sc_mac_cfg)},
 #endif /* CONFIG_IWLMVM || CONFIG_IWLMLD */
 
 	{0}
@@ -1081,6 +1083,9 @@ VISIBLE_IF_IWLWIFI_KUNIT const struct iwl_dev_info iwl_dev_info_table[] = {
 	IWL_DEV_INFO(iwl_rf_pe, iwl_bn203_name, RF_TYPE(PE),
 		     SUBDEV_MASKED(0x0324, 0xFFF)),
 
+/* EG RF */
+	IWL_DEV_INFO(iwl_rf_eg, iwl_bn211_name, RF_TYPE(EG)),
+
 /* Killer */
 	IWL_DEV_INFO(iwl_rf_wh, iwl_killer_be1775s_name, SUBDEV(0x1776)),
 	IWL_DEV_INFO(iwl_rf_wh, iwl_killer_be1775i_name, SUBDEV(0x1775)),
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
index ebd7d5b5a6d0..76e4e406bc98 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c
@@ -337,6 +337,9 @@ static void iwl_pcie_get_rf_name(struct iwl_trans *trans)
 		else
 			pos = scnprintf(buf, buflen, "PE");
 		break;
+	case CSR_HW_RFID_TYPE(CSR_HW_RF_ID_TYPE_EG):
+		pos = scnprintf(buf, buflen, "EG");
+		break;
 	default:
 		return;
 	}
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
index 7dd7c4818665..a895ecb38f2d 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
@@ -4126,6 +4126,9 @@ static int map_crf_id(struct iwl_trans *iwl_trans,
 	case REG_CRF_ID_TYPE_PE:
 		info->hw_rf_id = (IWL_CFG_RF_TYPE_PE << 12);
 		break;
+	case REG_CRF_ID_TYPE_EG:
+		info->hw_rf_id = (IWL_CFG_RF_TYPE_EG << 12);
+		break;
 	default:
 		ret = -EIO;
 		IWL_ERR(iwl_trans,
-- 
2.34.1

