Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673072;
	b=Te1huL6hqia4CgpK7BmE3aMaUUYpLP4tGSmHxoj0eJ7d3fRn4BU4yeh6g3ZQBnpml29R
	 ZjZRDKfYr8wd3Ue0SPY2dD8psNySZi55Dq6NCQRGSOH1IHrMoPz3vhAwr8/ajzNMI/6VL
	 oCbEJMGtmIi9ijk1m6TbaY1Rs3BfgFQbkENSCP7oqU3LbfK7mORwqJFeVarCa3Ml9dskU
	 unfrpTO0rAH5CujMnHLA7DaP7G/r3dGCac2gkojoZQuPe7kxHFCQ5s5DTH+oOcHM6m3fe
	 Uo4LbPwkrFInJhyMzTfQUsu0MObe6xccdDN0yq4bCam7uDHOQd9C7+kqhQVie3x6gjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=wlIqGk9StPeCDOuWdT21EOhMAj5AXMn11d1BcuWwfOg=;
	b=br2fMgkGS+2gP4QN3UyJ37bLSvS0ifng+8YxCl9dtq5drr5ZsF+KNo18C18d0khsFGpf
	 F39/W8coNXXHmnouGpin98Z8dmrLWlQrMQ9nTGGW3Wo2kvGVaHRPU1lhvRUOJCmV2/wyl
	 OxuYNs60GFDmY9XpnfiM8D9IP7e9Xcn/9PlISgvL8yTmpAEmhe6V/cVTb/U8s+oxbi8MB
	 f3kmkiY9s7iTeLAaxjV8BfmPfTPs2Bjon1xBiNJvYBBJzuMWXYf/WWg9ke/ZlXUssoceg
	 uyzmGH+JJV54NEDK7p2WZvvgKLrDQHBEIwO4YtRn+5lIG/GeJqNJBvxyEnXT4VuBnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJoE1TfX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E717606A695
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E717606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJoE1TfX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673071; x=1828209071;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wlIqGk9StPeCDOuWdT21EOhMAj5AXMn11d1BcuWwfOg=;
  b=aJoE1TfX0JZwjZoptYseQxhXPAShHMwJZrSZvdd5fxnTyqvtuJDx6B/G
   HREuPJkRpDiC4ppCBt8jnyxbWnVyUBfYtOlhh6IRyahzom+tl1U5JqMZW
   fD3ua9ft+KMh5dYec96WJ/qHmpRYe3fgwds7d559ykBZGJHUXxAOqho3S
   ebYn2RcOAuFRTKcKND+4tTXymWRne5l+UCpnhBKx4Iz0uHVp/QUndVcpV
   XJqBv8uUe/i3Fj5oalo9zBxbw6xmV4tGEcehxN3Pkli6LJ00CqoBO7Qmk
   u9MetwCKqK21scyoFxBlf1lXKRBsvWjm25nh+N9tb6H216HThr5xcs4Q5
   w==;
X-CSE-ConnectionGUID: m4EaLDcHSWe0GQcd9spN1A==
X-CSE-MsgGUID: lL9ekCDrTC6n2L255W5eNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605489"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605489"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:09 -0800
X-CSE-ConnectionGUID: agw5D8XQT/mxkLQLlSgoGw==
X-CSE-MsgGUID: 6sjSDP0xRmanFJXL9hwL1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240254"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:03 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 15/15] wifi: iwlwifi: mld: handle MU-MIMO UHR user info format
Date: Mon,  7 Dec 2026 21:51:33 +0200
Message-Id: <20261207214940.6d5546ae16f0.I3070b73fa8ec352d010802d424c0ad0af8a61abf@changeid>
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

In UHR, MU-MIMO and SU-MIMO frames have a different format. Use the
firmware bit on how the user information was decoded, and change the
information that is included in that case.

More specifically, the NSS and BF fields are not defined for MU-MIMO
while the Spatial Configuration field can be included.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 33 ++++++++++++++-------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 646637e7bd1e..f8116689b7c7 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -1884,8 +1884,6 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 	if (has_user_info) {
 		uhr->user[0].known |=
 			cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_MCS |
-				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_NSS |
-				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_BF |
 				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_2X_LDPC |
 				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_CODING);
 
@@ -1897,20 +1895,35 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 			le32_encode_bits(u32_get_bits(rate_n_flags,
 						      RATE_MCS_CODE_MSK),
 					 IEEE80211_RADIOTAP_UHR_USER_INFO_MCS);
-		uhr->user[0].info |=
-			le32_encode_bits(u32_get_bits(rate_n_flags,
-						      RATE_MCS_NSS_MSK),
-					 IEEE80211_RADIOTAP_UHR_USER_INFO_NSS);
+
+		if (le32_get_bits(phy_data->ntfy->sigs.uhr.b2,
+				  OFDM_RX_FRAME_UHR_IS_MU_MIMO_USER_FIELD)) {
+			uhr->user[0].known |=
+				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_SPATIAL_CONFIG);
+
+			uhr->user[0].info |=
+				LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b2,
+					     OFDM_RX_FRAME_UHR_SPATIAL_CONFIG,
+					     IEEE80211_RADIOTAP_UHR_USER_INFO_SPATIAL_CONFIG);
+		} else {
+			uhr->user[0].known |=
+				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_NSS |
+					    IEEE80211_RADIOTAP_UHR_USER_KNOWN_BF);
+
+			uhr->user[0].info |=
+				le32_encode_bits(u32_get_bits(rate_n_flags,
+							      RATE_MCS_NSS_MSK),
+						 IEEE80211_RADIOTAP_UHR_USER_INFO_NSS);
+			if (rate_n_flags & RATE_MCS_BF_MSK)
+				uhr->user[0].info |=
+					cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_BF);
+		}
 
 		uhr->user[0].info |=
 			LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b2,
 				     OFDM_RX_FRAME_UHR_2XLDPC,
 				     IEEE80211_RADIOTAP_UHR_USER_INFO_2X_LDPC);
 
-		if (rate_n_flags & RATE_MCS_BF_MSK)
-			uhr->user[0].info |=
-				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_BF);
-
 		if (rate_n_flags & RATE_MCS_LDPC_MSK)
 			uhr->user[0].info |=
 				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_CODING);
-- 
2.34.1

