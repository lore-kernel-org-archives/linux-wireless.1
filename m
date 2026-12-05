Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499132;
	b=Imu/q/QUYgE6MDk53Zf/WSkARKJ0kqXnnkF1O/UyI4T2w/PYm8ogjlLmrhkas6xDJ7ES
	 szvohcXF2VLAlvi4WicsYwDQ259eZUaZwZutMPaLHV44VZPhmPb9h3mf/HD6rFx/9ST2c
	 7xk97A4c54LTho3pWiZmsTgiwOgRp7Z3tPSL0nEva+FOuNaKINS2ajnbnXRVyWuHWhBjX
	 mzwPwdWdec2adw7T/MMZ8TwmqNKJWxn1Ahej5d+S56Tl9QmXbMkFF2LXBbsSZkiDgiMFf
	 Ru4iJTlz494i1n4v8qqpFrAFP+ESFRTr936hMgx2j6LxT3Y7Y9BEZDuzdw/Oz4pSyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Drf0Bbunl8GVMpLrV2EcLFhNAvVkQogFqBRzXEIzBqg=;
	b=WhxGN3LmMp6Hix1JUtMfZyI3pY8rWOFEObqckjXj1D3MF4gB1nFXa3OncNDv3mt+5ECl
	 1j9WzMykvfjy8ooPsHz1mvWgDB+UgwqCkUdRuVN4mx6I1brw3EjLl/kHh7T11wGLMb5qw
	 fjRbuKH5yLc7JErD0VTChrGhFcBsq2U6zweafGrf3WMIM4T5JS5O7SI2/oBFmMq7r6hN8
	 CObXcAcJ10BSaNgGQHxdb0H+iVRXwihc1g3qPpkj6Xd9VZEQNOgXsJbhP/UNi7PeybJ+m
	 q2z9peNsncOwQtknzt8m90bdTYuzrqbLYEPjep922S/RRUisivrn5PHvSIB1c7DKijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fPUkPCeJ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431F2606A333
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fPUkPCeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499133; x=1828035133;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Drf0Bbunl8GVMpLrV2EcLFhNAvVkQogFqBRzXEIzBqg=;
  b=fPUkPCeJVYLLc65Il5LFQGfxEHZ67CWlLqbVtoJHJuheBR0F/5+HaA3n
   LW0s6ORUN+7HElBVhqVTpFOx5l1wi7n6uTLM9aW79ftQSf4NrHNnoh2Pt
   xtujQmXOkp5ZP/kJZDrIMxveyI1n7oKaDWpCUKUugVCePYwu6gyl52UzW
   VRQJOol1VFD/rHr3FepooId5ne6RHQSKvRyVKFBt2EQbJjLTSUZWix4O8
   LXO/7m8DDPR6gNcCBEw1cJ4LFACLNkqwNHDoj60PU41nCKYW4o90rUHP4
   FagBSa8FqBv8QnCXRHhhSPIADnDknWwEugkjTuR9DFnGkQEzjJGw6HZqQ
   g==;
X-CSE-ConnectionGUID: At9jRpgwR8quHSKm9UILAA==
X-CSE-MsgGUID: ao4ZyMAbR7iPH7fTt2IT/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466647"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466647"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:12 -0800
X-CSE-ConnectionGUID: zrqmGRpqRrKxYrn0B7X4zA==
X-CSE-MsgGUID: 6FqRHUDAR6S8IPBBGBAiLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904013"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:10 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: validate host commands in the transport layer
Date: Sat,  5 Dec 2026 21:33:47 +0200
Message-Id: <20261205213217.3adf8af31903.Ia3c0efcacb0765776c9050dfb6d1a265815fddf5@changeid>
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

The restrictions on the host command data chunks (a chunk can be either
NOCOPY or DUP, only a single DUP chunk, no COPY chunk after a
NOCOPY/DUP one, and the size limit of the copied part) should be unified
to all bus types, so that the opmode will face the same policy regardless
of the bus.

Move these checks out of the PCIe enqueue functions into
iwl_trans_send_cmd().

Assisted-by: LLM
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/iwl-trans.c    | 50 +++++++++++++++++--
 .../net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 40 +--------------
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c  | 42 +---------------
 3 files changed, 51 insertions(+), 81 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
