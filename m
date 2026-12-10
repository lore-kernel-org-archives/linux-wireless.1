Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917372;
	b=ClruJuEWu6yxex30WN1387EossrdEK1pRMtWRUGOVonqB1PATGaLpW283GPuD/s6T6pS
	 01IBGirM1QAZeybz7uC9gTvmDL+T+/6v7I3mnlMkOytntscM/UeP+7E1K0ijNXnjWbK40
	 rlmX+WPa6clQ3w6WDY/0RRSHO1DUnx7P50SlZ6WQO9OmUOM7+WwYB5jC8BaENRyYYK5S8
	 sGEGmsoJcH81Pia9XzDYeIE8kjOMAHNDJajfqC4B5eRNeYsVOIcy3IbVXquiZxBtpf0+I
	 3jRPLnDy2Nxr2Q0ApCa08LbuwVjxwlKPFPFaqHrlC+sZRRHfyAeHyruyTpAsdu9KgJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=E64OL0ZQjLpGN68ctV6NrcG5qTbbGIcBNLqHxlV3OWQ=;
	b=TcudPwNQs4xfEUE24XF4O1E9sjpxrL+BoyYMEo+/C5WS59gOXoTeFSXomuj93rgRp9Ko
	 Xlh/jCi/TFsxMwCf7NqSSddhKrRVPNxQ8p77yYnpNE9j8ZXhBtI+kMeCI8bmeewb0sGUu
	 wwtUrusk73JvrWHFIjtzAHj4/Zkc6+XxK/H095nrBOmLYUdXFLnzh1VY8qhNLwbyrPvq0
	 iBtqrr39s+qD+jYbY5BlJiVBm8sxrnSExZ2lbaFRnBT7Uohl7Gr+QMJxECsa0MvaGuWu9
	 cIJOJ9YvyPX6jrX1v1Xqf2Ai4vXBwdXmHmOhUFKZZ1h9lt6SNHKQleyheWwGF9lUrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F4EoW6Ne;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB2B606A336
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB2B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F4EoW6Ne
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917372; x=1828453372;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E64OL0ZQjLpGN68ctV6NrcG5qTbbGIcBNLqHxlV3OWQ=;
  b=F4EoW6NeceVonkjVp7yGJSoOHSKxXEpx+4SlBeILRU7SGi2tsijEsJcj
   mcr2ucPiK/jeI6HLuSpnLOhfCrhTEoB7CYV0gIjOU0d/+QYsidLWgUQ1M
   Dpw0hF7ifnN+jd/mlvJWogxfI0xHM1tCuAeQGl0o2v05uNbVClc2oKeYb
   w/YtIgHJbhTlmwB2d83S6ohpTVOmRZyEwHGbX4eb69sktk2k6VH1oT5gB
   y5wS+wvSt9AAA6HcEwi27NwnwDfCIknNrjuiepdMz2Mry+nVoEKPmH4qk
   jUMEx+c6n8b9Cxqf7gaOqRss5dLsANeDCtry0vSp3U7SejDFg6n4r8iZM
   A==;
X-CSE-ConnectionGUID: d+YyBs2hQ1GcDirkV8Cv+g==
X-CSE-MsgGUID: BYU9MmSiRHKOe0ykkkY47Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831603"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831603"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:51 -0800
X-CSE-ConnectionGUID: 79XALLXLTueDyCUOAgHPlg==
X-CSE-MsgGUID: yuanCxKbRi6Ta1ow5PCGoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7097478"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:42:50 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 11/15] wifi: iwlwifi: mld: set MAC context UHR support
Date: Thu, 10 Dec 2026 17:44:22 +0200
Message-Id: <20261210174221.6c931d405629.I0df5908d39065c5e4b3648db9e2e2b912ae9f1f2@changeid>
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

From: Johannes Berg <johannes.berg@intel.com>

For UHR connections, we need to set the UHR support. Set it
according to the connected stations and for sniffer mode.

Fixes: 857fab1bbe89 ("wifi: iwlwifi: advertise UHR capabilities for such devices")
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/iface.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/iface.c b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
index 50e89b7ffa70..4bea1e357a3b 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/iface.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/iface.c
@@ -152,6 +152,8 @@ static void iwl_mld_mac_wifi_gen_sta_iter(void *_data,
 			data->support->he_support = 1;
 		if (link_sta->eht_cap.has_eht)
 			data->support->eht_support = 1;
+		if (link_sta->uhr_cap.has_uhr)
+			data->support->uhr_support = 1;
 	}
 }
 
@@ -171,12 +173,14 @@ static void iwl_mld_set_wifi_gen(struct iwl_mld *mld,
 		/* for sniffer, set to HW capabilities */
 		support->he_support = 1;
 		support->eht_support = mld->trans->cfg->eht_supported;
+		support->uhr_support = mld->trans->cfg->uhr_supported;
 		break;
 	case NL80211_IFTYPE_AP:
 		/* for AP set according to the link configs */
 		for_each_vif_active_link(vif, link_conf, link_id) {
 			support->he_ap_support |= link_conf->he_support;
 			support->eht_support |= link_conf->eht_support;
+			support->uhr_support |= link_conf->uhr_support;
 		}
 		break;
 	default:
-- 
2.34.1

