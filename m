Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329592;
	b=465U4VIct30RcU4KhmVR4hiCkBu+3Yb7ncPIF0E58a7MF1XJZkwiBiIwDWcIixMERwiy
	 gLnSdh2QqX3ansIsd48H56LUPybZk2j5Kw6F6bjxI9j+axlu5JVEpoXcOe/349wt5xU1z
	 tEr7GetgWvU/EdodN87J3m9X6wM3kCbr2vHCmW4hGdtIGg+oBuJNSy5qi2uRDHnNirEW7
	 Ee5qMAbfD+0HpqmJrB3zllQ+yp0IoF7oatZ9s/oQZlreILLzn8tP0N4TuAZy2jVa4LRed
	 lnhvOKjB6Hn7UEZF3EMYpFKZdVWTFl2U7MifA3TKHaEbm18K+/SAJojso8aVdpIU4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Jzs3DcwxGuG8RbKGNiBjEZF6HMDyDb9FftIVjk/lMbE=;
	b=BMyMuNzyQ2B+pFW9Nj0LVukaD6wL5Atjn7tGFRQ+t/umfoscdcFw9N8RCHqzwdGhyzin
	 QBURCSmTz8peF4T/UTXNBcqOcx6x77i+g0wtf/2DxD3w7wz0jgBc8WxeTqymVxJtiUHiO
	 8e7XYLTwhozPYzGbRdCN876mgJIKA6J3aVy9BcY2frU93ngdw+Z6PQVqcil9IGyT20z9o
	 Qyo9GflaONIAoYu+7MFPGCoU/sr/qAplqYnilsKcDdmPAvrVAOlEkiB4VK5ymzjmjeLPd
	 ZfcVKp5UltRrmekawAyJD0PWtUKoohu7xnZORfwV8g0Lpp4zrNh05k4btcf1oaY70kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VYUXqS2M;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164F2606A69A
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164F2606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VYUXqS2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329593; x=1827865593;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Jzs3DcwxGuG8RbKGNiBjEZF6HMDyDb9FftIVjk/lMbE=;
  b=VYUXqS2MMdImBb3sRuX1vPCvb72MC4vJQFG54i7RxPmIaM2ZRDu31YYs
   Y+0HIcYTCZsNHGshebEV80gVmOyjBdCDGBYnl6FCSXKkDqfFNKbN07iCR
   uLmy5FNQnU/5wt4QOPX/cgvSAMo7sk7gRZr1JHDQRlBNYUPn9/cPqt1N3
   wKp8HnaN2m566qxm4faawHy0VvVgFbngniioVS6Yt2lj3wFX4FDXdOYiw
   MsuoJlinCHGQnjVKyxjPukEhVIO0kT2EMif9Dt/RnHhVV6y9kfPymMynT
   5zjdudUxX240GJ96CBreGID1lc7QUGrZ3srZ3n1Ffn4FZXFgtPNkDmg36
   g==;
X-CSE-ConnectionGUID: bYmmh035Ts2ckbzx7zE3IQ==
X-CSE-MsgGUID: OULjh4+cTbi/s6PXsN5Yyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160157"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160157"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:32 -0800
X-CSE-ConnectionGUID: MSsxOyASQXeWCsAVGV54RA==
X-CSE-MsgGUID: xbPumsqYQPiqVlsKtxKx8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554630"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:31 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 06/15] wifi: iwlwifi: dvm: enable context analysis
Date: Thu,  3 Dec 2026 22:28:05 +0200
Message-Id: <20261203222627.06c1efddde45.I2ff6244d54f7f5e7a182e3adb13b3d5291c39463@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

This is also straight-forward, just annotate one place
that must hold the priv->mutex.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/dvm/Makefile | 2 ++
 drivers/net/wireless/intel/iwlwifi/dvm/agn.h    | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/Makefile b/drivers/net/wireless/intel/iwlwifi/dvm/Makefile
index abcf8aeb010d..a2abacba10eb 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/Makefile
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/Makefile
@@ -12,3 +12,5 @@ iwldvm-$(CONFIG_IWLWIFI_LEDS) += led.o
 iwldvm-$(CONFIG_IWLWIFI_DEBUGFS) += debugfs.o
 
 ccflags-y += -I $(src)/../
+
+CONTEXT_ANALYSIS := y
diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/agn.h b/drivers/net/wireless/intel/iwlwifi/dvm/agn.h
index 9d99374ee093..f7a1648ec771 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/agn.h
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/agn.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2005-2014, 2021, 2024-2025 Intel Corporation
+ * Copyright (C) 2005-2014, 2021, 2024-2026 Intel Corporation
  */
 #ifndef __iwl_agn_h__
 #define __iwl_agn_h__
@@ -136,7 +136,8 @@ static inline const struct ieee80211_supported_band *iwl_get_hw_mode(
 #ifdef CONFIG_PM_SLEEP
 int iwlagn_send_patterns(struct iwl_priv *priv,
 			 struct cfg80211_wowlan *wowlan);
-int iwlagn_suspend(struct iwl_priv *priv, struct cfg80211_wowlan *wowlan);
+int iwlagn_suspend(struct iwl_priv *priv, struct cfg80211_wowlan *wowlan)
+	__must_hold(&priv->mutex);
 #endif
 
 /* rx */
-- 
2.34.1

