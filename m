Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917366;
	b=sL1NORgR1/DCGjQL1z0100TWAsX0JRxMqSL53sbkd6hSTdGGSOS6Qlp/p0M5gYcBw9u6
	 1iB+Dvk7Qu6ZHq/PqYbxlFY/5URA3Wv7GzsAceG5OGgZWW9yUwM9ty1xh1LPPEViheLdq
	 HqfwrFYDxRB8WSRbLvBbo5G/qIfpdMa47d0BRnSagPyLKp8GylVfR/oQx7DtJ3JrSpxME
	 CKAbzyJURKc8/V6mIatQ3nSYLAvfd5DIyW/5EfPsI1vwF53k8Wc2mZpNoRsY7Z5YQGge+
	 9bJyh64ThNj6pJT7gjKmE72AMJ6gayI4qAj/tCMaBDwvIzpve/IW2EIcHquEWIx94vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=V5creQ+kvsKcMgAScMbXSjZYVXbmKCsOKCzSJ77FKV4=;
	b=z/+rR8FyB0wiXSAJw7v7Pun/+2I4zzIIE3kvv+e0o/YdcFqF1cnnyJwntzhlVrhTcbe5
	 70RP+lvzLhFrikWinIeZ7W+nneCGjopWcWvJZC0jeMebnM+zB1CHsQPdkbjSNk2rZRldX
	 pvxq7ddeETqLnN7kxP1HVHnPHhLXaIBIELtxDHOKPZnTpZ07wTvkrWyx4rj27Nbt0D0P4
	 fTs9CaDoLPRIUNyG/3FI47TblTFLQ1duNHRJl58upiOQK0TcfWCv7AewyWVV6i+QlVSV+
	 4RnGeCcAtunRpL7gCrCRzNcTnNprXBaAgZfpulalnRfMlAkv8rA/B0HvhId4JZFI/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQccJXCC;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBF9606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQccJXCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917366; x=1828453366;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V5creQ+kvsKcMgAScMbXSjZYVXbmKCsOKCzSJ77FKV4=;
  b=UQccJXCC79NuFemwWABfpJ7X55uj46L1HoLgqnaaPMBuLULl1toinSd8
   WvZ4NpyMBAlHjuIW2Apwmo7R9DNcSNQjPxbTp9SfZTqyh6bkSxau+fMKh
   hAwW95flh2QScA5HoBGw23aN5hMwloAHE/glvJtAbblmiSQc0qDIOi16L
   cl5vYZr4GP0wY4Q01FrLMR9dhYDa+gV3TejKTk8uzxfSTRlqipJJ4gzJi
   qv8HrUaAfXJnRkMk8TgoR+MwRbPgdCC/bmyYAIkwR00hXS+2HL0gcWO61
   kQVVEjJc3OD1z6X43+6JtQQAOQZGTceTml3H8QRAOAudkkceriY0joSvx
   Q==;
X-CSE-ConnectionGUID: /zWsGShISHiRppxvY68pIQ==
X-CSE-MsgGUID: GAg29SumS8Cixu6AgyNHcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831564"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831564"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:46 -0800
X-CSE-ConnectionGUID: 25lwqcV0SY6LJsZzH35Yag==
X-CSE-MsgGUID: yzviREcsQUab8YFaKmuALQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097465"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:44 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	nathan errera <nathan.errera@intel.com>
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: mld: nan: support version 3 of the NAN config command
Date: Thu, 10 Dec 2026 17:44:18 +0200
Message-Id: <20261210174221.f379fdce330d.I4070729c2386fc53ea1b03b5f1d74f050e071b83@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
References: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

From: nathan errera <nathan.errera@intel.com>

Version 3 of the NAN configuration command removes the length of the
NAN vendor elements, as a NAN beacon carries only the NAN element and
any vendor information is carried in NAN attributes inside it.

Version 3 also adds a flag to enable Instant Communication. Add it to
the API definition; it is used by a following patch.

Signed-off-by: nathan errera <nathan.errera@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/mac-cfg.h   | 54 +++++++++++++++++--
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  | 25 +++++++--
 2 files changed, 71 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
