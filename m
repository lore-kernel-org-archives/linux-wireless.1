Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499149;
	b=fYXE5lRu+zB6eKfBfOd6PxhFvkBxsEQb+enBK8yOWtXfP9JhW7zE8d1KNlsq/OcW4QSn
	 UctNPOl1xEUBpBJP/L9ileD6Hxr9opsHyc//DuBAdUQMjHbSoSp984NN+Dwt2YkYckNGG
	 SDLU50UxD+mHnG7sRGGVK02V8DHM9s4vj98coSCzUOaCzGy5sIxgbl0g5yKpgnDuFvT0n
	 TvrTHw7T7xMzyho48CrcE0NgLwPeVspIpid3FVbtaGyvxR+mJ93Gdjsj2feF8Pyw/R8e2
	 TFct/CgIFwyIQwgSmg5DH8TvESRqSkN/PpOh9FPKfjohfXp+mMXNqH8110aLkyTnQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=10V6uXFE+QO3zVqeUtXAtNOdwAlwq6Dnn+4QHZbok4E=;
	b=J9X+8UAHvkqyZQZ8wE2QlaqKVvGvMYqmvicB7bzYfj8G9cmec9jrESJXBP6AzqCp5dyO
	 G/xbOuVvrT9iP+M85UZjQ9ZvE+gjyFMZcqQ9DCF2ENj+EIqfOD6LEuem9Can/FFM3/Tfc
	 nQpyMABagsLAOkdpZuoEwCcdqKoOAQ4n/jmCZZ2eAt0OE4HiYWM54gp780lTLpbCRA7tP
	 wPRvD9m77lc/i07F9wQHh/YiqFZeu31ywyCQQrKD5lEODkpzrS6SCNWZzXckXLL+patMv
	 gxnaTIUBE8TcZ7b5tfG4wqrOI6GJRZ9lYm9r9kaiHs6Io3PvfvYTX6GPVFSYYNkCdXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpUVB0U0;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A032606A338
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A032606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpUVB0U0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499149; x=1828035149;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=10V6uXFE+QO3zVqeUtXAtNOdwAlwq6Dnn+4QHZbok4E=;
  b=OpUVB0U0shjpmAlV6dK6DtNeo2UOFADPt2UT5M4ckPYtSXLWFKncl5zM
   VhAW/Za4mHEfnnC5U2Ni8SHPH2ze8t6CGYTMuenaw24cyr3I/zsMcwV0B
   5aW5HWZ7XtpHyRxtLx7HB6XmEDxlg7JMcORbxNo3ZaZ+q6m8yg+2iqwqH
   DJzu0GQ99puanzKgxWdu2iJZa/j+XqfGFjhxBv1wwIne2FMS1qQ2Uscip
   uGXM+3nF/viY/RfBpGmR3iRGb6KRzFaXFJWT+FxNbi+LPVLuUTEchT+id
   5CSkYtcBbv/vzTEkpuCWqLcyWbnjvHK0NLG0Rdidio77IjFrifd9FxK09
   g==;
X-CSE-ConnectionGUID: GjiPE7U9QSG8pL8SIw6YNg==
X-CSE-MsgGUID: PEZRywGIRUKA4QgOiA3ezA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466664"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466664"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:29 -0800
X-CSE-ConnectionGUID: MHrE4i3AQAuWR+9wWMDs9Q==
X-CSE-MsgGUID: HeTbAxqkRrOoW9vrpqWeyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904065"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:27 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: prepare for split RX command buffer handling
Date: Sat,  5 Dec 2026 21:33:59 +0200
Message-Id: <20261205213217.877104ca79ce.Ib989af5b5e4ef7f743bf94218fddbb8466c72e6e@changeid>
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

