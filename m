Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572412;
	b=EossyeVKCPyy4Vx4Af6bnBlF3zE8FPlnmUVydZ+YB3CPtuhaRT/ACFYiBlUyGlMBhHW5
	 2/RpDbpxPUyCOUAy+l22gvRlYMFGxdSBHZl8hYLil5irgMLAsdR2p7WPreM+Hf0xFZdCQ
	 LSHAJ0TXDNhzPnxEb5FyOU0x0R6qAozMQzLeCsZeYW60Zp12WCcNUwx7Dn1SJUBjNw6m0
	 BiwJWrsFO0Q2IVR+nSEm/4cJyZZWSGxELeO8LgR3Qc0ObSQkZHAWbfYPb3xPkLJJt6oFf
	 9wC5/yHWyjz+n34bzy70o5thq1sT3IPIXLxvAFwZJApBtVYzhumBp18RYUuGphBE4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572412;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=3ZoRebfmrKwOILoXMesxfA0jKCBKruFkd6fAf8Tc79k=;
	b=SBxMRT7PT2bUHE4tNQo2gi2nVQ3xIRn4biLsNkaCQHu1pyGj8FIegt85aDRci5Afl/2X
	 PnqylQ6mbBrD40q8BSbNghhizu/dQ0YuJrFW+gB9ZqSYXANImdKvrPK/m0KhoBBlkeyN4
	 2Lr3yYAERLjfGjjAtUCJ4eZ2pugy3v9xg/vIht6MdbU+PdGiH1qsZnpPel60LjvdaUfze
	 vSyV53XQNQpmr6SJR+NHqsGUh72r0lU/xItbqOP7fHosrRfgLgrJTP91a/gqSoXNdy3Gz
	 yNBsFS8xGx8NKW6UN8niOnzkst7lFvOjIqhX/IGvszlo2+7+uST28HYkrVLh6/MnMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7dGaXMX;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA49A606A33A
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA49A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7dGaXMX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572411; x=1828108411;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3ZoRebfmrKwOILoXMesxfA0jKCBKruFkd6fAf8Tc79k=;
  b=T7dGaXMXzGZdc7847kBPhQTOXEj7FT4LGUwYDu8cCDths598GpQzz3Zb
   scdIOe7GiXt9ZQ0eN2zM+UY5VkzQpOAJJ58k3JEA9M7ntG6L7YAqgV2VK
   0CVSZuMSTaaqMjAJJgR/T3J4rzo0abaQ2uQnbRIa0EOEKxQWtY4WRaYl5
   SMwzZKqLgsgl3u0WY/2joTt5A+VHFowndwg6HMOc3KYfFA31KUpZt2jlc
   3Y71QMkAjV0JS73GvhBTB03uF/sJGjdkJh+z+QN6VWbUylrQ1TJgq+5mM
   LvA90IgOCYu5ah8Wh3N8DB5SgFu0bxQM0AMZ3cJs6Azst8/bM8iF3nJVy
   A==;
X-CSE-ConnectionGUID: vJ8p2emlQz2YwOCznoocFw==
X-CSE-MsgGUID: KAQienHlS9ypeT1SWQcHfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503058"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503058"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:31 -0800
X-CSE-ConnectionGUID: yls67LM1QqypfbzHtEJfiA==
X-CSE-MsgGUID: DbFHRbohQKqEzqGGk/3BQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140292"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:30 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: stop supporting cores 102 to 106
Date: Sun,  6 Dec 2026 17:55:06 +0200
Message-Id: <20261206175328.449a7a8709fc.I00ddf11b187f8cc459e01997cf950b0e90d2aa8a@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
References: <20261206155518.1095676-1-miriam.rachel.korenblit@intel.com>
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

BZ, DR and SC no longer need to accept core102 to core106 firmware.
Raise the minimum supported firmware core from 102 to 107 so
these families only match supported core107 and newer images.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
index f6e0f0c8a82e..a03345088474 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
@@ -13,7 +13,7 @@
 #define IWL_BZ_UCODE_CORE_MAX	109
 
 /* Lowest firmware core release supported */
-#define IWL_BZ_UCODE_CORE_MIN	102
+#define IWL_BZ_UCODE_CORE_MIN	107
 
 #define IWL_GL_B_FM_B_FW_PRE		"iwlwifi-gl-b0-fm-b0"
 #define IWL_GL_C_FM_C_FW_PRE		"iwlwifi-gl-c0-fm-c0"
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
index f62a0bf29754..b46d3f60bf86 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
@@ -12,7 +12,7 @@
 #define IWL_DR_UCODE_CORE_MAX	109
 
 /* Lowest firmware core release supported */
-#define IWL_DR_UCODE_CORE_MIN	102
+#define IWL_DR_UCODE_CORE_MIN	107
 
 #define IWL_DR_A_PE_A_FW_PRE		"iwlwifi-dr-a0-pe-a0"
 
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
index 220b0d181f42..4b09dc6c5eb1 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
@@ -13,7 +13,7 @@
 #define IWL_SC_UCODE_CORE_MAX	109
 
 /* Lowest firmware core release supported */
-#define IWL_SC_UCODE_CORE_MIN	102
+#define IWL_SC_UCODE_CORE_MIN	107
 
 #define IWL_SC_A_FM_B_FW_PRE		"iwlwifi-sc-a0-fm-b0"
 #define IWL_SC_A_FM_C_FW_PRE		"iwlwifi-sc-a0-fm-c0"
-- 
2.34.1

