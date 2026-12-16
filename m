Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423530;
	b=E+hnDaaq95etydEUV5rD0iMZWyN4X6qM4J1g0Z5l1Xk5v8o4oCgIWc6dKNlcWjlLek51
	 7feIY3KV7VP8auOTisymqhx4/G4WPHeWKf5nAXZIDyIe9sxEzhRZL7R6jIOWfiXtKxaCO
	 9GHjCrcdIaYwnECh6So2qm/eQDmg17zXetZR0OVRUbuwN/f2ZeUrgv9X86vZawr+k5M+3
	 C0PCo/ZCoZwmHjAAflsVi0SyiVDRUf0vO5iw86b6oRYBtQgoe7qZR7d1EjbKVgsESruWO
	 XCyH2N6cp/NEd4OfLcdke5TL12gpTYPckMOuDuQsW/eLhiPebMiJCtzJugDsfqmOkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423530;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mZlKWP3sZQ+eemyTNppEHCt2esPtfe6m6CqtrlHPP0I=;
	b=RExsfxaDyPEHTSaTDDOJi6SzJIMjWVHa/f/u3JB0cPr1IdYvg+DFOOjjldOM4yzqGHRm
	 jOSuIedsBzZZNq3h46M3ao+AXIAjZTLFbPZla2WJjCRFY2DylZyqWtsdBKASbd27MMdUw
	 7FiwpximlKGHBilV4VgLMBdnHQ448FJJkanunoPp3AblIWuWZfxE72TI7E2IkU3TNLpUW
	 3BjMCkAQfpQ1D+AksSL7mxYpwTP6auAyNekmyu3d5gMEsj/0uTmPyhmz+HLdEO0unpqG8
	 EBjRLbx3PPSsEvxRceydyq88WN9gOEopomJBAu2f1lfO6LyBZLp6xoA2VjSOXnveqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ocOEMayp;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EB8606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ocOEMayp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=mZlKWP3sZQ+eemyTNppEHCt2esPtfe6m6CqtrlHPP0I=;
	t=1797423529; x=1798633129; b=ocOEMaypzyHiKc5o+V+BDDikVBiVNJY38b9Vt5tSHMZjuey
	X9g5yU1tvBPkVWrg1Og5/AA5w+3OAvZAjm9950fSeDhUnQkni27fYF7n00K+VawSPv4iPvw4thAaA
	e+cVX5dQTRWtsFuBQvBtQfB9PV1DFovMz7xx0zl0lahYBUBW67tXrcs+yNa0PeZY4HiCvUfXbrbjZ
	Whh0YKUIvBXP+MZzXRQeetmdmnj7nbsIDNV5GYXTQMKWHKPVFXP2SrAX+LxKWYN3k9BzjjVfSrCly
	sbe7MqJLFdYp7+/V8J1+/u2oyEB8v0AcqXbHiOw2YQTcDOjdu1eSLc7QDSjS0dyQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdny3-00000002gob-1ifB;
	Wed, 16 Dec 2026 13:18:47 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 06/30] wifi: mac80211: rename vif->txq_mgmt to vif->txq_nan_dw
Date: Wed, 16 Dec 2026 13:13:28 +0100
Message-ID: <20261216131828.930460edf278.I82e3216535d7a1fe1086415464dfc77103023d52@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

From: Johannes Berg <johannes.berg@intel.com>

This TXQ only exists for NAN to hold packets for the DW,
and really only for hwsim. Rename it to clarify, we may
have planned to reuse it for something else later, but
that doesn't seem to really work anyway.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
v3: adjust mt7925
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c  | 10 +++++-----
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c   |  8 ++++----
 drivers/net/wireless/virtual/mac80211_hwsim_nan.c |  6 +++---
 include/net/mac80211.h                            |  6 ++++--
 net/mac80211/iface.c                              |  8 ++++----
 net/mac80211/tx.c                                 |  4 ++--
 net/mac80211/util.c                               | 10 +++++-----
 7 files changed, 27 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index b6eca78a5e51..8ecc0411eff4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -470,14 +470,14 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 		mtxq->wcid = idx;
 	}
 
