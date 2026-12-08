Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716036;
	b=gIThivtxaPxRHzByE3r30/kQLm/PPhwJEecP8ri9UyyxKzky9L/NfwlKYLZS95d4OcrP
	 0J53zblgf74zdnbAZUr4jKMu7W8EelPshkolsYZT9bRAnsqoyi5W5/V/mcAN8YROS0+0m
	 Wxb0tFyS9lVbAfwjngsr55t1xkoGPMsB6ykkO1IX/x/R9Q4Aay8Yj+rt0TiLPAMWWk2uA
	 wd19aOvlJCLefeptJMimTLqaKeqp2wxcnV4LmRZ/k44DIZO5od15XNSnePW3F+FTk2SBP
	 84Tf0gzJuA/w5rqHhGVIkI721rIrxM1j2UOMNKyZem7zDGHHvC4PuCk/xO9HeNTa6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716036;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=VCwd+IbnwJEC3tFShgGGgk0DuBoBBv7TA6dEqgOqXYQ=;
	b=3CKY4Rk1sopSvwYycMpbQXwjirV16BnoaiSsYmxTM91+Dp46pgyNfigZXw7Ow1iyq0Pq
	 NbnkH2u4nehbUicGNY/c1R3lJTdTDNzJOU3HKGtGEybPQI0tkEyi8SSzRcfqfxC0Mi6Bb
	 IUuFQLu07RVTSzoq6sjoshpjeCFFQlvvlGH9jD+68LaxdprFbk1oVQ/rfdiDm0E0Zx2vy
	 Kwtes6l+UjeaJKkcJGGor79wu00Am+IUsVthspMvmj9NPXE4QzraaNsFzQZSS4ovMg19V
	 1QmV8r4/5LIbaMC///++LqUPaD1mY8l18tXEV1AJkBLR4kQcDPSkeerIe1FUOGJH4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MiXYMqhD;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0E3606A330
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MiXYMqhD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716036; x=1828252036;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=T3mENB1wA2hfbmRAIL/E3uw8B4SroTkCtyUw9w2SgZI=;
  b=MiXYMqhDCuAji9IFxkjrqmeSl+XnhMFRzsIi1ldVf+h9Ps/7z7Yjmlgw
   s87DVEVWXwll7BbJOELBhJSCRg7o0yZg1c8ny+WfJ6NPpYsC1tgVATe0i
   H5TUaxKtk2cq0X+5BXFwPiyeRRR8tS1l2ymBGps1SC/1IqwFeeoOtvNnG
   kceYzlvnTv5K5TNxk2H9m7GdiRAMdN2M8wJRFl4jcmcrJDF6FE+9UtYiC
   8hzuHbLL3iZKuF+JxaHEa2nuqoMI3UsYw2BdOShRlDg1WUpLRuPIS9OD4
   fHlMoQydI3nBReZkR8CdLZ7spfV/7P51/H03WaBvMzOnrsYy3JW5hEEXo
   g==;
X-CSE-ConnectionGUID: FHap9z6sTK2Q0VHhMOyEmg==
X-CSE-MsgGUID: JJZCWWuySf+TE9qGskK82Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232289"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232289"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:15 -0800
X-CSE-ConnectionGUID: Zc9qyziQR/m5RC12GQGgNg==
X-CSE-MsgGUID: 9v4T9fxgS8mHxzdSIJSptw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716254"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:15 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 10/15] wifi: iwlwifi: mld: handle EMLSR failures in UHR
Date: Tue,  8 Dec 2026 09:48:47 +0200
Message-Id: <20261208094658.9ce1312045db.I8f65dce98e3e24746cd0fd7d74c0181dcd85e0e3@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
References: <20261208074852.2769512-1-miriam.rachel.korenblit@intel.com>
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

In UHR connections EMLSR uses the UHR OMP frame instead
of the EML OMN frame, and the firmware then reports the
status via a new UHR OMP status notification instead of
the old EMLSR notification.

