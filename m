Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329597;
	b=j9bcvyTm50Su+VLojpThNEM/tbNPLlVrEgR7mQqzxss8h/vt9IXM/cIGqes4DIRiAInr
	 XYCR5FA1c1F/kEpqK0SFJjAFrAwGd7Pj/XWgtIGEPn5O+PqVBvHv52Uyuac51o1dNkEWk
	 d2q+dCpzm8fIMcwAGK6RpIJ0XjfaPSuwp4w+P6f50M3kgCgxkkqN2m5wIVej1dPKM9kvE
	 iIzeQSzowFExXvDel4mjjQdevEYkf1BhfhMoM2e/ZV+G04RRFcHFEbjBkjTVJeAmdvQzE
	 54YckMVa2WyMnSEHofIZNBd7auAFs9W6EOpyn3NYapTNH+Bm/o6cmmpiYF6FOY59Syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=HhK1GwN199csqVvdWYZ6dVwJYZ9qyw8FhP42ofg8ki0=;
	b=AhxSIY4n2vmYpsnzXNaVVPx/v9n7gT5eotKr6GUUkvN+g1IEYEPOE29DoCUqkhNRAVJg
	 rwh9e+CwhhCFy/CMt0eKnpn+7UMtC8G0XAQqcvzpbI0M2bHgIZTQrd7BMV0huKKE9RxhP
	 Q39v4wuhi7IZSya1h9AXU0l4TToBCxY6h4GlWQgth4Lvp9YQCTbd561Gf3EGbrtGXpHAr
	 1LnAhqyPE1AXzefK7Qh8DKMi1cjiN4rHuJbrz3LQdgZ0KcVDomIo95R3dZHcQtR1V926l
	 sAYqj2Htm5WhpZFRPixY+uDM51S4pABMk8NFlNrdgmBfe/nZDx5glGQFVkDQmAM/O1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGnZvfim;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682B5606A6AA
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682B5606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGnZvfim
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329597; x=1827865597;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HhK1GwN199csqVvdWYZ6dVwJYZ9qyw8FhP42ofg8ki0=;
  b=GGnZvfimMt2AzfFVYzz/iMi5ojpXLmT9bABX/2L6L65JJmj7bByDFM4k
   /LmFNxNsoCBk34HtniBTeb034LQ9wCsjhS4+7WkHYYURyzs6a6fjAkzaS
   G6CT9Cz6hic51Q6WQGAkZOWWbehHPfLKHAzBxOQKSiC5/9WyvUC7LLR7D
   pUDU+KxDugdnrSuH32eL8Tw45JCWrqrEeB1ejeIeBCs1uxlzwZ8NZGL/a
   yPztTkvWk0aEtaMSwpdvm+qTjpPzlXNYGodSsskjLDSk7IvRVsxnb7zoQ
   d64NwxuoI7GI9xuwnNU9OP8dE1fepMgKKm6t5y9DRTn5xq9TkLGSQLBos
   w==;
X-CSE-ConnectionGUID: Ome+OVwmTYCO6DSvpih7DQ==
X-CSE-MsgGUID: ekC2X435TjybmLk5LRPJ0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160167"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160167"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:37 -0800
X-CSE-ConnectionGUID: GIMsshBtSQatdAWLyJhYYA==
X-CSE-MsgGUID: 254Q4otEQiGs8v3Aa79NoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554642"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:35 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 09/15] wifi: iwlwifi: let the op_mode send the TXQ allocation command
Date: Thu,  3 Dec 2026 22:28:08 +0200
Message-Id: <20261203222627.ebb363f0c6d3.I1810551528e69bb1502abac08545d16239e324fb@changeid>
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

Until now iwl_trans_txq_alloc() both allocated the transport TX queue
object (and its DMA) and sent the queue allocation command to the
firmware. This ties the FW command flow to the transport, which is not
where it belongs.

Let the op_mode own the FW command by passing a callback to
iwl_trans_txq_alloc(). The transport allocates the queue, hands the
TFD/byte-count DRAM addresses and the cyclic-buffer size code to the
callback in a struct iwl_txq_alloc_info, and gets the FW-assigned queue
id and write pointer back in a struct iwl_txq_alloc_result. It then
activates the queue, and releases it if either the callback or the
activation fails.

