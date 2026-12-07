Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673071;
	b=JgPrKKaz+POzo5zmFfAC/ZDT33EaXc3kK0GQqHqaqzDQiM7en9EANQ7bqDt2hcJiEdJe
	 gcSN+5GecXWOXY/0VFMzr26BT9g7eFXNClyQc8zbYFA6cw5LB9WIWoZu31dwsHWIh0vhj
	 Bs/AXbqC6VOzHSl1tQ+7MIQmvYcmBIRSvDyRlm/dHzOySEYUziCTEjyRyJJPDHo1lH6wY
	 +Fz+Wk5VpphQKZJ5XcX0FU5E7tx/dli7Nqu2ZJDKiwgB5/whP8trLdSq6WAKjRT30MzgK
	 cq1wrOTBCUoNyscHzHB/NqsJZExeSvuVqTAqaIbQhkdeW6B7V6+/+lPfKNmD3bRppOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673071;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=yo8+v9DbVPa1n+Tlrn56LRBs7o+R/o14L6GjGzTZ7zk=;
	b=hunU6+WlRf2KroU3iE8Gs233ckJ/9kJSg9BgeXTR4JmsA+Il49de4FT92cFFZNfUKIIe
	 4Dm2Bi6qOKA+6/lVvAodjq4tc2RDulVVzEQfmpwEkol4XL+5mmapkT/UhqILIM7FnhToY
	 Frtckk5nl7n2gFXCKfiygFvsdEMXNwvtFGYy/Kwk79z+ocR2hBaBjFta/V3wm4NdK8k9j
	 GT/6/jT1Nx1AaXUjDKTE7gyY/Gmi1p383FHdKEnySu+6dKk6GTOYjLfE3NYEAUhxJrbFo
	 zh4FTNCRuK1rx4PbcpCcJbI6p4MmmOtxzlgTKmSZZx2GjtxormhK8VrEWnqIPyU0cUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q/zampQ7";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD17606A691
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD17606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q/zampQ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673071; x=1828209071;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yo8+v9DbVPa1n+Tlrn56LRBs7o+R/o14L6GjGzTZ7zk=;
  b=Q/zampQ7Kdm/SgjrS2gAG3cIjhfKzJO5noqsWSU15oZ3eQ3BYoPL5o28
   tmnwGWWnXvRnnESeOleC+qEZ1nLLLAg0oWFgeZzqemyqSD7s1RA5q4kQy
   ct5y1a2O6XO6iQG44qxhyagNo4mpRDt5B8VW0oLg+ZaEv5aM3fdnnHMRG
   nB8xKpb08xYfghj87PMrtGLwWIhht2CUrraa3L9qBNQG1b3avtMjQH7VF
   ZDWD69nMktCTE43CZH0jBSwdMq6YW+GFvngy2X0wtveJoJTxpcAAmNLhj
   e6KpHI6WRKOcWl3vBJloQ4A1TfjVmp6cicXpdmNQUVdwDjbZGbZJblq+W
   Q==;
X-CSE-ConnectionGUID: uOHAsUwHRtezy1TxJqd/7Q==
X-CSE-MsgGUID: 3REzdc2BQcKwiSMKs723iA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605487"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605487"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:09 -0800
X-CSE-ConnectionGUID: ipnEBAShTz2tOvvYwB/yiA==
X-CSE-MsgGUID: lEATfGVUS3eih/ZS6VKT0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240248"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:00 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 13/15] wifi: iwlwifi: mld: export BSS2 color in usig1 when valid
Date: Mon,  7 Dec 2026 21:51:31 +0200
Message-Id: <20261207214940.bb8a087328e1.Icafb05cdcf72045804584fef8bde9b784f114b69@changeid>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
References: <20261207195133.2286294-1-miriam.rachel.korenblit@intel.com>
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