Handle this notification so EMLSR failures are detected
but for now do that only for that case, it may be used
for other OMP requests in the future too.

Assisted-by: LLM
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/mac-cfg.h   | 36 +++++++++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/link.c | 25 +++++++++++++
 drivers/net/wireless/intel/iwlwifi/mld/link.h |  2 ++
 drivers/net/wireless/intel/iwlwifi/mld/mld.c  |  1 +
 drivers/net/wireless/intel/iwlwifi/mld/mlo.c  | 32 ++++++++++-------
 drivers/net/wireless/intel/iwlwifi/mld/mlo.h  |  5 ++-
 .../net/wireless/intel/iwlwifi/mld/notif.c    |  5 +++
 7 files changed, 93 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
index cc7a9c25b047..2ed26a9c5323 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
@@ -82,6 +82,10 @@ enum iwl_mac_conf_subcmd_ids {
 	 * @NAN_PEER_CMD: &struct iwl_nan_peer_cmd
 	 */
 	NAN_PEER_CMD = 0x14,
+	/**
+	 * @UHR_OMP_STATUS_NOTIF: &struct iwl_uhr_omp_status_notif
+	 */
+	UHR_OMP_STATUS_NOTIF = 0xf1,
 	/**
 	 * @NAN_ULW_ATTR_NOTIF: &struct iwl_nan_ulw_attr_notif
 	 */
@@ -1144,6 +1148,38 @@ struct iwl_esr_trans_fail_notif {
 	__le32 err_code;
 } __packed; /* ESR_TRANSITION_FAILED_NTFY_API_S_VER_1 */
 
+/**
+ * enum iwl_uhr_omp_status - UHR OMP status
+ *
+ * @IWL_UHR_OMP_STATUS_SUCCESS: the mode was enabled/disabled
+ * @IWL_UHR_OMP_STATUS_ERR_TX_FAILED: failed to TX the OMP request frame
+ * @IWL_UHR_OMP_STATUS_ERR_TX_TIMEOUT: timeout on the OMP request frame
+ * @IWL_UHR_OMP_STATUS_ERR_BEACONS_NOT_HEARD: beacons were not heard
+ */
+enum iwl_uhr_omp_status {
+	IWL_UHR_OMP_STATUS_SUCCESS,
+	IWL_UHR_OMP_STATUS_ERR_TX_FAILED,
+	IWL_UHR_OMP_STATUS_ERR_TX_TIMEOUT,
+	IWL_UHR_OMP_STATUS_ERR_BEACONS_NOT_HEARD,
+};
+
+/**
+ * struct iwl_uhr_omp_status_notif - UHR OMP status
+ *
+ * @link_id: FW link ID of the affected link
+ *	(Note for EMLSR: on activation the pre-existing link,
+ *	on deactivation the remaining link)
+ * @mode_id: the mode, see &enum ieee80211_uhr_mode_change_mode_id
+ * @enable: whether the mode was enabled or disabled
+ * @status: see &enum iwl_uhr_omp_status
+ */
+struct iwl_uhr_omp_status_notif {
+	__le32 link_id;
+	__le32 mode_id;
+	__le32 enable;
+	__le32 status;
+} __packed; /* UHR_OMP_STATUS_NTFY_API_S_VER_1 */
+
 /*
  * enum iwl_twt_operation_type: TWT operation in a TWT action frame
  *
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.c b/drivers/net/wireless/intel/iwlwifi/mld/link.c
index bcc20feeb098..78b4ffe6e39d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.c
@@ -629,6 +629,31 @@ void iwl_mld_remove_link(struct iwl_mld *mld,
 		kfree_rcu(link, rcu_head);
 }
 
+void iwl_mld_handle_uhr_omp_status_notif(struct iwl_mld *mld,
+					 struct iwl_rx_packet *pkt)
+{
+	const struct iwl_uhr_omp_status_notif *notif = (const void *)pkt->data;
+	u32 fw_link_id = le32_to_cpu(notif->link_id);
+	u32 mode_id = le32_to_cpu(notif->mode_id);
+	bool enable = le32_to_cpu(notif->enable);
+	u32 status = le32_to_cpu(notif->status);
+	struct ieee80211_bss_conf *bss_conf =
+		iwl_mld_fw_id_to_link_conf(mld, fw_link_id, false);
+
+	if (!bss_conf)
+		return;
+
+	IWL_DEBUG_EHT(mld, "UHR OMP: FW link %u mode %u %s, status %u\n",
+		      fw_link_id, mode_id, enable ? "enable" : "disable",
+		      status);
+
+	if (mode_id != IEEE80211_UHR_MODE_CHANGE_MODE_ID_EMLSR ||
+	    status == IWL_UHR_OMP_STATUS_SUCCESS)
+		return;
+
+	iwl_mld_emlsr_trans_failed(mld, bss_conf, enable);
+}
+
 void iwl_mld_handle_missed_beacon_notif(struct iwl_mld *mld,
 					struct iwl_rx_packet *pkt)
 {
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.h b/drivers/net/wireless/intel/iwlwifi/mld/link.h
index b0cae7c155e4..3182369c79f6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.h
@@ -143,6 +143,8 @@ void iwl_mld_deactivate_link(struct iwl_mld *mld,
 			     struct ieee80211_bss_conf *link);
 int iwl_mld_change_link_in_fw(struct iwl_mld *mld,
 			      struct ieee80211_bss_conf *link, u32 changes);
+void iwl_mld_handle_uhr_omp_status_notif(struct iwl_mld *mld,
+					 struct iwl_rx_packet *pkt);
 u16 iwl_mld_link_uhr_modes_wanted(struct ieee80211_bss_conf *link);
 void iwl_mld_handle_missed_beacon_notif(struct iwl_mld *mld,
 					struct iwl_rx_packet *pkt);
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index fa3092fa46ce..4981b35298fb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -249,6 +249,7 @@ static const struct iwl_hcmd_names iwl_mld_mac_conf_names[] = {
 	HCMD_NAME(NAN_CFG_CMD),
 	HCMD_NAME(NAN_SCHEDULE_CMD),
 	HCMD_NAME(NAN_PEER_CMD),
+	HCMD_NAME(UHR_OMP_STATUS_NOTIF),
 	HCMD_NAME(NAN_ULW_ATTR_NOTIF),
 	HCMD_NAME(NAN_SCHED_UPDATE_COMPLETED_NOTIF),
 	HCMD_NAME(NAN_DW_END_NOTIF),
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mlo.c b/drivers/net/wireless/intel/iwlwifi/mld/mlo.c
index 34273d4731ec..18b1b625553a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mlo.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mlo.c
@@ -398,6 +398,24 @@ iwl_mld_vif_iter_disconnect_emlsr(void *data, u8 *mac,
 	ieee80211_connection_loss(vif);
 }
 
+void iwl_mld_emlsr_trans_failed(struct iwl_mld *mld,
+				struct ieee80211_bss_conf *bss_conf,
+				bool activation)
+{
+	/* Disconnect if we failed to deactivate a link */
+	if (!activation) {
+		ieee80211_connection_loss(bss_conf->vif);
+		return;
+	}
+
+	/*
+	 * We failed to activate the second link, go back to the link specified
+	 * by the firmware as that is the one that is still valid now.
+	 */
+	iwl_mld_exit_emlsr(mld, bss_conf->vif, IWL_MLD_EMLSR_EXIT_FAIL_ENTRY,
+			   bss_conf->link_id);
+}
+
 void iwl_mld_handle_emlsr_trans_fail_notif(struct iwl_mld *mld,
 					   struct iwl_rx_packet *pkt)
 {
@@ -423,18 +441,8 @@ void iwl_mld_handle_emlsr_trans_fail_notif(struct iwl_mld *mld,
 		return;
 	}
 
-	/* Disconnect if we failed to deactivate a link */
-	if (!le32_to_cpu(notif->activation)) {
-		ieee80211_connection_loss(bss_conf->vif);
-		return;
-	}
-
-	/*
-	 * We failed to activate the second link, go back to the link specified
-	 * by the firmware as that is the one that is still valid now.
-	 */
-	iwl_mld_exit_emlsr(mld, bss_conf->vif, IWL_MLD_EMLSR_EXIT_FAIL_ENTRY,
-			   bss_conf->link_id);
+	iwl_mld_emlsr_trans_failed(mld, bss_conf,
+				   le32_to_cpu(notif->activation));
 }
 
 /* Active non-station link tracking */
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mlo.h b/drivers/net/wireless/intel/iwlwifi/mld/mlo.h
index ccc3a7afa095..ca870df6b02a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mlo.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mlo.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2024-2025 Intel Corporation
+ * Copyright (C) 2024-2026 Intel Corporation
  */
 #ifndef __iwl_mld_mlo_h__
 #define __iwl_mld_mlo_h__
