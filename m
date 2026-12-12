Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=Q1vPhYgwwU7AQZR9bnaiyHLXy6zw2yddz4a3RnwJzxJHbbIU7J77g4mcb/zZV7kZXW5+
	 L170wNvAETTWvNxgHw8bmGk6Vr/OYsO/ziXrJd8dcGWae24uUIatVJJm6ow8xKXN9+ZdZ
	 cgIjQdvYIysoEzdV86UAZXXGEHYAFDcPCOXZAcm71jze7qnDwiifgJvOCS9JH1TT5N8/A
	 +s53zXFkYIPQFRRFbxAeOk8VHIZOdWTYK9VeFqr7RDBWRTAOx/iKTJqjR9s+vf3XiLGMe
	 EA//nu5RKOKnSfCmjlhtwpYUCt1sKrhE4avctDCZFH+D9PP17a/i0JTpXiTvxD0exwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLE7nHF++e/B7+qmD1bm0sdV+AwEMcK2sEcTjkrdZ2Y=;
	b=ZwbjePpGKYrFVRM6iQ6cvXW4dyMYuj5J9dVCU25g0HrxS1WLTrAFolHzH4prv3fVk0rG
	 lvnOtLb8Wfd7oBy3tT5PV86p+KXyJqO/dbY2NeqMdZ/vnHQ9XNn1ZF+zuYyxBUSfhV7pD
	 RMxX/Qm2vJPDLLCNqQQjuLLMPv5cJnE2zRprNCciNrTa1HdeGTpelBZ+U/OYs/IGAbitd
	 JJI2XmcdCcrIfbAX0c3nRC/7rKfWHlLcQppUM3iYuLzP6CnLg6QsiQ1EglCVlWvH6BHc7
	 XZVd9U8hpruFXeqYCxn7h3o9iH0gTAODAG1Tw5tgSCvoKwgDLzsnq2RF1yUbx1JbaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=frfp1gQW;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360F9606A329
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360F9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=frfp1gQW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=zLE7nHF++e/B7+qmD1bm0sdV+AwEMcK2sEcTjkrdZ2Y=; b=frfp1gQW5sexnb3LhSVGwsMeVh
	lk3Ex8D5eMlfCkSYd6MB27pdLXTcDaVodOH37i2N3dn53/j1WkiLs5JlsdKLo2/EvAnLamhBBveY+
	rYyJ89ZIS8DBOCfLhx9BL0q9fPFdFZfjbNI3dhAt3VqTRElOKgCI7RQEFixAjlxcaSwI=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-2S
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:42 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 17/18] wifi: mt76: accept PNs of robust Management frames out of RX order
Date: Sat, 12 Dec 2026 21:57:37 +0100
Message-ID: <20261212205738.3482172-17-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

mt76_check_ccmp_pn() checks the PN of a robust Management frame in the
order in which the frames reach the host. A device can deliver such a
frame on a path that is not ordered with the rest of its band, ahead of
frames with a lower PN. The check then drops the overtaken frames as
replays.

Let a driver mark such a frame. A marked frame above the counter passes
without moving the counter, and its PN is remembered for a short time.
An unmarked frame moves the counter as before. The counter takes a
remembered PN when that PN expires, and the lowest of three PNs when a
third marked frame arrives, since two marked frames can overtake the
same frames. A remembered PN is not accepted again. The time covers the
delay between the RX queues, which run as separate threaded NAPI
instances.

This deviates from the replay rule of IEEE 802.11-2024 for these frames
alone: the hole below an accepted marked frame stays open until an
unmarked frame above it arrives or the time ends. A marked frame that
keeps its IV gets no exception, as mac80211 checks its PN again.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 98 +++++++++++++++++--
 drivers/net/wireless/mediatek/mt76/mt76.h     | 19 +++-
 2 files changed, 108 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 16c2793799e4..33eb003eccc9 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1354,6 +1354,9 @@ void mt76_wcid_key_setup(struct mt76_dev *dev, struct mt76_wcid *wcid,
 	/* robust management frame */
 	mt76_key_rx_pn_get(key, -1, wcid->rx_key_pn[i]);
 
+	memset(&wcid->rx_mgmt_pn, 0, sizeof(wcid->rx_mgmt_pn));
+	wcid->rx_mgmt_pn.enabled = dev->drv->drv_flags & MT_DRV_RX_MGMT_PN_EARLY;
+
 	spin_unlock_bh(&dev->rx_lock);
 }
 EXPORT_SYMBOL(mt76_wcid_key_setup);
