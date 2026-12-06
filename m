Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572411;
	b=a7d7lK/VsccxGdlaQBNPJDuAqw8eO1nNGZYENTDitKg1P1pFVQKY1fBrnBqrkrYetRhX
	 6bfmxjTgoG3Lq50vBcrLaKnAuCj6yPlxUR5qgHwvTgALRmIe363SKpLDlUgqHYtR+i8fy
	 a0Rm+Qb1sM73y6d/FPDXc91eLipQxNNbTwTLg3zr3w/JUEjMFG35D2yeQgQgUxjkzF/3V
	 MHdwBMJCkrJXamYh/YuvKiUVPeRkf/9fX/pSbMshYVXQTtFxG48f/pNlhTPoEBnwJC9UA
	 1NIbMaY5yRZTmCCnrAShcqFQlcVJEuuz6GG6zY/xHKl8Jqd5nD8GrJov/rsw6sxmG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=joyyVFwD+TVzVUQoxr236KkJWtcklARlBnAO2xRJX58=;
	b=OHLr/FytbWEJQEPNMoxPfRB0GymHc/Dav+8jNEKcK/Awljz++AKkMERKh9PTQ4QSIlUc
	 z1XpSmp8Ew3EIVG4FRvvfsJH7FWNITLj9Ow8a7kb1Mg/RLtXZW6OqZLA4zKpbxeDdHnQ9
	 mRTz8L0iDoaY3Uj+qE3xN6yH9aYM/sDZNtg+HlsaAroRAxas2NNfaQ1BV9DDlLEl/T6o1
	 SBb9Cm12hTukNJdqyUYX1/fJ3fnP+yNud11CZvWBUq1jKWzS0sOd/DJ0CSCjO5xL/Z2fy
	 gLY2StFrzJwXEbM0QJ8VuQ0gGSb8Mwzkm/dKTCCM4EhaXnw9jtKzuPnRIbhpexGavmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbXtLZs7;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BEE606A321
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbXtLZs7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572409; x=1828108409;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=joyyVFwD+TVzVUQoxr236KkJWtcklARlBnAO2xRJX58=;
  b=hbXtLZs7WTnFESbbqVA9dK9OPv92tRGdVakzKN0IWYBeCQzDvV04FA0T
   Vb3E/S/lbuiH4SmiCmzqAbUojkJ+ngEFTV8VdGj9pI8O/F8DQMmx47xl7
   u3N9avU0C33++EeCaLhX0HlIWol8aX2ZnKKjoTBKurXIjHa9X0ybP0vtf
   hEUkfwkfabE+Ze3XtbARfM+vGevHkCZD3904fRpsP5lLGOCJscDD2aEvr
   3p44+jjleEyYZAAwkx4VIS/7bUrkBSLHDRHSPFRSYdRdwyP54So23ymlY
   PyiXAe0K5fNf54MqfuyVuGX1nwiCeMKCa+es59OrKH6lAj3yQnXSywMuM
   A==;
X-CSE-ConnectionGUID: Ip1WBNZ/RKqql5Fhgw0NrQ==
X-CSE-MsgGUID: FMtf+gCCSmKxkjMxdxdYPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503056"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503056"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:28 -0800
X-CSE-ConnectionGUID: MkQgYYzYQQuy7tPX45N+OA==
X-CSE-MsgGUID: jCww3oj4SXKtLglKth8jEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140280"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:27 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: tell the firmware to split RX packets across RBs
Date: Sun,  6 Dec 2026 17:55:04 +0200
Message-Id: <20261206175328.abcec7ab0723.I7d86eb7ca2284bb324ee4a6dfeb85984dce71efa@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

Enable split RB handling in the firmware if supported by HW and
firmware.

Assisted-by: LLM
Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/rx.h  | 10 ++++++++--
 drivers/net/wireless/intel/iwlwifi/iwl-trans.h  |  2 ++
 drivers/net/wireless/intel/iwlwifi/mld/fw.c     | 12 +++++-------
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c     | 12 +++++-------
 drivers/net/wireless/intel/iwlwifi/pcie/trans.c |  3 +++
 5 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
