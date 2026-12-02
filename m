Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240776;
	b=HkKonY259eVZLqcnxyCKEXXahmTpBLMkoNxn4p+qvGO5pVy/AIUhpgA2wZTtgMcrqSmp
	 omrX2E3EepWxLOoBGIPa7ZXu/6c+umqDDA7x8oIuDwTsLAVmNrUoU92luRvsVUsrPfd9p
	 Q09tGx8hn2mE/+OrnAVmQgKQw134sIYJnXk/L4MbQ21bTMHVw7/xXBVWT4od+MwU6TCEc
	 PY8DC5WsOiSb9eAgT8kvAa6qBcLzBK1QhJ4AAEouXCXWeCf9khoErDQSKT3sU7f0oKyyS
	 FWPmixhyXoRCzHYnPxGpQITRhSqjmllXltAkkpGSsB/4V0+Di12O+UE8WgmDoWLZyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Ezzqnf/qyNqG2M+KCCOZ0Fv2CON6vIiwdTqMA5W9SSc=;
	b=xY8KGiwevVm9qfsb4ek8MTqjshET+A+hVpKHhg7ekG55ICMDqQ8lkwYE3/er8gfVlFMx
	 5sp0MvUGDzmcPkJ9Cvouq1axFskR2Ldk0ZaiuBpEYJ2fi7JRZBfVze3cONQGQYIs7ur1t
	 4BTbZ4uikEGU+OJ7oJpXzI8jhnGYZauZ9FRG2QM9/4tpQSeFjcfpYNwOz6OKeq82f7FIc
	 G8MaexlmSoeZPCo8W4OkunXxlRlb3JZ/pxfljpSu8R95yvc40TlOyo5gGvfzmfhcIG1Bn
	 llR9zqNrlY9s1KE6VWe/gQnlin6QNZw28xzK3YcOxqnvcRh494cRKD2v82ez/GnZYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZjY+YFU4;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C210606A33F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C210606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZjY+YFU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240776; x=1827776776;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ezzqnf/qyNqG2M+KCCOZ0Fv2CON6vIiwdTqMA5W9SSc=;
  b=ZjY+YFU4z076etVfvCZnZK26j6NmntKfEiyTwVPTM6uVk6vsi3Z/qchu
   /+zwWNNTaSS2w6RB6faVI3oyMM/xiQ0EEJd3XKiLTLjqjTPt1lmYmUaHA
   Rzq6ZKhJBzB484goeNEXE8VIW1t30rxRIDN6PU/Eb9cuuySHS7+zm0JWN
   0m4TDXfnZYdPTClM2AG6mPuJpjOIxGjYC+JX/JiEs2l33NNfvAcfGyrfE
   /Hw7vrwaiNcnDL0F0tCbCUMb2o8jrbgo14wK7Zsbp9aHN0KL7QLKlU0yY
   xfLF6z6u8OJ82bF97U21MjBQ8vhhxDcVVaQjSK3ce7TCadYGnbyeprkhe
   Q==;
X-CSE-ConnectionGUID: KyXVd9swR/6I93JWdJTmvA==
X-CSE-MsgGUID: oDBBBL6CTmq2wxDFmhZ5RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182862"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5182862"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:09 -0800
X-CSE-ConnectionGUID: FTKkySFxQMifC/9crmt0ww==
X-CSE-MsgGUID: 4rqYRsnlR9WGNCB/uDmvzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13396215"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:12:09 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Subject: [PATCH v3 iwlwifi-next 08/15] wifi: iwlwifi: add PDGC platform config reader
Date: Wed,  2 Dec 2026 21:13:42 +0200
Message-Id: <20261202211131.fa766c964d27.I785df7c50a66018888f8bab9681b42db6a17f9b5@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
References: <20261202191349.1163340-1-miriam.rachel.korenblit@intel.com>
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

Add a helper to read the PDGC (Platform and Device General
Configuration) table from BIOS.

Upcoming FSEQ handling will call this helper to select the correct
external FSEQ image on supported devices.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/acpi.c  | 29 ++++++++++++++
 drivers/net/wireless/intel/iwlwifi/fw/acpi.h  | 12 ++++++
 .../wireless/intel/iwlwifi/fw/regulatory.c    | 10 +++++
 .../wireless/intel/iwlwifi/fw/regulatory.h    |  2 +
 drivers/net/wireless/intel/iwlwifi/fw/uefi.c  | 38 +++++++++++++++----
 drivers/net/wireless/intel/iwlwifi/fw/uefi.h  | 18 +++++++++
 6 files changed, 101 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/acpi.c b/drivers/net/wireless/intel/iwlwifi/fw/acpi.c
