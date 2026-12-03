Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329589;
	b=HMucvwSgVZO/jiFeZxuZdpNXTNPTmdiUCbVAP06cE+XAybYiET/WYMJbCiAK7LZu/c1I
	 WuNnYceDhptT/+tRl5W9dx175d+qULV8fsTed/7Wd/78i8PXf9SKoA6C4qjEYIAN6jz4R
	 jpWrKiO9W156xDJOAYnLrtWkylJ0lXI4s4AFecuNvhL1NDjB87gveMbHUPGMV0p6VrRB4
	 RfvBW9UPd9ejmj2xz5IQS1z6kV+tUgTB6QE0xPCm07W/VAx8fbEx+PQcW5hEq8EpsyFwD
	 KyinSzK3qbhwYaoyOl5e2uK7UN/jxq/DgdIls9NjAQ5gOsM/tOFG3AcY1WaMB7Xwcwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329589;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=MZg1MU7zQUjuFwJX4bsaztHBUwDnWCUqbZopPlfd25A=;
	b=IyBV16jzQlqe59RW+l45T7mww+Jwxb6Qtn8UkUFNvgnlTXyzwQzIsEicE83oevpLdAFk
	 NqWgGcQYCvF2VGjwi6F58rj4RO/Q02MMdRfi10Ywac0b8726lJb2JNXgZhJ5oIvN/MHSA
	 +rLNseXkIRtGx1fnuFljtd3gvkbN/qAm+kJTOSLc1VH+gb/2SBYj71+tU6Y3NXirfLfBw
	 uUk2pleaNUOu7UJmVrGNdOpVHEMux6ousJXOdevIt4cpD+pM/B6iNhueQjoztnqm5Zbdd
	 jUMl9M0aK6aWEf0du8oiCteA/Mdjf2Xhb76+Htk9QPaFUCDJM3bTxuIYlLg49CthYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rj5r8qHl;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48649606A687
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48649606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rj5r8qHl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329590; x=1827865590;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MZg1MU7zQUjuFwJX4bsaztHBUwDnWCUqbZopPlfd25A=;
  b=Rj5r8qHl/0uFyDaBl6akY4PpGUzeyehmL5lzvQa23BmIwx523JWzrZUu
   OV4QymM1TxRtMCe9HVwesOk73ZGWgU8rTFexqfyttx81g/D7tAkeUghIV
   ShXS1IzUsQik882W8iw5YK7G4bUgSMEIYwcsPSfRWtxm7iEx64IEyxSxL
   ZCX1DUAk02lVL+sF/BtVFlQZNdtxaRFRv/sp4q/Y0rxSw1PNcXY9Ikdlv
   i9sOkUBbhioiI+lBT1QPWZ9ea8qyfS7YuKPWOMXU0lSbKwJs5ugGXy6Rp
   PYKL3iuBkBuZY3qxUfEzCYZcbDo6nlFj3MU1+czEuBCZqx2ZIVvk5nUg/
   g==;
X-CSE-ConnectionGUID: v1ujN5fVRMmMg4TiRTtFqw==
X-CSE-MsgGUID: T8uKe7oURxCIhvF/pRgK3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160150"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160150"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:30 -0800
X-CSE-ConnectionGUID: haFZXRkJRAepI2kkWnKIsw==
X-CSE-MsgGUID: YFTZ2b+gTOe8RX150Zi2Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554621"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:28 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: mld: enable context analysis
Date: Thu,  3 Dec 2026 22:28:03 +0200
Message-Id: <20261203222627.25fa0fda6af4.I1070f10b296a62acf6755c2c4e14c349402b8769@changeid>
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

Almost nothing needs to be done, just annotate the two
functions that acquire/release the mutex.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/Makefile | 2 ++
 drivers/net/wireless/intel/iwlwifi/mld/mld.c    | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/Makefile b/drivers/net/wireless/intel/iwlwifi/mld/Makefile
index 5740c0510b61..5c4d1490340d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/Makefile
+++ b/drivers/net/wireless/intel/iwlwifi/mld/Makefile
@@ -10,3 +10,5 @@ iwlmld-$(CONFIG_IWLWIFI_LEDS) += led.o
 iwlmld-$(CONFIG_PM_SLEEP) += d3.o
 
 subdir-ccflags-y += -I$(src)/../
+
+CONTEXT_ANALYSIS := y
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index d3b1ff01cd55..562d3edc5c9e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -102,16 +102,16 @@ void iwl_construct_mld(struct iwl_mld *mld, struct iwl_trans *trans,
 }
 EXPORT_SYMBOL_IF_IWLWIFI_KUNIT(iwl_construct_mld);
 
-static void __acquires(&mld->wiphy->mtx)
-iwl_mld_fwrt_dump_start(void *ctx)
+static void
+iwl_mld_fwrt_dump_start(void *ctx) __acquires(&((struct iwl_mld *)ctx)->wiphy->mtx)
 {
 	struct iwl_mld *mld = ctx;
 
 	wiphy_lock(mld->wiphy);
 }
 
-static void __releases(&mld->wiphy->mtx)
-iwl_mld_fwrt_dump_end(void *ctx)
+static void
+iwl_mld_fwrt_dump_end(void *ctx) __releases(&((struct iwl_mld *)ctx)->wiphy->mtx)
 {
 	struct iwl_mld *mld = ctx;
 
-- 
2.34.1

