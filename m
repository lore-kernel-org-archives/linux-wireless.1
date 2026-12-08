Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716043;
	b=5Lwp7USDA/N/fD8idJfMgaLw8VdjDGVHTk2/1Pk4fWn2+otZQWGRuqVk9Qte8Nc2uW6f
	 FBxLhwNb9ATOtci4ia5vrHs5rOAXaGttWQzxJCtBK3JYTL2nI4w4w+QLngqlaIBwSSUBB
	 goIpurNrz+E+AgGUdS52XaPIhkTwXmW5l9JFz4hOax+KoO/lyWYvhq9R2IdyUncS5sTsu
	 jD391DcFGF8nG1u8tUlXB8EEHK3HF8hlH/SFCjs/ePT71s5fe15XxcK9LIAqqkFiLtZGw
	 GNjkHQuJ/pB01wD/JQ2vhCjFJlcTyyu9+bCpNfpf9UjgwpvYqDboUFHlkkO3iWGeS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716043;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=BGWlRZojr1xr1+3WFMhKqpW5MtrAzwlEADdaVTrCUEc=;
	b=YwnmDrJlKm9spsN+wpq5edl47XUE09jd6TMH5xZnJB3GXjNRum3c+Sl8i9ZJ7ltjZ4cU
	 vBRkXDEHiX7By+t40B+Otj/+uCbSOxTVBJKdxlqFi7RoeISek3ZCPFW0+SxVgSWuzXtrJ
	 eZblljA526gt2jnD0ZQFTEuaXUOWHf75Z81aK2eHLvnMdPZ8z9nvAOWhOY4OexBoc1AvC
	 vBIjVCSWatJFoNOcJzIBsVw3Nh+YbdtvVCP5ITX2uePGdEveIYLZiT9CKJN5N13wx2VdM
	 wdSIkZ15KHxeR5UbnlALwvrhUrK5GlyqKIjS6ltJJqU02kKwIlmiWCMT9ymtReaR4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgtV+Q26;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71D7606A335
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71D7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgtV+Q26
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716043; x=1828252043;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BFZY0/pH/VqPAN4xMjXubwpG4Kx5OFt5FUqSLUjZvfY=;
  b=lgtV+Q26Ft9oWaNzIK/N/zaeYVlWwl838BvPTMWCeyv1EBsBekoFNoIC
   NAId6W7WRU4A/R8elWA9xi4WM5ZglCFpBC/mWPyQ40HObdjg9kj3/JmSs
   ilTj4K1afDacEZJrigncOsuOZQH/rhz0/vwYwE7ZnauzGexdYeG9yw3dL
   7D7fO7uyVl3scEdPeHiC0c30uySfWL9wxwR6fiYeOdqBy6/b8onQxxvuI
   vUIvcblHdpo1jlTomqmVR3C5TZxvZfoQCNb/3ORZs/YDlsu/qCrrF+U2P
   yk/9bKx6/XVw/t7V+n5R8fq0RL7crEHkdaVPecg4gTTz0xhntJ16HwAIu
   A==;
X-CSE-ConnectionGUID: 4lPEV11bQKGrBu8+BfNL/Q==
X-CSE-MsgGUID: 8nRt4j9gRkKfmGq3AfNK/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232295"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232295"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:22 -0800
X-CSE-ConnectionGUID: OFYFvD2TTm23djzIOhyLaQ==
X-CSE-MsgGUID: elSNsio8Ssy/hMfu8J9xkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716276"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:22 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: mvm: validate FW TX queue ids before reclaim
Date: Tue,  8 Dec 2026 09:48:52 +0200
Message-Id: <20261208094658.a7773070a56f.I4ac50999b8b88f409099af003093ed21db2af3a9@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

The TX response (on TVQM devices), the BA notifications and the flush
response carry a 16-bit TX queue id that is passed as is to the
transport reclaim, where it indexes the TX queue array of
IWL_MAX_TVQM_QUEUES entries. A bogus queue id coming from the
firmware leads to an out-of-bounds read of a queue pointer which is
then locked and used to free TX entries, corrupting kernel memory.

Check the queue id against the size of the TX queue array before
reclaiming, as the mld op mode already does.

Fixes: 12db294c7872 ("iwlwifi: mvm: support new TX response for TVQM")
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index ae2ed1ff2709..89dc3306b781 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -1577,8 +1577,12 @@ static void iwl_mvm_rx_tx_cmd_single(struct iwl_mvm *mvm,
 
 	__skb_queue_head_init(&skbs);
 
-	if (iwl_mvm_has_new_tx_api(mvm))
+	if (iwl_mvm_has_new_tx_api(mvm)) {
 		txq_id = le16_to_cpu(tx_resp->tx_queue);
+		if (IWL_FW_CHECK(mvm, txq_id >= ARRAY_SIZE(mvm->tvqm_info),
+				 "Invalid txq id %d\n", txq_id))
+			return;
+	}
 
 	seq_ctl = le16_to_cpu(tx_resp->seq_ctl);
 
@@ -1949,6 +1953,10 @@ static void iwl_mvm_tx_reclaim(struct iwl_mvm *mvm, int sta_id, int tid,
 		      "sta_id %d tid %d", sta_id, tid))
 		return;
 
+	if (IWL_FW_CHECK(mvm, txq >= ARRAY_SIZE(mvm->tvqm_info),
+			 "Invalid txq id %d\n", txq))
+		return;
+
 	rcu_read_lock();
 
 	sta = rcu_dereference(mvm->fw_id_to_mac_id[sta_id]);
-- 
2.34.1

