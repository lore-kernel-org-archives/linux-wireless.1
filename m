Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716023;
	b=HSv84ZQ52Qrp+H/5Lp3cbwMncsEgssiFIBBYBPU8S949rOPvM6kp7yGE57Ek/ZmgNc7Y
	 VX3y9naT8FMabSXQsJ6f8Da5yYQyzdktTCp8paR2PUP2bUetpJe0K1yLsZeA+z5z7ftCX
	 3wmosXfI/CVgrdjCrluUXRgrpyeHNRqHSVyPYhBEKj+6Vgpd773gWzNTB+MCi2HcM19y7
	 a/dm/LI7aKCX0ld8u8mEzMcKW4vU8KkLDmtz1qvdl7ZlrgBa6xRRXy7n3CqaYzc63+Jxx
	 SS0HMVbVDTq0/h2VWnXLQeOlBzloe4HQewPnSjvMLJyUzBZSd5xl/wJvZHAojemLSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=O9/w67a+upExAM5+hiR2uLxbg8n2nSsFaPcyzJ6a/JI=;
	b=4qgLJyrz3HFzL74i/7dpX3uDXtejKSJgAw96dwxoJeQfktlNf6i6GQnS9lrBni3dA/ZZ
	 QNjxHCUOUWNhqT6RrgGTrZTvg1Pv6umC3TDVFbiGwFQNdMiNmTlchsNWWPJh0Fs5NGRir
	 7/JvohQ+xI5Sktqk4CjA8TnYGrrfwcNPRUYoNPJqVFt+aHk2u7oY702+SMHsGzOWRCgCD
	 GgSIIhLrMslC4C4l/C3u9pg7Grbqctt+tsGx0XiP3wD7W0183vM8mh3iZt69haDAqDjbO
	 4eHMkS3mIZzstw+mcdtjlP5w792bzMYfpElhnqQ1MNP1Ha0am+cmLtdlxIH9R1XNwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gvxdLBOa;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E110E606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E110E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gvxdLBOa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716023; x=1828252023;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dDoV+Ts0EyemjbqLy/jBtDJMFjGfsRXm/zxy4Dc5jh0=;
  b=gvxdLBOaCmeXVSbTYSHei65zJtC8QZxE4L3pPghGZk10FeZ/PpGy2T77
   Fwv/XhN4PuPPOBG64DDQ9knh5QrKkeFyanwUx4XAWNOMGivPn/G3a7gus
   cf7yFlYVr2Q19X2i/AkLw3gDxVZ3EiAlWYJZTn6cNLO+xC4R7fPKTBH1c
   n7W8QCBLfrk1SaJYDVj2WtrLnpHlcHHB8bBAloZX4t6OIvGM8F7jH+vVz
   fd4DoU6HjRJl8l0g2d+b3VflSzyO8/edjVAKqwbF4Vm0ilF0ebsN8FRp7
   5YnDqyLx0sE87xAGQeznbQmYRuO3fr5vmYrSujL38QgQl9zqMFRluO0t0
   A==;
X-CSE-ConnectionGUID: 32bNAdcgTl6TsDMCcN5M/g==
X-CSE-MsgGUID: 8wqQ6FqdTyylFsVxLZJfDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232278"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232278"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:02 -0800
X-CSE-ConnectionGUID: Q8tht1nmTiqiiPSXwn79tA==
X-CSE-MsgGUID: 7/G8naw8Tzy7KkifSCAjkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716219"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:02 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: mld: stop supporting NAN_SCHEDULE_CMD version 1
Date: Tue,  8 Dec 2026 09:48:38 +0200
Message-Id: <20261208094658.1c93cc71afb4.If8ddafddb68f816bc966614567100e5b8d9ef747@changeid>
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

The oldest firmware core supported by devices that use the iwlmld
op mode is now core107, which uses version 2 of NAN_SCHEDULE_CMD.
No supported firmware uses version 1 anymore, so remove it and always
use version 2 without checking the command version.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../wireless/intel/iwlwifi/fw/api/mac-cfg.h   | 19 ---------
 drivers/net/wireless/intel/iwlwifi/mld/nan.c  | 41 +++++--------------
 2 files changed, 10 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
