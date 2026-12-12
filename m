Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101509;
	b=p/TODSLlMi/6f8bVrBYGqrbD9LNBOHx0f+pFSqNmZNYSqY+7aDBJHujI7Ct5rAmuNvFz
	 KQqkN6sbC4ykz3tY6t2QLyUvkzEEF8jWBMVBSQ6+gBWJSgLQ+w+xyG03ubj2prJkoQc0C
	 FGG7v+cXM9r+BLlftcoB74RgFLlGU/lElZYL7zQsSPoHceQ0lM6VT3lcyH+R4ejNUVNyW
	 k/QQJXvY8QnW/dxfgyoZqJ7190et1jTx5yq0DGLjRz9yaw61f2KulNRiTFGzmvSKLiF8r
	 IagL10OCmeikpeA6A6ZGj8Ma8yZcUC7zgIi3vEfXqs5ZVbcznB4k3zyWThZvG6mEpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101509;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=a8yRUPaX1XZT9WPzAwdEDRt3BF+69lWaFb0x5qjn7CY=;
	b=VZshLFlbv+SL2jdwoZ47TW4gcILfVsHTt+AlLzPkXkkRa14z7ol8AdQ7PMlOmSvjvFoc
	 98x+toa4/oX0z7OX74R6cvY28cuBdOaGYlYVuV6z/1YYgEtRuZHgB19FgmqsAqDN1N6xx
	 xgE2BVfrC5kSOGFDgS5DW5IODMNM3uDes9vHkAdYuoCpmcabvUvpYDneMWK4v9PbxcFnI
	 stUmzv4HHVD7tNu5ezFJKdFwrKlkAhwSFMP42tnP2/3CUUFBDsER3HqmTDRzP2u8HiX8i
	 LbJuy+aDFZsuZhtrzzlDVObVe+E1XabQMEt/hbxgVjbarJEst7nlYt/aYJFJWJS4dDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SANAywHD;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B56606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 18:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SANAywHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101509; x=1828637509;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=a8yRUPaX1XZT9WPzAwdEDRt3BF+69lWaFb0x5qjn7CY=;
  b=SANAywHDHNGCaotR5yuo4eJWG0/JDmJeWzm3z1e/w2ewHuIk0v4PceZ5
   R4bZtvpjAV5yopR68uX9JQN1iCEaNFw8L0AWQpgj7FY0blQWABZKtPBVd
   qClHuS9c9jSmJA2VD1pNqhN12zezypFePSYKj7Pq6DPG2UFWVIo/9oBdz
   lT1SUa/0BuJLRJEWqpGcHY3LqvqhbO0ng3nMzQwEl5mlT+kR1zMUuczvB
   cm34OojGpuWciZNZFEANLFwbAKlZf/xtzaujFlxzr+0Qsu8j1KzHItjtI
   SZN3kzRGqk1qLnf3OoD+QXDD80t4+i8tAfwbVlurxcV5lCHwTaEdfOFaV
   g==;
X-CSE-ConnectionGUID: 4M06RPpES02t4yzet5mUKg==
X-CSE-MsgGUID: pQSqvTfNTsuYH3hknTIgrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6155159"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6155159"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:48 -0800
X-CSE-ConnectionGUID: 6BkKqPFHTVS6lhD7D5nhmA==
X-CSE-MsgGUID: epZORpY8RjWcoQg3+v3bPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16355415"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:51:47 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-fixes 1/3] wifi: iwlwifi: mld: notify mac80211 when joining a cluster
Date: Sat, 12 Dec 2026 20:53:36 +0200
Message-Id: <20261212185338.3295903-1-miriam.rachel.korenblit@intel.com>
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

When we receive a notification from the FW that we joined a cluster, we
currently notify cfg80211 by call cfg80211_nan_cluster_joined. But we need
to notify mac80211 as well, otherwise, it will not have the updated
cluster id and will drop any frame received from this cluster, and will also
put the wrong value in addr3 of the TXed frames.
Call mac80211's ieee80211_nan_cluster_joined instead. It will already
notify cfg80211.

Fixes: 43ef5856bdab ("wifi: mac80211: track the id of the NAN cluster we joined")
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/nan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/nan.c b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
index 10df33a238d1..441474c4e354 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/nan.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/nan.c
@@ -334,8 +334,6 @@ void iwl_mld_handle_nan_cluster_notif(struct iwl_mld *mld,
 				      struct iwl_rx_packet *pkt)
 {
 	struct iwl_nan_cluster_notif *notif = (void *)pkt->data;
-	struct wireless_dev *wdev = mld->nan_device_vif ?
-		ieee80211_vif_to_wdev(mld->nan_device_vif) : NULL;
 	bool new_cluster = !!(notif->flags &
 			      IWL_NAN_CLUSTER_NOTIF_FLAG_NEW_CLUSTER);
 	u8 cluster_id[ETH_ALEN] = {
@@ -347,14 +345,16 @@ void iwl_mld_handle_nan_cluster_notif(struct iwl_mld *mld,
 		       "NAN: cluster event: cluster_id=%pM, flags=0x%x\n",
 		       cluster_id, notif->flags);
 
-	if (IWL_FW_CHECK(mld, !wdev, "NAN: cluster event without wdev\n"))
+	if (IWL_FW_CHECK(mld, !mld->nan_device_vif,
+			 "NAN: cluster event without NAN vif\n"))
 		return;
 
 	if (IWL_FW_CHECK(mld, !ieee80211_vif_nan_started(mld->nan_device_vif),
 			 "NAN: cluster event without NAN started\n"))
 		return;
 
-	cfg80211_nan_cluster_joined(wdev, cluster_id, new_cluster, GFP_KERNEL);
+	ieee80211_nan_cluster_joined(mld->nan_device_vif, cluster_id,
+				     new_cluster, GFP_KERNEL);
 }
 
 bool iwl_mld_cancel_nan_cluster_notif(struct iwl_mld *mld,
-- 
2.34.1

