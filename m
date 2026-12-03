Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328360;
	b=HOP0PBZ066QMOW3L9/K22AatkS2MBjJXRmQaETnPcIpF3+mhSkdUiXkf4HHLI+eAczOw
	 bukoyrAeEh1XcI5pcQT6HC57llnyH1fDQcro6Kb3+kP0tTeYxGxGziMm09pjS2gYOs50a
	 TZ495VTBuhokDNXDghtMg75DJgBwyD0U4aU3w49m963qANseYHZPUnmdbLc6DWKDvPswN
	 GNWw+xq9N0vVkQ9Mz3c89poFGz6kIrCFsXPqnkRDFVLRSBZRKC9l+A9NEUfqx8XQu3K7J
	 s4GGq3bhb7ZXLsNafVzkb8fInEqLwr6jvE7e1J9pfVAy1i5yDOQZe7hjUWBpooCSCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=d9GbSugiAMcmFJodDJc4JupmqdL8enuUAM9sMJBpZqo=;
	b=fD60dzhi1/O9KoxowKoAH8fAgv3u3D1bm+Q0eNWmupwPvz4aEE7q8ksd6TRu/hCo/9sg
	 TpgNAd1VwTv+VtGM7gLxeLxT+J1DpruWaI5Wg/+X33NMy+nIOeVAPfxocgwi1hlN0GeZl
	 z4BFOnuCb/mTZ8w88kA8NjnTvBPDfeF4Z0gYNbwZbZD1EHCT4+3RVSkN3ntCEZKLpZyh2
	 GMrNAhZ6gDMz0eDZ/J+GCLuAR96PiXLwEBqCV2IU/T5ccF/Bh0rZpieU/TTvQSKmkBQAR
	 WhHAGNHJzcNKS41gMaLur7r9mLmzr5YCnfb1FAjuFXxgGQbalVQ2iDEnODq5GHLns7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=naby9Kqh;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE572606A32D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE572606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=naby9Kqh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328360; x=1827864360;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=d9GbSugiAMcmFJodDJc4JupmqdL8enuUAM9sMJBpZqo=;
  b=naby9KqhijkTjpLyg5ztrL6eAoI1QMepM34Lqxah23v2uOn08vtCUXG2
   C77naBtqa4tZC2dHBZe7dxy093J+c461oFP2V+mICO13WqevkTIrZ5rwF
   63DtRE/oo11A2NHaGByK9QGYIJMgV0a/iH+tMjRX73B6hhW+iESupXHJH
   miHjjvm03VN6kuS09YX/dYqYogBG2N03yJqudUiEzZ+DZ1z7lMzQjKcHm
   2pnwbMjeDwLEq+WvpxuQGffsP74pB/PWNiM1Z1TnIfrCbozu/faHFTG61
   zdEjRtNv0RTagsliBdP9r6F58watvZZKrzp7Cpej1XhSWjXc3+lBinePN
   w==;
X-CSE-ConnectionGUID: B9ayneiPT5atLpiip6FbSg==
X-CSE-MsgGUID: gfg1PP+HRrSnaypFWnK+Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5320665"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5320665"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:05:59 -0800
X-CSE-ConnectionGUID: Yw9Db8SwRFuELYzbzGw2vQ==
X-CSE-MsgGUID: Xnau2CMFQFan5xnPSvrKkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13734133"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:05:58 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: johannes.berg@intel.com
Cc: linux-wireless@vger.kernel.org,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Subject: [PATCH wireless-next] wifi: mac80211: fix double assignment of ndp
Date: Thu,  3 Dec 2026 22:07:48 +0200
Message-Id: <20261203220744.6fd986fa6def.I38169391cbcb2e218d7bb9701ef5cffd8f8e8a98@changeid>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

ndp is assigned twice in the same declaration, which is a typo.
Drop the duplicate self-assignment.
Spotted by Coverity.

Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 net/mac80211/agg-tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/agg-tx.c b/net/mac80211/agg-tx.c
index 64aac8f733c8..01b3632ef8b4 100644
--- a/net/mac80211/agg-tx.c
+++ b/net/mac80211/agg-tx.c
@@ -1037,7 +1037,7 @@ void ieee80211_stop_tx_ba_cb(struct sta_info *sta, int tid,
 			     struct tid_ampdu_tx *tid_tx)
 {
 	struct ieee80211_sub_if_data *sdata = sta->sdata;
-	bool ndp = ndp = tid_tx->ndp;
+	bool ndp = tid_tx->ndp;
 	bool send_delba = false;
 	bool start_txq = false;
 
-- 
2.34.1