index 5c38297dd4df..ff44ce35f703 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
@@ -300,6 +300,46 @@ void iwl_trans_free(struct iwl_trans *trans)
 	cancel_delayed_work_sync(&trans->restart.wk);
 }
 
+static int iwl_trans_validate_hcmd(struct iwl_trans *trans,
+				   const struct iwl_host_cmd *cmd)
+{
+	u32 copy_size = iwl_cmd_groupid(cmd->id) ?
+			sizeof(struct iwl_cmd_header_wide) :
+			sizeof(struct iwl_cmd_header);
+	bool had_nocopy = false;
+	bool had_dup = false;
+
+	for (int i = 0; i < IWL_MAX_CMD_CHUNKS_PER_HCMD; i++) {
+		if (!cmd->len[i])
+			continue;
+
+		if (cmd->dataflags[i] & IWL_HCMD_DFL_NOCOPY) {
+			if (WARN_ON(cmd->dataflags[i] & IWL_HCMD_DFL_DUP))
+				return -EINVAL;
+			had_nocopy = true;
+		} else if (cmd->dataflags[i] & IWL_HCMD_DFL_DUP) {
+			/* only allowed once */
+			if (WARN_ON(had_dup))
+				return -EINVAL;
+			/* also not copied to the static buffer */
+			had_nocopy = true;
+			had_dup = true;
+		} else {
+			/* NOCOPY/DUP must not be followed by normal! */
+			if (WARN_ON(had_nocopy))
+				return -EINVAL;
+			copy_size += cmd->len[i];
+		}
+	}
+
+	if (WARN(copy_size > TFD_MAX_PAYLOAD_SIZE,
+		 "Command %s (%#x) is too large (%u bytes)\n",
+		 iwl_get_cmd_string(trans, cmd->id), cmd->id, copy_size))
+		return -EINVAL;
+
+	return 0;
+}
+
 int iwl_trans_send_cmd(struct iwl_trans *trans, struct iwl_host_cmd *cmd)
 {
 	int ret;
@@ -318,14 +358,18 @@ int iwl_trans_send_cmd(struct iwl_trans *trans, struct iwl_host_cmd *cmd)
 		      "bad state = %d\n", trans->state))
 		return -EIO;
 
-	if (!(cmd->flags & CMD_ASYNC))
-		lock_map_acquire_read(&trans->sync_cmd_lockdep_map);
-
 	if (trans->conf.wide_cmd_header && !iwl_cmd_groupid(cmd->id)) {
 		if (cmd->id != REPLY_ERROR)
 			cmd->id = DEF_ID(cmd->id);
 	}
 
