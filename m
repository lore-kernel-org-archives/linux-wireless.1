Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716040;
	b=pg0XxhbsG7SSN+2uYxjDpkpDhyA6QydKlIBGK2BQA8k4JDcA88cZHoOuK9WzISLV8zU3
	 1F0aB2mjPY88sNKWYFugqwDCp4s2PduryZ7w5PJ419qCD2bW94J6xP9jbNgcGBw51qCpd
	 ZsyNDW1I4nEs1MhCQjoeugwWQp3XRwMhXAfhyQSyAuPTCspWtYS4idrp+rPsYOrqgGGkd
	 qPod5wy6J4AljqcgMv3nXdz6LpG3elXJj9pKkX+kvUD/tz8r2CT80XieRQx3QeIQ4pnNV
	 UzcW3jVs8B5utaFa6uZuh8cv9c2BWUjLoExWwuDhUhv9+jScoDfuQHvv5MhYwLw+aeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716040;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=oqq2YgaxQxMLnRFY2CGeeVSHJcOy9UVXYlKsP8futIg=;
	b=gDbCvcOxn8GrunKV5GO95C422dVaLGGuh+gSd1sqeONm9d8IVdR+hSfRgJxnC1A1xKg6
	 5LJj4lXXz7kvZbuiwF+jDsmpyuxn/J5sEDEXtToh/wNt+CnFJlFoOBtybiuT2N8kWHQJy
	 AXJBA9hUdAkpIdApvcXKIVoYevp17tWuk46gSJo3/NINfwd2uzR8nP4wQ/mDrF/dz4tVH
	 DrUzK4YKIKVoWkf+/WuCHsdFZCfV7PBgY91Hj+/HMtwdrcsTuvAn2rvN5TmBK0oSGxUsR
	 gDlAlcIXNvqALk2vWDEMY96S2ko3zR3TIZqfo8v+Bi53lwhAd87tuTyxTxvh7uFDGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfh7KSgt;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE46606A336
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE46606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfh7KSgt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716040; x=1828252040;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vbWPBQ0LsbvL6vtZZ+bqlw604IJ4qQhLUFLi86MAQaA=;
  b=nfh7KSgt3pdcat/9+AwlgJMv/EUDhWXDb/wdvKlE17GFSEiI7iiQmtah
   ZeKT3mbw7ALQzzC7lfSv9r/2GCkar9fAbHkTZllA395PlfFn7Ss7KP0YX
   r7iLg7qUqhvI4Ne6026fne5HppQlcHwB7UNf6bjj4hYlCbuRhsgYLZFoT
   G76FTiKqE2b7wgAc1H+hlcxUlbY2w+5nkRZ96fn9oIrxO4SxRGQRcICGP
   h9a0HDFckRS9TCW0rSNWLHFxRoLCgfGksNt4aXCmuvMOxK+8AwI5kPm8G
   Xz8wz5OD419rSq47b3VV+70cIJqoHuuuXFG4hLoCSAwT6pG6tnzDy4nKQ
   A==;
X-CSE-ConnectionGUID: 0vNr47mFRA+NufWDnXZHoA==
X-CSE-MsgGUID: IuNRZ+pqSJ2rpXxx2TBNWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="232293"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="232293"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:19 -0800
X-CSE-ConnectionGUID: RQkRUCswTEioL+cD97Qwow==
X-CSE-MsgGUID: OOCK/DZJTB+PinZz1SRTNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14716266"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:47:19 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: remove stale comment in iwl_tx_tso_segment()
Date: Tue,  8 Dec 2026 09:48:50 +0200
Message-Id: <20261208094658.63492cb51951.Id7af87c1e3d7f9ce5177005cee85e2e6a04ed33c@changeid>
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

The comment above the tcp_payload_len computation describes the
calculation of the A-MSDU headers length used for the TX command
length. That calculation was moved to the PCIe transport long ago,
and the code under the comment only computes the TCP payload length
of the segment. Remove the misleading comment.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-utils.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-utils.c b/drivers/net/wireless/intel/iwlwifi/iwl-utils.c
index d503544fda40..0c09ae8b8cd9 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-utils.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-utils.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2024-2025 Intel Corporation
+ * Copyright (C) 2024-2026 Intel Corporation
  */
 #include <net/gso.h>
 #include <linux/ieee80211.h>
@@ -43,12 +43,6 @@ int iwl_tx_tso_segment(struct sk_buff *skb, unsigned int num_subframes,
 
 	skb_list_walk_safe(next, tmp, next) {
 		memcpy(tmp->cb, cb, sizeof(tmp->cb));
-		/*
-		 * Compute the length of all the data added for the A-MSDU.
-		 * This will be used to compute the length to write in the TX
-		 * command. We have: SNAP + IP + TCP for n -1 subframes and
-		 * ETH header for n subframes.
-		 */
 		tcp_payload_len = skb_tail_pointer(tmp) -
 			skb_transport_header(tmp) -
 			tcp_hdrlen(tmp) + tmp->data_len;
-- 
2.34.1

