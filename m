Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673054;
	b=HVbLjzNgqu8cNYr0qY7gY/snEoV5oSgbCui4y4NQn5WShHoJoGijaP4bLOP+FcUXgDyD
	 /qchJqkOBC4aE6eayGipMfByfWywstEaEH9HTqjRfCeY4M7DsQ8MdltJh0rDFnU5W2I9Y
	 dPc3ZdfCljCsKzPZC14Y/Bp75IvG6sCNJwglIMVRpwV0ktA1LBGRVzx71QBEO33lR75S6
	 sNEtES6O2OngefOpoxN/Sdss0/EkYzMNqEQB/JfwYOhBz24agPiH/gXDENI+a5LLHMvUV
	 4Rotj3DNf9FDQLGp+5txitpwDK7/6uQn0gikTLqkd9QULNEwlDwKuHTAOWZLY/5845g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673054;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=ZGNkZL2ywnyBb8DytN7xXjw7HH4Wmki6vCs7hILs9ZQ=;
	b=WLSjiQkUjXgtKOMBwKCTzhc8UQNv0N1pJ36U1lFwRxLpx519bZIp/MyTss5zvmX2J8nc
	 egLFbWQ+WGWLf5YgsNGlIpD0JFU2TpGn/e6Yp+I0IyIHvm1JXMxpBAsoskkx0WZO6AvNf
	 NpB3vXQ4r2RepgWneNAyXBmw5vRQbb54e21U2z8+ZqBgWNYdJZQFv9BCfBqlPZWJM8rDM
	 Gzn+yKNj5/hO5fpaRDfCvInYwqcvxOEnVUewBXP6br0LCV9JjTMcc1QTvRlglTozwBdJ1
	 ZPCES/o5P+ASh3T8mR5qU9L7PHh5SMc+vee+YF5RH/WorvOsdCkr7dZPibrnT2oUDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avaK3ZmN;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC4E606A32F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC4E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avaK3ZmN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673055; x=1828209055;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ZGNkZL2ywnyBb8DytN7xXjw7HH4Wmki6vCs7hILs9ZQ=;
  b=avaK3ZmNTmH+7n4ZOD7z1o7+gPMLieFIe+DVimcKiCB9ITtlV3vAzRFn
   q5LptwjWJ1pYPD+6ynWM+9FkhoX1CssM3w6UwNAGwfdOIKrIwXZhIAL32
   szLe1iNSU8Ss3oVQ0syMha3LXAj0vxuex7KTsdnsn8nDGoWXdvChGejKu
   rQQdc4Jl18vwq5gZgm5v1xauZutfW7R2fwbSCS7J+sGex02dAttRKM5EU
   ItrXxSvNiqoovadi/LdrCMUrpxiYYj+pPUOyZYqSYcVQ4Uw5DKEcA40yU
   BmntMcYPqX7fomNsYTgSmRoXIU/AEXHH4QhEtAymH0FoWQXq5tU8pmKT6
   w==;
X-CSE-ConnectionGUID: VjQMZfyWS9iWAqdzoRluCA==
X-CSE-MsgGUID: Clb/ONWhQPO9zRtR0BUPNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605463"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605463"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: YsyXtGyqRbiHPv8xaH5VHA==
X-CSE-MsgGUID: CnsMtdwMQQqe6PDwB1OHyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240215"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:43 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 01/15] wifi: iwlwifi: mld: stop supporting WOWLAN_INFO_NOTIFICATION version 5
Date: Mon,  7 Dec 2026 21:51:19 +0200
Message-Id: <20261207214940.68a8380004d6.Ie1780173ca0278e0c21b4f56c07c1fe7e68a2d08@changeid>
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
mode is now core107, which uses version 6 of WOWLAN_INFO_NOTIFICATION.
No supported firmware uses version 5 anymore, so remove it.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/d3.c | 115 +-------------------
 1 file changed, 2 insertions(+), 113 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index 23467981433d..fdb68ba26354 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -507,87 +507,6 @@ iwl_mld_convert_mlo_keys(struct iwl_mld *mld,
 	}
 }
 