Change the RX command buffer handling to prepare for split RX buffers.
This adds an array of fragments and a helper to create an SKB. Also add
appropriate guards everywhere as the code does not expect split RBs at
this point.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Assisted-by: LLM
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/dvm/rx.c   |  6 ++
 .../wireless/intel/iwlwifi/iwl-nvm-parse.c    |  1 +
 .../net/wireless/intel/iwlwifi/iwl-trans.h    | 89 +++++++++++++++++--
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  |  6 +-
 .../net/wireless/intel/iwlwifi/mld/notif.c    | 14 ++-
 .../net/wireless/intel/iwlwifi/mvm/debugfs.c  |  8 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  | 19 +++-
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c  | 26 +++---
 8 files changed, 136 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
index fa2aff5bea6c..1ba3ca606713 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
@@ -997,6 +997,12 @@ void iwl_rx_dispatch(struct iwl_op_mode *op_mode, struct napi_struct *napi,
 	struct iwl_rx_packet *pkt = rxb_addr(rxb);
 	struct iwl_priv *priv = IWL_OP_MODE_GET_DVM(op_mode);
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(priv, "dropping split RX command 0x%04x\n",
+			WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd));
+		return;
+	}
+
 	/*
 	 * Do the notification wait before RX handlers so
 	 * even if the RX handler consumes the RXB we have
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
index fc5b6ce86d0b..40d081160f36 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
@@ -499,6 +499,7 @@ static void iwl_init_vht_hw_capab(struct iwl_trans *trans,
 	 * split up A-MSDUs and the real limit that was set applies.
 	 * Note that EHT doesn't honour this (HE copies the VHT value),
 	 * but EHT is also entirely disabled for fips_enabled.
+	 * Note that the fips limit can be removed if split RB is enabled.
 	 */
 	switch (iwlwifi_mod_params.amsdu_size) {
 	case IWL_AMSDU_DEF:
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
index f97bde14cdc8..6aee494c6f2d 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
@@ -9,6 +9,7 @@
 
 #include <linux/ieee80211.h>
 #include <linux/mm.h> /* for page_address */
+#include <linux/skbuff.h>
 #include <linux/lockdep.h>
 #include <linux/kernel.h>
 
@@ -230,34 +231,104 @@ static inline void iwl_free_resp(struct iwl_host_cmd *cmd)
 	free_pages(cmd->_rx_page_addr, cmd->_rx_page_order);
 }
 
