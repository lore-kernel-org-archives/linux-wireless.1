Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673072;
	b=ds5EnQGBx9o4tcyuWJhe/JycmxaucB/m/4Kc8yGZ6sqffHS0HmoT71J2PXUZG0cg94X9
	 aake7UQjGHfQkqn+gtSZKYZqdh3duY0u38RNwkDZ6Ba0AlKLQqCn6hruHaalOAvuvP0ZH
	 Tl70rlsg0pSBMmooabHrf5CesN7TKSLC21jaU6pVpi0v7KIyvg+lmxil+/QXDZGTLDjwU
	 4q2xoCgNshNpNLHi1G5UlULj5JGuxn/IDyy9bgQVmDSWBJXY5iOIDMDHMKu/97nNIgxb2
	 hX8WV2G0q8rpYnHE12ujnQbzbFTNKs16O1wxzdd/tG/G1W3XVcie0ggyXngGwQzmqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=gtr9N/sQLyfc3YRj9o4cTOi2aAbJ5IrG0OUoUuJZsZU=;
	b=RrG+LlqaBSafrYWTq9iHT4IMbAURfEpf5qdgwWDvVYVXTQdaAicJK2yhUsJVpeL74o6+
	 qS6FcF+QD4wApmeCUSjrCPHezwcZuwrE3wvtiOOqBtuXuysGdLJopM41C0ZgNn3Wey/IM
	 JppaeoOhCUmmuFCFhBoY/wgudsiFodIpGYIpJKMwQlVuNTFsQf6M0RDBgmbqsijkNv6OW
	 4H/6nN2WDs37lLC5S/A7ecXMH6DnWIMl2vQcv4QbiDsV3vhnKE9eXgfhSv/+khJOaSrun
	 WDc5ujcVeRukDSDsz4pJ2Vmop70kDjwAaOKga2S341zP1/hCKaK0t/3yhETLZbXZ4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQwl4DEw;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3532606A696
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3532606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GQwl4DEw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673071; x=1828209071;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gtr9N/sQLyfc3YRj9o4cTOi2aAbJ5IrG0OUoUuJZsZU=;
  b=GQwl4DEw/ltUlq0yF9AjC+8EhhupK9C2Fe3shxTE0Akhe6HgdmYulSxX
   fMYuPAPAFO6yEQE3klHcguoUR2RcahTl8K0UGIo4zCKvmt4vT47TlzS1E
   +bQNKxkMgHPl1NLfb7rR9vAI4RmqV6USC1/NiehVH2VB3q6+3g4flNZj5
   0TOXJ89M4RGaVqIxmjRCUuxsWFswGTGa55L/u/Afr8OxIRi3Ri/eXuI8D
   K6LRY2UNfNnTmwZmjD3dcpfoz3y/Hn2TjKWMcqJBmtd1rfsVcL4Ku4dPD
   sKtcZOjuB4w/ozlWyd3h14dn7fM1LqjT7n7emyZDmiOe93fMKu/BkdAgx
   w==;
X-CSE-ConnectionGUID: eNzpVtwbRCuMs24wKQKQ+g==
X-CSE-MsgGUID: 6PAdrmKNSJ6PLUsQ9Cernw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605488"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605488"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:51:09 -0800
X-CSE-ConnectionGUID: mujJ+vZDT9Orus+JxATEWA==
X-CSE-MsgGUID: FkdLIlKHRI2mrllmd/W3YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240252"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:01 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Benjamin Berg <benjamin.berg@intel.com>
Subject: [PATCH iwlwifi-next 14/15] wifi: iwlwifi: mld: report UHR user information without data
Date: Mon,  7 Dec 2026 21:51:32 +0200
Message-Id: <20261207214940.6a8fb5a14537.I704a32bff04d67c483cee38d1094cd9574ec4317@changeid>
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

The user information can be exported even when no data was received. The
hardware will set the CRC OK bit in that case, and the 2x LDPC
information can be retrieved directly from the phy notification.

Continue reporting user information for trigger based frames in case
data was captured. While the information does not technically exist on
the air, it is known from the trigger and was used to RX the frame.

Signed-off-by: Benjamin Berg <benjamin.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/rx.c | 52 +++++++++++++++++----
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/rx.c b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
index 254da222a3c1..646637e7bd1e 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/rx.c
@@ -1770,7 +1770,8 @@ static void iwl_mld_decode_uhr_non_tb(struct iwl_mld_rx_phy_data *phy_data,
 						   OFDM_RX_FRAME_UHR_STA_RU),
 				     true);
 
