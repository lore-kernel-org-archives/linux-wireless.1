Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499136;
	b=ErC0x2A0PdJKdhaPhqXp7MzMtLw3uR0QL5dipT8N9rKoTsOlKNk/YfodYciuuJVmesrX
	 hRvJ1dxbNplyQHPz2nGJqjB9TfX3r/QTt+h2HWJQoyggCrIGL3jhsTBUiFrE2DgRBX0Y1
	 KievSxSa6SPEIM+ImQmmB/655YRtrdCWDbIr0mD9+qAzH9Su8D2Gi+7wXgP0dQrIeypm8
	 SNG+2Jr0TSXp/lVc/2cJmgY4q/RUiL5/FC0CXVusiz2p53yOhGpF7ByLBl+hzS7UxY40O
	 us/1lXW93lSZoumF57VnQeXTxRknR5hMRelNE1sxmySldUw2Tl2QgSlwwIoVlg5TDXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=sQ+ANtjKeKCpJQCwrhs/5WYZrmkTf/n+chjIv10qsyU=;
	b=28M1Vi1QCZxDS3gtE38AO72qTEQmQGAJEQikORQBjFjfzgH6kW41/1BG5wxNCfHuTZaK
	 1l1F1zK8A8TEyfo7hlPT0VjyjUuapyf6ufKN3UuzNpowg4DEX7/UI+yqq3gJxXm/38HVm
	 IBcvULzaUErSqf57GGckKzUFzcMfOIHfHelACMblCrgXiS40gSeGS0lcjPcMZ+KpY1uvU
	 K+WgcojP0U1in0Qw+NPQXnKmdFjGLwuD+hJAaMQYHMpzeyATkRY6o6gAXs/pylZAekhxx
	 6xtBCM83hKXgScid7+rQPs072Yk61HYiZ8ED7LklrqbtPKN0IqPuiAoknaROHa3ACsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jWFfeUxe;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA200606A334
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA200606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jWFfeUxe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499136; x=1828035136;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sQ+ANtjKeKCpJQCwrhs/5WYZrmkTf/n+chjIv10qsyU=;
  b=jWFfeUxe0jP3ULauKmN4sEeDPQdJyUBbiBZYFMwSXG9hqmfOodmsjrK5
   e9PsdWggYa7KfS6WVLwuqBGffJoHXqIV1YIHGrr7VsuFEIwSmiHZBpFsT
   D3t3ZVs9UFl5FQkkmRFZiL8KrYt36VsCdLqDsoDN40qO6ZR0oPauFI6fu
   BEBcmG/PQ8+c4rh52Jky0TMhejsUvzjN8Y2U/qAyoQooC5SuwBaR887jJ
   /pAJUAGkPyF4o/8ysN1SswQTQfFK96v0iHnDZbszvIONj2i7WyQx4sN96
   v7q1EcSKRXSdepIarFr2EnCcZ7gHmYTp/DbzfOa9C+2fvcupMT3fYOi30
   Q==;
X-CSE-ConnectionGUID: SDhn9wckToW4zB7j45DPsg==
X-CSE-MsgGUID: JpU0Z5aQQne1vu84wupjsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466652"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466652"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:16 -0800
X-CSE-ConnectionGUID: j8szObLeRtevP64Wj08H4Q==
X-CSE-MsgGUID: xWeXQOZ2TOCmynYgJxktzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904023"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:14 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: move the fragmented PNVM indication to trans conf
Date: Sat,  5 Dec 2026 21:33:50 +0200
Message-Id: <20261205213217.74158a8bff4b.I0517bc3418a557ccd93327f1b5f972aefbf10801@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
References: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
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

The PNVM and reduced power transport APIs get the whole firmware
capabilities structure, but the only thing the transport needs out of
it is whether the firmware supports a fragmented PNVM image.

Move this indication to trans.conf, which contains the opmodes
configurations to the transport.

Assisted-by: LLM
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c  | 11 ++++---
 .../net/wireless/intel/iwlwifi/iwl-trans.c    | 20 +++++--------
 .../net/wireless/intel/iwlwifi/iwl-trans.h    | 30 ++++++++-----------
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |  3 ++
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  |  4 +++
 .../intel/iwlwifi/pcie/ctxt-info-v2.c         | 21 +++++--------
 .../intel/iwlwifi/pcie/iwl-context-info-v2.h  | 13 +++-----
 7 files changed, 45 insertions(+), 57 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c b/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
index ccd190ab8a55..884937522ff0 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
@@ -402,13 +402,13 @@ iwl_pnvm_load_pnvm_to_trans(struct iwl_trans *trans,
 		goto free;
 	}
 
-	ret = iwl_trans_load_pnvm(trans, pnvm_data, &fw->ucode_capa);
+	ret = iwl_trans_load_pnvm(trans, pnvm_data);
 	if (ret)
 		goto free;
 	IWL_DEBUG_INFO(trans, "loaded PNVM version %08x\n", pnvm_data->version);
 
 set:
