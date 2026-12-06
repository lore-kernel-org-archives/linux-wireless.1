Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572416;
	b=ixkt6SZfUqGX3LcV6N5LrvGlnojFV0gJBkQeS5iWFb4NWjt+jhyH+v9qpdFHNGXl9uEG
	 Fr8jqW9vrgB7YpsqwjivQSPCNcbmQPSpH4yQTICqZTxQHNT0TWJp+4Kcl8mX0jvNVQc7j
	 0ssIXx90Cn7iy0SUOThFyc98yQsbO0aChHKnl6ObNfk0S+xvsq1uuZ38PszKQdkPKNxMY
	 W9HJBNf8oqnULVAN6fjOB8w5vTkJL/uDanL6LUnTrjlfZ40tmRDZzg4Kgfo+XiuR8Mt7f
	 LUrbvQLg+LG11XJlrYD4HuAK5VHCd6zZzY2TbFPu6AC7N2fgXjQ2OCwNI2fi86nDCXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=mnG2Iu3Ndo3qYFXy4/nxwe3N//+5JHg+ggOPi76zOjQ=;
	b=fibOPmawCHMOXe5xcccVzWM8+WYnQLnTfLoz/3MVhMHUXNjslhyK9ep9TBbgNXOkI+0I
	 kjM2b17xNeHd5FTA8Ul5bD1q3X6BWaVizqOWQ/Gj8bjTo7vwNhL414l+6UBEmhmZ+4R53
	 SBnzRNOjLHsp3RqD2fsNCQIeU34b0miGAjnv6Ee361wLP2jiRrQFo8QNPucLxRU1wmhMd
	 wBeHAvYxUPWTEg+CcdBadjTfyD8PuduLrv2fSbYyQvOFsvU9YwdPQAugG1vrOj/N0v9b7
	 y91pYrUEZ99dCNJ0ZUsjYV0cSjGJOTmql6iUaGmdgqKIjd+kjXerlLXMYuz2rVZsWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rlqdo5np;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A42E606A330
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 15:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A42E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rlqdo5np
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796572416; x=1828108416;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mnG2Iu3Ndo3qYFXy4/nxwe3N//+5JHg+ggOPi76zOjQ=;
  b=Rlqdo5npe4SCcoSmCWsj9XwesDMTXfg6jSi6NVXY5ENbbiXRV4EQ45m2
   8vK2nwxmi6/mTpwTnNIqwzdnboZ/0fJpbzjGL2carx0E3BpztH+HGQALL
   kZQAr+N4betk2nafvSAWvsSAcnyFsK6rDV/HC9wQPj2hi8kdFagU3R0PZ
   riwfK5uRB8deigF0b2mfci6kx0DjTcbLCOz0Y+lM9KfRWWeXOPl2lWsje
   3hzvQRoHPLplgBiBRJQzS/VNaNvuOD/GGOdmKqhy3ba39gF4XtbD3ktQ6
   QTNlHZ1KEEsqVknfUG6Gtmvh0BVkwREOJ5POYTDIghfc/58fkKtmR4dO3
   A==;
X-CSE-ConnectionGUID: lHsKb2fvQRaun9jlU+GILg==
X-CSE-MsgGUID: 0jD7Mc1oRUewTrSj58nWtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503064"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5503064"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:36 -0800
X-CSE-ConnectionGUID: YTZ8j61yRb6df2YYj2dxlQ==
X-CSE-MsgGUID: 415+v1dvSmuze3Flh7pTVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="16140312"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 07:53:35 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 07/15] wifi: iwlwifi: mld: stop supporting BEACON_TEMPLATE_CMD version 14
Date: Sun,  6 Dec 2026 17:55:10 +0200
Message-Id: <20261206175328.360e317b39e8.I39b35bf37b8b4b5f1c6a99186a5b6ea1b6d8df52@changeid>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses version 15 of BEACON_TEMPLATE_CMD.
No supported firmware uses version 14 anymore, so always stop the beacon
with an empty template.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/ap.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/ap.c b/drivers/net/wireless/intel/iwlwifi/mld/ap.c
index 37f4de8b0281..0e0cd06c4987 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/ap.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/ap.c
@@ -243,14 +243,10 @@ static void iwl_mld_stop_beacon(struct iwl_mld *mld, struct ieee80211_vif *vif,
 {
 	struct iwl_mld_link *mld_link = iwl_mld_link_from_mac80211(link);
 	struct iwl_mac_beacon_cmd cmd = {};
-	int cmd_ver = iwl_fw_lookup_cmd_ver(mld->fw, BEACON_TEMPLATE_CMD, 14);
 
 	if (WARN_ON(!mld_link))
 		return;
 
-	if (cmd_ver < 15)
-		return;
-
 	/* leave byte_cnt 0 */
 	cmd.link_id = cpu_to_le32(mld_link->fw_id);
 
-- 
2.34.1