index 2ed26a9c5323..98b0c951b0a4 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
@@ -1287,13 +1287,16 @@ struct iwl_nan_band_config {
  *
  * @IWL_NAN_FLAG_DW_END_NOTIF_ENABLED: indicates that the host wants to receive
  *	notifications when a DW ends.
+ * @IWL_NAN_FLAG_INSTANT_COMM_ENABLED: enable Instant Communication (IC) mode.
+ *	Supported starting from version 3 of the NAN config command.
  */
 enum iwl_nan_flags {
 	IWL_NAN_FLAG_DW_END_NOTIF_ENABLED = BIT(0),
+	IWL_NAN_FLAG_INSTANT_COMM_ENABLED = BIT(1),
 };
 
 /**
- * struct iwl_nan_config_cmd - NAN configuration command
+ * struct iwl_nan_config_cmd_v2 - NAN configuration command
  *
  * @action: action to perform, see &enum iwl_ctxt_action
  * @nmi_addr: NAN Management Interface (NMI) address
@@ -1320,7 +1323,7 @@ enum iwl_nan_flags {
  *	(&nan_attr_len) followed by the NAN vendor elements
  *	(&nan_vendor_elems_len).
  */
-struct iwl_nan_config_cmd {
+struct iwl_nan_config_cmd_v2 {
 	__le32 action;
 	u8 nmi_addr[6];
 	__le16 reserved_for_nmi_addr;
@@ -1340,7 +1343,52 @@ struct iwl_nan_config_cmd {
 	__le32 nan_attr_len;
 	__le32 nan_vendor_elems_len;
 	u8 beacon_data[];
-} __packed; /*  NAN_CONFIG_CMD_API_S_VER_1, NAN_CONFIG_CMD_API_S_VER_2 */
+} __packed; /* NAN_CONFIG_CMD_API_S_VER_1, NAN_CONFIG_CMD_API_S_VER_2 */
+
+/**
+ * struct iwl_nan_config_cmd - NAN configuration command
+ *
+ * @action: action to perform, see &enum iwl_ctxt_action
+ * @nmi_addr: NAN Management Interface (NMI) address
+ * @reserved_for_nmi_addr: reserved
+ * @discovery_beacon_interval: discovery beacon interval in TUs
+ * @cluster_id: lower last two bytes of the cluster ID, in case the local
+ *	device starts a cluster
+ * @reserved: reserved
+ * @hb_channel: channel for 5 GHz if the device supports operation on 5 GHz.
+ *	Valid values are 44 and 149, which correspond to the 5 GHz channel, and
+ *	0 which means that NAN operation on the 5 GHz band is disabled.
+ * @master_pref: master preference
+ * @dwell_time: dwell time on the discovery channel during scan (milliseconds).
+ *	If set to 0, the dwell time is determined by the firmware.
+ * @scan_period: scan period in seconds. If set to 0, the scan period is
+ *	determined by the firmware.
+ * @flags: flags for NAN configuration, see &enum iwl_nan_flags
+ * @band_config: band configuration for NAN, one for each band
+ * @nan_attr_len: length of the NAN attributes to be added to the beacon (bytes)
+ * @beacon_data: variable length data that contains the NAN attributes
+ *	(&nan_attr_len)
+ */
+struct iwl_nan_config_cmd {
+	__le32 action;
+	u8 nmi_addr[6];
+	__le16 reserved_for_nmi_addr;
+	__le32 discovery_beacon_interval;
+
+	u8 cluster_id[2];
+	u8 reserved;
+	u8 hb_channel;
+
+	u8 master_pref;
+	u8 dwell_time;
+	u8 scan_period;
+	u8 flags;
+
+	struct iwl_nan_band_config band_config[IWL_NUM_NAN_BANDS];
+
+	__le32 nan_attr_len;
+	u8 beacon_data[];
+} __packed; /* NAN_CONFIG_CMD_API_S_VER_3 */
 
 #define IWL_MAX_AVAILABILITY_ATTR_LEN 54
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 99c3bcc25973..4c05d11777d3 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -32,9 +32,26 @@ static int iwl_mld_nan_send_config_cmd(struct iwl_mld *mld,
 	struct iwl_host_cmd hcmd = {
 		.id = WIDE_ID(MAC_CONF_GROUP, NAN_CFG_CMD),
 	};
+	u8 cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, hcmd.id, 0);
+	struct iwl_nan_config_cmd_v2 cmd_v2 = {};
 
-	hcmd.len[0] = sizeof(*cmd);
-	hcmd.data[0] = cmd;
+	if (cmd_ver == 3) {
+		hcmd.len[0] = sizeof(*cmd);
+		hcmd.data[0] = cmd;
+	} else if (cmd_ver == 2) {
+		/* version 2 only appends the vendor elements length */
+		BUILD_BUG_ON(offsetof(struct iwl_nan_config_cmd_v2,
+				      nan_vendor_elems_len) != sizeof(*cmd));
+
+		memcpy(&cmd_v2, cmd, sizeof(*cmd));
+
+		hcmd.len[0] = sizeof(cmd_v2);
+		hcmd.data[0] = &cmd_v2;
+	} else {
+		IWL_ERR(mld, "NAN: unsupported config command version %u\n",
+			cmd_ver);
+		return -EOPNOTSUPP;
+	}
 
 	if (beacon_data_len) {
 		hcmd.len[1] = beacon_data_len;
@@ -236,9 +253,7 @@ int iwl_mld_stop_nan(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(mld->wiphy);
 
-	ret = iwl_mld_send_cmd_pdu(mld,
-				   WIDE_ID(MAC_CONF_GROUP, NAN_CFG_CMD),
-				   &cmd);
+	ret = iwl_mld_nan_send_config_cmd(mld, &cmd, NULL, 0);
 	if (ret)
 		IWL_ERR(mld, "NAN: Failed to stop NAN. ret=%d\n", ret);
 
-- 
2.34.1

