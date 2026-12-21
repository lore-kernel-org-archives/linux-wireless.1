Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862548;
	b=sEMc6PHN14ceIlTQTCl9QCxqe5QPKWi2yV39K2X5kL0VJs+zDmjEgTgX0DVq436vlFNF
	 esXGuUseL8Xaf4rhUJxgDLwA+gWmVi+7/sCRrOa5T91MQWyuIWrDlZcAfsbWFvMdSrC1B
	 yL4VNtY2VgzQ3eAFhjCc5raBbW2rgO2vc3xAGshb5RETC1P5limngKcNrFUQ038Y165y9
	 zjEfjrjtm4AE2pq/pmnWnwnW2Wkk+dGHzXuLvnNNf0hXVPxMhK/5F+D1QRy77WEOO3en8
	 PQLXI4DTvxhw+NzZmIuC8YMs0vbKKkDIa0/YnVAjpNGsMl/0WBFdTaMlaubRjUrqHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fw/zWbQfUDUTql+eg1nXlJw2IJ/rA/Z0i3EjiIvIs48=;
	b=aPmdG2pqfa3s/CUG77ovSWpBrSRTCrQVzq4foKg8lRMJspuMXib2HSGXYTJ7RQdbsGnN
	 sVlEZAkif0RYp/7y71Md9/vxxckRcI/TgY1UEc5dP8YmztVPseWAldoNPPwRWb6YJBdqa
	 l/uqQXhLUoVR5ctTGm/AkHnYxBWb3bAq3ukdhT5zIzDUIf2003F9RAl5nSvzyxJTMFG66
	 +ZNTOcjXVlZVwTZf8BuWnz3djRegpxOS/xVpaoO/0qEdr5w3DotC5f8eV9F2xrRIV54oL
	 LOkE0eRqTnN4dUngNoY8MoZBVWNVU02l7OpMFzzTiDQDgXoKRe5IrO+uFbpbLFXy5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RozY0lWa;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A58606A334
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 14:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A58606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RozY0lWa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862548; x=1829398548;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=A6jVbwNy8AbokjS8tcnu1ZH/lWz2nxoYNzCGug7hJ3I=;
  b=RozY0lWatBV+0oNLIej0OFC26XFEWSfxykz3e2/xX8sG+93baaB2zG+X
   koi+4jKFVhArttMxP8qqdCb+3uXR80K6CjBhSCtUXep8gMaVpqdIfRUec
   g7vOwurEs8Cyc1Iqcv1tKEy23JHDzIwTcA5MyebBL6n0hErurrh13OaAO
   Z8qsLjBvU4InqcpDtKEvxed2AZS9PBaB6AHtY9+aasIOEI8yb5wudO3d5
   sS+aS8wSLEYiiJCCaubRGFv24L8+7IyDEqyruqz0fr5orUxpQ6YtVkrX4
   XPQi0aodg7IbRaqJ20IZAupCVimG7IKKyG0XPlWNohaP71WXgXsPDx29M
   Q==;
X-CSE-ConnectionGUID: A6O6sbirR72gEKOHOBZ7yw==
X-CSE-MsgGUID: L+K4nGdKS9eMgpeF5iptJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="962086"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="962086"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:15:48 -0800
X-CSE-ConnectionGUID: WTl2wx/OQBSrK7eTq3FdEQ==
X-CSE-MsgGUID: nwWRpQWuRRqzpTvaUYlf7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18905262"
Received: from weis0041.iil.intel.com ([10.12.217.187])
  by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 06:15:46 -0800
From: Ilan Peer <ilan.peer@intel.com>
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	Ilan Peer <ilan.peer@intel.com>
Subject: [PATCH v2 2/2] wifi: mac80211: support EPP peer indication in FT authentication
Date: Mon, 21 Dec 2026 16:13:28 +0200
Message-ID: <20261221141328.1316558-2-ilan.peer@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221141328.1316558-1-ilan.peer@intel.com>
References: <20261221141328.1316558-1-ilan.peer@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Mark the AP station as an EPP peer when requested in FT
authentication, as the following reassociation is encrypted.

Advertise NL80211_EXT_FEATURE_FT_AUTH_EPP if the driver supports
NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION.

Signed-off-by: Ilan Peer <ilan.peer@intel.com>
---
v2:
- Advertise NL80211_EXT_FEATURE_FT_AUTH_EPP if the driver supports
  NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION.
---
 net/mac80211/ieee80211_i.h | 1 +
 net/mac80211/main.c        | 9 ++++++---
 net/mac80211/mlme.c        | 4 +++-
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e711733..5a4eecfaef20 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -451,6 +451,7 @@ struct ieee80211_mgd_auth_data {
 	bool done, waiting;
 	bool peer_confirmed;
 	bool timeout_started;
+	bool epp_peer;
 	int link_id;
 
 	u8 ap_addr[ETH_ALEN] __aligned(2);
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb8..8e2fa177e563 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1625,13 +1625,16 @@ int ieee80211_register_hw(struct ieee80211_hw *hw)
 	}
 
 	/*
-	 * mac80211 supports EPPKE, if the driver supports (Re)Association
-	 * frame encryption
+	 * mac80211 supports EPPKE and EPP with FT authentication, if the
+	 * driver supports (Re)Association frame encryption
 	 */
 	if (wiphy_ext_feature_isset(local->hw.wiphy,
-				    NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION))
+				    NL80211_EXT_FEATURE_ASSOC_FRAME_ENCRYPTION)) {
 		wiphy_ext_feature_set(local->hw.wiphy,
 				      NL80211_EXT_FEATURE_EPPKE);
+		wiphy_ext_feature_set(local->hw.wiphy,
+				      NL80211_EXT_FEATURE_FT_AUTH_EPP);
+	}
 
 	result = wiphy_register(local->hw.wiphy);
 	if (result < 0)
diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 4ea214e25056..d1055d7375ca 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -10237,7 +10237,8 @@ static int ieee80211_prep_connection(struct ieee80211_sub_if_data *sdata,
 
 		if (ifmgd->auth_data &&
 		    (ifmgd->auth_data->algorithm == WLAN_AUTH_EPPKE ||
-		     ifmgd->auth_data->algorithm == WLAN_AUTH_IEEE8021X))
+		     ifmgd->auth_data->algorithm == WLAN_AUTH_IEEE8021X ||
+		     ifmgd->auth_data->epp_peer))
 			new_sta->sta.epp_peer = true;
 
 		new_sta->sta.mlo = mlo;
@@ -10578,6 +10579,7 @@ int ieee80211_mgd_auth(struct ieee80211_sub_if_data *sdata,
 				      req->supported_selectors_len);
 
 	auth_data->algorithm = auth_alg;
+	auth_data->epp_peer = req->epp_peer;
 
 	/* try to authenticate/probe */
 
-- 
2.55.0

