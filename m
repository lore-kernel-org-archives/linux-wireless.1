Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499151;
	b=bPdvddQtsFB/NomXm0GpDizzLbvC5rM1JJfZAgSR3/bVVlQe5PwolPmEHEqGuFyPDubc
	 RqPs/ZQI36vxBDHx3qVD5Qz2UG64rCKlHe9O+hG7NDKlcHJKepI7545Cd+kFsWjZRE0cw
	 raAehFnazT0zCusNgQ3xgyXtFtrhqr4EFlFH6db7ukGuPrU/LLYl0BcSCRnRS1DK/yA+8
	 68pnVLtAk+gPFUMaMcoJwBB2vZi73bAD5aGeKXuaUtJkIHIcJzkALSEHXA9NqL3wxPgCI
	 EY1+zBEkcemsblZImW/hyIUMUa0eAjvFBQPQeXpU9K7LeXroPcvCK0qdVU0CU0aovDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=LbSD3h7snZGOWp14+QVxVAG6qYOS0itUauJl89rTPLo=;
	b=SKnS8UDOWZPr//PKByK6E1HxMQSlYAgUxLmbQh32BTgH9XoixZYvMW3rF1eaIfY6Mr/R
	 mmhYE23SI3mF7VfMXZoTJxWyr2LVPD6wrBSprjAL9rHVtPTlNVwVVy7p+S6pE806TS5jA
	 8ii7z43jUU6xA3VOpRuATmABaDf6ChfwApfeLZREmlgXv9J7fn3xuOIrXULvnNJ0yt6ra
	 lCDuMDpkwscWucyHGUefYoMZz9ZWZOIIXkaByEYh3PcgiRViNxiZvhkqN3vfyGOaKlqqb
	 rLkyYZ5kBOqbwlWroRsMhUl6zdxb+/oDNMnWQq0jKIImkdY3x8QkZ/zuxHT3YzkNLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VmyHNs8/";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7DB606A332
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7DB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmyHNs8/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499152; x=1828035152;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LbSD3h7snZGOWp14+QVxVAG6qYOS0itUauJl89rTPLo=;
  b=VmyHNs8/SLd+HIdDrRPkFGIxUsY2tkPA9vAtU6nQ1gnTuvJcMd8IsiYI
   W3VgyW/3h52Wesp/ZJDhF0QqCbFJCOWe3L46c6wNob/PdmV82AOuH9/CD
   1RZto0xbGUgntuu9VBl8LgKWgI9fxZsEs/qiT+7cnyyGVpuFy2gSvPNUB
   cWLOv8xxkPuNYyPiNDdh22VfWwV6vtoKJqn3CgrqbOg1N8+ErOGCJpfsM
   bp4Fj7swc0YaUZnfMdiSH/TludxtnfJyEVbvwRWoWJV7cVsO9GN4D1G8x
   D90ezBKwXBh8dE6rKEB/ok7At/Ymx9iLi5F13+dq7A7OWKCtQwgnvR9tg
   g==;
X-CSE-ConnectionGUID: hG4uBvGlRGSOoP0ACh45iQ==
X-CSE-MsgGUID: y4gQPHF4RDalZx+1slALbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466667"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466667"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:32 -0800
X-CSE-ConnectionGUID: WAX/hqOiRgmr3p6ubBwZ8Q==
X-CSE-MsgGUID: 7faWc0RGS1OXGr6wFmXUVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904071"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:30 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: mvm/mld: build fragmented SKBs for split RX packets
Date: Sat,  5 Dec 2026 21:34:01 +0200
Message-Id: <20261205213217.3c70df272f9e.Id8f06a5bce45eb0343cd8640397bdfa0b36b121a@changeid>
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

Use iwl_rxb_add_frags() instead of adding the single RX page to the SKB
by hand, so that a packet the device split across multiple RBs ends up
as a multi-fragment SKB.

Skip trying to pull the whole frame for split RBs. Handling that would
require adding new logic and the case cannot happen currently.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Assisted-by: LLM
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/debugfs.c  |  4 ++-
 .../net/wireless/intel/iwlwifi/mld/notif.c    | 14 +++-------
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  8 +++---
 .../net/wireless/intel/iwlwifi/mvm/debugfs.c  |  2 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c  | 27 +++++++------------
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c   |  6 ++---
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c |  9 +++----
 7 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
index 8d2b97ef83a6..f92a23f312ba 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/debugfs.c
@@ -466,7 +466,9 @@ static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mld *mld,
 	struct iwl_op_mode *opmode = container_of((void *)mld,
 						  struct iwl_op_mode,
 						  op_mode_specific);
