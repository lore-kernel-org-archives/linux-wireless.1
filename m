Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499147;
	b=Z2N64vqDvs4USjphu3QdqRvTU7K/K513uktHRkRN22Ma1J22RSayaK00a7CxlZa2ZGm/
	 HkoL/EgzryPfshUj6Zxcnmb3WKs+8liLsuGPRZL2kOoJnQc27Skb7IvovfIsCkHXqYGFh
	 TdFGTbyLZ0l5ksu8a4xbi3HzDMENoDERqg1Si/C7QJMlMKpcf85M1kP4scJu245ScmlyF
	 sJ3J+Zd1hPmWWVYhNSOj65GouD6kqc9v1tVwXiQRSjzjspbmbJTYDNDeCDkS/n7ElxHX4
	 PwIsmAArk5xF21DFQ6uir0QoB+Rt2bn0UZFD1EOBo1NS/Vjt1tmUkvJsGAMnIi4FMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499147;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=q68owQ1y+hJUCPwtsqincZdEn+pBRsdJoiBkuveFZHo=;
	b=4lwT3ybFVZBPwus/DTphVkZnTXnS69VH8m1MOgsx8aKLmZwExsRwOZu8DNJKc/5HRVAV
	 X+Z3FQtRxjNKfCPFkrnzGMpimWKM5lRqoM8fe3qjqq8lZOevuu7iDEA2bb1OVVcYhelv9
	 VZ+OI4i4LtkPYW7oCTiDYMmZVnag2vg0mSkNipImimc+5mCIQMIos/KvlLwMnUdkLOxYa
	 6QthZNb7bjNOxyAkJCYMsisYGPVvtFfPHqFZ4Fx7FQl2yDZB5oL0tFMrfE0GVvMO5lZGp
	 iqhhmOhBXMEgC8WjoacMtkQGUlLc4qc+MTau75KaB4dP3BUriF9vpX/2rnwfEls5G0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DbiiEHNe;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95FA606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DbiiEHNe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499147; x=1828035147;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q68owQ1y+hJUCPwtsqincZdEn+pBRsdJoiBkuveFZHo=;
  b=DbiiEHNeFzoQNKHPHwh2/MSHqkr+s9ThQRlIt9ZbKfjOuBFQE8SsEhsf
   ufDszO+8Ogn11YCpdCJ2l1itkLGNIqBFLC9RpGj8egoThsf/FDp2r7y06
   ltVxmWRWhR0lX/f1PEZY7SfwUu/Uo2iWoxbOXCq4NtthB2sJFhPIhocTX
   4v12i1HCAfaTN5NiiyfHbWMXskf+4PjZC9txF0Lnom2Hbyk+hMqaGTdoM
   vz2Hhq1ggWC28ItghkqzuK+A8YVTMDMTjfxHY3yQ/vTgmvgZWlH1Baejl
   +LNVieEzdmapIhm3DwQk4dRrx3HY6hG1k/Ea7kQqzLjaEHCpS/WHC9ynw
   w==;
X-CSE-ConnectionGUID: UxjWny3XTlyFn0pfAWEHDg==
X-CSE-MsgGUID: sBd1E6s7QuegpR/z6bP/Yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466663"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466663"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:27 -0800
X-CSE-ConnectionGUID: y91oFtVOTiaHhC20//gMzw==
X-CSE-MsgGUID: fqNjq3ZJTDGQDz6dpFTZXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904062"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:25 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: pcie: split iwl_pcie_rx_handle_rb
Date: Sat,  5 Dec 2026 21:33:58 +0200
Message-Id: <20261205213217.06ccbb09d38e.I7c6f713052c21178a862f55758cb23bd1e5f2446@changeid>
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

From: Benjamin Berg <benjamin.berg@intel.com>

Split out two helpers from iwl_pcie_rx_handle_rb to simplify the
function a bit. This is in preparation for further changes that
implement split RB handling.

Assisted-by: LLM
Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c | 197 +++++++++++--------
 1 file changed, 115 insertions(+), 82 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
index f033bb51dcca..a6ad557a4548 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
@@ -1297,6 +1297,118 @@ static void iwl_pcie_rx_reuse_rbd(struct iwl_trans *trans,
 	}
 }
 
