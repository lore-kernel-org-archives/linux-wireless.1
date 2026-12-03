Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329595;
	b=PZ8Zgelv6w0ioExoeaDZhi3tNfda22DtY1TLT5aGKkR0WjFm4BP1CyMP3wAATv0ixULU
	 kBGfCZFXUEAnUfNb/ityOxPi19F76sdMwvE7BRK8AZC5vHEG/LO1rNUmvETYPG9cl5Fkl
	 N3c1EMfytgVCgETVTt5V5MYIzayFIx5seSHTnA9hXsRnnoQyTyKGCQ0/mjuWG7WXe1o/S
	 wJdm1g2kpcctRRlnA8nidqEO3uIfGK98Lig7i9xac2EhojHpcx3UQI6syKhJWkekep6wD
	 +mS2S7eNnEM68DfmauWeOeR/NZFjW0g5BocuKukoZyV+wxniuQcwS45D6kV5+mnDlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=XajEo2gp1k9emfWcWDzcvtjbwu/JaUaJKlUvvxPm28I=;
	b=kfz3WStzPSjfxN1jiP2xSkX72XLOG/PIQgZxHS1m63gmNpZQ4kpUWh2qg/yxMPL4AYB2
	 kqlBOVm1RTPMv6J1Yh2zi5WFTz69y39Yw7pFB2evi52eSR56YwFVo/2yk6AWrWSJeEJtO
	 gRIc4FXeSjVDHZkEu1OdeaaFG7wloQ2ENVu4UJ/GSTzZTNAZfk0v8EVXZ4OKHXKQ1t6T5
	 Er648v2/DqqVIaWtM9/eBChlEHRKhg6fbI9Hk5MNGtBrZ3O3AJ6J8lKIiDB2MDQPIjHyU
	 VoryEn3bf9st8FY+qDzqkVeHPZJJFmorv1ksVMygueQ6+nEeQA5U+HM46v8NdBWD4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GT9OQVew;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F36606A682
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F36606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GT9OQVew
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329595; x=1827865595;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XajEo2gp1k9emfWcWDzcvtjbwu/JaUaJKlUvvxPm28I=;
  b=GT9OQVew5H3HsKQvqzs7BTTQ4WpMjX9pbyXA8b8+mNy/5tVjVb2OiXE+
   bzMdpMw77bE7GsmowMRzyrN1ZMjKhHOMxu0VHQqkpUYyA8QFkr48RTYMl
   xlPU6XihWFaKyLeoDVahqpwHJ8Ac1Gb2ucmQSGHIBnOtmyaIv2r309vg5
   RD6d/xrRkJxthJfJ/U8gtT6UTHfIIQJGa7KCji6CK7VuavaMO1NXTaoS9
   tfYreOGCGSf2DIJY2TVzrJZijpIK4D6MntvIjBvVpcA1R87+Yboio6J7c
   Uj2iveVul3qYQJQkbp5rMbWksNiUAuZYG+zfa9EpnDjsuoZNfCjzokWPc
   Q==;
X-CSE-ConnectionGUID: GXqEmO5+TPe5ZTvqmqc0Pg==
X-CSE-MsgGUID: aC8VJLoWQhy2oSFA0oFBsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5160161"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5160161"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:35 -0800
X-CSE-ConnectionGUID: 6JhLiumYTPSOm+MA1TYyuQ==
X-CSE-MsgGUID: 9NeV6yqwQEqzFYQXUqQO4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15554637"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:26:34 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH iwlwifi-next 08/15] wifi: iwlwifi: enable 2x LDPC TX support
Date: Thu,  3 Dec 2026 22:28:07 +0200
Message-Id: <20261203222627.1654aa12e01d.I3b125996cac6a1775521028afbbba1ba6697a06a@changeid>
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

The hardware supports 2x LDPC on TX, enable the feature
bit and tell the firmware if the peer supports it.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c | 6 ++++--
 drivers/net/wireless/intel/iwlwifi/mld/sta.c       | 5 +++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
index 5745a5236974..fc5b6ce86d0b 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c
@@ -710,7 +710,8 @@ static const struct ieee80211_sband_iftype_data iwl_iftype_cap[] = {
 			/* Note: asymmetry is fixed later */
 			.phy.cap = cpu_to_le32(IEEE80211_UHR_PHY_CAP_ELR_RX |
 					       IEEE80211_UHR_PHY_CAP_ELR_TX |
-					       IEEE80211_UHR_PHY_CAP_2XLDPC_RX),
+					       IEEE80211_UHR_PHY_CAP_2XLDPC_RX |
+					       IEEE80211_UHR_PHY_CAP_2XLDPC_TX),
 			.mac.mac_cap = {
 				[0] = IEEE80211_UHR_MAC_CAP0_NPCA_SUPP |
 				      IEEE80211_UHR_MAC_CAP0_DPS_SUPP,
@@ -821,7 +822,8 @@ static const struct ieee80211_sband_iftype_data iwl_iftype_cap[] = {
 			/* Note: asymmetry is fixed later */
 			.phy.cap = cpu_to_le32(IEEE80211_UHR_PHY_CAP_ELR_RX |
 					       IEEE80211_UHR_PHY_CAP_ELR_TX |
-					       IEEE80211_UHR_PHY_CAP_2XLDPC_RX),
+					       IEEE80211_UHR_PHY_CAP_2XLDPC_RX |
+					       IEEE80211_UHR_PHY_CAP_2XLDPC_TX),
 		},
 	},
 };
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 167a96f80e98..551ad7895797 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -588,6 +588,11 @@ int iwl_mld_add_modify_sta_cmd(struct iwl_mld *mld,
 			cmd.ack_enabled = cpu_to_le32(1);
 	}
 
+	if (link_sta->uhr_cap.has_uhr &&
+	    le32_get_bits(link_sta->uhr_cap.phy.cap,
+			  IEEE80211_UHR_PHY_CAP_2XLDPC_RX))
+		cmd.use_ldpc_x2_cw = 1;
+
 	if (mld_sta->sta_type == STATION_TYPE_NAN_PEER_NDI) {
 		struct ieee80211_sta *nmi_sta =
 			wiphy_dereference(mld->wiphy, sta->nmi);
-- 
2.34.1