-	iwl_trans_set_pnvm(trans, &fw->ucode_capa);
+	iwl_trans_set_pnvm(trans);
 free:
 	/* free only if it was allocated, i.e. not just embedded PNVM data */
 	if (data != fw->pnvm_data)
@@ -418,7 +418,6 @@ iwl_pnvm_load_pnvm_to_trans(struct iwl_trans *trans,
 
 static void
 iwl_pnvm_load_reduce_power_to_trans(struct iwl_trans *trans,
-				    const struct iwl_ucode_capabilities *capa,
 				    __le32 sku_id[3])
 {
 	struct iwl_pnvm_image *pnvm_data = NULL;
@@ -449,7 +448,7 @@ iwl_pnvm_load_reduce_power_to_trans(struct iwl_trans *trans,
 		goto free;
 	}
 
-	ret = iwl_trans_load_reduce_power(trans, pnvm_data, capa);
+	ret = iwl_trans_load_reduce_power(trans, pnvm_data);
 	if (ret) {
 		IWL_DEBUG_FW(trans,
 			     "Failed to load reduce power table %d\n",
@@ -459,7 +458,7 @@ iwl_pnvm_load_reduce_power_to_trans(struct iwl_trans *trans,
 	}
 
 set:
-	iwl_trans_set_reduce_power(trans, capa);
+	iwl_trans_set_reduce_power(trans);
 free:
 	kfree(data);
 	kfree(pnvm_data);
@@ -478,7 +477,7 @@ int iwl_pnvm_load(struct iwl_trans *trans,
 		return 0;
 
 	iwl_pnvm_load_pnvm_to_trans(trans, fw, sku_id);
-	iwl_pnvm_load_reduce_power_to_trans(trans, &fw->ucode_capa, sku_id);
+	iwl_pnvm_load_reduce_power_to_trans(trans, sku_id);
 
 	iwl_init_notification_wait(notif_wait, &pnvm_wait,
 				   ntf_cmds, ARRAY_SIZE(ntf_cmds),
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
index ff44ce35f703..c2c106d4dd6d 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
@@ -990,38 +990,34 @@ int iwl_trans_get_rxq_dma_data(struct iwl_trans *trans, int queue,
 IWL_EXPORT_SYMBOL(iwl_trans_get_rxq_dma_data);
 
 int iwl_trans_load_pnvm(struct iwl_trans *trans,
-			const struct iwl_pnvm_image *pnvm_data,
-			const struct iwl_ucode_capabilities *capa)
+			const struct iwl_pnvm_image *pnvm_data)
 {
 	if (WARN_ON_ONCE(!trans->ops->load_pnvm))
 		return -EOPNOTSUPP;
-	return trans->ops->load_pnvm(trans, pnvm_data, capa);
+	return trans->ops->load_pnvm(trans, pnvm_data);
 }
 IWL_EXPORT_SYMBOL(iwl_trans_load_pnvm);
 
-void iwl_trans_set_pnvm(struct iwl_trans *trans,
-			const struct iwl_ucode_capabilities *capa)
+void iwl_trans_set_pnvm(struct iwl_trans *trans)
 {
 	if (WARN_ON_ONCE(!trans->ops->set_pnvm))
 		return;
-	trans->ops->set_pnvm(trans, capa);
+	trans->ops->set_pnvm(trans);
 }
 
 int iwl_trans_load_reduce_power(struct iwl_trans *trans,
-				const struct iwl_pnvm_image *payloads,
-				const struct iwl_ucode_capabilities *capa)
+				const struct iwl_pnvm_image *payloads)
 {
 	if (WARN_ON_ONCE(!trans->ops->load_reduce_power))
 		return -EOPNOTSUPP;
-	return trans->ops->load_reduce_power(trans, payloads, capa);
+	return trans->ops->load_reduce_power(trans, payloads);
 }
 
-void iwl_trans_set_reduce_power(struct iwl_trans *trans,
-				const struct iwl_ucode_capabilities *capa)
+void iwl_trans_set_reduce_power(struct iwl_trans *trans)
 {
 	if (WARN_ON_ONCE(!trans->ops->set_reduce_power))
 		return;
-	trans->ops->set_reduce_power(trans, capa);
+	trans->ops->set_reduce_power(trans);
 }
 
 bool iwl_trans_is_pm_supported(struct iwl_trans *trans)
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
index e4f1cb0fd1ff..f5fa6b5791af 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
@@ -406,6 +406,9 @@ struct iwl_dump_sanitize_ops {
  * @mbx_addr_0_step: step address data 0
  * @mbx_addr_1_step: step address data 1
  * @ext_32khz_clock_valid: if true, the external 32 KHz clock can be used
+ * @fragmented_pnvm: the firmware supports a fragmented PNVM image, i.e.
+ *	the PNVM and reduced power tables can be split into several DRAM
+ *	sections
  */
 struct iwl_trans_config {
 	u8 cmd_queue;
@@ -426,7 +429,8 @@ struct iwl_trans_config {
 
 	u8 dsbr_urm_fw_dependent:1,
 	   dsbr_urm_permanent:1,
-	   ext_32khz_clock_valid:1;
+	   ext_32khz_clock_valid:1,
+	   fragmented_pnvm:1;
 
 	u32 mbx_addr_0_step;
 	u32 mbx_addr_1_step;
@@ -1179,18 +1183,14 @@ void iwl_trans_sync_nmi(struct iwl_trans *trans);
 void iwl_trans_force_nmi(struct iwl_trans *trans);
 
 int iwl_trans_load_pnvm(struct iwl_trans *trans,
-			const struct iwl_pnvm_image *pnvm_data,
-			const struct iwl_ucode_capabilities *capa);
+			const struct iwl_pnvm_image *pnvm_data);
 
-void iwl_trans_set_pnvm(struct iwl_trans *trans,
-			const struct iwl_ucode_capabilities *capa);
+void iwl_trans_set_pnvm(struct iwl_trans *trans);
 
 int iwl_trans_load_reduce_power(struct iwl_trans *trans,
-				const struct iwl_pnvm_image *payloads,
-				const struct iwl_ucode_capabilities *capa);
+				const struct iwl_pnvm_image *payloads);
 
-void iwl_trans_set_reduce_power(struct iwl_trans *trans,
-				const struct iwl_ucode_capabilities *capa);
+void iwl_trans_set_reduce_power(struct iwl_trans *trans);
 
 static inline bool iwl_trans_dbg_ini_valid(struct iwl_trans *trans)
 {
@@ -1415,15 +1415,11 @@ struct iwl_trans_ops {
 			    struct iwl_trans_rxq_dma_data *data);
 
 	int (*load_pnvm)(struct iwl_trans *trans,
-			 const struct iwl_pnvm_image *pnvm_data,
-			 const struct iwl_ucode_capabilities *capa);
-	void (*set_pnvm)(struct iwl_trans *trans,
-			 const struct iwl_ucode_capabilities *capa);
+			 const struct iwl_pnvm_image *pnvm_data);
+	void (*set_pnvm)(struct iwl_trans *trans);
 	int (*load_reduce_power)(struct iwl_trans *trans,
-				 const struct iwl_pnvm_image *payloads,
-				 const struct iwl_ucode_capabilities *capa);
-	void (*set_reduce_power)(struct iwl_trans *trans,
-				 const struct iwl_ucode_capabilities *capa);
+				 const struct iwl_pnvm_image *payloads);
+	void (*set_reduce_power)(struct iwl_trans *trans);
 
 	bool (*is_pm_supported)(struct iwl_trans *trans);
 	bool (*is_ltr_enabled)(struct iwl_trans *trans);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 17d272b3518e..59091f392e77 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -380,6 +380,9 @@ iwl_mld_configure_trans(struct iwl_op_mode *op_mode)
 	trans->conf.cb_data_offs = offsetof(struct ieee80211_tx_info,
 					    driver_data[2]);
 	trans->conf.fseq_img = &mld->fw->fseq;
+	trans->conf.fragmented_pnvm =
+		fw_has_capa(&mld->fw->ucode_capa,
+			    IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG);
 	BUILD_BUG_ON(sizeof(no_reclaim_cmds) >
 		     sizeof(trans->conf.no_reclaim_cmds));
 	memcpy(trans->conf.no_reclaim_cmds, no_reclaim_cmds,
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index 870304112421..b81ecc98bcba 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1422,6 +1422,10 @@ iwl_op_mode_mvm_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 	if (IWL_UCODE_MAJOR(mvm->fw->ucode_ver) <= 77)
 		trans->conf.fw_reset_handshake = false;
 
+	trans->conf.fragmented_pnvm =
+		fw_has_capa(&mvm->fw->ucode_capa,
+			    IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG);
+
 	mvm->sta_remove_requires_queue_remove =
 		iwl_fw_lookup_cmd_ver(mvm->fw,
 				      WIDE_ID(DATA_PATH_GROUP,
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
index d76fd8f91ebd..c914fd0ca505 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c
@@ -527,8 +527,7 @@ static int iwl_pcie_load_payloads_segments
 }
 
 int iwl_trans_pcie_ctx_info_v2_load_pnvm(struct iwl_trans *trans,
-					 const struct iwl_pnvm_image *pnvm_payloads,
-					 const struct iwl_ucode_capabilities *capa)
+					 const struct iwl_pnvm_image *pnvm_payloads)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
 	struct iwl_prph_scratch_ctrl_cfg *prph_sc_ctrl =
@@ -552,7 +551,7 @@ int iwl_trans_pcie_ctx_info_v2_load_pnvm(struct iwl_trans *trans,
 	}
 
 	/* save payloads in several DRAM sections */
-	if (fw_has_capa(capa, IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG)) {
+	if (trans->conf.fragmented_pnvm) {
 		ret = iwl_pcie_load_payloads_segments(trans,
 						      dram_regions,
 						      pnvm_payloads);
@@ -608,21 +607,19 @@ static void iwl_pcie_set_contig_pnvm(struct iwl_trans *trans)
 		cpu_to_le32(trans_pcie->pnvm_data.drams[0].size);
 }
 
-void iwl_trans_pcie_ctx_info_v2_set_pnvm(struct iwl_trans *trans,
-					 const struct iwl_ucode_capabilities *capa)
+void iwl_trans_pcie_ctx_info_v2_set_pnvm(struct iwl_trans *trans)
 {
 	if (trans->mac_cfg->device_family < IWL_DEVICE_FAMILY_AX210)
 		return;
 
-	if (fw_has_capa(capa, IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG))
+	if (trans->conf.fragmented_pnvm)
 		iwl_pcie_set_pnvm_segments(trans);
 	else
 		iwl_pcie_set_contig_pnvm(trans);
 }
 
 int iwl_trans_pcie_ctx_info_v2_load_reduce_power(struct iwl_trans *trans,
-						 const struct iwl_pnvm_image *payloads,
-						 const struct iwl_ucode_capabilities *capa)
+						 const struct iwl_pnvm_image *payloads)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
 	struct iwl_prph_scratch_ctrl_cfg *prph_sc_ctrl =
@@ -646,7 +643,7 @@ int iwl_trans_pcie_ctx_info_v2_load_reduce_power(struct iwl_trans *trans,
 	}
 
 	/* save payloads in several DRAM sections */
-	if (fw_has_capa(capa, IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG)) {
+	if (trans->conf.fragmented_pnvm) {
 		ret = iwl_pcie_load_payloads_segments(trans,
 						      dram_regions,
 						      payloads);
@@ -690,14 +687,12 @@ static void iwl_pcie_set_contig_reduce_power(struct iwl_trans *trans)
 		cpu_to_le32(trans_pcie->reduced_tables_data.drams[0].size);
 }
 
-void
-iwl_trans_pcie_ctx_info_v2_set_reduce_power(struct iwl_trans *trans,
-					    const struct iwl_ucode_capabilities *capa)
+void iwl_trans_pcie_ctx_info_v2_set_reduce_power(struct iwl_trans *trans)
 {
 	if (trans->mac_cfg->device_family < IWL_DEVICE_FAMILY_AX210)
 		return;
 
-	if (fw_has_capa(capa, IWL_UCODE_TLV_CAPA_FRAGMENTED_PNVM_IMG))
+	if (trans->conf.fragmented_pnvm)
 		iwl_pcie_set_reduce_power_segments(trans);
 	else
 		iwl_pcie_set_contig_reduce_power(trans);
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/iwl-context-info-v2.h b/drivers/net/wireless/intel/iwlwifi/pcie/iwl-context-info-v2.h
index a50e80cccadb..b432e37ff257 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/iwl-context-info-v2.h
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/iwl-context-info-v2.h
@@ -14,15 +14,10 @@ void iwl_pcie_ctxt_info_v2_kick(struct iwl_trans *trans);
 void iwl_pcie_ctxt_info_v2_free(struct iwl_trans *trans, bool alive);
 
 int iwl_trans_pcie_ctx_info_v2_load_pnvm(struct iwl_trans *trans,
-					 const struct iwl_pnvm_image *pnvm_payloads,
-					 const struct iwl_ucode_capabilities *capa);
-void iwl_trans_pcie_ctx_info_v2_set_pnvm(struct iwl_trans *trans,
-					 const struct iwl_ucode_capabilities *capa);
+					 const struct iwl_pnvm_image *pnvm_payloads);
+void iwl_trans_pcie_ctx_info_v2_set_pnvm(struct iwl_trans *trans);
 int
 iwl_trans_pcie_ctx_info_v2_load_reduce_power(struct iwl_trans *trans,
-					     const struct iwl_pnvm_image *payloads,
-					     const struct iwl_ucode_capabilities *capa);
-void
-iwl_trans_pcie_ctx_info_v2_set_reduce_power(struct iwl_trans *trans,
-					    const struct iwl_ucode_capabilities *capa);
+					     const struct iwl_pnvm_image *payloads);
+void iwl_trans_pcie_ctx_info_v2_set_reduce_power(struct iwl_trans *trans);
 #endif /* __iwl_context_info_file_v2_h__ */
-- 
2.34.1