+/*
+ * iwl_pcie_rx_recycle_rbd - give an RB descriptor back to the free/used lists
+ *
+ * Re-maps the page for the device if we still own it, otherwise hands the
+ * (now page-less) RBD over to the allocator.
+ */
+static void iwl_pcie_rx_recycle_rbd(struct iwl_trans *trans,
+				    struct iwl_rxq *rxq,
+				    struct iwl_rx_mem_buffer *rxb,
+				    bool emergency, bool page_stolen)
+{
+	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
+
+	/* page was stolen from us -- free our reference */
+	if (page_stolen) {
+		__free_pages(rxb->page, trans_pcie->rx_page_order);
+		rxb->page = NULL;
+	}
+
+	/*
+	 * Reuse the page if possible. For notification packets and
+	 * SKBs that fail to Rx correctly, add them back into the
+	 * rx_free list for reuse later.
+	 */
+	if (rxb->page) {
+		rxb->page_dma =
+			dma_map_page(trans->dev, rxb->page, rxb->offset,
+				     trans_pcie->rx_buf_bytes,
+				     DMA_FROM_DEVICE);
+		if (dma_mapping_error(trans->dev, rxb->page_dma)) {
+			/*
+			 * free the page(s) as well to not break
+			 * the invariant that the items on the used
+			 * list have no page(s)
+			 */
+			__free_pages(rxb->page, trans_pcie->rx_page_order);
+			rxb->page = NULL;
+			iwl_pcie_rx_reuse_rbd(trans, rxb, rxq, emergency);
+		} else {
+			list_add_tail(&rxb->list, &rxq->rx_free);
+			rxq->free_count++;
+		}
+	} else {
+		iwl_pcie_rx_reuse_rbd(trans, rxb, rxq, emergency);
+	}
+}
+
+/*
+ * iwl_pcie_rx_handle_pkt - hand a single RX packet to the op mode
+ *
+ * Returns true if the page was stolen.
+ */
+static bool iwl_pcie_rx_handle_pkt(struct iwl_trans *trans,
+				   struct iwl_rxq *rxq,
+				   struct iwl_rx_cmd_buffer *rxcb,
+				   struct iwl_rx_packet *pkt, int len)
+{
+	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
+	struct iwl_txq *txq = trans_pcie->txqs.txq[trans->conf.cmd_queue];
+	bool reclaim;
+
+	maybe_trace_iwlwifi_dev_rx(trans, pkt, len);
+
+	/* Reclaim a command buffer only if this packet is a response
+	 *   to a (driver-originated) command.
+	 * If the packet (e.g. Rx frame) originated from uCode,
+	 *   there is no command buffer to reclaim.
+	 * Ucode should set SEQ_RX_FRAME bit if ucode-originated,
+	 *   but apparently a few don't get set; catch them here.
+	 */
+	reclaim = !(pkt->hdr.sequence & SEQ_RX_FRAME);
+	if (reclaim && !pkt->hdr.group_id) {
+		for (int i = 0; i < trans->conf.n_no_reclaim_cmds; i++) {
+			if (trans->conf.no_reclaim_cmds[i] == pkt->hdr.cmd) {
+				reclaim = false;
+				break;
+			}
+		}
+	}
+
+	if (rxq->id == IWL_DEFAULT_RX_QUEUE)
+		iwl_op_mode_rx(trans->op_mode, &rxq->napi, rxcb);
+	else
+		iwl_op_mode_rx_rss(trans->op_mode, &rxq->napi, rxcb, rxq->id);
+
+	/*
+	 * After here, we should always check rxcb->_page_stolen,
+	 * if it is true then one of the handlers took the page.
+	 */
+
+	if (reclaim && txq) {
+		u16 sequence = le16_to_cpu(pkt->hdr.sequence);
+		int index = SEQ_TO_INDEX(sequence);
+		int cmd_index = iwl_txq_get_cmd_index(txq, index);
+
+		kfree_sensitive(txq->entries[cmd_index].free_buf);
+		txq->entries[cmd_index].free_buf = NULL;
+
+		/* Invoke any callbacks, transfer the buffer to caller,
+		 * and fire off the (possibly) blocking
+		 * iwl_trans_send_cmd()
+		 * as we reclaim the driver command queue
+		 */
+		if (!rxcb->_page_stolen)
+			iwl_pcie_hcmd_complete(trans, rxcb);
+		else
+			IWL_WARN(trans, "Claim null rxb?\n");
+	}
+
+	return rxcb->_page_stolen;
+}
+
 static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 				struct iwl_rxq *rxq,
 				struct iwl_rx_mem_buffer *rxb,
