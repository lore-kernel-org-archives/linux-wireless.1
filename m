Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673056;
	b=eA09WRG1WNeBunFhv/mr98EiBroA7XN94nQn0sZOIYpAYHBobtir4Noh1/JfthCGgrPt
	 8cRSqj4zTvfpxOP+d3E5z2ccsDSLOYMxLZPVHkjoC771BRxkIXXqYhCgBpNLXaYJckakA
	 eB2thDABTdn/+TGvfSNpY8S9swoLyuNXvoxYLScYCEDkHXem4CysKnxQfoKQRdc4FxsBQ
	 R4bE5vNS49SXrzwlCbL8px3hxzxoewW/rMq4nSH52ht24tw6txY/AuWONarsD5Xjw1FXN
	 cmc2ywxa6ixSQNROjlt7aeRGfZZQ59+/n6TzUD6aRoCwZo7moBmpSNQHNJBSb5L2kVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673056;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=vw4O0PF79HpgbUJVgVSoLcd2Ugo4st1QmFbrezbd5tc=;
	b=DmA/S+54JH5jCbJRfilQ+eavIzCRzZeESYb/mI8GxZVxJu1q2DafhlVwAfSry2xIdzFx
	 e7ZmS12JqlOKoT2D/nxA0Hzfvsb/E6FTPeYEwTEUnKJso3QXwqP2tPLvFRnz503fTiGK3
	 eOlG//ePc94nxIRgAmsqjkEtdFziQBsURstAi8o4OHix1M06iS6wI6X7G4/DJUtQMzS+U
	 4NpYVKbseabsvOMIeMNheu3nQ6ltINIaTAug0jSl2QRUQgB04WATA4hvBOem6Veg4svoV
	 Oc8gxRdjbx8NVyfSMaR3VXxFmQvN4t4WLk2AmfX3NbLASy3u84J5WY/wxGRzAT1ipkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KU3M1+nN;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D516F606A339
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D516F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KU3M1+nN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796673057; x=1828209057;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vw4O0PF79HpgbUJVgVSoLcd2Ugo4st1QmFbrezbd5tc=;
  b=KU3M1+nN8jvu68nwp48dc63Q2N0gan/2SoqTltdZfry0tDU+e3tsXKIZ
   V9YZvPre0eImUmBERHo6EP3buUbgIGFaXr7YDuH9EtSO+ZR2c49ub6yl4
   uLneize5ORMdGPbYZmpXYppi/ai2ri3ib2TOgVXUDHzv0hJ9CJqlVVXZq
   ElVng8GjtZLHz5HSElOhhZde6l81AQDPGVcvV5zX43NZdDTKFNA566XT3
   uwEcrPDhQJv7K2LrzbLgq+mmTPoi3TOuINME+qcuvab/DHFW8qXWsXdye
   jp+plFv6nfWhGG4bTDGbiDa+ZaHp31r2KnEfk0gLoXdR6CqC1T+ZNpzRm
   Q==;