+/* Fits max MPDU size across 2k RBs (AMSDUs are not split when sniffing) */
+#define IWL_RX_MAX_SPLIT_RBS	6
+static_assert(IWL_RX_MAX_SPLIT_RBS <= MAX_SKB_FRAGS);
+
+/**
+ * struct iwl_rx_cmd_buffer - an RX packet handed over to the op mode
+ * @_pages_stolen: the op mode took ownership of @_page and the @_frags pages
+ * @_rx_page_order: page order of the pages referenced in @_frags
+ * @truesize: true size of each buffer fragment
+ * @_frags: List of fragments, page is NULL if there are no further fragments.
+ *	Only has more than one fragment for MPDUs when an SKB will be built
+ *	using iwl_rxb_add_frags.
+ */
 struct iwl_rx_cmd_buffer {
-	struct page *_page;
-	int _offset;
-	bool _page_stolen;
+	bool _pages_stolen;
 	u32 _rx_page_order;
 	unsigned int truesize;
+
+	struct {
+		struct page *page;
+		u32 offset;
+	} _frags[IWL_RX_MAX_SPLIT_RBS];
 };
 
 static inline void *rxb_addr(struct iwl_rx_cmd_buffer *r)
 {
-	return (void *)((unsigned long)page_address(r->_page) + r->_offset);
+	return (void *)((unsigned long)page_address(r->_frags[0].page) +
+						    r->_frags[0].offset);
 }
 
 static inline int rxb_offset(struct iwl_rx_cmd_buffer *r)
 {
-	return r->_offset;
+	return r->_frags[0].offset;
 }
 
 static inline struct page *rxb_steal_page(struct iwl_rx_cmd_buffer *r)
 {
-	r->_page_stolen = true;
-	get_page(r->_page);
-	return r->_page;
+	r->_pages_stolen = true;
+
+	get_page(r->_frags[0].page);
+
+	return r->_frags[0].page;
+}
+
+static inline bool rxb_is_split(struct iwl_rx_cmd_buffer *r)
+{
+	return !!r->_frags[1].page;
+}
+
+/**
+ * iwl_rxb_add_frags - add received data to an SKB as paged fragments
+ * @rxb: the RX buffer
+ * @skb: the SKB to add the data to
+ * @offset: offset within @rxb's first page of the first byte to add
+ * @len: number of bytes to add
+ */
+static inline void iwl_rxb_add_frags(struct iwl_rx_cmd_buffer *rxb,
+				     struct sk_buff *skb,
+				     unsigned int offset, unsigned int len)
+{
+	rxb->_pages_stolen = true;
+
+	for (unsigned int i = 0; len && i < ARRAY_SIZE(rxb->_frags); i++) {
+		/*
+		 * Only AX210 HW will put multiple commands into one buffer
+		 * and only then is _frags[0].offset % rxb->truesize != 0
+		 */
+		unsigned int fraglen =
+			min(len, rxb->truesize - offset -
+				 rxb->_frags[i].offset % rxb->truesize);
+		struct page *page = rxb->_frags[i].page;
+		u32 frag_offset = rxb->_frags[i].offset + offset;
+
+		if (WARN_ON_ONCE(!page))
+			break;
+
+		if (i > 0 && page == rxb->_frags[i - 1].page &&
+		    frag_offset == rxb->_frags[i - 1].offset + rxb->truesize) {
+			skb_coalesce_rx_frag(skb, skb_shinfo(skb)->nr_frags - 1,
+					     fraglen, rxb->truesize);
+		} else {
+			get_page(page);
+
+			skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
+					page, frag_offset, fraglen,
+					rxb->truesize);
+		}
+		len -= fraglen;
+		offset = 0;
+	}
 }
 
 static inline void iwl_free_rxb(struct iwl_rx_cmd_buffer *r)
 {
-	__free_pages(r->_page, r->_rx_page_order);
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(r->_frags) && r->_frags[i].page; i++)
+		__free_pages(r->_frags[i].page, r->_rx_page_order);
 }
 
 #define MAX_NO_RECLAIM_CMDS	6
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
index b8793b71494d..8d2b97ef83a6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
@@ -474,12 +474,12 @@ static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mld *mld,
 	if (iwl_mld_dbgfs_fw_cmd_disabled(mld))
 		return -EIO;
 
-	rxb._page = alloc_pages(GFP_KERNEL, 0);
-	if (!rxb._page)
+	rxb._frags[0].page = alloc_pages(GFP_KERNEL, 0);
+	if (!rxb._frags[0].page)
 		return -ENOMEM;
 	pkt = rxb_addr(&rxb);
 
-	ret = hex2bin(page_address(rxb._page), buf, n_bytes);
+	ret = hex2bin(page_address(rxb._frags[0].page), buf, n_bytes);
 	if (ret)
 		goto out;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/notif.c b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
