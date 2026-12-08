Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716039;
	b=HTRyjDLXdYxQiidhypoGlIUeIppbLB/oBIvYLiVx8nQVU44dfYHGqARtxnnNjXdrSqT4
	 a9xA5/8OfDrPtgMhco0bxV7jOPvWtGmmKdVMWBtLp/dIzW93P8byGsSM93084mnR7QSQm
	 uU0w3YXFZWedV2QWO924IWR2ghEp8P2h7Hz2fWQ/MQj6pu8xdOcjGg8GQD1B5yIbpg8hr
	 elBHVpD9sUxqyq3TQL42FYXwYf6sjaJ12qX59v7xcY1wSxnH+95tTtLrzri1T11CRXvyT
	 CCVme1itWFrBAbVMQFBOL1A8fBAqgoSnU7+cjNCgVmXkH/dXgCPrvAKBO5L7ah7c9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=jpRCk2s0e3J8hFRNlMH+HLao3/AmWmFCE9vl83jnJHc=;
	b=rlj/T9Bh5CVpW35L3aBEQxyCpD5j1IyM+0LiKqhf3UWeptpg3O8VEib8DRLdG5F5en8o
	 AVDPd2Ey4mCyeyF7xgtRLX71UKkO6tuv1BEDnH7TahwohcDN0lxOpCoVBQSh0g19sxYCh
	 rGJobREydV2xkARHBt03dX4pb0JntxQFTmCl4d77gynTuWG/8QXJaQkxDnVgEFJrwyqi6
	 yN1bijJ/cSPZWdG5m6H2PJeSd1YnxgL5spvqfEiBSvS1IsdVoecPtWwIOBvdRlk4sGBQ8
	 qLEKPF3OuT89xko/iGo+POPBmHgVph+FzQsBrsxUayNakAGvT9fvykalP1i0FkSMCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RikhwUqQ;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA4C606A333
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RikhwUqQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716038; x=1828252038;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=laZjh91yNFC7CYvIVrrWHhk173sWjXAAmYfm2olBJcQ=;
  b=RikhwUqQGN7jqzeLT8xFMzNaLJxWxS5p9mCkF8WE0tmHe4Ia3XEikDGC
   hjrhgPMvxUWXBM8hJRMXsGry9r1HNr2GEXdB8LiW+suh9ZV2R4p/pWYRG
   yPgTXlGWDS27xBI6/ej9IrFJEFemFFYvs6bxsvlHPcWRwV687IxUwq6y9
   qFPcWe05fhR/rW5YFDmrmPXYc1/XDtuownEY5/w1+KzWX1X0M3UnM+cNM
   xsS7EAKhtiQ2Fcdpxfn0/HFnDB0bV6O6azQrJRq8cP5I55OTJYeDYZ7nD
   cHmidX8nQTLp9q+wW4mCGQjDH7JNmKtTMHDoIrzUpRLhDOXB16ZkRZ160
   w==;
X-CSE-ConnectionGUID: pDqP7aXbQEy1ddMAlwXjuw==
X-CSE-MsgGUID: c8AlSOiaS4mj9H/tX8442A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232292"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232292"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:18 -0800
X-CSE-ConnectionGUID: DPuIdES0RZifL1vhD3pTWg==
X-CSE-MsgGUID: 91yY3lOjQoSo4WjyyLjWRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716261"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:18 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 12/15] wifi: iwlwifi: bump core version for BZ/SC/DR to 110
Date: Tue,  8 Dec 2026 09:48:49 +0200
Message-Id: <20261208094658.6769a1e1c153.I5b4a06db6b6a5c22f4617164b79032868df51924@changeid>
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

Start supporting Core 110 FW on these devices.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
index a03345088474..e3f699ff02a5 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
@@ -10,7 +10,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_BZ_UCODE_CORE_MAX	109
+#define IWL_BZ_UCODE_CORE_MAX	110
 
 /* Lowest firmware core release supported */
 #define IWL_BZ_UCODE_CORE_MIN	107
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
index b46d3f60bf86..e0ff3b003456 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
@@ -9,7 +9,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_DR_UCODE_CORE_MAX	109
+#define IWL_DR_UCODE_CORE_MAX	110
 
 /* Lowest firmware core release supported */
 #define IWL_DR_UCODE_CORE_MIN	107
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
index 4b09dc6c5eb1..30b905a0115a 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
@@ -10,7 +10,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_SC_UCODE_CORE_MAX	109
+#define IWL_SC_UCODE_CORE_MAX	110
 
 /* Lowest firmware core release supported */
 #define IWL_SC_UCODE_CORE_MIN	107
-- 
2.34.1

