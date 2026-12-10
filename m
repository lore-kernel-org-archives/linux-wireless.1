Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917376;
	b=Hwj3uvkTG3kueOZfClrybLku7Pal6Oa4GnssdReUxEGvrz3oQOwbRJhzyK/ZUOhYBvxM
	 nTTeBj6VBqaqqWRtWCVeqUwR+g+j2D9snoDsuwqWXhpZD7KhVe+G5fVv38/Z3IBcyb7k6
	 D0JOEgx3lHPPOUE/uUBlEmZlx0qH0eI0hH2e4Vk29LMs2QeGv0Oci/d/zYXt2PP66+vkR
	 a0Tmsnay5PLnyYrlRwAB0YaV2Tmv2eqKO03eVvPz0QP14DK458VEqgFP5S9+BqUQHKkIm
	 buPo7AklE4K7fHGg6AIMs9e5nc4KGrOYDYVxx9er19vj0NyOFiTrQzsW1Nzh1cspL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=+Bf38hFJmmcIXAO2A5jBVaZUvUgj4aibH4wODhbltWQ=;
	b=jJ7Cpd8KRH8G8U7piVBMlRXpvAUVJa/YwNTBH5HPYECFPjrRkQUagm7kk+YUg3U2wvyh
	 WXjEXICpzaLSr0g+hsRKlO5wZQ0LO8gvfzcsaSp23DAKQf1YP4JdMum7uMysUEFkJ0LyB
	 mToA2rvveenQOVYsAtnhFiqur7GDB2hvSmo/AIwuDEq+2bmk6lfPI1jLgyl30ujS0ZYi0
	 iQu/lyvNvDzBpbQi4J6GT0o44fPKYMB0CwP/N3B5Keitm2AGmZlBr/3HTc2T70IcyDtfR
	 XCE71VOpUxqZEd/RzG2YFbYR65mcTcyfR/Kj9Pxd3Usb05o72t13qyd4qs5A7Nl7XZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HX9cvz2h;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84C8606A335
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84C8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HX9cvz2h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917376; x=1828453376;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+Bf38hFJmmcIXAO2A5jBVaZUvUgj4aibH4wODhbltWQ=;
  b=HX9cvz2hS/pM6BwGIwf6A96VFnilcMhHX8kraFoDsYLRHKYuCkQaAskJ
   3HhV79DHeVO8S3fXYE0fwdF1oth4LUNZf+q7tzJdE8inLTxmCv7ILZUzl
   YLieT4A+ChNdnipGIE0FL+jD6sWbT69QTZ8UcdyuHw0ra+Hp51ji2L4ku
   gAlh+K3qLzTuK4VKW/wmR+VEzFTDEfC8BSCSGbAsyG35DSKo8KpvC3ONN
   0iLicGq6q5EcDpBBzSLep4TvCv6QOa/z408Tb88ag9zt3cbApZtdsbYFg
   QCO5N4Jw/Npv3u/2yOiJwb4s5CFl1+8+3vuujlJKvcUf5k0XsLrdbErWR
   A==;
X-CSE-ConnectionGUID: c8FcYfwyT6qJg2gG20UrbA==
X-CSE-MsgGUID: X90CpyJnSYCk3d1uJzeimw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831630"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831630"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:55 -0800
X-CSE-ConnectionGUID: uEdJteBnTuOMRiGZ9DF2IA==
X-CSE-MsgGUID: 1v0kULGARhiKMwqdbEhosQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097498"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:55 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 14/15] wifi: iwlwifi: mld: fix copyright
Date: Thu, 10 Dec 2026 17:44:25 +0200
Message-Id: <20261210154426.1262116-3-miriam.rachel.korenblit@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
References: <20261210154426.1262116-1-miriam.rachel.korenblit@intel.com>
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

2024. 2026 is obviousely wrong and should be 2024, 2026.
Fix it.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/key.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/key.h b/drivers/net/wireless/intel/iwlwifi/mld/key.h
index ddd1e7b52e4b..29e56ad92b3f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/key.h
+++ b/drivers/net/wireless/intel/iwlwifi/mld/key.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2024. 2026 Intel Corporation
+ * Copyright (C) 2024, 2026 Intel Corporation
  */
 #ifndef __iwl_mld_key_h__
 #define __iwl_mld_key_h__
-- 
2.34.1