When the BSS color field is valid, export it to usig 1 instead of the
B25 validate bit. Otherwise, export the validate bit as before.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 35 ++++++++++++++++-----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index dc0f38789a86..254da222a3c1 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -1422,13 +1422,34 @@ static void iwl_mld_decode_uhr_usig_non_tb(struct iwl_mld_rx_phy_data *phy_data,
 {
 	__le32 usig_a1 = phy_data->ntfy->sigs.uhr.usig_a1;
 	__le32 usig_a2 = phy_data->ntfy->sigs.uhr.usig_a2_uhr;
+	u8 ppdu_type = le32_get_bits(usig_a2, OFDM_RX_FRAME_UHR_PPDU_TYPE);
+	bool usig1_validate_ok;
+
+	/* Use BSS 2 color if it is valid, otherwise copy the validate bit */
+	if (!le32_get_bits(usig_a1, OFDM_RX_FRAME_ENHANCED_WIFI_UL_FLAG) &&
+	    !le32_get_bits(usig_a2, OFDM_RX_FRAME_UHR_COBF_CSR_DISABLE) &&
+	    (ppdu_type == 1 || ppdu_type == 2)) {
+		IWL_MLD_ENC_USIG_VALUE_MASK(
+			usig, phy_data->ntfy->sigs.uhr.usig_a1_uhr,
+			OFDM_RX_FRAME_UHR_BSS_COLOR2,
+			IEEE80211_RADIOTAP_UHR_USIG1_MU_BSS_COLOR_2);
+
+		usig1_validate_ok = true;
+	} else {
+		IWL_MLD_ENC_USIG_VALUE_MASK(usig, usig_a1,
+					    OFDM_RX_FRAME_EHT_USIG1_DISREGARD,
+					    IEEE80211_RADIOTAP_UHR_USIG1_MU_B20_B24_DISREGARD);
+
+		IWL_MLD_ENC_USIG_VALUE_MASK(
+			usig, usig_a1,
+			OFDM_RX_FRAME_EHT_USIG1_VALIDATE,
+			IEEE80211_RADIOTAP_UHR_USIG1_MU_B25_VALIDATE);
+
+		usig1_validate_ok =
+			le32_get_bits(usig_a1,
+				      OFDM_RX_FRAME_EHT_USIG1_VALIDATE);
+	}
 
-	IWL_MLD_ENC_USIG_VALUE_MASK(usig, usig_a1,
-				    OFDM_RX_FRAME_EHT_USIG1_DISREGARD,
-				    IEEE80211_RADIOTAP_UHR_USIG1_MU_B20_B24_DISREGARD);
-	IWL_MLD_ENC_USIG_VALUE_MASK(usig, usig_a1,
-				    OFDM_RX_FRAME_EHT_USIG1_VALIDATE,
-				    IEEE80211_RADIOTAP_UHR_USIG1_MU_B25_VALIDATE);
 	IWL_MLD_ENC_USIG_VALUE_MASK(usig, usig_a2,
 				    OFDM_RX_FRAME_UHR_PPDU_TYPE,
 				    IEEE80211_RADIOTAP_UHR_USIG2_MU_B0_B1_PPDU_TYPE);
@@ -1448,7 +1469,7 @@ static void iwl_mld_decode_uhr_usig_non_tb(struct iwl_mld_rx_phy_data *phy_data,
 				    OFDM_RX_FRAME_UHR_SIG_SYM_NUM,
 				    IEEE80211_RADIOTAP_UHR_USIG2_MU_B11_B15_UHR_SIG_SYMBOLS);
 
-	if (le32_get_bits(usig_a1, OFDM_RX_FRAME_EHT_USIG1_VALIDATE) &&
+	if (usig1_validate_ok &&
 	    le32_get_bits(usig_a2, OFDM_RX_FRAME_UHR_USIG2_VALIDATE_B8))
 		usig->common |= cpu_to_le32(IEEE80211_RADIOTAP_EHT_USIG_COMMON_VALIDATE_BITS_OK);
 
-- 
2.34.1

