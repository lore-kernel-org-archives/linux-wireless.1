Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673055;
	b=VhhX7U6fSBvEUhKMs9Awnt7EB5iNj88VNLyW+jAvuxMXgUzkOPhLHVqeRE/bV1Bojqsh
	 CDbyRLvOD/H8fcDFYoNs57+eEP4DDef4fvU5W/vv+QinVw8vC1F7LaPk+sraSkHh5J7el
	 SwxmPeJUMm2HVa82MD7o/g2N31DVotiF+uNJR9/CiT34fyy/efQTsZbANkKDNZLQL1zhZ
	 n40ADtjzhgkEu7tDCxoOSvyXlGl1cB8pxdKTrQPOZfbi6zrx5qwB3WPdoSwKQzIAKKa5L
	 hzBq8CuwGWm/t32GDPxE/EcFxrdtMVZVehVrDlTXS3Yyg1RNOZ8vNqJY2LRPSYMfP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=yKoNJ95ZLkmUQ140E+As7Hx3YtK6LRBI+TdiCgf4+ZI=;
	b=LKe0l4Rz/kfYlgRr6Dtdle4Yhi6V+LwETcZEnkM9EptQb6lRMLJiy4pHRRfoaFqcB6Ig
	 zffXSUnbflEmuMLxb23UJLxSSfSOH7SIOrtcruJAHpLWFntYjkFHuD3cr3JTUaSL7mGhL
	 XQ9IQOMoUiJIIQ29Aj/T0BnCQ96yELMLRTK/B+/0Js16eo7jD2aIvL6fI6joi9K/RLuHp
	 j+TyKt7S9o1ZD8ozMvbzFKArTYOp7E+5SfzPWK9jGOq4z8yfXGHOxeOyEVQrb3+ExX5AV
	 dmR9RaRnmWSqNSwKVIuE8IG5x9B2jGjbOuyDtdBryEGvHxI3ECweZpQxNMEdQew2koQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PXqLLU9q;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FB4606A33A
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FB4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PXqLLU9q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673056; x=1828209056;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yKoNJ95ZLkmUQ140E+As7Hx3YtK6LRBI+TdiCgf4+ZI=;
  b=PXqLLU9qFPh12eEpfZsf9NP49IF2fd0smy3BdLd/dMoaC4nIQi0PKIPJ
   AsDclJkAr+jl4my4Lz6eue8bWn36NxOmkEpVD/I/rLzu0fBYtO+gsAdMI
   K/qyzWgtWEsq2x0GbJaoxvaRULzG54RueNA46dfmISJLw6nQX2hsrkWGB
   EWDwzpjtnAsfnGLHUOgneomDDsGx75I4O+/X6WVocwUuY5J6x53I3l2As
   /9BLLrZ+5ccg61olTlaxYyuBK/sbkkR1+8vN7lfW+7QOE0d7HfJGE1tfN
   77DqxrsO4m+Oxk163XTxnF2kxgM72mfj2B/VX+VC2hSqiVSjZv94Rje9c
   g==;
X-CSE-ConnectionGUID: rzb36m1XTbGhO6Oug18uiw==
X-CSE-MsgGUID: 0CYMEmpvTYKdHkqpkt4IJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605466"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605466"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: 30fyWiXJTQ6ZhdKbQj8UVA==
X-CSE-MsgGUID: W3mulCMZRXqAxJdR4yKEhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240221"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:46 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 04/15] wifi: iwlwifi: mld: stop supporting STATISTICS_OPER_NOTIF version 3
Date: Mon,  7 Dec 2026 21:51:22 +0200
Message-Id: <20261207214940.1749a1a4aab0.Icfa788b235e0763c55c6ad60a391f67f9dc4a699@changeid>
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

The oldest firmware core supported by devices that use the iwlmld op
mode is now core107, which uses version 4 of STATISTICS_OPER_NOTIF.
No supported firmware uses version 3 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 .../net/wireless/intel/iwlwifi/mld/notif.c    |  1 -
 .../net/wireless/intel/iwlwifi/mld/stats.c    | 33 +++----------------
 2 files changed, 4 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/notif.c b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
