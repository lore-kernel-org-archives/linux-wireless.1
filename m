Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322860;
	b=Uw7c0/HX1yNTcRmTZ+xA1L9/5T50CT594qi1efBBJbPVjD2hcKyhyNUT5UrPlyNNdPB/
	 EDnngSaqsppaTzbgEKvciu1klYmjX0CCIgjEsSPh/8bpBdaJC4eV4RHiHvzEoINXydVpT
	 PG3DJwmo+4XO5eMmegsiEd60zC9a498jz/G+bYSjRDK+te+qP4zrZiSsgiYoHbqS2SThU
	 1mdIl+HIv4P8h+rNwi0+dSwOY7bCJLREiFvh8/e041rp7iZQfnvxocTT90sjyZfFolti8
	 gazAW1ElObBJD6fzbiL//Kh6A1vhrmnIHUxfz8x+nt1CTRDtZ00tHVeb2SH33aAkfnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=a8yRUPaX1XZT9WPzAwdEDRt3BF+69lWaFb0x5qjn7CY=;
	b=avxnwaAjjla220EHmqiod7MVzcTvu7jo3BlahdjforTB0xgkQiofvhF3TWdOFAn3nx1b
	 3eQGUNmt4ROdwceTyMjF8XaAWGJ1MhLggvVoh0/cG9AQYo1INJSyzgRdMXj5FHQCrOLVb
	 DnUw+zCHCtsJi/rVXs4FzF3U1thUdkCqAEJ5Td0enZfDmYlqoWRRbyZnY4Q25JhEEZV3y
	 PyJL8NYhqC5rdlcc6eCOjjZSSog+qqJIizQmJukRa1d1742ecqt571cQ6an13ajpV1TQ1
	 YXGNvHnMo3br24NHzu0MaiBJDWP+TAAdKSgC7gqD1KK7sjBHNYknJ1dUG/6jrvTzPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9B3zYnE;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B541E606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B541E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9B3zYnE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796322860; x=1827858860;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=a8yRUPaX1XZT9WPzAwdEDRt3BF+69lWaFb0x5qjn7CY=;
  b=A9B3zYnEIA9v+PXScL1+7N749I80pc6apABSIQEwaVg86huSgOtGmD3b
   S+O1B8RmscqRFCbTtUdaQKZgSwAkcW4jo9GECqwq3ev3HBuzlIM3fZntc
   Twh+WT7yxAzIwQOWwl/3MDI2glnNgyjMTMiyUFC0CIYxA5vW/tEHPUTz+
   aNE4nvry9ElrUgXpj09ycYiJUkbK10+yeKJNKXUGFzsrQhuf4FFQ20QfN
   ki9tl/qpFcabk/Dn0fo+Bmnsnb1xkrxVq+4KPPu7tx9FPUwO/taXC/Fjr
   YGSz6AV1Q/UjA9mv5JsrAoYUogNRymc+V2W9qKGsI+NqXjyfFe7HCA/Z2
   g==;
X-CSE-ConnectionGUID: s8IuAmLgTj6xJylBRCjSPw==
X-CSE-MsgGUID: xb/ph0xcR7WIIKYD9ovQug==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5305417"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5305417"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:34:19 -0800
X-CSE-ConnectionGUID: nIF4GwZPRRmfbGZIdac0wA==
X-CSE-MsgGUID: vTNamQgzRRCc2XRbbYKB9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13671742"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:34:18 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-fixes] wifi: iwlwifi: mld: notify mac80211 when joining a cluster
Date: Thu,  3 Dec 2026 20:36:10 +0200
Message-Id: <20261203183610.2472077-1-miriam.rachel.korenblit@intel.com>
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