index a1184da82b11..cad7dd303e93 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/acpi.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/acpi.c
@@ -1301,6 +1301,35 @@ void iwl_acpi_get_guid_lock_status(struct iwl_trans *trans)
 	kfree(data);
 }
 
+int iwl_acpi_get_pdgc(struct iwl_trans *trans, u32 *value)
+{
+	union acpi_object *wifi_pkg, *data __free(kfree);
+	int tbl_rev;
+
+	data = iwl_acpi_get_object(trans->dev, ACPI_PDGC_METHOD);
+	if (IS_ERR(data))
+		return PTR_ERR(data);
+
+	wifi_pkg = iwl_acpi_get_wifi_pkg(trans->dev, data,
+					 ACPI_PDGC_WIFI_DATA_SIZE, &tbl_rev);
+	if (IS_ERR(wifi_pkg))
+		return PTR_ERR(wifi_pkg);
+
+	if (tbl_rev != ACPI_PDGC_WIFI_DATA_REV) {
+		IWL_DEBUG_RADIO(trans, "Unsupported ACPI PDGC revision:%d\n",
+				tbl_rev);
+		return -ENOENT;
+	}
+
+	if (wifi_pkg->package.elements[1].type != ACPI_TYPE_INTEGER)
+		return -EINVAL;
+
+	*value = wifi_pkg->package.elements[1].integer.value &
+		 IWL_PDGC_REV0_PLATFORM_CONFIG_MASK;
+	IWL_DEBUG_RADIO(trans, "Loaded PDGC config from ACPI: 0x%x\n", *value);
+	return 0;
+}
+
 int iwl_acpi_get_wbem(struct iwl_fw_runtime *fwrt, u32 *value)
 {
 	union acpi_object *wifi_pkg, *data;
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/acpi.h b/drivers/net/wireless/intel/iwlwifi/fw/acpi.h
index c7c474555868..03949fff32ec 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/acpi.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/acpi.h
@@ -26,6 +26,7 @@
 #define ACPI_GLAI_METHOD	"GLAI"
 #define ACPI_WBEM_METHOD	"WBEM"
 #define ACPI_DSBR_METHOD	"DSBR"
+#define ACPI_PDGC_METHOD	"PDGC"
 
 #define ACPI_WIFI_DOMAIN	(0x07)
 
@@ -86,6 +87,10 @@
 #define ACPI_DSBR_WIFI_DATA_SIZE	2
 #define ACPI_DSBR_WIFI_DATA_REV		1
 
+/* One element for domain type, and one for platform config */
+#define ACPI_PDGC_WIFI_DATA_SIZE	2
+#define ACPI_PDGC_WIFI_DATA_REV		0
+
 /*
  * One element for domain type,
  * and one for the status
@@ -192,6 +197,8 @@ int iwl_acpi_get_phy_filters(struct iwl_fw_runtime *fwrt);
 
 void iwl_acpi_get_guid_lock_status(struct iwl_trans *trans);
 
+int iwl_acpi_get_pdgc(struct iwl_trans *trans, u32 *value);
+
 int iwl_acpi_get_dsm(struct iwl_fw_runtime *fwrt,
 		     enum iwl_dsm_funcs func, u32 *value);
 
@@ -270,6 +277,11 @@ static inline void iwl_acpi_get_guid_lock_status(struct iwl_trans *trans)
 {
 }
 
+static inline int iwl_acpi_get_pdgc(struct iwl_trans *trans, u32 *value)
+{
+	return -ENOENT;
+}
+
 static inline int iwl_acpi_get_dsm(struct iwl_fw_runtime *fwrt,
 				   enum iwl_dsm_funcs func, u32 *value)
 {
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
index 01f24db2216b..7acdd2d78564 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
@@ -42,6 +42,16 @@ IWL_BIOS_TABLE_LOADER_DATA(eckv, u32);
 IWL_BIOS_TABLE_LOADER_DATA(wbem, u32);
 IWL_BIOS_TABLE_LOADER_DATA(dsbr, u32);
 
+int iwl_bios_get_pdgc(struct iwl_trans *trans, u32 *value)
+{
+	int ret;
+
+	ret = iwl_uefi_get_pdgc(trans, value);
+	if (ret < 0)
+		ret = iwl_acpi_get_pdgc(trans, value);
+
+	return ret;
+}
 
 static const struct dmi_system_id dmi_ppag_approved_list[] = {
 	{ .ident = "HP",
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
index 98fcb66f459e..e25f241110fa 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.h
@@ -262,10 +262,12 @@ bool iwl_puncturing_is_allowed_in_bios(u32 puncturing, u16 mcc);
 
 #define IWL_DSBR_FW_MODIFIED_URM_MASK	BIT(8)
 #define IWL_DSBR_PERMANENT_URM_MASK	BIT(9)
+#define IWL_PDGC_REV0_PLATFORM_CONFIG_MASK	BIT(0)
 
 int iwl_bios_get_dsbr(struct iwl_fw_runtime *fwrt, u32 *value);
 int iwl_bios_get_phy_filters(struct iwl_fw_runtime *fwrt);
 void iwl_bios_get_guid_lock_status(struct iwl_trans *trans);
+int iwl_bios_get_pdgc(struct iwl_trans *trans, u32 *value);
 
 static inline void iwl_bios_setup_step(struct iwl_trans *trans,
 				       struct iwl_fw_runtime *fwrt)
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
index 6f08e3b19efc..fa792acfcc81 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
@@ -135,7 +135,7 @@ iwl_uefi_get_variable_guid(struct iwl_trans *trans,
 }
 
 static void *
-iwl_uefi_get_verified_variable_guid(struct iwl_fw_runtime *fwrt,
+iwl_uefi_get_verified_variable_guid(struct iwl_trans *trans,
 				    efi_guid_t *guid,
 				    efi_char16_t *uefi_var_name,
 				    char *var_name,
@@ -146,16 +146,16 @@ iwl_uefi_get_verified_variable_guid(struct iwl_fw_runtime *fwrt,
 	u32 attributes = 0;
 	void *var;
 
-	if (fwrt->trans->uefi_tables_lock_status == UEFI_CNV_GUID_UNLOCKED)
+	if (trans->uefi_tables_lock_status == UEFI_CNV_GUID_UNLOCKED)
 		return ERR_PTR(-EINVAL);
 
 	/* In x86 either GLUI or GLAI should exist */
 	if ((IS_ENABLED(CONFIG_X86) || IS_ENABLED(CONFIG_X86_64) ||
 	     IS_ENABLED(CONFIG_X86_32)) &&
-	    fwrt->trans->uefi_tables_lock_status == UEFI_CNV_GUID_UNKNOWN)
+	    trans->uefi_tables_lock_status == UEFI_CNV_GUID_UNKNOWN)
 		return ERR_PTR(-EINVAL);
 