Each op_mode now builds the command itself and parses the response.

Assisted-by: GitHubCopilot:claude-opus-4.8
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  14 ++-
 .../net/wireless/intel/iwlwifi/iwl-trans.h    |  62 ++++++++--
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |   4 -
 drivers/net/wireless/intel/iwlwifi/mld/sta.c  |   5 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c   |  73 ++++++++++--
 drivers/net/wireless/intel/iwlwifi/mld/tx.h   |   2 +
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  |   6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c  |  88 +++++++++++++-
 .../wireless/intel/iwlwifi/pcie/internal.h    |  10 +-
 .../net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 112 +++++-------------
 10 files changed, 259 insertions(+), 117 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
index 8f01d042406d..0aefb24526a9 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
@@ -906,8 +906,13 @@ void iwl_trans_set_q_ptrs(struct iwl_trans *trans, int queue, int ptr)
 }
 IWL_EXPORT_SYMBOL(iwl_trans_set_q_ptrs);
 
-int iwl_trans_txq_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
-			u8 tid, int size, unsigned int wdg_timeout)
+int iwl_trans_txq_alloc(struct iwl_trans *trans, int size,
+			unsigned int wdg_timeout,
+			int (*add_txq_cmd)(struct iwl_op_mode *op_mode,
+					   const struct iwl_txq_alloc_info *info,
+					   struct iwl_txq_alloc_result *result,
+					   void *data),
+			void *data)
 {
 	might_sleep();
 
@@ -917,8 +922,9 @@ int iwl_trans_txq_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
 
 	if (WARN_ON_ONCE(!trans->ops->txq_alloc))
 		return -EOPNOTSUPP;
-	return trans->ops->txq_alloc(trans, flags, sta_mask, tid,
-				     size, wdg_timeout);
+
+	return trans->ops->txq_alloc(trans, size, wdg_timeout, add_txq_cmd,
+				     data);
 }
 IWL_EXPORT_SYMBOL(iwl_trans_txq_alloc);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
