Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716027;
	b=XqWHcC82PPTz4JQU1AMBFo+uld5oiVpe+P9WGqDlVnGQCrrfvdHbe7raQuVKnfhhkYCU
	 vM2zX9b7yG4gr5XIzRnRwO/u4Cyls8059KNnhAgmjSYyC//ZpBXbWcWA1DixIhP65ldZx
	 cHbkDPioqjTsMWH2iPldYm8ZEbIfRyxGVaCgFagsN/PCaLqw6t+9EVCCgfWDU8zPqHCdd
	 7he868DvgvaVyfFJYSMBp6ha2uQ426lu90/Baoh5FWUkRB/EJOsSKznvkU0C3zf+9PkYW
	 ESo4kvmWk/bKz3l8px/aQWs2jR7ueaTOO6/lzRsnpZEFdy/6itdASmRasfpsKCVOZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=DSUzbIFoenG+6sDVY4b4fHb91+5BRGP5M4I3S0chqPg=;
	b=Str7WmUzv1zg/gsFLLQIOsyrqWzIm4vXfNXdu3vBUzRfJohZZpyfYxa65zxx/RSCRosS
	 hTgKdx1bcDNG64IJOTzGBB4upnRwcQl8K7V0XGAlskHJ2NZJJaMXo3u5c+kXPqJNMwMl7
	 XLhr4KD+xeEhr/gUJKJSC7j5u/IGKBu8X/ITF5J8IbCYuMPJYc9Ru1/KzWD3++JoC+jeX
	 REsqxQ4QuMX+0oNyxFRmT5lvBfVFWA7cctYJ2GWOhRM4rTI4C5pg8IhnHywm0hYoXcbpZ
	 VmyCHXiDrIBTJ4D76Uq5bS74m/i3f0DMW0XgxYAarg07TIIhhWcXmUuvWkbuUPoooMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NDQdCOld;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22353606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22353606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NDQdCOld
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716027; x=1828252027;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6c6wcHYiqxnNLfZh6yLzlNCaG/6O1e24l4kL5ybgmC4=;
  b=NDQdCOldU1pay9d43I0U6+9eUAITj4VKn4OZpJN1HmtcDyzYO7/16PBP
   hrVBKp7bcCayZ80ScpC9BVH14hsb5g2MV7rSNrfTg23LTjjilhnQtMfWb
   6e20UyZsSDBFqUXS/AFQGh6ZXa0K/wJAEABBbE9IT34z2OXvEF4+ra7J9
   MAZg9gTZa6Oe3r6nvHwEPd1gX2cX7WAc24VXiQnkwtLglW0EOW+7S36uQ
   HivdcLfvP+0bFEAM/zbYcp92JPm9k8NVm8s6qz3c5uLPwa2Y+M2LRKxf4
   +jIhbRWW8PTuBcAP9C5yBktF6bsDHfNM4HJ/QgquAqK6B3SARCBrp5hC1
   w==;
X-CSE-ConnectionGUID: +N3uyR0mRWGRvv68PSIBWg==
X-CSE-MsgGUID: akbfx9x5QtywKcbPoPw1rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232282"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232282"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:07 -0800
X-CSE-ConnectionGUID: hHOZ7NaNS+KtBr9XcsnxbQ==
X-CSE-MsgGUID: YiEZf7zgQAS9F1KXrMFU4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716231"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:06 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: mvm: validate TID in TX response
Date: Tue,  8 Dec 2026 09:48:41 +0200
Message-Id: <20261208094658.c76fc8a349df.I00dc43ccb0a725d1681d10a48b09f6d2ae403b8d@changeid>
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

The TID reported by the firmware in the TX response is a 4-bit field,
but it is used as an index into the 9-entry per-station TID data array
without any bound check. A bad TID causes out-of-bounds writes into the
station structure, overwriting pointers that are later dereferenced.

Verify that the TID fits in the array before using it, in both the
single frame and the aggregation paths.

Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
index d3c2fe830477..ae2ed1ff2709 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tx.c
@@ -1732,10 +1732,16 @@ static void iwl_mvm_rx_tx_cmd_single(struct iwl_mvm *mvm,
 			iwl_mvm_toggle_tx_ant(mvm, &mvmsta->tx_ant);
 
 		if (sta->wme && tid != IWL_MGMT_TID) {
-			struct iwl_mvm_tid_data *tid_data =
-				&mvmsta->tid_data[tid];
+			struct iwl_mvm_tid_data *tid_data;
 			bool send_eosp_ndp = false;
 
+			if (IWL_FW_CHECK(mvm,
+					 tid >= ARRAY_SIZE(mvmsta->tid_data),
+					 "invalid TX_CMD tid %d\n", tid))
+				goto out;
+
+			tid_data = &mvmsta->tid_data[tid];
+
 			spin_lock_bh(&mvmsta->lock);
 
 			if (!is_ndp) {
@@ -1865,6 +1871,10 @@ static void iwl_mvm_rx_tx_cmd_agg(struct iwl_mvm *mvm,
 			 (queue != IWL_MVM_DQA_BSS_CLIENT_QUEUE)))
 		return;
 
+	if (IWL_FW_CHECK(mvm, tid >= ARRAY_SIZE(mvmsta->tid_data),
+			 "invalid TX_CMD agg tid %d\n", tid))
+		return;
+
 	iwl_mvm_rx_tx_cmd_agg_dbg(mvm, pkt);
 
 	rcu_read_lock();
-- 
2.34.1