-	/* A NAN vif has no vif->txq; its SDFs are queued on vif->txq_mgmt,
+	/* A NAN vif has no vif->txq; its SDFs are queued on vif->txq_nan_dw,
 	 * whose wcid was never set and defaults to 0 (WTBL 0 has no unicast
-	 * rate), so unicast follow-ups go unacknowledged. Point txq_mgmt at
+	 * rate), so unicast follow-ups go unacknowledged. Point txq_nan_dw at
 	 * the same interface WTBL as the beacon path so SDFs continue to use
-	 * txq_mgmt but with a properly initialised wcid.
+	 * txq_nan_dw but with a properly initialised wcid.
 	 */
-	if (vif->txq_mgmt) {
-		mtxq = (struct mt76_txq *)vif->txq_mgmt->drv_priv;
+	if (vif->txq_nan_dw) {
+		mtxq = (struct mt76_txq *)vif->txq_nan_dw->drv_priv;
 		mtxq->wcid = idx;
 	}
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
index 1ed521ecb129..bdbdc6849011 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
@@ -445,8 +445,8 @@ static void mt7925_nan_dw_wcid_setup(struct mt792x_dev *dev,
 		dev_warn(dev->mt76.dev,
 			 "NAN: DW-WTBL index handoff failed (%d)\n", ret);
 
-	if (vif->txq_mgmt) {
-		mtxq = (struct mt76_txq *)vif->txq_mgmt->drv_priv;
+	if (vif->txq_nan_dw) {
+		mtxq = (struct mt76_txq *)vif->txq_nan_dw->drv_priv;
 		mtxq->wcid = idx;
 	}
 
@@ -475,8 +475,8 @@ void mt7925_nan_dw_wcid_release(struct mt792x_dev *dev,
 	if (idx <= 0 || idx >= MT792x_WTBL_STA)
 		return;
 
-	if (vif->txq_mgmt) {
-		mtxq = (struct mt76_txq *)vif->txq_mgmt->drv_priv;
+	if (vif->txq_nan_dw) {
+		mtxq = (struct mt76_txq *)vif->txq_nan_dw->drv_priv;
 		mtxq->wcid = mvif->sta.deflink.wcid.idx;
 	}
 
diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_nan.c b/drivers/net/wireless/virtual/mac80211_hwsim_nan.c
index 21330850754d..18039c341cc2 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_nan.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_nan.c
@@ -1197,7 +1197,7 @@ static void mac80211_hwsim_nan_resume_txqs(struct mac80211_hwsim_data *data)
 
 	/* Check if management queue can transmit */
 	if (mac80211_hwsim_nan_txq_transmitting(data->hw,
-						data->nan.device_vif->txq_mgmt))
+						data->nan.device_vif->txq_nan_dw))
 		goto resume_txqs_timer;
 
 	/* Check if any STA queue can transmit */
@@ -1253,9 +1253,9 @@ mac80211_hwsim_nan_resume_txqs_timer(struct hrtimer *timer)
 
 	/* Wake TX queue for management frames on the NAN device interface */
 	if (mac80211_hwsim_nan_txq_transmitting(data->hw,
-						data->nan.device_vif->txq_mgmt))
+						data->nan.device_vif->txq_nan_dw))
 		ieee80211_hwsim_wake_tx_queue(data->hw,
-					      data->nan.device_vif->txq_mgmt);
+					      data->nan.device_vif->txq_nan_dw);
 
 	/* Wake TX queues for all stations */
 	ieee80211_iterate_stations_atomic(data->hw,
diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50..e2355317abd3 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -2226,7 +2226,9 @@ enum ieee80211_neg_ttlm_res {
  * @drv_priv: data area for driver use, will always be aligned to
  *	sizeof(void \*).
  * @txq: the multicast data TX queue
- * @txq_mgmt: the mgmt frame TX queue, currently only exists for NAN devices
+ * @txq_nan_dw: TX queue for NAN frames without a station, which the driver
+ *	should hold until the next discovery window (DW) or according to the
+ *	NAN schedule; only exists for NAN device interfaces
  * @offload_flags: 802.3 -> 802.11 enapsulation offload flags, see
  *	&enum ieee80211_offload_flags.
  */
@@ -2245,7 +2247,7 @@ struct ieee80211_vif {
 	u8 hw_queue[IEEE80211_NUM_ACS];
 
 	struct ieee80211_txq *txq;
-	struct ieee80211_txq *txq_mgmt;
+	struct ieee80211_txq *txq_nan_dw;
 
 	netdev_features_t netdev_features;
 	u32 driver_flags;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 7fe0aca2545b..5823fdf85b12 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -743,9 +743,9 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 	if (sdata->vif.txq)
 		ieee80211_txq_purge(sdata->local, to_txq_info(sdata->vif.txq));
 
-	if (sdata->vif.txq_mgmt)
+	if (sdata->vif.txq_nan_dw)
 		ieee80211_txq_purge(sdata->local,
-				    to_txq_info(sdata->vif.txq_mgmt));
+				    to_txq_info(sdata->vif.txq_nan_dw));
 
 	sdata->bss = NULL;
 
@@ -2488,9 +2488,9 @@ void ieee80211_if_remove(struct ieee80211_sub_if_data *sdata)
 	if (sdata->vif.txq)
 		ieee80211_txq_purge(sdata->local, to_txq_info(sdata->vif.txq));
 
-	if (sdata->vif.txq_mgmt)
+	if (sdata->vif.txq_nan_dw)
 		ieee80211_txq_purge(sdata->local,
-				    to_txq_info(sdata->vif.txq_mgmt));
+				    to_txq_info(sdata->vif.txq_nan_dw));
 
 	synchronize_rcu();
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 67075c27f60b..e56fd7389349 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1305,7 +1305,7 @@ static struct txq_info *ieee80211_get_txq(struct ieee80211_local *local,
 		} else if ((!ieee80211_is_mgmt(hdr->frame_control) ||
 			    ieee80211_is_bufferable_mmpdu(skb)) &&
 			   !sta) {
-			txq = vif->txq_mgmt;
+			txq = vif->txq_nan_dw;
 		}
 	} else if (sta) {
 		u8 tid = skb->priority & IEEE80211_QOS_CTL_TID_MASK;
@@ -1508,7 +1508,7 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 		txqi->txq.tid = tid;
 
 		if (tid == IEEE80211_NUM_TIDS) {
-			sdata->vif.txq_mgmt = &txqi->txq;
+			sdata->vif.txq_nan_dw = &txqi->txq;
 			txqi->txq.ac = IEEE80211_AC_VO;
 		} else {
 			sdata->vif.txq = &txqi->txq;
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index c8c9ee63c110..5cc59abb4f60 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -370,18 +370,18 @@ static void __ieee80211_wake_txqs(struct ieee80211_sub_if_data *sdata, int ac)
 	if (vif->txq) {
 		txqi = to_txq_info(vif->txq);
 
-		/* txq and txq_mgmt are mutually exclusive */
-		WARN_ON_ONCE(vif->txq_mgmt);
+		/* txq and txq_nan_dw are mutually exclusive */
+		WARN_ON_ONCE(vif->txq_nan_dw);
 
 		if (!test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags) ||
 		    (ps && atomic_read(&ps->num_sta_ps)) ||
 		    ac != vif->txq->ac)
 			txqi = NULL;
-	} else if (vif->txq_mgmt) {
-		txqi = to_txq_info(vif->txq_mgmt);
+	} else if (vif->txq_nan_dw) {
+		txqi = to_txq_info(vif->txq_nan_dw);
 
 		if (!test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags) ||
-		    ac != vif->txq_mgmt->ac)
+		    ac != vif->txq_nan_dw->ac)
 			txqi = NULL;
 	}
 
-- 
2.56.1

