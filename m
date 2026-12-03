Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329599;
	b=LRLnvfLZMww3SV0h/b0nAQtiCFDgxqfWvM1e4BWd6iE+IZ54qrfytGcpWBSAM8tHi+rl
	 618A1yZoMVyWl2D6iP5dRlnb98WBKB5TqHkLoDTGUbdZSCzUKDZrB1dC/TvdhZjfS/0AP
	 eGr9qKDhjDeYCUN4b79fHopZS0z7913uT+xQ2RmbhDicZ/Ag+DelmGggfxFDtalOhs4Cx
	 r0kSsyJq9/IaXHUm1h9WmQEDVlaHdq6LPQ/9XSWj/U3+E1FDvZwQ8tHGpSbqcJ0NAwdlR
	 WZx6LXI/pr8QX7uaSW4cAN0nmCF+7JX0Y+onfF9xTPO+dCjEaw3vBCdgBfz8yppBCPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=JldXT1sUSu+DJu3BPMQuiEULW95OzwT6KfCtPY28Gnk=;
	b=oaofdMJqDmOx+ES8KsLv3LOBBq1ItyEYv4Kcy2XqLFjOwrNz2gsvU00xOSzxaUonrPRq
	 AABEjGK+0gn4m6pumwseIb/YTbLbcSMIxRubFjGVmWznpLEk7n0+1owAEAFB1BbDbHIss
	 6BYQ4ZXkdQnwecd/rSCZPbOXErIMm0xHR1k1UStW864gLaOXwpEv+7hALm+6LEkYT3sjG
	 naHc5euWyvw608ZsbP8Of3C/adAanR+GY+F0KJ8sT3957P8b8s6sjuEjb0gT7G7D+eZeL
	 XLaS5qvXjYF2DFYIsW1V/xQVsslXz8Z6i3DID92EB4+DwR/bEQKpsf2dH2iZlfCTcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XJZWqqWV;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDCC606A691
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDCC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XJZWqqWV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329600; x=1827865600;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JldXT1sUSu+DJu3BPMQuiEULW95OzwT6KfCtPY28Gnk=;
  b=XJZWqqWVNyyasHm+iaQDZPacgDgP9f8BsmX9JsqrYGAimKRvoaftzgI2
   ZOAI79yidw2P71uyoKqpjhaLuhjm3i2WrlBw6L/rATpxh6KYH4O8BLfJF
   nCsWNsHlqxORXyCds6ttedbo9lWJ5iJnwVLASB+JBRJPkbhlD1Mi0i8QG
   nq0HPsJf88GFjHhbcWxYAIBtDwvWf/C0J8Nufh8XWffz8loQLXbyeSe0Y
   xOpWRW0+naXxUTb7KXeA08L/G1WFPcQDPSCXGgQ2AB9BsNsgNBwGOMNXb
   h87VspN/XKRiJ8UspYZ5sEayWyDJ3shZ8YA/QSO8SpAm7HDCa2cJTRxBV
   Q==;
X-CSE-ConnectionGUID: s6jdVPZiTOGgc367a4DLDw==
X-CSE-MsgGUID: +pt4CQsIT+mwez8yT0eIiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160171"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160171"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:39 -0800
X-CSE-ConnectionGUID: 0lar/spDS/6ozZadUs9bHA==
X-CSE-MsgGUID: L8mJ1jdJS+ulUXF9MwQvgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554650"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:38 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: give each op mode its own configure_rxq()
Date: Thu,  3 Dec 2026 22:28:10 +0200
Message-Id: <20261203222627.0000ebfe37bd.Ibb680f148583ff76d265d453db2f57cc5ed0fcc5@changeid>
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

mvm and mld are about to diverge here: mld will move to a newer version
of RFH_QUEUE_CONFIG_CMD, while mvm stays on the current one. Copy the
shared helper into both op modes and drop it from the fw runtime.

Assisted-by: LLM
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/init.c  | 62 -------------------
 .../net/wireless/intel/iwlwifi/fw/runtime.h   |  1 -
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  1 +
 drivers/net/wireless/intel/iwlwifi/mld/fw.c   | 56 ++++++++++++++++-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c   | 59 +++++++++++++++++-
 5 files changed, 114 insertions(+), 65 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/init.c b/drivers/net/wireless/intel/iwlwifi/fw/init.c
index 4eaf3c951d23..b9af3b4b22f0 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/init.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/init.c
@@ -10,8 +10,6 @@
 
 #include "fw/api/system.h"
 #include "fw/api/commands.h"