@@ -126,6 +126,9 @@ int iwl_mld_emlsr_check_non_bss_block(struct iwl_mld *mld,
 
 void iwl_mld_handle_emlsr_mode_notif(struct iwl_mld *mld,
 				     struct iwl_rx_packet *pkt);
+void iwl_mld_emlsr_trans_failed(struct iwl_mld *mld,
+				struct ieee80211_bss_conf *bss_conf,
+				bool activation);
 void iwl_mld_handle_emlsr_trans_fail_notif(struct iwl_mld *mld,
 					   struct iwl_rx_packet *pkt);
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/notif.c b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
index 4647525f13b8..6f35a477dccf 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/notif.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
@@ -339,6 +339,8 @@ CMD_VERSIONS(beacon_notification,
 	     CMD_VER_ENTRY(6, iwl_extended_beacon_notif))
 CMD_VERSIONS(emlsr_mode_notif,
 	     CMD_VER_ENTRY(2, iwl_esr_mode_notif))
+CMD_VERSIONS(uhr_omp_status_notif,
+	     CMD_VER_ENTRY(1, iwl_uhr_omp_status_notif))
 CMD_VERSIONS(emlsr_trans_fail_notif,
 	     CMD_VER_ENTRY(1, iwl_esr_trans_fail_notif))
 CMD_VERSIONS(time_msmt_notif,
@@ -368,6 +370,7 @@ DEFINE_SIMPLE_CANCELLATION(probe_resp_data, iwl_probe_resp_data_notif,
 			   mac_id)
 DEFINE_SIMPLE_CANCELLATION(ftm_resp, iwl_tof_range_rsp_ntfy, request_id)
 DEFINE_SIMPLE_CANCELLATION(beacon_filter, iwl_beacon_filter_notif, link_id)
+DEFINE_SIMPLE_CANCELLATION(uhr_omp_status, iwl_uhr_omp_status_notif, link_id)
 
 /**
  * DOC: Handlers for fw notifications
@@ -454,6 +457,8 @@ const struct iwl_rx_handler iwl_mld_rx_handlers[] = {
 			     beacon_notification, RX_HANDLER_ASYNC)
 	RX_HANDLER_NO_OBJECT(DATA_PATH_GROUP, ESR_MODE_NOTIF,
 			     emlsr_mode_notif, RX_HANDLER_ASYNC)
+	RX_HANDLER_OF_LINK(MAC_CONF_GROUP, UHR_OMP_STATUS_NOTIF,
+			   uhr_omp_status_notif)
 	RX_HANDLER_NO_OBJECT(MAC_CONF_GROUP, EMLSR_TRANS_FAIL_NOTIF,
 			     emlsr_trans_fail_notif, RX_HANDLER_ASYNC)
 	RX_HANDLER_NO_OBJECT(LEGACY_GROUP,
-- 
2.34.1

