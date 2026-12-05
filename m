Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499134;
	b=COu3ZKn8dIX1PHcPNIjhs7qPNLk3Mv4cWBOF3jQQH5Cco92uI0x+nsuBqh9vYm6RIQz4
	 vfjVUtABPo1cWjioV7l1EkfxmvPw3AD24gXmP2Rgb/vrBWGQoES6/1HUi+ZxEBgswuz5u
	 RbYONplNMMRC0UY3T6sUBChn9FJWHtQzIzzVJo8gKRCowIXP/atJHI7ZHMdNYyHoFGCo0
	 Xz62jOr/gwxMbnMinfAAZgDed2dooxxgcf91WYEff8bTKHST2jhX9ZVOD8R+Prj5fg9rd
	 G7J7NsS17TGGzOlD0ZCZOJ4OyIE1NZCDJAxqgyfmvK/O/5VyPozh9ELg3W96Tz1ptmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=1HWT0GAwcP9Ppgn3FSh8hD4/Bn17r7xfeLBjAuZ2qfY=;
	b=0TzEC0UW2bP28s00D8H3HVtAEpk4aSerq0lYCWfCUZzLjqRTiBelIl4hfzMVn2mpPS0x
	 ClqaeywRZHImCmj/8sIen/jkyMbqns815dXjH6Xb2JUm/E4GoF4B2z7EgDSaKBsvx6wwq
	 KVRWo37zJgij2YYLck8aT0g8yTUhlqTY/f4NsjjR9A+lcT50y9ahOhohqJnq0+UnrMFWP
	 agUOgbBWfLX07aiN6UCKBt+GlZjvhXQLpwSUJYfdGSRxeiYHJL0UbXQxO9wSTvImvDzgR
	 iXFxmEirfmFMvgP6Cmibn28+lAPwyvMuihCdAVftyZnS1/NR16GpgjFt2KTDchKMshA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hkZPXfxX;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447BA606A333
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 19:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447BA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hkZPXfxX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796499135; x=1828035135;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1HWT0GAwcP9Ppgn3FSh8hD4/Bn17r7xfeLBjAuZ2qfY=;
  b=hkZPXfxXHUQaQOPOJt7lLIogJg89hQpDUCAwRQTcbKP5Nm6L1mTWpD4f
   0s4kmfFBSP4572DS61gzO57pnN7iGE0vj1m/xUAMAZbVq5nhhp8ttdew9
   rZIIiFnztPYjzJV/qJYsQxwiBp0gB34Xj/Dl60nDb2+ZtKSX/WrLYDGxT
   yZJBGzCGB2VBNynGItrRHGPH9NRkImE47AN0fBavpoCTovY3IA/ccGQIB
   /qv8QG1YJ0/3HDTD+F+ubhgmnnI5kUVfyAOtHz2zd1Dt+hv7U6ZCZhTmc
   cHDXO/HclWe3i4Wntk9dWfqYKJ0QUCZLwNrtpdkZ4ThgNpoto0tIeLsR+
   w==;
X-CSE-ConnectionGUID: xyZu9SVHTUCPqLw/Iqad7Q==
X-CSE-MsgGUID: Bk/Dg7t0R7OVu/nmVX0UvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5466650"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5466650"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:14 -0800
X-CSE-ConnectionGUID: C3BCwWDAS669SAFRJqgoyQ==
X-CSE-MsgGUID: 3xiY4A0CSPaJZ3MJEm2dAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14904020"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:32:13 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 03/15] wifi: iwlwifi: mld: remove TSF_OVERLOAD flag usage
Date: Sat,  5 Dec 2026 21:33:49 +0200
Message-Id: <20261205213217.8bbdedcc87e0.I9436adc811230c6bc55fca99900a97398c218121@changeid>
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

The IWL_RX_MPDU_PHY_TSF_OVERLOAD was used to flag whether the TSF is
included in the RX MPDU descriptor. However, its always set when in
monitor mode and otherwise it is not set. If set, the PHY data is
encoded in those bits. The driver knows how the hardware is configured
and the bit can be removed then.

Fixes: 92e87cee465c ("wifi: iwlwifi: mld: update to new sniffer API")
Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/fw/api/rx.h    | 22 ++++++++++++-------
 drivers/net/wireless/intel/iwlwifi/mld/rx.c   |  2 +-
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
index 5dc714164349..b2cea36c3213 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/rx.h
@@ -271,6 +271,10 @@ enum iwl_rx_mpdu_phy_info {
 	IWL_RX_MPDU_PHY_SHORT_PREAMBLE	= BIT(7),
 	/* short preamble is only for CCK, for non-CCK overridden by this */
 	IWL_RX_MPDU_PHY_NCCK_ADDTL_NTFY	= BIT(7),
+	/*
+	 * Reserved if the FW supports PHY_AIR_SNIFFER_NOTIF,
+	 * otherwise always set in monitor mode and never in non-monitor mode.
+	 */
 	IWL_RX_MPDU_PHY_TSF_OVERLOAD	= BIT(8),
 };
 
@@ -620,8 +624,9 @@ struct iwl_rx_mpdu_desc_v3 {
 	union {
 		/**
 		 * @tsf_on_air_rise:
-		 * TSF value on air rise (INA), only valid if
-		 * %IWL_RX_MPDU_PHY_TSF_OVERLOAD isn't set
+		 * TSF value on air rise (INA), valid when not in monitor mode.
+		 * Some FW versions will set %IWL_RX_MPDU_PHY_TSF_OVERLOAD when
+		 * it is not valid.
 		 */
 		__le64 tsf_on_air_rise;
 
@@ -631,18 +636,19 @@ struct iwl_rx_mpdu_desc_v3 {
 			 */
 			__le32 phy_data0;
 			/**
-			 * @phy_data1: valid only if
-			 * %IWL_RX_MPDU_PHY_TSF_OVERLOAD is set,
-			 * see &enum iwl_rx_phy_data1.
+			 * @phy_data1: valid only if in sniffer mode, and
+			 * @tsf_on_air_rise is not reported,
+			 * see &enum iwl_rx_phy_common_data1 or
+			 *     &enum iwl_rx_phy_he_data1 or
+			 *     &enum iwl_rx_phy_eht_data1.
 			 */
 			__le32 phy_data1;
 		};
 	};
 	/* DW16 */
 	/**
-	 * @phy_data5: valid only if
-	 * %IWL_RX_MPDU_PHY_TSF_OVERLOAD is set,
-	 * see &enum iwl_rx_phy_data5.
+	 * @phy_data5: valid only if in sniffer mode, and @tsf_on_air_rise is
+	 * not reported, see &enum iwl_rx_phy_data5.
 	 */
 	__le32 phy_data5;
 	/* DW17 */
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 70bc766bb2ff..69867c10a7b1 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -2707,7 +2707,7 @@ void iwl_mld_rx_mpdu(struct iwl_mld *mld, struct napi_struct *napi,
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
 	}
 
-	if (likely(!(phy_data.phy_info & IWL_RX_MPDU_PHY_TSF_OVERLOAD))) {
+	if (likely(!mld->monitor.on)) {
 		rx_status->mactime =
 			le64_to_cpu(mpdu_desc->v3.tsf_on_air_rise);
 
-- 
2.34.1