+	ret = iwl_trans_validate_hcmd(trans, cmd);
+	if (ret)
+		return ret;
+
+	if (!(cmd->flags & CMD_ASYNC))
+		lock_map_acquire_read(&trans->sync_cmd_lockdep_map);
+
 	ret = trans->ops->send_cmd(trans, cmd);
 
 	if (!(cmd->flags & CMD_ASYNC))
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
index d9e29b5f8297..317cfccc6426 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
@@ -1154,7 +1154,6 @@ int iwl_pcie_gen2_enqueue_hcmd(struct iwl_trans *trans,
 	dma_addr_t phys_addr;
 	int i, cmd_pos, idx;
 	u16 copy_size, cmd_size, tb0_size;
-	bool had_nocopy = false;
 	u8 group_id = iwl_cmd_groupid(cmd->id);
 	const u8 *cmddata[IWL_MAX_CMD_CHUNKS_PER_HCMD];
 	u16 cmdlen[IWL_MAX_CMD_CHUNKS_PER_HCMD];
@@ -1184,52 +1183,17 @@ int iwl_pcie_gen2_enqueue_hcmd(struct iwl_trans *trans,
 			copy_size += copy;
 		}
 
-		if (cmd->dataflags[i] & IWL_HCMD_DFL_NOCOPY) {
-			had_nocopy = true;
-			if (WARN_ON(cmd->dataflags[i] & IWL_HCMD_DFL_DUP)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
-		} else if (cmd->dataflags[i] & IWL_HCMD_DFL_DUP) {
-			/*
-			 * This is also a chunk that isn't copied
-			 * to the static buffer so set had_nocopy.
-			 */
-			had_nocopy = true;
-
-			/* only allowed once */
-			if (WARN_ON(dup_buf)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
-
+		if (cmd->dataflags[i] & IWL_HCMD_DFL_DUP) {
 			dup_buf = kmemdup(cmddata[i], cmdlen[i],
 					  GFP_ATOMIC);
 			if (!dup_buf)
 				return -ENOMEM;
-		} else {
-			/* NOCOPY must not be followed by normal! */
-			if (WARN_ON(had_nocopy)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
+		} else if (!(cmd->dataflags[i] & IWL_HCMD_DFL_NOCOPY)) {
 			copy_size += cmdlen[i];
 		}
 		cmd_size += cmd->len[i];
 	}
 
-	/*
-	 * If any of the command structures end up being larger than the
-	 * TFD_MAX_PAYLOAD_SIZE and they aren't dynamically allocated into
-	 * separate TFDs, then we will need to increase the size of the buffers
-	 */
-	if (WARN(copy_size > TFD_MAX_PAYLOAD_SIZE,
-		 "Command %s (%#x) is too large (%d bytes)\n",
-		 iwl_get_cmd_string(trans, cmd->id), cmd->id, copy_size)) {
-		idx = -EINVAL;
-		goto free_dup_buf;
-	}
-
 	spin_lock_bh(&txq->lock);
 
 	idx = iwl_txq_get_cmd_index(txq, txq->write_ptr);
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
index 2dc83a9932c3..ea0279948ef4 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
@@ -1366,7 +1366,6 @@ int iwl_pcie_enqueue_hcmd(struct iwl_trans *trans,
 	dma_addr_t phys_addr;
 	int idx;
 	u16 copy_size, cmd_size, tb0_size;
-	bool had_nocopy = false;
 	u8 group_id = iwl_cmd_groupid(cmd->id);
 	int i, ret;
 	u32 cmd_pos;
@@ -1407,54 +1406,17 @@ int iwl_pcie_enqueue_hcmd(struct iwl_trans *trans,
 			copy_size += copy;
 		}
 
-		if (cmd->dataflags[i] & IWL_HCMD_DFL_NOCOPY) {
-			had_nocopy = true;
-			if (WARN_ON(cmd->dataflags[i] & IWL_HCMD_DFL_DUP)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
-		} else if (cmd->dataflags[i] & IWL_HCMD_DFL_DUP) {
-			/*
-			 * This is also a chunk that isn't copied
-			 * to the static buffer so set had_nocopy.
-			 */
-			had_nocopy = true;
-
-			/* only allowed once */
-			if (WARN_ON(dup_buf)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
-
+		if (cmd->dataflags[i] & IWL_HCMD_DFL_DUP) {
 			dup_buf = kmemdup(cmddata[i], cmdlen[i],
 					  GFP_ATOMIC);
 			if (!dup_buf)
 				return -ENOMEM;
-		} else {
-			/* NOCOPY must not be followed by normal! */
-			if (WARN_ON(had_nocopy)) {
-				idx = -EINVAL;
-				goto free_dup_buf;
-			}
+		} else if (!(cmd->dataflags[i] & IWL_HCMD_DFL_NOCOPY)) {
 			copy_size += cmdlen[i];
 		}
 		cmd_size += cmd->len[i];
 	}
 
-	/*
-	 * If any of the command structures end up being larger than
-	 * the TFD_MAX_PAYLOAD_SIZE and they aren't dynamically
-	 * allocated into separate TFDs, then we will need to
-	 * increase the size of the buffers.
-	 */
-	if (WARN(copy_size > TFD_MAX_PAYLOAD_SIZE,
-		 "Command %s (%#x) is too large (%d bytes)\n",
-		 iwl_get_cmd_string(trans, cmd->id),
-		 cmd->id, copy_size)) {
-		idx = -EINVAL;
-		goto free_dup_buf;
-	}
-
 	spin_lock_bh(&txq->lock);
 
 	if (iwl_txq_space(trans, txq) < ((cmd->flags & CMD_ASYNC) ? 2 : 1)) {
-- 
2.34.1

