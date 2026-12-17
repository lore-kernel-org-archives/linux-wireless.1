Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540699;
	b=nBnUhClkT3hVPmLwvi5caGQDEFjYoBMNYcQvpyDxOhDlt5aTk2m6zCXObzNfLQoRD9dK
	 yTMljEj3hmIGQsoVvO2TQhuywEAUu8L0j+qXZwoX12lEivatXBZty7X/90bHKQsKgL49H
	 FirhXAkGJpdj+uJbQJ4ClGVNtBnOqYj3NtiqWdUe8iunEFMsJnZPFFLVNRZFHyD4KQvat
	 L5xP0jHWXQ5d6qfcKUyg7siZel4r3FYHJ+7tsvg7vNjCuyqHFEqfa8YB0apGb88cR8IIf
	 vFNuvRBWfUJQ0Bs09mcyW6tDGmJCZ5EBFFKdGUkANMWu10QGsFLT4VRmt3BPVN3V/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qULyFGeqtWB8P9z7Rl5R7b9Ab+DQLvIuewJhBVDWNkk=;
	b=TSnhxEe/taZmUvAuZ44OWJMnwu8aG4JcsPW2gmBhZ1jD4zEK8704OKHtVAAKKZGTFMm2
	 XNyBinJGr9+ScLNIlg9peuD8Z5aVoaYL7TLsP0QleOTuZFGiZa7ebb8zfWZyR+27YZ4ma
	 YSJzpp1jdyStssUv8r9ES9dHteM4htoKyWvxtF1mlAwWaLms6AXwVa6mpRHdX9H5FM2K+
	 0X8CRf7m3TSBtV/s9PM+hvHAVxcxECwm31CgUTlS6kflU/ZyCdtGYH1PsZXMsXt/fcS5o
	 kaazD4HsGeZWV+lN8TFxKybLGauH/pHyzrHrcvFaFO3vTsKzVIZ9oiJm717eRJHLcUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/fveRjP";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C8C606A331
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 20:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C8C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/fveRjP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540700; x=1829076700;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6eAqFf9YQWspFydC7Sash6gl4tE3b41mfYvVfeY38ZU=;
  b=G/fveRjP8mxAzsGrbrFPIzxz4aHvQZ1A3JMfpESoFAqcTeQtqHQH0Q2r
   qXPztR6KnuMJNSpuq2bdfUvCgbFhAgkP5uPcGnCxBovAQqx+hjHvZtZ8z
   Ba8cO7j0rOjRuBqly72NQstmFm1GS003ZNcy+zQcUd43DoRKYFxujo6Uf
   jylJqX1QxKA6LruQzKCKKzlbu05dI9y+Aw217ZDfrubwlgjgvoCREq6RJ
   x2XM8egYtM0yPnIaHRjAyIEOPQxr45UJO4G53DnwvHvDUk98plIoEPsDL
   aGFyQ6e6J7kVXz5mfG8ws+/MJPerZ7hOW6ZD99qzVgBRHK7+/5pl/2wCO
   A==;
X-CSE-ConnectionGUID: KDdb7/uFRNuuQCD2WT8ypw==
X-CSE-MsgGUID: puIi2TbnTFiJP9Xhj+/bUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="813895"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="813895"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:39 -0800
X-CSE-ConnectionGUID: ebt/tUaETte6abHz9Zi58g==
X-CSE-MsgGUID: iWz74oWTSEOwu8+28q/T5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9305957"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:51:38 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 14/14] wifi: iwlwifi: bump maximum core version for BZ/SC/DR to 111
Date: Thu, 17 Dec 2026 22:53:06 +0200
Message-Id: <20261217225050.3d9aa7c6193d.Ib0991891f5fbde696a61a2e8e7ef24b06ce764d9@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
References: <20261217205306.829946-1-miriam.rachel.korenblit@intel.com>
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

Start supporting Core 111 (24.110) FW on these devices.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c | 2 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
index e3f699ff02a5..5e5276244646 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/bz.c
@@ -10,7 +10,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_BZ_UCODE_CORE_MAX	110
+#define IWL_BZ_UCODE_CORE_MAX	111
 
 /* Lowest firmware core release supported */
 #define IWL_BZ_UCODE_CORE_MIN	107
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
index e0ff3b003456..e0183021cc61 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/dr.c
@@ -9,7 +9,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_DR_UCODE_CORE_MAX	110
+#define IWL_DR_UCODE_CORE_MAX	111
 
 /* Lowest firmware core release supported */
 #define IWL_DR_UCODE_CORE_MIN	107
diff --git a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
index 30b905a0115a..7ceb600afdea 100644
--- a/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
+++ b/drivers/net/wireless/intel/iwlwifi/cfg/sc.c
@@ -10,7 +10,7 @@
 #include "fw/api/txq.h"
 
 /* Highest firmware core release supported */
-#define IWL_SC_UCODE_CORE_MAX	110
+#define IWL_SC_UCODE_CORE_MAX	111
 
 /* Lowest firmware core release supported */
 #define IWL_SC_UCODE_CORE_MIN	107
-- 
2.34.1