index 7e88c3f01763..e4f1cb0fd1ff 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
@@ -396,9 +396,6 @@ struct iwl_dump_sanitize_ops {
  * @cb_data_offs: offset inside skb->cb to store transport data at, must have
  *	space for at least two pointers
  * @fw_reset_handshake: firmware supports reset flow handshake
- * @queue_alloc_cmd_ver: queue allocation command version, set to 0
- *	for using the older SCD_QUEUE_CFG, set to the version of
- *	SCD_QUEUE_CONFIG_CMD otherwise.
  * @wide_cmd_header: true when ucode supports wide command header format
  * @rx_mpdu_cmd: MPDU RX command ID, must be assigned by opmode before
  *	starting the firmware, used for tracing
@@ -423,7 +420,6 @@ struct iwl_trans_config {
 
 	u8 cb_data_offs;
 	bool fw_reset_handshake;
-	u8 queue_alloc_cmd_ver;
 
 	bool wide_cmd_header;
 	u8 rx_mpdu_cmd, rx_mpdu_cmd_hdr_size;
@@ -878,8 +874,53 @@ int iwl_trans_get_rxq_dma_data(struct iwl_trans *trans, int queue,
 
 void iwl_trans_txq_free(struct iwl_trans *trans, int queue);
 
-int iwl_trans_txq_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
-			u8 tid, int size, unsigned int wdg_timeout);
+/**
+ * struct iwl_txq_alloc_info - info about a dynamically allocated TX queue
+ *
+ * Transport specific parameters needed by the op_mode for the txq allocation
+ *	command.
+ *
+ * @tfdq_dram_addr: DRAM address of the TFD circular buffer
+ * @bc_dram_addr: DRAM address of the byte count table
+ * @cb_size: size code of the TFD cyclic buffer (value is exponent - 3)
+ */
+struct iwl_txq_alloc_info {
+	dma_addr_t tfdq_dram_addr;
+	dma_addr_t bc_dram_addr;
+	u32 cb_size;
+};
+
+/**
+ * struct iwl_txq_alloc_result - The response from the firmware to the queue allocation command
+ *
+ * Filled in by the op_mode's queue allocation callback.
+ *
+ * @qid: queue ID assigned by the firmware
+ * @wr_ptr: initial write pointer of the queue
+ */
+struct iwl_txq_alloc_result {
+	u16 qid;
+	u16 wr_ptr;
+};
+
+/**
+ * iwl_trans_txq_alloc - allocate a TX queue.
+ * @trans: the transport
+ * @size: requested queue size
+ * @wdg_timeout: queue watchdog timeout
+ * @add_txq_cmd: op_mode callback that sends the queue allocation command to
+ *	the firmware based on @info and fills @result from the response
+ * @data: opaque data passed to @add_txq_cmd
+ *
+ * Return: the queue ID on success, a negative error code otherwise.
+ */
+int iwl_trans_txq_alloc(struct iwl_trans *trans, int size,
+			unsigned int wdg_timeout,
+			int (*add_txq_cmd)(struct iwl_op_mode *op_mode,
+					   const struct iwl_txq_alloc_info *info,
+					   struct iwl_txq_alloc_result *result,
+					   void *data),
+			void *data);
 
 void iwl_trans_txq_set_shared_mode(struct iwl_trans *trans,
 				   int txq_id, bool shared_mode);
@@ -1362,8 +1403,13 @@ struct iwl_trans_ops {
 	void (*txq_set_shared_mode)(struct iwl_trans *trans, u32 txq_id,
 				    bool shared_mode);
 	void (*set_q_ptrs)(struct iwl_trans *trans, int queue, int ptr);
-	int (*txq_alloc)(struct iwl_trans *trans, u32 flags, u32 sta_mask,
-			 u8 tid, int size, unsigned int wdg_timeout);
+	int (*txq_alloc)(struct iwl_trans *trans, int size,
+			 unsigned int wdg_timeout,
+			 int (*add_txq_cmd)(struct iwl_op_mode *op_mode,
+					    const struct iwl_txq_alloc_info *info,
+					    struct iwl_txq_alloc_result *result,
+					    void *data),
+			 void *data);
 	void (*txq_free)(struct iwl_trans *trans, int queue);
 	int (*rxq_dma_data)(struct iwl_trans *trans, int queue,
 			    struct iwl_trans_rxq_dma_data *data);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 562d3edc5c9e..17d272b3518e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -377,10 +377,6 @@ iwl_mld_configure_trans(struct iwl_op_mode *op_mode)
 	trans->conf.command_groups = iwl_mld_groups;
 	trans->conf.command_groups_size = ARRAY_SIZE(iwl_mld_groups);
 	trans->conf.fw_reset_handshake = true;
-	trans->conf.queue_alloc_cmd_ver =
-		iwl_fw_lookup_cmd_ver(mld->fw, WIDE_ID(DATA_PATH_GROUP,
-						       SCD_QUEUE_CONFIG_CMD),
-				      0);
 	trans->conf.cb_data_offs = offsetof(struct ieee80211_tx_info,
 					    driver_data[2]);
 	trans->conf.fseq_img = &mld->fw->fseq;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 551ad7895797..d97b3a13a8ab 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -14,6 +14,7 @@
 #include "agg.h"
 #include "tlc.h"
 #include "nan.h"
+#include "tx.h"
 #include "fw/api/sta.h"
 #include "fw/api/mac.h"
 #include "fw/api/rx.h"
@@ -1065,8 +1066,8 @@ static int iwl_mld_allocate_internal_txq(struct iwl_mld *mld,
 	size = max_t(u32, IWL_MGMT_QUEUE_SIZE,
 		     mld->trans->mac_cfg->base->min_txq_size);
 
-	queue = iwl_trans_txq_alloc(mld->trans, 0, sta_mask, tid, size,
-				    IWL_WATCHDOG_DISABLED);
+	queue = iwl_mld_alloc_fw_txq(mld, sta_mask, tid, size,
+				     IWL_WATCHDOG_DISABLED);
 
 	if (queue >= 0)
 		IWL_DEBUG_TX_QUEUES(mld,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 882e36aa1ec6..a0900021ce4f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -195,6 +195,65 @@ iwl_mld_get_queue_size(struct iwl_mld *mld, struct ieee80211_txq *txq)
 	return max_size;
 }
 
+struct iwl_mld_txq_alloc_data {
+	u32 sta_mask;
+	u8 tid;
+};
+
+static int iwl_mld_txq_alloc_cmd(struct iwl_op_mode *op_mode,
+				 const struct iwl_txq_alloc_info *info,
+				 struct iwl_txq_alloc_result *result,
+				 void *data)
+{
+	const struct iwl_mld_txq_alloc_data *params = data;
+	struct iwl_mld *mld = IWL_OP_MODE_GET_MLD(op_mode);
+	struct iwl_scd_queue_cfg_cmd cmd = {
+		.operation = cpu_to_le32(IWL_SCD_QUEUE_ADD),
+		.u.add.tfdq_dram_addr = cpu_to_le64(info->tfdq_dram_addr),
+		.u.add.bc_dram_addr = cpu_to_le64(info->bc_dram_addr),
+		.u.add.cb_size = cpu_to_le32(info->cb_size),
+		.u.add.sta_mask = cpu_to_le32(params->sta_mask),
+		.u.add.tid = params->tid,
+	};
+	struct iwl_host_cmd hcmd = {
+		.id = WIDE_ID(DATA_PATH_GROUP, SCD_QUEUE_CONFIG_CMD),
+		.flags = CMD_WANT_SKB,
+		.data = { &cmd, },
+		.len = { sizeof(cmd), },
+	};
+	struct iwl_tx_queue_cfg_rsp *rsp;
+	int ret;
+
+	ret = iwl_mld_send_cmd(mld, &hcmd);
+	if (ret)
+		return ret;
+
+	if (WARN_ON(iwl_rx_packet_payload_len(hcmd.resp_pkt) != sizeof(*rsp))) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	rsp = (void *)hcmd.resp_pkt->data;
+	result->qid = le16_to_cpu(rsp->queue_number);
+	result->wr_ptr = le16_to_cpu(rsp->write_pointer);
+
+out:
+	iwl_free_resp(&hcmd);
+	return ret;
+}
+
+int iwl_mld_alloc_fw_txq(struct iwl_mld *mld, u32 sta_mask,
+			 u8 tid, int size, unsigned int timeout)
+{
+	struct iwl_mld_txq_alloc_data data = {
+		.sta_mask = sta_mask,
+		.tid = tid,
+	};
+
+	return iwl_trans_txq_alloc(mld->trans, size, timeout,
+				   iwl_mld_txq_alloc_cmd, &data);
+}
+
 static int iwl_mld_allocate_txq(struct iwl_mld *mld, struct ieee80211_txq *txq)
 {
 	u8 tid = txq->tid == IEEE80211_NUM_TIDS ? IWL_MGMT_TID : txq->tid;
@@ -202,6 +261,8 @@ static int iwl_mld_allocate_txq(struct iwl_mld *mld, struct ieee80211_txq *txq)
 	unsigned int watchdog_timeout;
 	int queue, size;
 
+	lockdep_assert_wiphy(mld->wiphy);
+
 	switch (txq->vif->type) {
 	case NL80211_IFTYPE_AP:		/* STA might go to PS */
 	case NL80211_IFTYPE_NAN_DATA:	/* peer might ULW/break schedule */
@@ -212,17 +273,14 @@ static int iwl_mld_allocate_txq(struct iwl_mld *mld, struct ieee80211_txq *txq)
 		break;
 	}
 
-	lockdep_assert_wiphy(mld->wiphy);
-
 	if (tid == IWL_MGMT_TID)
 		size = max_t(u32, IWL_MGMT_QUEUE_SIZE,
 			     mld->trans->mac_cfg->base->min_txq_size);
 	else
 		size = iwl_mld_get_queue_size(mld, txq);
 
-	queue = iwl_trans_txq_alloc(mld->trans, 0, fw_sta_mask, tid, size,
-				    watchdog_timeout);
-
+	queue = iwl_mld_alloc_fw_txq(mld, fw_sta_mask, tid, size,
+				     watchdog_timeout);
 	if (queue >= 0)
 		IWL_DEBUG_TX_QUEUES(mld,
 				    "Enabling TXQ #%d for sta mask 0x%x tid %d\n",
@@ -237,7 +295,6 @@ static int iwl_mld_add_txq(struct iwl_mld *mld, struct ieee80211_txq *txq)
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	/* This will alse send the SCD_QUEUE_CONFIG_CMD */
 	id = iwl_mld_allocate_txq(mld, txq);
 	if (id < 0)
 		return id;
@@ -1484,7 +1541,9 @@ int iwl_mld_update_sta_txqs(struct iwl_mld *mld,
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	if (mld->trans->conf.queue_alloc_cmd_ver >= 4)
+	if (iwl_fw_lookup_cmd_ver(mld->fw,
+				  WIDE_ID(DATA_PATH_GROUP, SCD_QUEUE_CONFIG_CMD),
+				  0) >= 4)
 		cmd.u.modify.flags =
 			cpu_to_le16(IWL_SCD_QUEUE_MODIFY_FLAG_STA_MSK);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.h b/drivers/net/wireless/intel/iwlwifi/mld/tx.h
index a376e8c9c500..4dda0a1a9213 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.h
@@ -55,6 +55,8 @@ iwl_mld_txq_from_mac80211(struct ieee80211_txq *txq)
 void iwl_mld_add_txqs_wk(struct wiphy *wiphy, struct wiphy_work *wk);
 void iwl_mld_remove_txq(struct iwl_mld *mld, struct ieee80211_txq *txq);
 void iwl_mld_add_txq_list(struct iwl_mld *mld);
+int iwl_mld_alloc_fw_txq(struct iwl_mld *mld, u32 sta_mask,
+			 u8 tid, int size, unsigned int timeout);
 void
 iwl_mld_free_txq(struct iwl_mld *mld, u32 fw_sta_mask, u32 tid, u32 queue_id);
 void iwl_mld_tx_from_txq(struct iwl_mld *mld, struct ieee80211_txq *txq);
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index 34e7cfac420e..870304112421 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1422,13 +1422,11 @@ iwl_op_mode_mvm_start(struct iwl_trans *trans, const struct iwl_rf_cfg *cfg,
 	if (IWL_UCODE_MAJOR(mvm->fw->ucode_ver) <= 77)
 		trans->conf.fw_reset_handshake = false;
 
-	trans->conf.queue_alloc_cmd_ver =
+	mvm->sta_remove_requires_queue_remove =
 		iwl_fw_lookup_cmd_ver(mvm->fw,
 				      WIDE_ID(DATA_PATH_GROUP,
 					      SCD_QUEUE_CONFIG_CMD),
-				      0);
-	mvm->sta_remove_requires_queue_remove =
-		trans->conf.queue_alloc_cmd_ver > 0;
+				      0) > 0;
 
 	mvm->mld_api_is_used = iwl_mvm_has_mld_api(mvm->fw);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
index 45f5816abcb7..db8a4273d632 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/sta.c
@@ -842,6 +842,91 @@ static int iwl_mvm_get_queue_size(struct ieee80211_sta *sta)
 	return max_size;
 }
 
+struct iwl_mvm_txq_alloc_data {
+	u32 sta_mask;
+	u8 tid;
+};
+
+static int iwl_mvm_txq_alloc_cmd(struct iwl_op_mode *op_mode,
+				 const struct iwl_txq_alloc_info *info,
+				 struct iwl_txq_alloc_result *result,
+				 void *data)
+{
+	const struct iwl_mvm_txq_alloc_data *params = data;
+	struct iwl_mvm *mvm = IWL_OP_MODE_GET_MVM(op_mode);
+	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mvm->fw,
+					   WIDE_ID(DATA_PATH_GROUP,
+						   SCD_QUEUE_CONFIG_CMD), 0);
+	union {
+		struct iwl_tx_queue_cfg_cmd old;
+		struct iwl_scd_queue_cfg_cmd new;
+	} cmd = {};
+	struct iwl_host_cmd hcmd = {
+		.flags = CMD_WANT_SKB,
+	};
+	struct iwl_tx_queue_cfg_rsp *rsp;
+	int ret;
+
+	if (cmd_ver == 0) {
+		if (hweight32(params->sta_mask) != 1)
+			return -EINVAL;
+
+		cmd.old.tfdq_addr = cpu_to_le64(info->tfdq_dram_addr);
+		cmd.old.byte_cnt_addr = cpu_to_le64(info->bc_dram_addr);
+		cmd.old.cb_size = cpu_to_le32(info->cb_size);
+		cmd.old.flags = cpu_to_le16(TX_QUEUE_CFG_ENABLE_QUEUE);
+		cmd.old.tid = params->tid;
+		cmd.old.sta_id = ffs(params->sta_mask) - 1;
+
+		hcmd.id = SCD_QUEUE_CFG;
+		hcmd.len[0] = sizeof(cmd.old);
+		hcmd.data[0] = &cmd.old;
+	} else if (cmd_ver == 3) {
+		cmd.new.operation = cpu_to_le32(IWL_SCD_QUEUE_ADD);
+		cmd.new.u.add.tfdq_dram_addr =
+			cpu_to_le64(info->tfdq_dram_addr);
+		cmd.new.u.add.bc_dram_addr = cpu_to_le64(info->bc_dram_addr);
+		cmd.new.u.add.cb_size = cpu_to_le32(info->cb_size);
+		cmd.new.u.add.sta_mask = cpu_to_le32(params->sta_mask);
+		cmd.new.u.add.tid = params->tid;
+
+		hcmd.id = WIDE_ID(DATA_PATH_GROUP, SCD_QUEUE_CONFIG_CMD);
+		hcmd.len[0] = sizeof(cmd.new);
+		hcmd.data[0] = &cmd.new;
+	} else {
+		return -EOPNOTSUPP;
+	}
+
+	ret = iwl_mvm_send_cmd(mvm, &hcmd);
+	if (ret)
+		return ret;
+
+	if (WARN_ON(iwl_rx_packet_payload_len(hcmd.resp_pkt) != sizeof(*rsp))) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	rsp = (void *)hcmd.resp_pkt->data;
+	result->qid = le16_to_cpu(rsp->queue_number);
+	result->wr_ptr = le16_to_cpu(rsp->write_pointer);
+
+out:
+	iwl_free_resp(&hcmd);
+	return ret;
+}
+
+static int iwl_mvm_alloc_fw_txq(struct iwl_mvm *mvm, u32 sta_mask,
+				u8 tid, int size, unsigned int timeout)
+{
+	struct iwl_mvm_txq_alloc_data data = {
+		.sta_mask = sta_mask,
+		.tid = tid,
+	};
+
+	return iwl_trans_txq_alloc(mvm->trans, size, timeout,
+				   iwl_mvm_txq_alloc_cmd, &data);
+}
+
 int iwl_mvm_tvqm_enable_txq(struct iwl_mvm *mvm,
 			    struct ieee80211_sta *sta,
 			    u8 sta_id, u8 tid, unsigned int timeout)
@@ -881,8 +966,7 @@ int iwl_mvm_tvqm_enable_txq(struct iwl_mvm *mvm,
 	if (!sta_mask)
 		return -EINVAL;
 
-	queue = iwl_trans_txq_alloc(mvm->trans, 0, sta_mask,
-				    tid, size, timeout);
+	queue = iwl_mvm_alloc_fw_txq(mvm, sta_mask, tid, size, timeout);
 
 	if (queue >= 0)
 		IWL_DEBUG_TX_QUEUES(mvm,
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/internal.h b/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
index 28b2f670db90..eaf369dbf17b 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/internal.h
@@ -837,9 +837,13 @@ void iwl_txq_gen2_tfd_unmap(struct iwl_trans *trans,
 			    struct iwl_cmd_meta *meta,
 			    struct iwl_tfh_tfd *tfd);
 
-int iwl_txq_dyn_alloc(struct iwl_trans *trans, u32 flags,
-		      u32 sta_mask, u8 tid,
-		      int size, unsigned int timeout);
+int iwl_txq_dyn_alloc(struct iwl_trans *trans, int size,
+		      unsigned int timeout,
+		      int (*add_txq_cmd)(struct iwl_op_mode *op_mode,
+					 const struct iwl_txq_alloc_info *info,
+					 struct iwl_txq_alloc_result *result,
+					 void *data),
+		      void *data);
 
 int iwl_txq_gen2_tx(struct iwl_trans *trans, struct sk_buff *skb,
 		    struct iwl_device_tx_cmd *dev_cmd, int txq_id);
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
index 3dcb62a67e2f..7049ae30817e 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
@@ -962,46 +962,27 @@ iwl_txq_dyn_alloc_dma(struct iwl_trans *trans, int size, unsigned int timeout)
 	return ERR_PTR(ret);
 }
 
-static int iwl_pcie_txq_alloc_response(struct iwl_trans *trans,
-				       struct iwl_txq *txq,
-				       struct iwl_host_cmd *hcmd)
+static int iwl_txq_dyn_activate(struct iwl_trans *trans, struct iwl_txq *txq,
+				const struct iwl_txq_alloc_result *result)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
-	struct iwl_tx_queue_cfg_rsp *rsp;
-	int ret, qid;
-	u32 wr_ptr;
-
-	if (WARN_ON(iwl_rx_packet_payload_len(hcmd->resp_pkt) !=
-		    sizeof(*rsp))) {
-		ret = -EINVAL;
-		goto error_free_resp;
-	}
-
-	rsp = (void *)hcmd->resp_pkt->data;
-	qid = le16_to_cpu(rsp->queue_number);
-	wr_ptr = le16_to_cpu(rsp->write_pointer);
+	u16 qid = result->qid;
+	int wr_ptr;
 
 	if (qid >= ARRAY_SIZE(trans_pcie->txqs.txq)) {
 		WARN_ONCE(1, "queue index %d unsupported", qid);
-		ret = -EIO;
-		goto error_free_resp;
-	}
-
-	if (test_and_set_bit(qid, trans_pcie->txqs.queue_used)) {
-		WARN_ONCE(1, "queue %d already used", qid);
-		ret = -EIO;
-		goto error_free_resp;
+		return -EIO;
 	}
 
 	if (WARN_ONCE(trans_pcie->txqs.txq[qid],
-		      "queue %d already allocated\n", qid)) {
-		ret = -EIO;
-		goto error_free_resp;
-	}
+		      "queue %d already allocated\n", qid))
+		return -EIO;
 
 	txq->id = qid;
 	trans_pcie->txqs.txq[qid] = txq;
-	wr_ptr &= (trans->mac_cfg->base->max_tfd_queue_size - 1);
+	set_bit(qid, trans_pcie->txqs.queue_used);
+	wr_ptr = result->wr_ptr &
+		 (trans->mac_cfg->base->max_tfd_queue_size - 1);
 
 	/* Place first TFD at index corresponding to start sequence number */
 	txq->read_ptr = wr_ptr;
@@ -1009,27 +990,21 @@ static int iwl_pcie_txq_alloc_response(struct iwl_trans *trans,
 
 	IWL_DEBUG_TX_QUEUES(trans, "Activate queue %d\n", qid);
 
-	iwl_free_resp(hcmd);
-	return qid;
-
-error_free_resp:
-	iwl_free_resp(hcmd);
-	iwl_txq_gen2_free_memory(trans, txq);
-	return ret;
+	return 0;
 }
 
-int iwl_txq_dyn_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
-		      u8 tid, int size, unsigned int timeout)
+int iwl_txq_dyn_alloc(struct iwl_trans *trans, int size,
+		      unsigned int timeout,
+		      int (*add_txq_cmd)(struct iwl_op_mode *op_mode,
+					 const struct iwl_txq_alloc_info *info,
+					 struct iwl_txq_alloc_result *result,
+					 void *data),
+		      void *data)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
+	struct iwl_txq_alloc_result result;
+	struct iwl_txq_alloc_info info;
 	struct iwl_txq *txq;
-	union {
-		struct iwl_tx_queue_cfg_cmd old;
-		struct iwl_scd_queue_cfg_cmd new;
-	} cmd;
-	struct iwl_host_cmd hcmd = {
-		.flags = CMD_WANT_SKB,
-	};
 	int ret;
 
 	/* take the min with bytecount table entries allowed */
@@ -1048,9 +1023,8 @@ int iwl_txq_dyn_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
 				break;
 
 			IWL_DEBUG_TX_QUEUES(trans,
-					    "Failed allocating TXQ of size %d for sta mask %x tid %d, ret: %ld\n",
-					    size, sta_mask, tid,
-					    PTR_ERR(txq));
+					    "Failed allocating TXQ of size %d, ret: %ld\n",
+					    size, PTR_ERR(txq));
 			size /= 2;
 		} while (size >= 16);
 	}