index 7d9416ecbf92..fb16ca457c28 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/notif.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
@@ -570,8 +570,8 @@ static void iwl_mld_rx_notif(struct iwl_mld *mld,
 			return;
 
 		/* Set the async handler entry */
-		entry->rxb._page = rxb_steal_page(rxb);
-		entry->rxb._offset = rxb->_offset;
+		entry->rxb._frags[0].page = rxb_steal_page(rxb);
+		entry->rxb._frags[0].offset = rxb->_frags[0].offset;
 		entry->rxb._rx_page_order = rxb->_rx_page_order;
 
 		entry->rx_h = rx_h;
@@ -600,6 +600,11 @@ void iwl_mld_rx(struct iwl_op_mode *op_mode, struct napi_struct *napi,
 	struct iwl_mld *mld = IWL_OP_MODE_GET_MLD(op_mode);
 	u16 cmd_id = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(mld, "dropping split RX command 0x%04x\n", cmd_id);
+		return;
+	}
+
 	if (likely(cmd_id == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mld_rx_mpdu(mld, napi, rxb, 0);
 	else if (cmd_id == WIDE_ID(LEGACY_GROUP, FRAME_RELEASE))
@@ -630,6 +635,11 @@ void iwl_mld_rx_rss(struct iwl_op_mode *op_mode, struct napi_struct *napi,
 	if (unlikely(queue >= mld->trans->info.num_rxqs))
 		return;
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(mld, "dropping split RX command 0x%04x\n", cmd_id);
+		return;
+	}
+
 	if (likely(cmd_id == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mld_rx_mpdu(mld, napi, rxb, queue);
 	else if (unlikely(cmd_id == WIDE_ID(DATA_PATH_GROUP,
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
index 90175307a7db..74961bf870f6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
@@ -1164,7 +1164,7 @@ static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mvm *mvm,
 	struct iwl_rx_cmd_buffer rxb = {
 		._rx_page_order = 0,
 		.truesize = 0, /* not used */
-		._offset = 0,
+		._frags[0].offset = 0,
 	};
 	struct iwl_rx_packet *pkt;
 	int bin_len = count / 2;
@@ -1177,12 +1177,12 @@ static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mvm *mvm,
 	if (!mvm->trans->mac_cfg->mq_rx_supported)
 		return -EOPNOTSUPP;
 
-	rxb._page = alloc_pages(GFP_ATOMIC, 0);
-	if (!rxb._page)
+	rxb._frags[0].page = alloc_pages(GFP_ATOMIC, 0);
+	if (!rxb._frags[0].page)
 		return -ENOMEM;
 	pkt = rxb_addr(&rxb);
 
-	ret = hex2bin(page_address(rxb._page), buf, bin_len);
+	ret = hex2bin(page_address(rxb._frags[0].page), buf, bin_len);
 	if (ret)
 		goto out;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index c8035023c724..df2c47ebe5ab 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1761,8 +1761,8 @@ static void iwl_mvm_rx_common(struct iwl_mvm *mvm,
 		if (!entry)
 			return;
 
-		entry->rxb._page = rxb_steal_page(rxb);
-		entry->rxb._offset = rxb->_offset;
+		entry->rxb._frags[0].page = rxb_steal_page(rxb);
+		entry->rxb._frags[0].offset = rxb->_frags[0].offset;
 		entry->rxb._rx_page_order = rxb->_rx_page_order;
 		entry->fn = rx_h->fn;
 		entry->context = rx_h->context;
@@ -1786,6 +1786,11 @@ static void iwl_mvm_rx(struct iwl_op_mode *op_mode,
 	struct iwl_mvm *mvm = IWL_OP_MODE_GET_MVM(op_mode);
 	u16 cmd = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
+		return;
+	}
+
 	if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mvm_rx_rx_mpdu(mvm, napi, rxb);
 	else if (cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_PHY_CMD))
@@ -1802,6 +1807,11 @@ void iwl_mvm_rx_mq(struct iwl_op_mode *op_mode,
 	struct iwl_mvm *mvm = IWL_OP_MODE_GET_MVM(op_mode);
 	u16 cmd = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
+		return;
+	}
+
 	if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mvm_rx_mpdu_mq(mvm, napi, rxb, 0);
 	else if (unlikely(cmd == WIDE_ID(DATA_PATH_GROUP,
@@ -2135,6 +2145,11 @@ static void iwl_mvm_rx_mq_rss(struct iwl_op_mode *op_mode,
 	if (unlikely(queue >= mvm->trans->info.num_rxqs))
 		return;
 
+	if (unlikely(rxb_is_split(rxb))) {
+		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
+		return;
+	}
+
 	if (unlikely(cmd == WIDE_ID(LEGACY_GROUP, FRAME_RELEASE)))
 		iwl_mvm_rx_frame_release(mvm, napi, rxb, queue);
 	else if (unlikely(cmd == WIDE_ID(DATA_PATH_GROUP,
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
index a6ad557a4548..e66d685eea6f 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/rx.c
@@ -1306,12 +1306,12 @@ static void iwl_pcie_rx_reuse_rbd(struct iwl_trans *trans,
 static void iwl_pcie_rx_recycle_rbd(struct iwl_trans *trans,
 				    struct iwl_rxq *rxq,
 				    struct iwl_rx_mem_buffer *rxb,
-				    bool emergency, bool page_stolen)
+				    bool emergency, bool pages_stolen)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
 
 	/* page was stolen from us -- free our reference */
-	if (page_stolen) {
+	if (pages_stolen) {
 		__free_pages(rxb->page, trans_pcie->rx_page_order);
 		rxb->page = NULL;
 	}
@@ -1347,7 +1347,7 @@ static void iwl_pcie_rx_recycle_rbd(struct iwl_trans *trans,
 /*
  * iwl_pcie_rx_handle_pkt - hand a single RX packet to the op mode
  *
- * Returns true if the page was stolen.
+ * Returns true if the pages were stolen.
  */
 static bool iwl_pcie_rx_handle_pkt(struct iwl_trans *trans,
 				   struct iwl_rxq *rxq,
@@ -1383,7 +1383,7 @@ static bool iwl_pcie_rx_handle_pkt(struct iwl_trans *trans,
 		iwl_op_mode_rx_rss(trans->op_mode, &rxq->napi, rxcb, rxq->id);
 
 	/*
-	 * After here, we should always check rxcb->_page_stolen,
+	 * After here, we should always check rxcb->_pages_stolen,
 	 * if it is true then one of the handlers took the page.
 	 */
 
@@ -1400,13 +1400,13 @@ static bool iwl_pcie_rx_handle_pkt(struct iwl_trans *trans,
 		 * iwl_trans_send_cmd()
 		 * as we reclaim the driver command queue
 		 */
-		if (!rxcb->_page_stolen)
+		if (!rxcb->_pages_stolen)
 			iwl_pcie_hcmd_complete(trans, rxcb);
 		else
 			IWL_WARN(trans, "Claim null rxb?\n");
 	}
 
-	return rxcb->_page_stolen;
+	return rxcb->_pages_stolen;
 }
 
 static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
@@ -1416,7 +1416,7 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 				int i)
 {
 	struct iwl_trans_pcie *trans_pcie = IWL_TRANS_GET_PCIE_TRANS(trans);
-	bool page_stolen = false;
+	bool pages_stolen = false;
 	int max_len = trans_pcie->rx_buf_bytes;
 	u32 offset = 0;
 
@@ -1429,11 +1429,11 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 		struct iwl_rx_packet *pkt;
 		int len;
 		struct iwl_rx_cmd_buffer rxcb = {
-			._offset = rxb->offset + offset,
 			._rx_page_order = trans_pcie->rx_page_order,
-			._page = rxb->page,
-			._page_stolen = false,
 			.truesize = max_len,
+			._frags[0].offset = rxb->offset + offset,
+			._frags[0].page = rxb->page,
+			._pages_stolen = false,
 		};
 
 		pkt = rxb_addr(&rxcb);
@@ -1469,14 +1469,14 @@ static void iwl_pcie_rx_handle_rb(struct iwl_trans *trans,
 		if (len < sizeof(*pkt) || offset > max_len)
 			break;
 
-		page_stolen |= iwl_pcie_rx_handle_pkt(trans, rxq, &rxcb,
-						      pkt, len);
+		pages_stolen |= iwl_pcie_rx_handle_pkt(trans, rxq, &rxcb,
+						       pkt, len);
 
 		if (trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_AX210)
 			break;
 	}
 
-	iwl_pcie_rx_recycle_rbd(trans, rxq, rxb, emergency, page_stolen);
+	iwl_pcie_rx_recycle_rbd(trans, rxq, rxb, emergency, pages_stolen);
 }
 
 static struct iwl_rx_mem_buffer *iwl_pcie_get_rxb(struct iwl_trans *trans,
-- 
2.34.1