-static void
-iwl_mld_convert_wowlan_notif_v5(const struct iwl_wowlan_info_notif_v5 *notif_v5,
-				struct iwl_wowlan_info_notif *notif)
-{
-	/* Convert GTK from v3 to the new format */
-	BUILD_BUG_ON(ARRAY_SIZE(notif->gtk) != ARRAY_SIZE(notif_v5->gtk));
-
-	for (int i = 0; i < ARRAY_SIZE(notif_v5->gtk); i++) {
-		const struct iwl_wowlan_gtk_status_v3 *gtk_v3 = &notif_v5->gtk[i];
-		struct iwl_wowlan_gtk_status *gtk = &notif->gtk[i];
-
-		/* Copy key material and metadata */
-		BUILD_BUG_ON(sizeof(gtk->key) != sizeof(gtk_v3->key));
-		BUILD_BUG_ON(sizeof(gtk->tkip_mic_key) != sizeof(gtk_v3->tkip_mic_key));
-
-		memcpy(gtk->key, gtk_v3->key, sizeof(gtk_v3->key));
-
-		gtk->key_len = gtk_v3->key_len;
-		gtk->key_flags = gtk_v3->key_flags;
-
-		memcpy(gtk->tkip_mic_key, gtk_v3->tkip_mic_key,
-		       sizeof(gtk_v3->tkip_mic_key));
-		gtk->sc = gtk_v3->sc;
-
-		/* Set key_status based on whether key material is present.
-		 * in v5, a key is either invalid (should be skipped) or has
-		 * both meta data and the key itself.
-		 */
-		if (gtk_v3->key_len)
-			gtk->key_status = IWL_WOWLAN_STATUS_NEW_KEY;
-	}
-
-	/* Convert IGTK from v1 to the new format, only one IGTK is passed by FW */
-	BUILD_BUG_ON(offsetof(struct iwl_wowlan_igtk_status, key_status) !=
-		     sizeof(struct iwl_wowlan_igtk_status_v1));
-
-	memcpy(&notif->igtk[0], &notif_v5->igtk[0],
-	       offsetof(struct iwl_wowlan_igtk_status, key_status));
-
-	/* Set key_status based on whether key material is present.
-	 * in v5, a key is either invalid (should be skipped) or has
-	 * both meta data and the key itself.
-	 */
-	if (notif_v5->igtk[0].key_len)
-		notif->igtk[0].key_status = IWL_WOWLAN_STATUS_NEW_KEY;
-
-	/* Convert BIGTK from v1 to the new format */
-	BUILD_BUG_ON(ARRAY_SIZE(notif->bigtk) != ARRAY_SIZE(notif_v5->bigtk));
-
-	for (int i = 0; i < ARRAY_SIZE(notif_v5->bigtk); i++) {
-		/* Copy everything until key_status */
-		memcpy(&notif->bigtk[i], &notif_v5->bigtk[i],
-		       offsetof(struct iwl_wowlan_igtk_status, key_status));
-
-		/* Set key_status based on whether key material is present.
-		 * in v5, a key is either invalid (should be skipped) or has
-		 * both meta data and the key itself.
-		 */
-		if (notif_v5->bigtk[i].key_len)
-			notif->bigtk[i].key_status = IWL_WOWLAN_STATUS_NEW_KEY;
-	}
-
-	notif->replay_ctr = notif_v5->replay_ctr;
-	notif->pattern_number = notif_v5->pattern_number;
-	notif->qos_seq_ctr = notif_v5->qos_seq_ctr;
-	notif->wakeup_reasons = notif_v5->wakeup_reasons;
-	notif->num_of_gtk_rekeys = notif_v5->num_of_gtk_rekeys;
-	notif->transmitted_ndps = notif_v5->transmitted_ndps;
-	notif->received_beacons = notif_v5->received_beacons;
-	notif->tid_tear_down = notif_v5->tid_tear_down;
-	notif->station_id = notif_v5->station_id;
-	notif->num_mlo_link_keys = notif_v5->num_mlo_link_keys;
-	notif->tid_offloaded_tx = notif_v5->tid_offloaded_tx;
-
-	/* Copy MLO GTK keys */
-	if (notif_v5->num_mlo_link_keys) {
-		memcpy(notif->mlo_gtks, notif_v5->mlo_gtks,
-		       notif_v5->num_mlo_link_keys * sizeof(struct iwl_wowlan_mlo_gtk));
-	}
-}
-
 static void
 iwl_mld_convert_wowlan_notif_v6(const struct iwl_wowlan_info_notif_v6 *notif_v6,
 				struct iwl_wowlan_info_notif *notif)
@@ -628,18 +547,7 @@ static bool iwl_mld_validate_wowlan_notif_size(struct iwl_mld *mld, u32 len,
 	u8 num_mlo_keys;
 
 	/* Extract num_mlo_keys from the void pointer based on version */
-	if (version == 5) {
-		const struct iwl_wowlan_info_notif_v5 *notif_v5 = notif_data;
-
-		expected_len = sizeof(*notif_v5);
-
-		if (IWL_FW_CHECK(mld, len < expected_len,
-				 "Invalid wowlan_info_notif v5 (expected=%u got=%u)\n",
-				 expected_len, len))
-			return false;
-
-		num_mlo_keys = notif_v5->num_mlo_link_keys;
-	} else if (version == 6) {
+	if (version == 6) {
 		const struct iwl_wowlan_info_notif_v6 *notif_v6 = notif_data;
 
 		expected_len = sizeof(*notif_v6);
@@ -779,26 +687,7 @@ iwl_mld_handle_wowlan_info_notif(struct iwl_mld *mld,
 						    RSC_NOTIF,
 						    IWL_FW_CMD_VER_UNKNOWN);
 
-	if (wowlan_info_ver == 5) {
-		/* v5 format - validate before conversion */
-		const struct iwl_wowlan_info_notif_v5 *_notif =
-			(void *)pkt->data;
-
-		if (!iwl_mld_validate_wowlan_notif_size(mld, len, _notif, 5))
-			return true;
-
-		converted_notif = kzalloc_flex(*converted_notif, mlo_gtks,
-					       _notif->num_mlo_link_keys,
-					       GFP_ATOMIC);
-		if (!converted_notif) {
-			IWL_ERR(mld,
-				"Failed to allocate memory for converted wowlan_info_notif\n");
-			return true;
-		}
-
-		iwl_mld_convert_wowlan_notif_v5(_notif, converted_notif);
-		notif = converted_notif;
-	} else if (wowlan_info_ver == 6) {
+	if (wowlan_info_ver == 6) {
 		const struct iwl_wowlan_info_notif_v6 *_notif =
 			(void *)pkt->data;
 
-- 
2.34.1

