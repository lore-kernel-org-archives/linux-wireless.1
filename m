Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329605;
	b=5GVtxPz+wz0qdKltLSdWxrQD0t68xBapQFelQuATc9YVXFxLRRCK8ejKP8fudDjhYPXI
	 qgW6pSxZbKhgbUQplHhbwG1dm605Fm0+eI1UOMj0HtkcJ4V9ENSQ3A5P5atU6sAHJcHF4
	 uxtM74Vf/IwEozHGgBRRdynujUwM3k4urO/X55Du0mIBOQp7xx2XyL11yB9UbAVLIGFr3
	 yTCpmq+hQuG2WDQCvhUbcNmcYyVCf+N+srEhdtcxO89wyBBLLi0iwBYA25Hi0UECOtsdU
	 fmPqPOM0bUnPhYGXj2EyG2IeljgVHWbfoXcURwnnO4+4VIpvk0OCt26MzArXySYLJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=1Gu6qbaIrnynGnVcAjqvM++/CokxULUuVHfWgr0Gqg8=;
	b=kmJ5/D+ptQA6lG3hpbZHeE4MJnpzcd4iRRg6vpihnjZ/WjDkuPqlFWeokcWa4WzVDLc1
	 HT3H/qUwqMECl8CW8DDmu+JhF/LnDKh12DPT4ZR1SAt/VR9ZYI94t4nNZwfDndKzBKfC6
	 KltdtocwwLK1dz3Fs/QcHX/9n5ma/yM1GDng9Weu1LL+2MFCjCjefyXdKevxEdx6231Nc
	 ZWrrQrSygDhntY01zd5IQcTGTkfR3VyT+YYfF8BQwvSulV+5VT7nGGbhRKmOEqKBt+X4t
	 pnkPrA1BJY0/lPOHzs3D/M5Z9pbIoZqQB4HgjhlkyV+eNtwkLyjlhnEHYZSvAnymAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OTHFLaoS;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99826606A33E
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99826606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OTHFLaoS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329605; x=1827865605;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1Gu6qbaIrnynGnVcAjqvM++/CokxULUuVHfWgr0Gqg8=;
  b=OTHFLaoSfJN4tatbG5vb5kPkalqeAsIC8CJDPNvV7HGyOlv+Rmjb+jAE
   fS4gDINWZ094611YSz/8jjrXQ9ivmE42RiAeVJNoBTHjHQ8ikC6fquzYj
   trVgxuyJ7XAwzld2+jXFXgngHjY8KmOHf4HwsQBZtgTBXJRC/gaVQQWMi
   h5MK9abxCx6wUpLSMa2xzgvDQAjcMtKN37pa+Ipj9eQfDAOB7S5DbvNL0
   eQ3/xc/JVDeNpknVh3DJeRMdmw2s3QJ7kyBSYA/DUZl6hp0U+oexnfgwH
   +21p2E8p9Ofq6SeS+/Pi5aXcwtpUOXYMIu1/eghACBKwZ818sWUazPXav
   A==;
X-CSE-ConnectionGUID: A9z3CVipQmilG4/oiPes3w==
X-CSE-MsgGUID: r6cJRgCYQFCv7abfD0v2PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160184"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160184"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:45 -0800
X-CSE-ConnectionGUID: J/nXB/KSRM6UPpAcNxFs3A==
X-CSE-MsgGUID: J8gIY0QDRDe1yisp/AJEeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554666"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:44 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: pcie: don't send commands with irq off
Date: Thu,  3 Dec 2026 22:28:14 +0200
Message-Id: <20261203222628.9f24e8351c8f.Id7404486d5479f6a3b004afaf2226cfae890ce2f@changeid>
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

The reason why we used to do so is because of the LED core, that used to
call the set_brightness() with irq off.
LED core was fixed since then, so there is no longer need for the irq
off. Remove it.

Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c | 7 +++----
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c      | 7 +++----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
index 7049ae30817e..d9e29b5f8297 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c
@@ -1159,7 +1159,6 @@ int iwl_pcie_gen2_enqueue_hcmd(struct iwl_trans *trans,
 	const u8 *cmddata[IWL_MAX_CMD_CHUNKS_PER_HCMD];
 	u16 cmdlen[IWL_MAX_CMD_CHUNKS_PER_HCMD];
 	struct iwl_tfh_tfd *tfd;
-	unsigned long flags;
 
 	if (WARN_ON(cmd->flags & CMD_BLOCK_TXQS))
 		return -EINVAL;
@@ -1231,14 +1230,14 @@ int iwl_pcie_gen2_enqueue_hcmd(struct iwl_trans *trans,
 		goto free_dup_buf;
 	}
 
-	spin_lock_irqsave(&txq->lock, flags);
+	spin_lock_bh(&txq->lock);
 
 	idx = iwl_txq_get_cmd_index(txq, txq->write_ptr);
 	tfd = iwl_txq_get_tfd(trans, txq, txq->write_ptr);
 	memset(tfd, 0, sizeof(*tfd));
 
 	if (iwl_txq_space(trans, txq) < ((cmd->flags & CMD_ASYNC) ? 2 : 1)) {
-		spin_unlock_irqrestore(&txq->lock, flags);
+		spin_unlock_bh(&txq->lock);
 
 		IWL_ERR(trans, "No space in command queue\n");
 		iwl_op_mode_nic_error(trans->op_mode,
@@ -1375,7 +1374,7 @@ int iwl_pcie_gen2_enqueue_hcmd(struct iwl_trans *trans,
 	spin_unlock(&trans_pcie->reg_lock);
 
 out:
-	spin_unlock_irqrestore(&txq->lock, flags);
+	spin_unlock_bh(&txq->lock);
 free_dup_buf:
 	if (idx < 0)
 		kfree(dup_buf);
diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/tx.c b/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
index ad9b80ed7214..2dc83a9932c3 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/tx.c
@@ -1372,7 +1372,6 @@ int iwl_pcie_enqueue_hcmd(struct iwl_trans *trans,
 	u32 cmd_pos;
 	const u8 *cmddata[IWL_MAX_CMD_CHUNKS_PER_HCMD];
 	u16 cmdlen[IWL_MAX_CMD_CHUNKS_PER_HCMD];
-	unsigned long flags;
 
 	if (WARN(!trans->conf.wide_cmd_header &&
 		 group_id > IWL_ALWAYS_LONG_GROUP,
@@ -1456,10 +1455,10 @@ int iwl_pcie_enqueue_hcmd(struct iwl_trans *trans,
 		goto free_dup_buf;
 	}
 
-	spin_lock_irqsave(&txq->lock, flags);
+	spin_lock_bh(&txq->lock);
 
 	if (iwl_txq_space(trans, txq) < ((cmd->flags & CMD_ASYNC) ? 2 : 1)) {
-		spin_unlock_irqrestore(&txq->lock, flags);
+		spin_unlock_bh(&txq->lock);
 
 		IWL_ERR(trans, "No space in command queue\n");
 		iwl_op_mode_nic_error(trans->op_mode,
@@ -1622,7 +1621,7 @@ int iwl_pcie_enqueue_hcmd(struct iwl_trans *trans,
 	iwl_pcie_txq_inc_wr_ptr(trans, txq);
 
  out:
-	spin_unlock_irqrestore(&txq->lock, flags);
+	spin_unlock_bh(&txq->lock);
  free_dup_buf:
 	if (idx < 0)
 		kfree(dup_buf);
-- 
2.34.1