-	struct iwl_rx_cmd_buffer rxb = {};
+	struct iwl_rx_cmd_buffer rxb = {
+		.truesize = PAGE_SIZE,
+	};
 	struct iwl_rx_packet *pkt;
 	int n_bytes = count / 2;
 	int ret = -EINVAL;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/notif.c b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
index fb16ca457c28..74043bfd867e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/notif.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
@@ -600,13 +600,10 @@ void iwl_mld_rx(struct iwl_op_mode *op_mode, struct napi_struct *napi,
 	struct iwl_mld *mld = IWL_OP_MODE_GET_MLD(op_mode);
 	u16 cmd_id = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
-	if (unlikely(rxb_is_split(rxb))) {
-		IWL_ERR(mld, "dropping split RX command 0x%04x\n", cmd_id);
-		return;
-	}
-
 	if (likely(cmd_id == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mld_rx_mpdu(mld, napi, rxb, 0);
+	else if (unlikely(rxb_is_split(rxb)))
+		IWL_ERR(mld, "dropping split notification 0x%04x\n", cmd_id);
 	else if (cmd_id == WIDE_ID(LEGACY_GROUP, FRAME_RELEASE))
 		iwl_mld_handle_frame_release_notif(mld, napi, pkt, 0);
 	else if (cmd_id == WIDE_ID(LEGACY_GROUP, BAR_FRAME_RELEASE))
@@ -635,13 +632,10 @@ void iwl_mld_rx_rss(struct iwl_op_mode *op_mode, struct napi_struct *napi,
 	if (unlikely(queue >= mld->trans->info.num_rxqs))
 		return;
 
-	if (unlikely(rxb_is_split(rxb))) {
-		IWL_ERR(mld, "dropping split RX command 0x%04x\n", cmd_id);
-		return;
-	}
-
 	if (likely(cmd_id == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mld_rx_mpdu(mld, napi, rxb, queue);
+	else if (unlikely(rxb_is_split(rxb)))
+		IWL_ERR(mld, "dropping split notification 0x%04x\n", cmd_id);
 	else if (unlikely(cmd_id == WIDE_ID(DATA_PATH_GROUP,
 					    RX_QUEUES_NOTIFICATION)))
 		iwl_mld_handle_rx_queues_sync_notif(mld, napi, pkt, queue);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 69867c10a7b1..a92dd3361af6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2187,7 +2187,8 @@ static int iwl_mld_build_rx_skb(struct iwl_mld *mld, struct sk_buff *skb,
 	 * If the latter changes (there are efforts in the standards group
 	 * to do so) we should revisit this and ieee80211_data_to_8023().
 	 */
-	headlen = (len <= skb_tailroom(skb)) ? len : hdrlen + crypt_len + 8;
+	headlen = (!rxb_is_split(rxb) && len <= skb_tailroom(skb)) ?
+			len : hdrlen + crypt_len + 8;
 
 	/* The firmware may align the packet to DWORD.
 	 * The padding is inserted after the IV.
@@ -2228,10 +2229,9 @@ static int iwl_mld_build_rx_skb(struct iwl_mld *mld, struct sk_buff *skb,
 
 	if (fraglen) {
 		int offset = (u8 *)hdr + headlen + pad_len -
-			     (u8 *)rxb_addr(rxb) + rxb_offset(rxb);
+			     (u8 *)rxb_addr(rxb);
 
-		skb_add_rx_frag(skb, 0, rxb_steal_page(rxb), offset,
-				fraglen, rxb->truesize);
+		iwl_rxb_add_frags(rxb, skb, offset, fraglen);
 	}
 
 	return 0;
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
index 74961bf870f6..913eb4db4e50 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
@@ -1163,7 +1163,7 @@ static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mvm *mvm,
 						  op_mode_specific);
 	struct iwl_rx_cmd_buffer rxb = {
 		._rx_page_order = 0,
-		.truesize = 0, /* not used */
+		.truesize = PAGE_SIZE,
 		._frags[0].offset = 0,
 	};
 	struct iwl_rx_packet *pkt;
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
index df2c47ebe5ab..25e8c0524855 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ops.c
@@ -1786,13 +1786,10 @@ static void iwl_mvm_rx(struct iwl_op_mode *op_mode,
 	struct iwl_mvm *mvm = IWL_OP_MODE_GET_MVM(op_mode);
 	u16 cmd = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
-	if (unlikely(rxb_is_split(rxb))) {
-		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
-		return;
-	}
-
 	if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mvm_rx_rx_mpdu(mvm, napi, rxb);
+	else if (unlikely(rxb_is_split(rxb)))
+		IWL_ERR(mvm, "dropping split notification 0x%04x\n", cmd);
 	else if (cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_PHY_CMD))
 		iwl_mvm_rx_rx_phy_cmd(mvm, rxb);
 	else
@@ -1807,13 +1804,10 @@ void iwl_mvm_rx_mq(struct iwl_op_mode *op_mode,
 	struct iwl_mvm *mvm = IWL_OP_MODE_GET_MVM(op_mode);
 	u16 cmd = WIDE_ID(pkt->hdr.group_id, pkt->hdr.cmd);
 
-	if (unlikely(rxb_is_split(rxb))) {
-		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
-		return;
-	}
-
 	if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
 		iwl_mvm_rx_mpdu_mq(mvm, napi, rxb, 0);
+	else if (unlikely(rxb_is_split(rxb)))
+		IWL_ERR(mvm, "dropping split notification 0x%04x\n", cmd);
 	else if (unlikely(cmd == WIDE_ID(DATA_PATH_GROUP,
 					 RX_QUEUES_NOTIFICATION)))
 		iwl_mvm_rx_queue_notif(mvm, napi, rxb, 0);
@@ -2145,18 +2139,15 @@ static void iwl_mvm_rx_mq_rss(struct iwl_op_mode *op_mode,
 	if (unlikely(queue >= mvm->trans->info.num_rxqs))
 		return;
 
-	if (unlikely(rxb_is_split(rxb))) {
-		IWL_ERR(mvm, "dropping split RX command 0x%04x\n", cmd);
-		return;
-	}
-
-	if (unlikely(cmd == WIDE_ID(LEGACY_GROUP, FRAME_RELEASE)))
+	if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
+		iwl_mvm_rx_mpdu_mq(mvm, napi, rxb, queue);
+	else if (unlikely(rxb_is_split(rxb)))
+		IWL_ERR(mvm, "dropping split notification 0x%04x\n", cmd);
+	else if (unlikely(cmd == WIDE_ID(LEGACY_GROUP, FRAME_RELEASE)))
 		iwl_mvm_rx_frame_release(mvm, napi, rxb, queue);
 	else if (unlikely(cmd == WIDE_ID(DATA_PATH_GROUP,
 					 RX_QUEUES_NOTIFICATION)))
 		iwl_mvm_rx_queue_notif(mvm, napi, rxb, queue);
-	else if (likely(cmd == WIDE_ID(LEGACY_GROUP, REPLY_RX_MPDU_CMD)))
-		iwl_mvm_rx_mpdu_mq(mvm, napi, rxb, queue);
 }
 
 static const struct iwl_op_mode_ops iwl_mvm_ops_mq = {
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index 8c197a090c2b..e043c2aa22b0 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -83,11 +83,9 @@ static void iwl_mvm_pass_packet_to_mac80211(struct iwl_mvm *mvm,
 	fraglen = len - hdrlen;
 
 	if (fraglen) {
-		int offset = (u8 *)hdr + hdrlen -
-			     (u8 *)rxb_addr(rxb) + rxb_offset(rxb);
+		int offset = (u8 *)hdr + hdrlen - (u8 *)rxb_addr(rxb);
 
-		skb_add_rx_frag(skb, 0, rxb_steal_page(rxb), offset,
-				fraglen, rxb->truesize);
+		iwl_rxb_add_frags(rxb, skb, offset, fraglen);
 	}
 
 	ieee80211_rx_napi(mvm->hw, sta ? &sta->deflink : NULL, skb, napi);
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
index 77a3d8dcab57..d0a92c2e1f92 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c
@@ -129,8 +129,8 @@ static int iwl_mvm_create_skb(struct iwl_mvm *mvm, struct sk_buff *skb,
 	 * If the latter changes (there are efforts in the standards group
 	 * to do so) we should revisit this and ieee80211_data_to_8023().
 	 */
-	headlen = (len <= skb_tailroom(skb)) ? len :
-					       hdrlen + crypt_len + 8;
+	headlen = (!rxb_is_split(rxb) && len <= skb_tailroom(skb)) ?
+			len : hdrlen + crypt_len + 8;
 
 	/* The firmware may align the packet to DWORD.
 	 * The padding is inserted after the IV.
@@ -184,10 +184,9 @@ static int iwl_mvm_create_skb(struct iwl_mvm *mvm, struct sk_buff *skb,
 
 	if (fraglen) {
 		int offset = (u8 *)hdr + headlen + pad_len -
-			     (u8 *)rxb_addr(rxb) + rxb_offset(rxb);
+			     (u8 *)rxb_addr(rxb);
 
-		skb_add_rx_frag(skb, 0, rxb_steal_page(rxb), offset,
-				fraglen, rxb->truesize);
+		iwl_rxb_add_frags(rxb, skb, offset, fraglen);
 	}
 
 	return 0;
-- 
2.34.1

