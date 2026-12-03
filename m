Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329584;
	b=yh5cPXA+3znAZxNKJMOH0NeV5FQVRiP+GFIL4uolz8n/C0EfsS9JQ15AVK4uahM8gykH
	 zyiS9OUUdcJF9DxDMZnK9CFdcUPW1frnhSOG7U3fO4EXs6d7x142DF96DiKlUiXgWcsgT
	 /5U4dNI8xfllYn0LPnYlrRVpb18YchMZLuMitKBBzZi5yI/c4fP3j5YgoDcusJHVy4uo5
	 qYcWaYZ0su/xAhcymQaq7VPHFN3ePlkdqSboyD5rwNyLaqFvntZJvhJGVPvok7FVa1eRK
	 gRYKpCE0mjIczrg3R/unOLpb8KYeRbmSDCjqq8eFAWMR5b23y1mj0rAMsWFD+fnaDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qNt+9XrnHbKQLeI2dXLstXl5BKGAyp0QTDEZO36hPvw=;
	b=FtAx/WRFd05OSUoWxWwUYjdgxaOvOq9cZM/ZpF1kOBYySsIoWR8wsMBWgr5sC6bxviC3
	 7EpnWjn6qHptLudBfKvLpURszRCFC/fbwqiJCrUrh6aNkvwKuP9kzUnBCkulpxbk2bfTs
	 J374j2du8NnqQCfSlK7kPlhy5B0FhwFbhKInW/W9ABfTYSNdopOZ223RbnREkHjVkjpnE
	 uvL0ViQAZe2zvbc1D7SfcY2OUc0NIOgHHKN54O0icYOLKxu42kUNfKX7srOnjjn219HV5
	 Q/lxvhMAm8VRWUU1q7+bGSbRCOhXb8h2tCrovUEAVzKacYOF7rHPTpOv8J1jEJOjcdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TxEeGCDm;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E38606A68D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E38606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TxEeGCDm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329585; x=1827865585;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qNt+9XrnHbKQLeI2dXLstXl5BKGAyp0QTDEZO36hPvw=;
  b=TxEeGCDmHq9ifjikJzsxku2ze4oB6vjXyv8ccgJKY9yxmS6fXtPq7PO3
   tzfXfmDXnJxtXP/+WruVjFPZz/q0q3d+ZEPBrD5u588XIBfdOTuB5zPiU
   XqpudEfHra2RMrYiZIQDeBaYLG+hy8o9gQ8h/gAQUqjFBJF1lgb+zufe4
   U9AOkuyVfG3pXZKLkD3i0dz4BcNgIPYejH5hYmj81f0xVXBUBm1QX5PEB
   ZfyUf9RgKpDKazQWtWSfw3TCobTD2NTPEGFrFZW8q7kTwuPUu/Eeiw6NJ
   YpokKDTPUGyf6FJAI0By9VpMQFWwBV1GYgbJpHfMzviQyNvXsZduNsyzv
   g==;
X-CSE-ConnectionGUID: xIRmDZA5S5S6vrxYyfInfA==
X-CSE-MsgGUID: WKyHbUbjQqut6WpoQ77DeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160143"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160143"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:25 -0800
X-CSE-ConnectionGUID: NTCDUEzQSKGG/PJSP8KpuA==
X-CSE-MsgGUID: 86tGep20TLKmjd/D9PJVrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554591"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:24 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: mld: remove unused variables
Date: Thu,  3 Dec 2026 22:28:00 +0200
Message-Id: <20261203202814.2625864-2-miriam.rachel.korenblit@intel.com>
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

vif and mld_sta are not used in iwl_mld_remove_sta. Remove them.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/sta.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 745f26dfcb54..167a96f80e98 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -914,8 +914,6 @@ void iwl_mld_wait_sta_txqs_empty(struct iwl_mld *mld, struct ieee80211_sta *sta)
 
 void iwl_mld_remove_sta(struct iwl_mld *mld, struct ieee80211_sta *sta)
 {
-	struct iwl_mld_sta *mld_sta = iwl_mld_sta_from_mac80211(sta);
-	struct ieee80211_vif *vif = mld_sta->vif;
 	struct ieee80211_link_sta *link_sta;
 	u8 link_id;
 
-- 
2.34.1