-#include "fw/api/rx.h"
-#include "fw/api/datapath.h"
 
 void iwl_fw_runtime_init(struct iwl_fw_runtime *fwrt, struct iwl_trans *trans,
 			const struct iwl_fw *fw,
@@ -104,63 +102,3 @@ int iwl_set_soc_latency(struct iwl_fw_runtime *fwrt)
 	return ret;
 }
 IWL_EXPORT_SYMBOL(iwl_set_soc_latency);
-
-int iwl_configure_rxq(struct iwl_fw_runtime *fwrt)
-{
-	int i, num_queues, size, ret;
-	struct iwl_rfh_queue_config *cmd;
-	struct iwl_host_cmd hcmd = {
-		.id = WIDE_ID(DATA_PATH_GROUP, RFH_QUEUE_CONFIG_CMD),
-		.dataflags[0] = IWL_HCMD_DFL_NOCOPY,
-	};
-
-	/*
-	 * The default queue is configured via context info, so if we
-	 * have a single queue, there's nothing to do here.
-	 */
-	if (fwrt->trans->info.num_rxqs == 1)
-		return 0;
-
-	if (fwrt->trans->mac_cfg->device_family < IWL_DEVICE_FAMILY_22000)
-		return 0;
-
-	/* skip the default queue */
-	num_queues = fwrt->trans->info.num_rxqs - 1;
-
-	size = struct_size(cmd, data, num_queues);
-
-	cmd = kzalloc(size, GFP_KERNEL);
-	if (!cmd)
-		return -ENOMEM;
-
-	cmd->num_queues = num_queues;
-
-	for (i = 0; i < num_queues; i++) {
-		struct iwl_trans_rxq_dma_data data;
-
-		cmd->data[i].q_num = i + 1;
-		ret = iwl_trans_get_rxq_dma_data(fwrt->trans, i + 1, &data);
-		if (ret)
-			goto out;
-
-		cmd->data[i].fr_bd_cb = cpu_to_le64(data.fr_bd_cb);
-		cmd->data[i].urbd_stts_wrptr =
-			cpu_to_le64(data.urbd_stts_wrptr);
-		cmd->data[i].ur_bd_cb = cpu_to_le64(data.ur_bd_cb);
-		cmd->data[i].fr_bd_wid = cpu_to_le32(data.fr_bd_wid);
-	}
-
-	hcmd.data[0] = cmd;
-	hcmd.len[0] = size;
-
-	ret = iwl_trans_send_cmd(fwrt->trans, &hcmd);
-
-out:
-	kfree(cmd);
-
-	if (ret)
-		IWL_ERR(fwrt, "Failed to configure RX queues: %d\n", ret);
-
-	return ret;
-}
-IWL_EXPORT_SYMBOL(iwl_configure_rxq);
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/runtime.h b/drivers/net/wireless/intel/iwlwifi/fw/runtime.h
index 6a9e783e38ba..0828eec1fe90 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/runtime.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/runtime.h
@@ -276,6 +276,5 @@ void iwl_free_fw_paging(struct iwl_fw_runtime *fwrt);
 
 void iwl_get_shared_mem_conf(struct iwl_fw_runtime *fwrt);
 int iwl_set_soc_latency(struct iwl_fw_runtime *fwrt);
-int iwl_configure_rxq(struct iwl_fw_runtime *fwrt);
 
 #endif /* __iwl_fw_runtime_h__ */
diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
index 0aefb24526a9..5c38297dd4df 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
@@ -943,6 +943,7 @@ int iwl_trans_get_rxq_dma_data(struct iwl_trans *trans, int queue,
 		return -EOPNOTSUPP;
 	return trans->ops->rxq_dma_data(trans, queue, data);
 }
+IWL_EXPORT_SYMBOL(iwl_trans_get_rxq_dma_data);
 
 int iwl_trans_load_pnvm(struct iwl_trans *trans,
 			const struct iwl_pnvm_image *pnvm_data,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/fw.c b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
index 92e519bbc977..36d3315457e4 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
@@ -455,6 +455,60 @@ void iwl_mld_send_recovery_cmd(struct iwl_mld *mld, u32 flags)
 	iwl_free_resp(&cmd);
 }
 