@@ -1304,7 +1416,6 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 				int i)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
-	struct iwl_txq *txq = trans_pcie->txqs.txq[trans->conf.cmd_queue];
 	bool page_stolen = false;
 	int max_len = trans_pcie->rx_buf_bytes;
 	u32 offset = 0;
@@ -1316,7 +1427,6 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 
 	while (offset + sizeof(u32) + sizeof(struct iwl_cmd_header) < max_len) {
 		struct iwl_rx_packet *pkt;
-		bool reclaim;
 		int len;
 		struct iwl_rx_cmd_buffer rxcb = {
 			._offset = rxb->offset + offset,
@@ -1359,91 +1469,14 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 		if (len < sizeof(*pkt) || offset > max_len)
 			break;
 
-		maybe_trace_iwlwifi_dev_rx(trans, pkt, len);
-
-		/* Reclaim a command buffer only if this packet is a response
-		 *   to a (driver-originated) command.
-		 * If the packet (e.g. Rx frame) originated from uCode,
-		 *   there is no command buffer to reclaim.
-		 * Ucode should set SEQ_RX_FRAME bit if ucode-originated,
-		 *   but apparently a few don't get set; catch them here. */
-		reclaim = !(pkt->hdr.sequence & SEQ_RX_FRAME);
-		if (reclaim && !pkt->hdr.group_id) {
-			int i;
-
-			for (i = 0; i < trans->conf.n_no_reclaim_cmds; i++) {
-				if (trans->conf.no_reclaim_cmds[i] ==
-							pkt->hdr.cmd) {
-					reclaim = false;
-					break;
-				}
-			}
-		}
-
-		if (rxq->id == IWL_DEFAULT_RX_QUEUE)
-			iwl_op_mode_rx(trans->op_mode, &rxq->napi,
-				       &rxcb);
-		else
-			iwl_op_mode_rx_rss(trans->op_mode, &rxq->napi,
-					   &rxcb, rxq->id);
-
-		/*
-		 * After here, we should always check rxcb._page_stolen,
-		 * if it is true then one of the handlers took the page.
-		 */
-
-		if (reclaim && txq) {
-			u16 sequence = le16_to_cpu(pkt->hdr.sequence);
-			int index = SEQ_TO_INDEX(sequence);
-			int cmd_index = iwl_txq_get_cmd_index(txq, index);
-
-			kfree_sensitive(txq->entries[cmd_index].free_buf);
-			txq->entries[cmd_index].free_buf = NULL;
-
-			/* Invoke any callbacks, transfer the buffer to caller,
-			 * and fire off the (possibly) blocking
-			 * iwl_trans_send_cmd()
-			 * as we reclaim the driver command queue */
-			if (!rxcb._page_stolen)
-				iwl_pcie_hcmd_complete(trans, &rxcb);
-			else
-				IWL_WARN(trans, "Claim null rxb?\n");
-		}
+		page_stolen |= iwl_pcie_rx_handle_pkt(trans, rxq, &rxcb,
+						      pkt, len);
 
-		page_stolen |= rxcb._page_stolen;
 		if (trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_AX210)
 			break;
 	}
 
-	/* page was stolen from us -- free our reference */
-	if (page_stolen) {
-		__free_pages(rxb->page, trans_pcie->rx_page_order);
-		rxb->page = NULL;
-	}
-
-	/* Reuse the page if possible. For notification packets and
-	 * SKBs that fail to Rx correctly, add them back into the
-	 * rx_free list for reuse later. */
-	if (rxb->page != NULL) {
-		rxb->page_dma =
-			dma_map_page(trans->dev, rxb->page, rxb->offset,
-				     trans_pcie->rx_buf_bytes,
-				     DMA_FROM_DEVICE);
-		if (dma_mapping_error(trans->dev, rxb->page_dma)) {
-			/*
-			 * free the page(s) as well to not break
-			 * the invariant that the items on the used
-			 * list have no page(s)
-			 */
-			__free_pages(rxb->page, trans_pcie->rx_page_order);
-			rxb->page = NULL;
-			iwl_pcie_rx_reuse_rbd(trans, rxb, rxq, emergency);
-		} else {
-			list_add_tail(&rxb->list, &rxq->rx_free);
-			rxq->free_count++;
-		}
-	} else
-		iwl_pcie_rx_reuse_rbd(trans, rxb, rxq, emergency);
+	iwl_pcie_rx_recycle_rbd(trans, rxq, rxb, emergency, page_stolen);
 }
 
 static struct iwl_rx_mem_buffer *iwl_pcie_get_rxb(struct iwl_trans *trans,
-- 
2.34.1