-	if (!phy_data->with_data)
+	if (!le32_get_bits(phy_data->ntfy->sigs.uhr.b2,
+			   OFDM_RX_FRAME_UHR_USER_FIELD_CRC_OK))
 		return;
 
 	uhr->user[0].known |= cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_STA_ID);
@@ -1857,6 +1858,7 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 	u32 rate_n_flags = phy_data->rate_n_flags;
 	u32 he_type = rate_n_flags & RATE_MCS_HE_TYPE_MSK;
 	struct ieee80211_radiotap_uhr *uhr;
+	bool has_user_info;
 	size_t uhr_len;
 
 	if (he_type == RATE_MCS_HE_TYPE_UHR_ELR) {
@@ -1864,8 +1866,13 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 		return;
 	}
 
-	/* space for one user_info if we captured data */
-	uhr_len = struct_size(uhr, user, (phy_data->with_data ? 1 : 0));
+	/* space for one user_info if valid or data was captured */
+	has_user_info =
+		(he_type != RATE_MCS_HE_TYPE_TRIG) &&
+		le32_get_bits(phy_data->ntfy->sigs.uhr.b2,
+			      OFDM_RX_FRAME_UHR_USER_FIELD_CRC_OK);
+	uhr_len = struct_size(uhr, user,
+			      (phy_data->with_data || has_user_info ? 1 : 0));
 
 	uhr = iwl_mld_radiotap_put_tlv(skb, IEEE80211_RADIOTAP_UHR, uhr_len);
 
@@ -1874,14 +1881,17 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 						      RATE_MCS_HE_GI_LTF_MSK),
 					 IEEE80211_RADIOTAP_UHR_DATA0_GI_LTF_SIZE);
 
-	if (phy_data->with_data) {
+	if (has_user_info) {
 		uhr->user[0].known |=
 			cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_MCS |
 				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_NSS |
 				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_BF |
 				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_2X_LDPC |
-				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_CODING |
-				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_USER_CAPTURED);
+				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_CODING);
+
+		if (phy_data->with_data)
+			uhr->user[0].known |=
+				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_USER_CAPTURED);
 
 		uhr->user[0].info |=
 			le32_encode_bits(u32_get_bits(rate_n_flags,
@@ -1892,14 +1902,38 @@ static void iwl_mld_decode_uhr_phy_data(struct iwl_mld_rx_phy_data *phy_data,
 						      RATE_MCS_NSS_MSK),
 					 IEEE80211_RADIOTAP_UHR_USER_INFO_NSS);
 
-		if (phy_data->phy_info & IWL_RX_MPDU_PHY_2X_LDPC)
-			uhr->user[0].info |=
-				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_2X_LDPC);
+		uhr->user[0].info |=
+			LE32_DEC_ENC(phy_data->ntfy->sigs.uhr.b2,
+				     OFDM_RX_FRAME_UHR_2XLDPC,
+				     IEEE80211_RADIOTAP_UHR_USER_INFO_2X_LDPC);
 
 		if (rate_n_flags & RATE_MCS_BF_MSK)
 			uhr->user[0].info |=
 				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_BF);
 
+		if (rate_n_flags & RATE_MCS_LDPC_MSK)
+			uhr->user[0].info |=
+				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_CODING);
+	} else if (phy_data->with_data) {
+		/*
+		 * This will be a TB based frame, which we are sniffing based
+		 * on the trigger information.
+		 */
+		uhr->user[0].known |=
+			cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_KNOWN_MCS |
+				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_2X_LDPC |
+				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_CODING |
+				    IEEE80211_RADIOTAP_UHR_USER_KNOWN_USER_CAPTURED);
+
+		uhr->user[0].info |=
+			le32_encode_bits(u32_get_bits(rate_n_flags,
+						      RATE_MCS_CODE_MSK),
+					 IEEE80211_RADIOTAP_UHR_USER_INFO_MCS);
+
+		if (phy_data->phy_info & IWL_RX_MPDU_PHY_2X_LDPC)
+			uhr->user[0].info |=
+				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_2X_LDPC);
+
 		if (rate_n_flags & RATE_MCS_LDPC_MSK)
 			uhr->user[0].info |=
 				cpu_to_le32(IEEE80211_RADIOTAP_UHR_USER_INFO_CODING);
-- 
2.34.1

