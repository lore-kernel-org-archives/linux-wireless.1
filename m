Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499133;
	b=Z6l73eJDWPf7Fuk25W0BmgIKzqEz0gtDnDeMaoxYl4N05FeW9Yg7eBhNloU3L5A9h8ep
	 oTkSUaGBTmJ1FO+V8lB5FNhfKD3OKZM+jixL/sBq974L8bYoRr2CJMT+W8eeLxmMKPcYz
	 1W1fmC0LYB+R4tlem8cHV2SsdqZBHz/LGEtp7zEQLMtC8FsuUzjPSSp1PNKOd+BliS2bX
	 Md7G+yedaAArvMNpilbp0MgJXLjq1CVS7fl+TnYhHyvr0j605ii/tCIbyJ1sXL9FFln6U
	 P1t6/LC4t43WqVMbcWBRhkq/euZO1+A9DM+vXibXNNme/LR1o/HHHwV0W9DGrUsW6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499133;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=WLzDzAQeZa2sdasOkSStMYCc3q5hDEUtzF+fw+AVdoE=;
	b=dgAdVSfYr+XZ6cY4BNMEPbuARbupEFYdpG6kMwrDJKUJ1afdYE6/HPDMPM7Xdl3Vva0p
	 VS3ZRVE47O/u9v5BA19/Z+o2/mRKizkYEhbMyahe0H1wk+9fKWPP1tP7MTcGzhxjBsSwL
	 JPZaCPUdTb2iMH1zhfQ9dPHnR2tyL5UApmHyyL66gBIXK7XmPTg/nVX8/BNUh+y8TOBUI
	 UckTEnVFpZ+YGdgT12Om2WtSqWD04XjA0uBvZPqS5D2Pgw3IRZfepClZ6kqQ9ph1sptxw
	 4V4IFlOe6PpjVqqRsDJG8YDOYkXTTkeNRY2txAcWrWHuyUSKNGoqOml8dqK1gmLNvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRMbcXoB;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BE0606A330
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BE0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRMbcXoB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499134; x=1828035134;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WLzDzAQeZa2sdasOkSStMYCc3q5hDEUtzF+fw+AVdoE=;
  b=eRMbcXoBP+XM0ZSUczqudH1+YtQ3NMrTQgQXaCSsFcQYNcTOVg6SI8FX
   ab8Dmy/OKFOYIKw619ICg8O5MrrSrKt/kUgO3UxObmObo1l8eoR0VxpY+
   qG77syvPtNKtLJz37e1bkH05t9iV7TAumQdyCMh78bsharkn8q8ScXqvm
   n2GNUqak2DwixMGA13Yeo261MtKSVkcJcnwDlMpi6MmdnMwjfqPYcBsM7
   4+AGXivCJPbEnLOn+H/1Rd/xFZYnEL06ZN5mMJNAe+n8ep0m56RbVlXAm
   g3BNjp7ql731901elwk62ltV8LTTSDq7XzcAHmInN4HOn+iY22Vg/Niux
   w==;
X-CSE-ConnectionGUID: 0AQnfnBLQ4uEF4ZtP15duQ==
X-CSE-MsgGUID: J0EtTzFTS+qxtn8E3OCQtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466648"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466648"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:13 -0800
X-CSE-ConnectionGUID: GVbL5seeQAudazHXkeKUVQ==
X-CSE-MsgGUID: HFFH3skIQjGmJEbMNd3eHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904017"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:11 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 02/15] wifi: iwlwifi: mld: simplify status decoding
Date: Sat,  5 Dec 2026 21:33:48 +0200
Message-Id: <20261205213217.7a5fd540b8fa.I882807fbac80cf8092cf52e688806804b0b8abf2@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
References: <20261205193401.205252-1-miriam.rachel.korenblit@intel.com>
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

From: Benjamin Berg <benjamin.berg@intel.com>

The FW actually only ever reports PLCP_RX_OK, AID_NOT_FOR_US or
UNKNOWN_ERROR. As such, there is no point in decoding the other
information.

Fixes: 92e87cee465c ("wifi: iwlwifi: mld: update to new sniffer API")
Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/rx.h | 8 +-------
 drivers/net/wireless/intel/iwlwifi/mld/rx.c    | 8 --------
 2 files changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
index 20460534fc99..5dc714164349 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause */
 /*
- * Copyright (C) 2012-2014, 2018-2025 Intel Corporation
+ * Copyright (C) 2012-2014, 2018-2026 Intel Corporation
  * Copyright (C) 2013-2015 Intel Mobile Communications GmbH
  * Copyright (C) 2015-2017 Intel Deutschland GmbH
  */
@@ -1393,12 +1393,6 @@ union iwl_sigs {
 enum iwl_sniffer_status {
 	IWL_SNIF_STAT_PLCP_RX_OK	= 0,
 	IWL_SNIF_STAT_AID_NOT_FOR_US	= 1,
-	IWL_SNIF_STAT_PLCP_RX_LSIG_ERR	= 2,
-	IWL_SNIF_STAT_PLCP_RX_SIGA_ERR	= 3,
-	IWL_SNIF_STAT_PLCP_RX_SIGB_ERR	= 4,
-	IWL_SNIF_STAT_UNEXPECTED_TB	= 5,
-	IWL_SNIF_STAT_UNSUPPORTED_RATE	= 6,
-	IWL_SNIF_STAT_UNKNOWN_ERROR	= 7,
 }; /* AIR_SNIFFER_STATUS_E_VER_1 */
 
 enum iwl_sniffer_flags {
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 0401b19f8b09..70bc766bb2ff 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2940,19 +2940,11 @@ static void iwl_mld_no_data_rx(struct iwl_mld *mld,
 		rx_status->zero_length_psdu_type =
 			IEEE80211_RADIOTAP_ZERO_LEN_PSDU_NOT_CAPTURED;
 		break;
-	case IWL_SNIF_STAT_PLCP_RX_LSIG_ERR:
-	case IWL_SNIF_STAT_PLCP_RX_SIGA_ERR:
-	case IWL_SNIF_STAT_PLCP_RX_SIGB_ERR:
-	case IWL_SNIF_STAT_UNKNOWN_ERROR:
 	default:
 		/* some kind of PLCP error - no details from FW */
 		rx_status->flag |= RX_FLAG_FAILED_PLCP_CRC;
-		fallthrough;
-	case IWL_SNIF_STAT_UNEXPECTED_TB:
-	case IWL_SNIF_STAT_UNSUPPORTED_RATE:
 		rx_status->zero_length_psdu_type =
 			IEEE80211_RADIOTAP_ZERO_LEN_PSDU_VENDOR;
-		/* we could include the real reason in a vendor TLV */
 	}
 
 	if (format == RATE_MCS_MOD_TYPE_CCK &&
-- 
2.34.1