+static int iwl_mld_configure_rxq(struct iwl_mld *mld)
+{
+	int i, num_queues, ret;
+	struct iwl_rfh_queue_config *cmd;
+	struct iwl_host_cmd hcmd = {
+		.id = WIDE_ID(DATA_PATH_GROUP, RFH_QUEUE_CONFIG_CMD),
+		.dataflags[0] = IWL_HCMD_DFL_NOCOPY,
+	};
+
+	/*
+	 * The default queue is configured via context info, so if we
+	 * have a single queue, there's nothing to do here.
+	 */
+	if (mld->trans->info.num_rxqs == 1)
+		return 0;
+
+	/* skip the default queue */
+	num_queues = mld->trans->info.num_rxqs - 1;
+
+	cmd = kzalloc_flex(*cmd, data, num_queues);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->num_queues = num_queues;
+
+	for (i = 0; i < num_queues; i++) {
+		struct iwl_trans_rxq_dma_data data;
+
+		cmd->data[i].q_num = i + 1;
+		ret = iwl_trans_get_rxq_dma_data(mld->trans, i + 1, &data);
+		if (ret)
+			goto out;
+
+		cmd->data[i].fr_bd_cb = cpu_to_le64(data.fr_bd_cb);
+		cmd->data[i].urbd_stts_wrptr =
+			cpu_to_le64(data.urbd_stts_wrptr);
+		cmd->data[i].ur_bd_cb = cpu_to_le64(data.ur_bd_cb);
+		cmd->data[i].fr_bd_wid = cpu_to_le32(data.fr_bd_wid);
+	}
+
+	hcmd.data[0] = cmd;
+	hcmd.len[0] = struct_size(cmd, data, num_queues);
+
+	ret = iwl_mld_send_cmd(mld, &hcmd);
+
+out:
+	kfree(cmd);
+
+	if (ret)
+		IWL_ERR(mld, "Failed to configure RX queues: %d\n", ret);
+
+	return ret;
+}
+
 static int iwl_mld_config_fw(struct iwl_mld *mld)
 {
 	int ret;
@@ -489,7 +543,7 @@ static int iwl_mld_config_fw(struct iwl_mld *mld)
 		return ret;
 #endif
 
-	ret = iwl_configure_rxq(&mld->fwrt);
+	ret = iwl_mld_configure_rxq(mld);
 	if (ret)
 		return ret;
 
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index bad54d17d27d..b1286d810e38 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1729,6 +1729,63 @@ static int iwl_mvm_load_rt_fw(struct iwl_mvm *mvm)
 	return iwl_init_paging(&mvm->fwrt, mvm->fwrt.cur_fw_img);
 }
 
+static int iwl_mvm_configure_rxq(struct iwl_mvm *mvm)
+{
+	int i, num_queues, ret;
+	struct iwl_rfh_queue_config *cmd;
+	struct iwl_host_cmd hcmd = {
+		.id = WIDE_ID(DATA_PATH_GROUP, RFH_QUEUE_CONFIG_CMD),
+		.dataflags[0] = IWL_HCMD_DFL_NOCOPY,
+	};
+
+	/*
+	 * The default queue is configured via context info, so if we
+	 * have a single queue, there's nothing to do here.
+	 */
+	if (mvm->trans->info.num_rxqs == 1)
+		return 0;
+
+	if (mvm->trans->mac_cfg->device_family < IWL_DEVICE_FAMILY_22000)
+		return 0;
+
+	/* skip the default queue */
+	num_queues = mvm->trans->info.num_rxqs - 1;
+
+	cmd = kzalloc_flex(*cmd, data, num_queues);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->num_queues = num_queues;
+
+	for (i = 0; i < num_queues; i++) {
+		struct iwl_trans_rxq_dma_data data;
+
+		cmd->data[i].q_num = i + 1;
+		ret = iwl_trans_get_rxq_dma_data(mvm->trans, i + 1, &data);
+		if (ret)
+			goto out;
+
+		cmd->data[i].fr_bd_cb = cpu_to_le64(data.fr_bd_cb);
+		cmd->data[i].urbd_stts_wrptr =
+			cpu_to_le64(data.urbd_stts_wrptr);
+		cmd->data[i].ur_bd_cb = cpu_to_le64(data.ur_bd_cb);
+		cmd->data[i].fr_bd_wid = cpu_to_le32(data.fr_bd_wid);
+	}
+
+	hcmd.data[0] = cmd;
+	hcmd.len[0] = struct_size(cmd, data, num_queues);
+
+	ret = iwl_mvm_send_cmd(mvm, &hcmd);
+
+out:
+	kfree(cmd);
+
+	if (ret)
+		IWL_ERR(mvm, "Failed to configure RX queues: %d\n", ret);
+
+	return ret;
+}
+
 int iwl_mvm_up(struct iwl_mvm *mvm)
 {
 	int ret, i;
@@ -1796,7 +1853,7 @@ int iwl_mvm_up(struct iwl_mvm *mvm)
 	iwl_mvm_lari_cfg(mvm);
 
 	/* Init RSS configuration */
-	ret = iwl_configure_rxq(&mvm->fwrt);
+	ret = iwl_mvm_configure_rxq(mvm);
 	if (ret)
 		goto error;
 
-- 
2.34.1