@@ -1058,47 +1032,19 @@ int iwl_txq_dyn_alloc(struct iwl_trans *trans, u32 flags, u32 sta_mask,
 	if (IS_ERR(txq))
 		return PTR_ERR(txq);
 
-	if (trans->conf.queue_alloc_cmd_ver == 0) {
-		memset(&cmd.old, 0, sizeof(cmd.old));
-		cmd.old.tfdq_addr = cpu_to_le64(txq->dma_addr);
-		cmd.old.byte_cnt_addr = cpu_to_le64(txq->bc_tbl.dma);
-		cmd.old.cb_size = cpu_to_le32(TFD_QUEUE_CB_SIZE(size));
-		cmd.old.flags = cpu_to_le16(flags | TX_QUEUE_CFG_ENABLE_QUEUE);
-		cmd.old.tid = tid;
+	info.tfdq_dram_addr = txq->dma_addr;
+	info.bc_dram_addr = txq->bc_tbl.dma;
+	info.cb_size = TFD_QUEUE_CB_SIZE(size);
 
-		if (hweight32(sta_mask) != 1) {
-			ret = -EINVAL;
-			goto error;
-		}
-		cmd.old.sta_id = ffs(sta_mask) - 1;
-
-		hcmd.id = SCD_QUEUE_CFG;
-		hcmd.len[0] = sizeof(cmd.old);
-		hcmd.data[0] = &cmd.old;
-	} else if (trans->conf.queue_alloc_cmd_ver == 3 ||
-		   trans->conf.queue_alloc_cmd_ver == 4) {
-		memset(&cmd.new, 0, sizeof(cmd.new));
-		cmd.new.operation = cpu_to_le32(IWL_SCD_QUEUE_ADD);
-		cmd.new.u.add.tfdq_dram_addr = cpu_to_le64(txq->dma_addr);
-		cmd.new.u.add.bc_dram_addr = cpu_to_le64(txq->bc_tbl.dma);
-		cmd.new.u.add.cb_size = cpu_to_le32(TFD_QUEUE_CB_SIZE(size));
-		cmd.new.u.add.flags = cpu_to_le32(flags);
-		cmd.new.u.add.sta_mask = cpu_to_le32(sta_mask);
-		cmd.new.u.add.tid = tid;
-
-		hcmd.id = WIDE_ID(DATA_PATH_GROUP, SCD_QUEUE_CONFIG_CMD);
-		hcmd.len[0] = sizeof(cmd.new);
-		hcmd.data[0] = &cmd.new;
-	} else {
-		ret = -EOPNOTSUPP;
+	ret = add_txq_cmd(trans->op_mode, &info, &result, data);
+	if (ret)
 		goto error;
-	}
 
-	ret = iwl_trans_send_cmd(trans, &hcmd);
+	ret = iwl_txq_dyn_activate(trans, txq, &result);
 	if (ret)
 		goto error;
 
-	return iwl_pcie_txq_alloc_response(trans, txq, &hcmd);
+	return result.qid;
 
 error:
 	iwl_txq_gen2_free_memory(trans, txq);
-- 
2.34.1