-	var = iwl_uefi_get_variable_guid(fwrt->trans,
+	var = iwl_uefi_get_variable_guid(trans,
 					 guid,
 					 uefi_var_name, var_name,
 					 expected_size, &var_size,
@@ -163,7 +163,7 @@ iwl_uefi_get_verified_variable_guid(struct iwl_fw_runtime *fwrt,
 	if (IS_ERR(var))
 		return var;
 
-	if (fwrt->trans->uefi_tables_lock_status != UEFI_CNV_GUID_UNKNOWN)
+	if (trans->uefi_tables_lock_status != UEFI_CNV_GUID_UNKNOWN)
 		goto out;
 
 	/*
@@ -200,7 +200,8 @@ iwl_uefi_get_verified_wifi_var(struct iwl_fw_runtime *fwrt,
 			       unsigned int expected_size,
 			       unsigned long *size)
 {
-	return iwl_uefi_get_verified_variable_guid(fwrt, &IWL_EFI_WIFI_GUID,
+	return iwl_uefi_get_verified_variable_guid(fwrt->trans,
+						   &IWL_EFI_WIFI_GUID,
 						   uefi_var_name, var_name,
 						   expected_size, size);
 }
@@ -1080,7 +1081,7 @@ int iwl_uefi_get_eckv(struct iwl_fw_runtime *fwrt, u32 *extl_clk)
 	struct uefi_cnv_var_eckv *data;
 	int ret = 0;
 
-	data = iwl_uefi_get_verified_variable_guid(fwrt,
+	data = iwl_uefi_get_verified_variable_guid(fwrt->trans,
 						   &IWL_EFI_WIFI_BT_GUID,
 						   IWL_UEFI_ECKV_NAME,
 						   "ECKV", sizeof(*data), NULL);
@@ -1242,7 +1243,7 @@ int iwl_uefi_get_dsbr(struct iwl_fw_runtime *fwrt, u32 *value)
 	struct uefi_cnv_wlan_dsbr_data *data;
 	int ret = 0;
 
-	data = iwl_uefi_get_verified_variable_guid(fwrt,
+	data = iwl_uefi_get_verified_variable_guid(fwrt->trans,
 						   &IWL_EFI_WIFI_BT_GUID,
 						   IWL_UEFI_DSBR_NAME, "DSBR",
 						   sizeof(*data), NULL);
@@ -1263,6 +1264,27 @@ int iwl_uefi_get_dsbr(struct iwl_fw_runtime *fwrt, u32 *value)
 	return ret;
 }
 
+int iwl_uefi_get_pdgc(struct iwl_trans *trans, u32 *value)
+{
+	struct uefi_cnv_common_pdgc_data *data __free(kfree);
+
+	data = iwl_uefi_get_verified_variable_guid(trans, &IWL_EFI_WIFI_BT_GUID,
+						   IWL_UEFI_PDGC_NAME, "PDGC",
+						   sizeof(*data), NULL);
+	if (IS_ERR(data))
+		return PTR_ERR(data);
+
+	if (data->revision != IWL_UEFI_PDGC_REVISION) {
+		IWL_DEBUG_RADIO(trans, "Unsupported UEFI PDGC revision:%d\n",
+				data->revision);
+		return -EINVAL;
+	}
+
+	*value = data->platform_config & IWL_PDGC_REV0_PLATFORM_CONFIG_MASK;
+	IWL_DEBUG_RADIO(trans, "Loaded PDGC config from UEFI: 0x%x\n", *value);
+	return 0;
+}
+
 int iwl_uefi_get_phy_filters(struct iwl_fw_runtime *fwrt)
 {
 	struct uefi_cnv_wpfc_data *data __free(kfree);
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/uefi.h b/drivers/net/wireless/intel/iwlwifi/fw/uefi.h
index df5782862fef..74fda88b3fad 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/uefi.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/uefi.h
@@ -27,6 +27,7 @@
 #define IWL_UEFI_WBEM_NAME		L"UefiCnvWlanWBEM"
 #define IWL_UEFI_PUNCTURING_NAME	L"UefiCnvWlanPuncturing"
 #define IWL_UEFI_DSBR_NAME		L"UefiCnvCommonDSBR"
+#define IWL_UEFI_PDGC_NAME		L"UefiCnvCommonPDGC"
 #define IWL_UEFI_WPFC_NAME		L"WPFC"
 #define IWL_UEFI_UNEB_NAME		L"CnvUefiWlanUNEB"
 
@@ -44,6 +45,7 @@
 #define IWL_UEFI_PUNCTURING_REVISION	0
 #define IWL_UEFI_DSBR_REVISION		1
 #define IWL_UEFI_GLUI_REVISION		0
+#define IWL_UEFI_PDGC_REVISION		0
 
 struct pnvm_sku_package {
 	u8 rev;
@@ -310,6 +312,16 @@ struct uefi_cnv_wlan_dsbr_data {
 	u32 config;
 } __packed;
 
+/**
+ * struct uefi_cnv_common_pdgc_data - platform config as defined in UEFI
+ * @revision: the revision of the table
+ * @platform_config: platform configuration bitmap
+ */
+struct uefi_cnv_common_pdgc_data {
+	u8 revision;
+	u32 platform_config;
+} __packed;
+
 /**
  * struct uefi_cnv_wpfc_data - BIOS Wi-Fi PHY filter Configuration
  * @revision: the revision of the table
@@ -359,6 +371,7 @@ void iwl_uefi_get_uneb_table(struct iwl_trans *trans,
 			     struct iwl_fw_runtime *fwrt);
 int iwl_uefi_get_puncturing(struct iwl_fw_runtime *fwrt);
 int iwl_uefi_get_dsbr(struct iwl_fw_runtime *fwrt, u32 *value);
+int iwl_uefi_get_pdgc(struct iwl_trans *trans, u32 *value);
 int iwl_uefi_get_phy_filters(struct iwl_fw_runtime *fwrt);
 void iwl_uefi_get_guid_lock_status(struct iwl_trans *trans);
 #else /* CONFIG_EFI */
@@ -484,6 +497,11 @@ int iwl_uefi_get_dsbr(struct iwl_fw_runtime *fwrt, u32 *value)
 	return -ENOENT;
 }
 
+static inline int iwl_uefi_get_pdgc(struct iwl_trans *trans, u32 *value)
+{
+	return -ENOENT;
+}
+
 static inline int iwl_uefi_get_phy_filters(struct iwl_fw_runtime *fwrt)
 {
 	return -ENOENT;
-- 
2.34.1

