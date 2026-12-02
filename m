Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238499;
	b=qppiCNbsQnMsOxiy+EnAiCJPcjNfaRl1lYLwIjfbTLJ3KniIRrAalBeE6XsUD6dWkbiC
	 TxqE4Eqq+vxkTbc+AgQz8r317uXH/TKs4qo0m5hez2WBSWAXiHzIFTpJUJI9mMidlNoAt
	 ipGXd8ixbGmhYkNH36LHdogn+ESzxcpgYJnM4vlXkH+XOacImb27EY0/6PDUiz6uaz1gb
	 m+J8qZkT+YTY/d9tsfCpmYwRJtxUmW76AmtpQm74KnVBy2XReS2bNuQqfmQVnQFro+H0o
	 2tY5/qVPO6zYEnnZljYXgXn5X87+Xe36NRy9yqtNcxVtqvA1f1DWaPkmw8otmn++5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=jeYLF0Rl/8zkEsJioJI6dv19O936LJdttyPTHU9DV2M=;
	b=wQWDnfTd9dCktjc7Tmb1Z292AoSYlWINljzsIoWy5ijja9Fbiw1CnH8gQ8Q98qClZ7eK
	 L34O6/yNWjr3Ja6i1kWjwU1bH5Xkkv7AvEw6zj6vUSqCewZCUWapAFDin5lPBH40SZhu3
	 RgGaUsAblRwwO69hCvVMpmmavrGMbvZ9dv9GvGSw21TydgiSTtmP41Iqw6n3JfDnuVm4K
	 g676oDYDM+fdNHfCzb3brB9teTkx4d3ORUb3g9fSzZxNNWlNZY+HO/BOyNqD4Nd/yK6ON
	 jqrFzrQLOijUVq+xfvonEDqEJ66zgLIcQW5t5urSlA77y4dLQ4pvguiaSWjvid1vVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSJdhnyO;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDBC606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSJdhnyO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238498; x=1827774498;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jeYLF0Rl/8zkEsJioJI6dv19O936LJdttyPTHU9DV2M=;
  b=aSJdhnyO4jROODx26HB5gUuvENDEqbRrbNzF07K2YaB0UizflPdzrtLR
   vm+G7eWgRWSO3SkwcM5UdkHRIo1BMeyOoByEyr0IeYG2snYmnQqXvNCMJ
   v97PitLMPZySwj26FhQuAGK2tdfa19LHq7bZdxohZ6Cdn2TXoeTDVEnLT
   R73CMDTQRQqY7/CkwMsOk5RaT3lVGYen8vYDs8Bqm9X8ExyKkl041P7DU
   /cz1iIEfA/jcIfqsI7f6w+oYs81mkhoafZd8dYqOrDXiR712tS02mrNFt
   gx7z0BjLa7ADaci//WUBkhz2x4t41284Y3aNc4L1OrjTDY2GVrvHmH+bn
   Q==;
X-CSE-ConnectionGUID: WMLKDQc6T/Kj6BAU4GPuPw==
X-CSE-MsgGUID: TT14JZ1nSkqtB4xnCVNbxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5083217"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5083217"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:08:18 -0800
X-CSE-ConnectionGUID: se2Tm1GSQTG5rXJng7FvSA==
X-CSE-MsgGUID: a2yY/s0XT1S1oKSx0ti/9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15348616"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:08:17 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-fixes 1/2] wifi: iwlwifi: mvm: fix beacon notif size check for old TX API
Date: Wed,  2 Dec 2026 21:10:03 +0200
Message-Id: <20261202210956.e28f4b860f86.I0d1fa214b70bf97c32462019febce3c2d4997119@changeid>
X-Mailer: git-send-email 2.34.1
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

Without the SHORT_BEACON_NOTIF API, BEACON_NOTIFICATION (version 5)
starts with the TX response of the beacon, followed by the TSF, the
IBSS manager status and the GP2 time. The TX response is hardcoded
to be struct iwl_tx_resp which assumes the new TX API.

Older devices (e.g. 3160/7260) which don't use the new TX API use
struct iwl_tx_resp_v3 and the driver fails to validate the size of
the notification coming from the firmware. As a result, the CSA
countdown never advanced and a channel switch in AP mode never
completed.

Compute the TX response length according to the TX API in use, and
read the fields that follow it from there.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222117
Fixes: afc857bc2a71 ("iwlwifi: mvm: add notification size checks")
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/tx.h    | 11 +++++++----
 drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c | 11 +++++++----
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/tx.h b/drivers/net/wireless/intel/iwlwifi/fw/api/tx.h
index 9d9eb320db7b..d57ec0b2ddfb 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/tx.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/tx.h
@@ -845,14 +845,17 @@ struct iwl_beacon_notif {
 } __packed;
 
 /**
- * struct iwl_extended_beacon_notif_v5 - notifies about beacon transmission
- * @beacon_notify_hdr: tx response command associated with the beacon
+ * struct iwl_extended_beacon_notif_v5_data - beacon transmission data
  * @tsf: last beacon tsf
  * @ibss_mgr_status: whether IBSS is manager
  * @gp2: last beacon time in gp2
+ *
+ * BEACON_NTFY_API_S_VER_5 starts with the TX response of the beacon and
+ * this follows it. The TX response is &struct iwl_tx_resp with the new TX
+ * API, otherwise it is &struct iwl_tx_resp_v3 with a single
+ * &struct agg_tx_status.
  */
-struct iwl_extended_beacon_notif_v5 {
-	struct iwl_tx_resp beacon_notify_hdr;
+struct iwl_extended_beacon_notif_v5_data {
 	__le64 tsf;
 	__le32 ibss_mgr_status;
 	__le32 gp2;
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c b/drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c
index 18372ddcc0e0..f684ec3b8a75 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c
@@ -1503,13 +1503,16 @@ void iwl_mvm_rx_beacon_notif(struct iwl_mvm *mvm,
 	lockdep_assert_held(&mvm->mutex);
 
 	if (!iwl_mvm_is_short_beacon_notif_supported(mvm)) {
-		struct iwl_extended_beacon_notif_v5 *beacon = (void *)pkt->data;
-		struct iwl_tx_resp *beacon_notify_hdr =
-			&beacon->beacon_notify_hdr;
+		struct iwl_tx_resp *beacon_notify_hdr = (void *)pkt->data;
+		const struct iwl_extended_beacon_notif_v5_data *beacon;
+		size_t hdr_len = iwl_mvm_has_new_tx_api(mvm) ?
+			sizeof(struct iwl_tx_resp) :
+			struct_size_t(struct iwl_tx_resp_v3, status, 1);
 
-		if (unlikely(pkt_len < sizeof(*beacon)))
+		if (unlikely(pkt_len < hdr_len + sizeof(*beacon)))
 			return;
 
+		beacon = (const void *)(pkt->data + hdr_len);
 		beacon_gp2 = le32_to_cpu(beacon->gp2);
 
 		mvm->ibss_manager = beacon->ibss_mgr_status != 0;
-- 
2.34.1