index 6e536f48acdb..cc7a9c25b047 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/mac-cfg.h
@@ -1306,25 +1306,6 @@ struct iwl_nan_config_cmd {
 	u8 beacon_data[];
 } __packed; /*  NAN_CONFIG_CMD_API_S_VER_1, NAN_CONFIG_CMD_API_S_VER_2 */
 
-/**
- * struct iwl_nan_schedule_cmd_v1 - NAN schedule command
- * @channels: per channel information
- * @channels.availability_map: bitmap of slots this channel is advertising
- *	availability on, will be ULW'ed out if no link/inactive link is
- *	referenced by the link ID below
- * @channels.channel_entry: NAN channel entry descriptor
- * @channels.link_id: FW link ID, or %0xFF for unset
- * @channels.reserved: (reserved)
- */
-struct iwl_nan_schedule_cmd_v1 {
-	struct {
-		__le32 availability_map;
-		u8 channel_entry[6];
-		u8 link_id;
-		u8 reserved;
-	} __packed channels[NUM_PHY_CTX];
-} __packed; /* NAN_SCHEDULE_CMD_API_S_VER_1 */
-
 #define IWL_MAX_AVAILABILITY_ATTR_LEN 54
 
 /**
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 1c4d10e85575..83446dda0920 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -635,41 +635,18 @@ void iwl_mld_nan_vif_cfg_changed(struct iwl_mld *mld,
 	bool added_links = false;
 	bool empty_schedule = true;
 	int ret, i;
-	u16 cmd_size;
-	u32 cmd_id = WIDE_ID(MAC_CONF_GROUP, NAN_SCHEDULE_CMD);
-	u8 version = iwl_fw_lookup_cmd_ver(mld->fw, cmd_id, 0);
 
 	if (!(changes & BSS_CHANGED_NAN_LOCAL_SCHED))
 		return;
 
-	switch (version) {
-	case 1:
-		if (sched_cfg->deferred) {
-			IWL_ERR(mld,
-				"NAN: deferred schedule not supported by FW\n");
-			return;
-		}
+	if (sched_cfg->deferred)
+		cmd.deferred = 1;
 
-		cmd_size = sizeof(struct iwl_nan_schedule_cmd_v1);
-		break;
-	case 2:
-		cmd_size = sizeof(struct iwl_nan_schedule_cmd);
-
-		if (sched_cfg->deferred)
-			cmd.deferred = 1;
-
-		if (sched_cfg->avail_blob_len &&
-		    !WARN_ON(sched_cfg->avail_blob_len >
-			     sizeof(cmd.avail_attr.attr))) {
-			cmd.avail_attr.attr_len = sched_cfg->avail_blob_len;
-			memcpy(cmd.avail_attr.attr, sched_cfg->avail_blob,
-			       sched_cfg->avail_blob_len);
-		}
-		break;
-	default:
-		IWL_ERR(mld, "NAN: unsupported NAN schedule cmd version %d\n",
-			version);
-		return;
+	if (sched_cfg->avail_blob_len &&
+	    !WARN_ON(sched_cfg->avail_blob_len > sizeof(cmd.avail_attr.attr))) {
+		cmd.avail_attr.attr_len = sched_cfg->avail_blob_len;
+		memcpy(cmd.avail_attr.attr, sched_cfg->avail_blob,
+		       sched_cfg->avail_blob_len);
 	}
 
 	for (i = 0; i < ARRAY_SIZE(sched_cfg->channels); i++) {
@@ -778,7 +755,9 @@ void iwl_mld_nan_vif_cfg_changed(struct iwl_mld *mld,
 		cmd.channels[chan_idx].availability_map |= cpu_to_le32(BIT(i));
 	}
 
-	ret = iwl_mld_send_cmd_pdu(mld, cmd_id, &cmd, cmd_size);
+	ret = iwl_mld_send_cmd_pdu(mld,
+				   WIDE_ID(MAC_CONF_GROUP, NAN_SCHEDULE_CMD),
+				   &cmd);
 	if (ret)
 		IWL_ERR(mld, "NAN: failed to update schedule (%d)\n", ret);
 
-- 
2.34.1