X-CSE-ConnectionGUID: P/dYM/FhRXubdNE6F+t8aA==
X-CSE-MsgGUID: YofNiruLS9G/n6lWemaqbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605467"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605467"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:50:54 -0800
X-CSE-ConnectionGUID: TyEqc4CbRz6mNQBrTME1hA==
X-CSE-MsgGUID: juPn+RFPT3KTGsumNUWBJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240224"
Received: from weis0040.iil.intel.com ([10.12.217.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:49:48 -0800
From: Miri Korenblit <miriam.rachel.korenblit@intel.com>
To: miriam.rachel.korenblit@intel.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH iwlwifi-next 05/15] wifi: iwlwifi: mld: assume RSC_NOTIF is always supported
Date: Mon,  7 Dec 2026 21:51:23 +0200
Message-Id: <20261207214940.ee6df115ee94.I80a46c87be50a960abe22510b111895c936300ea@changeid>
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

All firmware supported by devices that use the iwlmld op mode, from
core107 on, advertises RSC_NOTIF. The firmware therefore always
reports the PTK and GTK receive sequence counters in that
notification after resume, and the counters in WOWLAN_INFO_NOTIFICATION
are never used.

Remove the code that took them from WOWLAN_INFO_NOTIFICATION when
RSC_NOTIF isn't supported.

Assisted-by: LLM
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/d3.c | 124 +-------------------
 1 file changed, 2 insertions(+), 122 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/d3.c b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
index fdb68ba26354..0251c6451c86 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/d3.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/d3.c
@@ -140,8 +140,6 @@ struct iwl_mld_wowlan_mlo_key {
  * @igtk: data of the last used igtk by the FW upon resume
  * @bigtk: data of the last two used gtk's by the FW upon resume
  * @cigtk: data of the last two used cigtk's by the FW upon resume
- * @ptk: last seq numbers per tid passed by the FW,
- *	holds both in tkip and aes formats
  * @num_mlo_keys: number of &struct iwl_mld_wowlan_mlo_key structs
  * @mlo_keys: array of MLO keys
  */
@@ -159,11 +157,6 @@ struct iwl_mld_wowlan_status {
 	struct iwl_mld_mcast_key_data igtk;
 	struct iwl_mld_mcast_key_data bigtk[WOWLAN_BIGTK_KEYS_NUM];
 	struct iwl_mld_mcast_key_data cigtk[WOWLAN_CIGTK_KEYS_NUM];
-	struct {
-		struct ieee80211_key_seq aes_seq[IWL_MAX_TID_COUNT];
-		struct ieee80211_key_seq tkip_seq[IWL_MAX_TID_COUNT];
-
-	} ptk;
 
 	int num_mlo_keys;
 	struct iwl_mld_wowlan_mlo_key mlo_keys[WOWLAN_MAX_MLO_KEYS];
@@ -304,35 +297,10 @@ iwl_mld_le64_to_aes_seq(__le64 le_pn, struct ieee80211_key_seq *seq)
 	seq->ccmp.pn[5] = pn;
 }
 
-static void
-iwl_mld_convert_gtk_resume_seq(struct iwl_mld_mcast_key_data *gtk_data,
-			       const struct iwl_wowlan_all_rsc_tsc_v5 *sc,
-			       int rsc_idx)
-{
-	struct ieee80211_key_seq *aes_seq = gtk_data->gtk.aes_seq;
-	struct ieee80211_key_seq *tkip_seq = gtk_data->gtk.tkip_seq;
-
-	if (rsc_idx >= ARRAY_SIZE(sc->mcast_rsc))
-		return;
-
-	/* We store both the TKIP and AES representations coming from the
-	 * FW because we decode the data from there before we iterate
-	 * the keys and know which type is used.
-	 */
-	for (int tid = 0; tid < IWL_MAX_TID_COUNT; tid++) {
-		iwl_mld_le64_to_tkip_seq(sc->mcast_rsc[rsc_idx][tid],
-					 &tkip_seq[tid]);
-		iwl_mld_le64_to_aes_seq(sc->mcast_rsc[rsc_idx][tid],
-					&aes_seq[tid]);
-	}
-}
-
 static void
 iwl_mld_convert_gtk_resume_data(struct iwl_mld *mld,
 				struct iwl_mld_wowlan_status *wowlan_status,
-				const struct iwl_wowlan_gtk_status *gtk_data,
-				const struct iwl_wowlan_all_rsc_tsc_v5 *sc,
-				int rsc_notif_ver)
+				const struct iwl_wowlan_gtk_status *gtk_data)
 {
 	int status_idx = 0;
 
@@ -342,7 +310,6 @@ iwl_mld_convert_gtk_resume_data(struct iwl_mld *mld,
 
 	for (int notif_idx = 0; notif_idx < ARRAY_SIZE(wowlan_status->gtk);
 	     notif_idx++) {
-		int rsc_idx;
 		u8 key_status = gtk_data[notif_idx].key_status;
 
 		if (!key_status)
@@ -355,18 +322,6 @@ iwl_mld_convert_gtk_resume_data(struct iwl_mld *mld,
 		wowlan_status->gtk[status_idx].id =
 			wowlan_status->gtk[status_idx].flags &
 			IWL_WOWLAN_GTK_IDX_MASK;
-		/* If RSC_NOTIF is not supported */
-		if (rsc_notif_ver == IWL_FW_CMD_VER_UNKNOWN) {
-			/* The rsc for both gtk keys are stored in
-			 * gtk[0]->sc->mcast_rsc. The gtk ids can be any two
-			 * numbers between 0 and 3, the id_map maps between the
-			 * key id and the index in sc->mcast
-			 */
-			rsc_idx =
-				sc->mcast_key_id_map[wowlan_status->gtk[status_idx].id];
-			iwl_mld_convert_gtk_resume_seq(&wowlan_status->gtk[status_idx],
-						       sc, rsc_idx);
-		}
 
 		if (key_status == IWL_WOWLAN_STATUS_NEW_KEY) {
 			memcpy(wowlan_status->gtk[status_idx].key,
@@ -393,22 +348,6 @@ iwl_mld_convert_gtk_resume_data(struct iwl_mld *mld,
 	}
 }
 
-static void
-iwl_mld_convert_ptk_resume_seq(struct iwl_mld *mld,
-			       struct iwl_mld_wowlan_status *wowlan_status,
-			       const struct iwl_wowlan_all_rsc_tsc_v5 *sc)
-{
-	struct ieee80211_key_seq *aes_seq = wowlan_status->ptk.aes_seq;
-	struct ieee80211_key_seq *tkip_seq = wowlan_status->ptk.tkip_seq;
-
-	BUILD_BUG_ON(ARRAY_SIZE(sc->ucast_rsc) != IWL_MAX_TID_COUNT);
-
-	for (int tid = 0; tid < IWL_MAX_TID_COUNT; tid++) {
-		iwl_mld_le64_to_aes_seq(sc->ucast_rsc[tid], &aes_seq[tid]);
-		iwl_mld_le64_to_tkip_seq(sc->ucast_rsc[tid], &tkip_seq[tid]);
-	}
-}
-
 static void
 iwl_mld_convert_mcast_ipn(struct iwl_mld_mcast_key_data *key_status,
 			  const struct iwl_wowlan_igtk_status *key)
@@ -682,10 +621,6 @@ iwl_mld_handle_wowlan_info_notif(struct iwl_mld *mld,
 						      PROT_OFFLOAD_GROUP,
 						      WOWLAN_INFO_NOTIFICATION,
 						      IWL_FW_CMD_VER_UNKNOWN);
-	int rsc_notif_ver = iwl_fw_lookup_notif_ver(mld->fw,
-						    DATA_PATH_GROUP,
-						    RSC_NOTIF,
-						    IWL_FW_CMD_VER_UNKNOWN);
 
 	if (wowlan_info_ver == 6) {
 		const struct iwl_wowlan_info_notif_v6 *_notif =
@@ -726,11 +661,7 @@ iwl_mld_handle_wowlan_info_notif(struct iwl_mld *mld,
 	if (!iwl_mld_validate_keys_status(mld, notif))
 		return true;
 
-	iwl_mld_convert_gtk_resume_data(mld, wowlan_status, notif->gtk,
-					&notif->gtk[0].sc, rsc_notif_ver);
-	if (rsc_notif_ver == IWL_FW_CMD_VER_UNKNOWN)
-		iwl_mld_convert_ptk_resume_seq(mld, wowlan_status,
-					       &notif->gtk[0].sc);
+	iwl_mld_convert_gtk_resume_data(mld, wowlan_status, notif->gtk);
 	/* only one igtk is passed by FW */
 	iwl_mld_convert_mcast_keys_resume_data(&wowlan_status->igtk,
 					       notif->igtk, 1,
@@ -996,36 +927,6 @@ iwl_mld_update_mcast_rx_seq(struct ieee80211_key_conf *key,
 	}
 }
 
-static void
-iwl_mld_update_ptk_rx_seq(struct iwl_mld *mld,
-			  struct iwl_mld_wowlan_status *wowlan_status,
-			  struct ieee80211_sta *sta,
-			  struct ieee80211_key_conf *key,
-			  bool is_tkip)
-{
-	struct iwl_mld_sta *mld_sta =
-		iwl_mld_sta_from_mac80211(sta);
-	struct iwl_mld_ptk_pn *mld_ptk_pn =
-		wiphy_dereference(mld->wiphy,
-				  mld_sta->ptk_pn[key->keyidx]);
-
-	iwl_mld_set_key_rx_seq_tids(key, is_tkip ?
-				    wowlan_status->ptk.tkip_seq :
-				    wowlan_status->ptk.aes_seq);
-	if (is_tkip)
-		return;
-
-	if (WARN_ON(!mld_ptk_pn))
-		return;
-
-	for (int tid = 0; tid < IWL_MAX_TID_COUNT; tid++) {
-		for (int i = 1; i < mld->trans->info.num_rxqs; i++)
-			memcpy(mld_ptk_pn->q[i].pn[tid],
-			       wowlan_status->ptk.aes_seq[tid].ccmp.pn,
-			       IEEE80211_CCMP_PN_LEN);
-	}
-}
-
 static void
 iwl_mld_resume_keys_iter(struct ieee80211_hw *hw,
 			 struct ieee80211_vif *vif,
@@ -1036,10 +937,6 @@ iwl_mld_resume_keys_iter(struct ieee80211_hw *hw,
 	struct iwl_mld_resume_key_iter_data *data = _data;
 	struct iwl_mld_wowlan_status *wowlan_status = data->wowlan_status;
 	u8 status_idx;
-	int rsc_notif_ver = iwl_fw_lookup_notif_ver(data->mld->fw,
-						    DATA_PATH_GROUP,
-						    RSC_NOTIF,
-						    IWL_FW_CMD_VER_UNKNOWN);
 
 	if (iwl_mld_is_cigtk(key)) {
 		for (int i = 0; i < ARRAY_SIZE(wowlan_status->cigtk); i++) {
@@ -1054,23 +951,6 @@ iwl_mld_resume_keys_iter(struct ieee80211_hw *hw,
 		return;
 	}
 
-	/* If RSC_NOTIF is not supported */
-	if (rsc_notif_ver == IWL_FW_CMD_VER_UNKNOWN &&
-	    key->keyidx >= 0 && key->keyidx <= 3) {
-		/* PTK */
-		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
-			iwl_mld_update_ptk_rx_seq(data->mld, wowlan_status,
-						  sta, key,
-						  key->cipher ==
-						  WLAN_CIPHER_SUITE_TKIP);
-		/* GTK */
-		} else {
-			status_idx = key->keyidx == wowlan_status->gtk[1].id;
-			iwl_mld_update_mcast_rx_seq(key,
-						    &wowlan_status->gtk[status_idx]);
-		}
-	}
-
 	/* IGTK */
 	if (key->keyidx == 4 || key->keyidx == 5) {
 		if (key->keyidx == wowlan_status->igtk.id)
-- 
2.34.1