@@ -1458,15 +1461,84 @@ mt76_rx_group_pn(struct mt76_rx_status *status, int security_idx)
 	return group_pn->pn[status->key_id][security_idx];
 }
 
+static void
+mt76_rx_mgmt_pn_raise(struct mt76_rx_mgmt_pn *mgmt_pn, u64 *counter, u64 pn)
+{
+	int i;
+
+	*counter = max(*counter, pn);
+	for (i = 0; i < ARRAY_SIZE(mgmt_pn->early); i++)
+		if (mgmt_pn->early[i].pn <= *counter)
+			mgmt_pn->early[i].pn = 0;
+}
+
+static void
+mt76_rx_mgmt_pn_early_add(struct mt76_rx_mgmt_pn *mgmt_pn, u64 *counter,
+			  u64 pn, u64 now)
+{
+	struct mt76_rx_pn_early *slot = &mgmt_pn->early[0];
+	int i;
+
+	for (i = 1; i < ARRAY_SIZE(mgmt_pn->early); i++)
+		if (mgmt_pn->early[i].pn < slot->pn)
+			slot = &mgmt_pn->early[i];
+
+	if (slot->pn > pn) {
+		mt76_rx_mgmt_pn_raise(mgmt_pn, counter, pn);
+		return;
+	}
+
+	mt76_rx_mgmt_pn_raise(mgmt_pn, counter, slot->pn);
+	slot->pn = pn;
+	slot->stamp = now;
+}
+
+/* deviates from IEEE 802.11-2024, 12.5.2.4.4 f) */
+static bool
+mt76_rx_mgmt_pn_check(struct mt76_rx_mgmt_pn *mgmt_pn,
+		      struct mt76_rx_status *status, u8 *rx_pn)
+{
+	unsigned long timeout = msecs_to_jiffies(MT76_RX_MGMT_PN_EARLY_MS);
+	u64 counter = get_unaligned_be48(rx_pn);
+	u64 pn = get_unaligned_be48(status->iv);
+	u64 now = get_jiffies_64();
+	bool valid = true;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mgmt_pn->early); i++) {
+		struct mt76_rx_pn_early *early = &mgmt_pn->early[i];
+
+		if (early->pn && !time_before64(now, early->stamp + timeout))
+			mt76_rx_mgmt_pn_raise(mgmt_pn, &counter, early->pn);
+	}
+
+	if (pn <= counter)
+		valid = false;
+	for (i = 0; i < ARRAY_SIZE(mgmt_pn->early); i++)
+		if (mgmt_pn->early[i].pn == pn)
+			valid = false;
+
+	if (valid && status->misrouted &&
+	    (status->flag & RX_FLAG_IV_STRIPPED))
+		mt76_rx_mgmt_pn_early_add(mgmt_pn, &counter, pn, now);
+	else if (valid)
+		mt76_rx_mgmt_pn_raise(mgmt_pn, &counter, pn);
+
+	put_unaligned_be48(counter, rx_pn);
+
+	return valid;
+}
+
 void mt76_check_ccmp_pn(struct sk_buff *skb)
 {
 	struct mt76_rx_status *status = (struct mt76_rx_status *)skb->cb;
+	struct mt76_rx_mgmt_pn *mgmt_pn = NULL;
 	struct mt76_wcid *wcid = status->wcid;
 	struct ieee80211_hdr *hdr;
 	int security_idx;
 	bool group;
+	bool valid;
 	u8 *rx_pn;
-	int ret;
 
 	if (!(status->flag & RX_FLAG_DECRYPTED))
 		return;
@@ -1512,24 +1584,34 @@ void mt76_check_ccmp_pn(struct sk_buff *skb)
 
 skip_hdr_check:
 	/* the links of an MLD peer share one PN space per pairwise key */
-	if (group)
+	if (group) {
 		rx_pn = mt76_rx_group_pn(status, security_idx);
-	else if (wcid->rx_check_pn)
-		rx_pn = mt76_wcid_primary(wcid)->rx_key_pn[security_idx];
-	else
+	} else if (wcid->rx_check_pn) {
+		struct mt76_wcid *pn_wcid = mt76_wcid_primary(wcid);
+
+		rx_pn = pn_wcid->rx_key_pn[security_idx];
+		if (security_idx == IEEE80211_NUM_TIDS &&
+		    pn_wcid->rx_mgmt_pn.enabled)
+			mgmt_pn = &pn_wcid->rx_mgmt_pn;
+	} else {
 		return;
+	}
 	if (!rx_pn)
 		return;
 
 	BUILD_BUG_ON(sizeof(status->iv) != sizeof(wcid->rx_key_pn[0]));
 	BUILD_BUG_ON(sizeof(status->iv) != sizeof(wcid->rx_group_pn->pn[0][0]));
-	ret = memcmp(status->iv, rx_pn, sizeof(status->iv));
-	if (ret <= 0) {
+	if (mgmt_pn)
+		valid = mt76_rx_mgmt_pn_check(mgmt_pn, status, rx_pn);
+	else
+		valid = memcmp(status->iv, rx_pn, sizeof(status->iv)) > 0;
+	if (!valid) {
 		status->flag |= RX_FLAG_ONLY_MONITOR;
 		return;
 	}
 
-	memcpy(rx_pn, status->iv, sizeof(status->iv));
+	if (!mgmt_pn)
+		memcpy(rx_pn, status->iv, sizeof(status->iv));
 
 	if (status->flag & RX_FLAG_IV_STRIPPED)
 		status->flag |= RX_FLAG_PN_VALIDATED;
diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 2b80de9ba882..cae7103db373 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -396,6 +396,21 @@ struct mt76_rx_group_pn {
 	u8 pn[4][IEEE80211_NUM_TIDS][6];
 };
 
+#define MT76_RX_MGMT_PN_EARLY_MS	200
+
+/* a PN above the counter from a frame that the driver marks as misrouted,
+ * 0 in a free entry
+ */
+struct mt76_rx_pn_early {
+	u64 pn;
+	u64 stamp;
+};
+
+struct mt76_rx_mgmt_pn {
+	struct mt76_rx_pn_early early[2];
+	bool enabled;
+};
+
 struct mt76_wcid {
 	struct mt76_rx_tid __rcu *aggr[IEEE80211_NUM_TIDS];
 
@@ -426,6 +441,7 @@ struct mt76_wcid {
 
 	u8 rx_check_pn;
 	u8 rx_key_pn[IEEE80211_NUM_TIDS + 1][6];
+	struct mt76_rx_mgmt_pn rx_mgmt_pn;
 	struct mt76_rx_group_pn *rx_group_pn;
 	u16 cipher;
 	u16 tx_inflight_limit;
@@ -567,6 +583,7 @@ struct mt76_hw_cap {
 #define MT_DRV_HW_PS_BUFFERING		BIT(7)
 #define MT_DRV_KEEP_REPLAYED_STA	BIT(8)
 #define MT_DRV_TX_INFLIGHT_LIMIT	BIT(9)
+#define MT_DRV_RX_MGMT_PN_EARLY		BIT(10)
 
 struct mt76_driver_ops {
 	u32 drv_flags;
@@ -802,7 +819,7 @@ struct mt76_rx_status {
 	};
 
 	u8 amsdu:1, first_amsdu:1, last_amsdu:1, skip_pn_check:1, group:1,
-	   key_id:2;
+	   key_id:2, misrouted:1;
 	u8 rate_idx;
 	u8 nss:5, band:3;
 	u8 chains;
-- 
2.47.3