index b2cea36c3213..40ce38ff2872 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
@@ -1035,14 +1035,20 @@ struct iwl_rfh_queue_data {
 /**
  * struct iwl_rfh_queue_config - RX queue configuration
  * @num_queues: number of queues configured
+ * @rx_queue_no_rss_mode: split the RX queues without using RSS
+ * @en_split_rb: enable "split RB" mode, i.e. let the device spread a packet
+ *	that doesn't fit into a single RB over multiple RBs instead of
+ *	dropping it (only in command version 3 and higher)
  * @reserved: alignment
  * @data: DMA addresses per-queue
  */
 struct iwl_rfh_queue_config {
 	u8 num_queues;
-	u8 reserved[3];
+	u8 rx_queue_no_rss_mode;
+	u8 en_split_rb;
+	u8 reserved;
 	struct iwl_rfh_queue_data data[];
-} __packed; /* RFH_QUEUE_CONFIG_API_S_VER_1 */
+} __packed; /* RFH_QUEUE_CONFIG_API_S_VER_1 - 3 */
 
 /**
  * struct iwl_beacon_filter_notif_v1 - beacon filter notification
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
index 6aee494c6f2d..ddd320385757 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.h
@@ -795,6 +795,7 @@ struct iwl_cmd_meta {
  * @pcie_link_speed: current PCIe link speed (%PCI_EXP_LNKSTA_CLS_*),
  *	only valid for discrete (not integrated) NICs
  * @num_rxqs: number of RX queues allocated by the transport
+ * @rx_split_rb: the device may be able to create split RBs
  */
 struct iwl_trans_info {
 	const char *name;
@@ -807,6 +808,7 @@ struct iwl_trans_info {
 	u32 hw_id;
 	u8 pcie_link_speed;
 	u8 num_rxqs;
+	bool rx_split_rb;
 };
 
 struct iwl_trans_ops;
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/fw.c b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
index 36d3315457e4..c749b2abc69b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
@@ -464,13 +464,6 @@ static int iwl_mld_configure_rxq(struct iwl_mld *mld)
 		.dataflags[0] = IWL_HCMD_DFL_NOCOPY,
 	};
 
-	/*
-	 * The default queue is configured via context info, so if we
-	 * have a single queue, there's nothing to do here.
-	 */
-	if (mld->trans->info.num_rxqs == 1)
-		return 0;
-
 	/* skip the default queue */
 	num_queues = mld->trans->info.num_rxqs - 1;
 
@@ -479,6 +472,11 @@ static int iwl_mld_configure_rxq(struct iwl_mld *mld)
 		return -ENOMEM;
 
 	cmd->num_queues = num_queues;
+	cmd->en_split_rb = mld->trans->info.rx_split_rb &&
+			   iwl_fw_lookup_cmd_ver(mld->fw,
+						 WIDE_ID(DATA_PATH_GROUP,
+							 RFH_QUEUE_CONFIG_CMD),
+						 1) >= 3;
 
 	for (i = 0; i < num_queues; i++) {
 		struct iwl_trans_rxq_dma_data data;
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index b1286d810e38..9e92f6fbe849 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1738,13 +1738,6 @@ static int iwl_mvm_configure_rxq(struct iwl_mvm *mvm)
 		.dataflags[0] = IWL_HCMD_DFL_NOCOPY,
 	};
 
-	/*
-	 * The default queue is configured via context info, so if we
-	 * have a single queue, there's nothing to do here.
-	 */
-	if (mvm->trans->info.num_rxqs == 1)
-		return 0;
-
 	if (mvm->trans->mac_cfg->device_family < IWL_DEVICE_FAMILY_22000)
 		return 0;
 
@@ -1756,6 +1749,11 @@ static int iwl_mvm_configure_rxq(struct iwl_mvm *mvm)
 		return -ENOMEM;
 
 	cmd->num_queues = num_queues;
+	cmd->en_split_rb = mvm->trans->info.rx_split_rb &&
+			   iwl_fw_lookup_cmd_ver(mvm->fw,
+						 WIDE_ID(DATA_PATH_GROUP,
+							 RFH_QUEUE_CONFIG_CMD),
+						 1) >= 3;
 
 	for (i = 0; i < num_queues; i++) {
 		struct iwl_trans_rxq_dma_data data;
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
index cd7b94b287bb..283ef8db705c 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/trans.c
@@ -3800,6 +3800,9 @@ iwl_trans_pcie_alloc(struct pci_dev *pdev,
 
 	info->max_skb_frags = IWL_TRANS_PCIE_MAX_FRAGS(trans_pcie);
 
+	info->rx_split_rb =
+		trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_AX210;
+
 	trans_pcie->txqs.tso_hdr_page = alloc_percpu(struct iwl_tso_hdr_page);
 	if (!trans_pcie->txqs.tso_hdr_page) {
 		ret = -ENOMEM;
-- 
2.34.1