index 74043bfd867e..4647525f13b8 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/notif.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/notif.c
@@ -329,7 +329,6 @@ CMD_VERSIONS(probe_resp_data_notif,
 CMD_VERSIONS(datapath_monitor_notif,
 	     CMD_VER_ENTRY(1, iwl_datapath_monitor_notif))
 CMD_VERSIONS(stats_oper_notif,
-	     CMD_VER_ENTRY(3, iwl_system_statistics_notif_oper_v3)
 	     CMD_VER_ENTRY(4, iwl_system_statistics_notif_oper_v4)
 	     CMD_VER_ENTRY(5, iwl_system_statistics_notif_oper))
 CMD_VERSIONS(stats_oper_part1_notif,
diff --git a/drivers/net/wireless/intel/iwlwifi/mld/stats.c b/drivers/net/wireless/intel/iwlwifi/mld/stats.c
index 3b6cd4f382f6..47fefcc37ccc 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/stats.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/stats.c
@@ -44,18 +44,14 @@ iwl_mld_fill_stats_from_oper_notif(struct iwl_mld *mld,
 	struct ieee80211_link_sta *link_sta;
 	struct iwl_mld_link_sta *mld_link_sta;
 	u8 notif_ver = iwl_fw_lookup_notif_ver(mld->fw, STATISTICS_GROUP,
-					       STATISTICS_OPER_NOTIF, 3);
+					       STATISTICS_OPER_NOTIF, 0);
 
 	if (notif_ver >= 5) {
 		const struct iwl_system_statistics_notif_oper *notif =
 			(void *)&pkt->data;
 		per_sta = &notif->per_sta[fw_sta_id];
-	} else if (notif_ver == 4) {
-		const struct iwl_system_statistics_notif_oper_v4 *notif =
-			(void *)&pkt->data;
-		per_sta = &notif->per_sta[fw_sta_id];
 	} else {
-		const struct iwl_system_statistics_notif_oper_v3 *notif =
+		const struct iwl_system_statistics_notif_oper_v4 *notif =
 			(void *)&pkt->data;
 		per_sta = &notif->per_sta[fw_sta_id];
 	}
@@ -587,34 +583,13 @@ void iwl_mld_handle_stats_oper_notif(struct iwl_mld *mld,
 	const struct iwl_system_statistics_notif_oper *notif =
 		(void *)&pkt->data;
 	u8 notif_ver = iwl_fw_lookup_notif_ver(mld->fw, STATISTICS_GROUP,
-					       STATISTICS_OPER_NOTIF, 3);
+					       STATISTICS_OPER_NOTIF, 0);
 
 	BUILD_BUG_ON(ARRAY_SIZE(notif->per_sta) != IWL_STATION_COUNT_MAX);
 	BUILD_BUG_ON(ARRAY_SIZE(notif->per_link) <
 		     ARRAY_SIZE(mld->fw_id_to_bss_conf));
 
-	if (notif_ver == 3) {
-		const struct iwl_system_statistics_notif_oper_v3 *stats =
-			(void *)&pkt->data;
-		_notif = kzalloc_obj(*_notif);
-
-		if (!_notif)
-			return;
-
-		_notif->time_stamp = stats->time_stamp;
-		for (int i = 0; i < ARRAY_SIZE(_notif->per_link); i++)
-			_notif->per_link[i] = stats->per_link[i];
-
-		BUILD_BUG_ON(sizeof(_notif->per_phy[0]) <
-			     sizeof(stats->per_phy[0]));
-		for (int i = 0; i < ARRAY_SIZE(_notif->per_phy); i++)
-			memcpy(&_notif->per_phy[i], &stats->per_phy[i],
-			       sizeof(stats->per_phy[i]));
-		for (int i = 0; i < ARRAY_SIZE(_notif->per_sta); i++)
-			_notif->per_sta[i] = stats->per_sta[i];
-
-		notif = _notif;
-	} else if (notif_ver == 4) {
+	if (notif_ver == 4) {
 		const struct iwl_system_statistics_notif_oper_v4 *stats =
 			(void *)&pkt->data;
 		_notif = kzalloc_obj(*_notif);
-- 
2.34.1

