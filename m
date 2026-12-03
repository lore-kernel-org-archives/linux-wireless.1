Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290573;
	b=k8Z+IsZSfAx+dBJSH2aBpvJ9arT/3Y0p11HGauv2THtjpE1vmRIvRVeTM8xk+wnNzZDD
	 6yzP5qgaHjdEyGMmUTB9Dgrg7SGwL8xqG1zOPS8H02f7Eyx4Ofim/LSuON1q2xVIaMgb+
	 HNcvhODj0rYkT7y1Ogfgx3b56o2ICVqt8uC7EHzhZDW6plcEHyCY5IXVxpbyOca9yNXSH
	 NOpAXQaQm/s5fVkit1kyCVrVu7BlYQG1UgS4tlQ4JM/p/oZfu1HMqUSFCcoYmW5mQDRnK
	 fkYTuKb1rblO5wdwPThFAZFchHlBWRDWsqwM8eMQz98ZBzSmpnF3pquT+eKLYqtoVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290573;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UKRlu6ThMTGus+9snDhP+vF5QpcygL6voOCD3fVSjiw=;
	b=Rth85vXYNUM2QktzNKNbQFTkn7G1qq+fsyK+/F6Us2w/bW502JLYZyOdN1Csj6WfqLVA
	 10B8+Q4GSsYk8T/rdz4Rz3AgTFTE4m910ppIg1RDU0tm2NHB9GvUM1Lydb8x6BzrjTL4C
	 WxVAF4AjVy+ifk46M9OGtUQOHj5K7gt2b+0RDUVblCcHvO+GycEXrdjjlykVue/8sH9f6
	 WlsddTbzq/CKjDuolJ34SASUsIdQVkSy9RwiVvNXfxq5lNODxNpJvf8EJX5wxpAsgVVNr
	 H1tweLSby2ACGnPslts2nXSZS+0odhPTDGw6ozYvOaxwPmiO5G1GyMl+L4nOVtp9dsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XKvEloG2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D686A606A32F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D686A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XKvEloG2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796290573; x=1827826573;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UKRlu6ThMTGus+9snDhP+vF5QpcygL6voOCD3fVSjiw=;
  b=XKvEloG2E3VxdImCqFWT8Xz6SBz5nrKXjFolculEMiWQAjHBPKPdcUje
   JKbQNy2wWB3K0F8e1OaMgqXRExh+/2KtYoxpKpXyCNt3QoWYP9iPo0SZM
   jvDAl+AI7f3ZYM4VAwQNMtW4PTvNV0aQMmu8K5URcITH4haWUElSa/jHj
   yrvgme/DxW1lwAe90uohKr7x9dt3Ya32BsNK95XY2VO+EozsB9u68siyd
   lo+RxO1CJcE2KvfW7JJaTq46oHyyNK9/+JMihb184CHLO2kAWQTTRfVKL
   ZqDNfHoYZE0Q7bS+bpjyr1aPSLiJHgX0Pj1DCT+49YeEAO84F16vAtx0m
   A==;
X-CSE-ConnectionGUID: kmtl9WAeQsW/jOTDzpB2lw==
X-CSE-MsgGUID: 1SBw7MqdTYOaTOSOSYcfXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5131974"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5131974"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:35:54 -0800
X-CSE-ConnectionGUID: uKhvoYyPQV2kPZ6nU2F3SQ==
X-CSE-MsgGUID: lnSYyP9NS7eASxvJeRECiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13796007"
Received: from weis0041.iil.intel.com ([10.12.217.187])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 01:35:53 -0800
From: Ilan Peer <ilan.peer@intel.com>
To: linux-wireless@vger.kernel.org
Cc: Ilan Peer <ilan.peer@intel.com>
Subject: [PATCH 2/2] wifi: mac80211: support EPP peer indication in FT authentication
Date: Thu,  3 Dec 2026 11:34:08 +0200
Message-ID: <20261203093408.1545010-2-ilan.peer@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203093408.1545010-1-ilan.peer@intel.com>
References: <20261203093408.1545010-1-ilan.peer@intel.com>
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

Mark the AP station as an EPP peer when requested. This is needed
in FT authentication in case the following reassociation is encrypted.

Signed-off-by: Ilan Peer <ilan.peer@intel.com>
---
 net/mac80211/ieee80211_i.h | 1 +
 net/mac80211/mlme.c        | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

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

