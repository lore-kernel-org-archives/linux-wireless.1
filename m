Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109066;
	b=Bs+PNe8UochyJbEQ/afzkqwfr0q4Jq1F/soc211ikWnFE+mbQhMGmOzjvegQbV1/v9Xs
	 QRsf/QqE4FTM/AMocVF31mxiONT0mW9xTVl9XvsyV8t9xlFn2wLRDehrIrVW6NeE45G6D
	 lz3DqiSjYS7cAbow0z3wydXk0J26OQGGSJ3KocNNwZ/zUy9NqN/6yurZ5QJ+YGR9bEKJh
	 cAyYg3LMxJ1XmjY5K90ZaZjkMtVS8TiE70eEfueC4fZ6BccCTNb1S7s0mflMQi7ffNDGE
	 xhlp2oaI46NZneut1DCeePVruEgFMiSG7W074hMRZvhSyqmSQCtxIBAEqysqmePV8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109066;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fB50O+7Fetg1RczB5W/xAb4FgUzsboiIv2m4mhHI45w=;
	b=pHEGMWkROl2ZpQjam1Lr9hzR9yccuUv2N/lU6pDHaIYaFv3PQ5s5WwwtGTGWiSmuqyPt
	 V+qKj+HZQxF8BWlvF0rx35F9KzEx7hdPLzJeETHxaGdySKUlQ4PyCTnqYc0ZndAr76fMG
	 VjULTlkuYEK4iYIo8Z5g63G3IsKMpoywosfnbsZ1OpEpfLWkZ/oEK/GsCn4ABbKp/83FC
	 6ghNfKFvO2KYyH+f6vbQXo/DkWkvTqq8vNKQYjkTBjPzh+PsUOmA6PaZ9eK0uw22Ow8Cl
	 2yf3mjq0YIof++p8uooKYDu3ujIywVsSWy1FMxIxBikQ2x3O0Qdxe1/APQl7CAbLtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=O5eJIPg5;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E21E606A6B4
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E21E606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=O5eJIPg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=fB50O+7Fetg1RczB5W/xAb4FgUzsboiIv2m4mhHI45w=; b=O5eJIPg57vV4qrfsDhEUgaV4S8
	nWCglMce3N2NXyGRC9yuI6Ns1O4Cp09uy/d23rajzCTfpiVj9vArL4WdODtQp6ukI8CkJhlxS0wXi
	1SgDvZqzoW3FH3GBPtqFYGJ5n/ZO1fjeuSDZgI/c33uUggpv9jg/6BUJTpMxGfMKMsrE=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-30
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 12/18] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Sat, 12 Dec 2026 21:57:32 +0100
Message-ID: <20261212205738.3482172-12-nbd@nbd.name>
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

mt76_txq_schedule_list() skips a txq from ieee80211_next_txq() while
the phy is off-channel, and does not return it. The txq stays off the
mac80211 schedule until a new frame arrives for it, so its frames stay
queued after the scan. A station loses its traffic for seconds after
each off-channel scan.

Return the txqs of the phy to the schedule when it goes back to its
operating channel. They cannot be returned when they are skipped: with
airtime fairness, ieee80211_return_txq() puts a txq with frames back at
the head of the schedule, and the round ends there before it reaches
the txqs of the other radios of the wiphy.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c |  7 ++++
 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 drivers/net/wireless/mediatek/mt76/tx.c       | 41 +++++++++++++++++++
 3 files changed, 49 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index e8847bca711f..bf74e8be128a 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1145,6 +1145,7 @@ EXPORT_SYMBOL_GPL(mt76_phy_chandef_set);
 int __mt76_set_channel(struct mt76_phy *phy, struct cfg80211_chan_def *chandef,
 		       bool offchannel)
 {
+	bool was_offchannel = phy->offchannel;
 	struct mt76_dev *dev = phy->dev;
 	int timeout = HZ / 5;
 	int ret;
@@ -1172,6 +1173,12 @@ int __mt76_set_channel(struct mt76_phy *phy, struct cfg80211_chan_def *chandef,
 
 	ret = dev->drv->set_channel(phy);
 
+	/* The tx worker took the txqs of this phy off the schedule while
+	 * it was off-channel
+	 */
+	if (was_offchannel && !offchannel)
+		mt76_txq_return_all(phy);
+
 	clear_bit(MT76_RESET, &phy->state);
 	mt76_worker_enable(&dev->tx_worker);
 	mt76_worker_schedule(&dev->tx_worker);
diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index b8bdb0ac56ff..2b80de9ba882 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1611,6 +1611,7 @@ void mt76_stop_tx_queues(struct mt76_phy *phy, struct ieee80211_sta *sta,
 void mt76_tx_check_agg_ssn(struct ieee80211_sta *sta, struct sk_buff *skb);
 void mt76_txq_schedule(struct mt76_phy *phy, enum mt76_txq_id qid);
 void mt76_txq_schedule_all(struct mt76_phy *phy);
+void mt76_txq_return_all(struct mt76_phy *phy);
 void mt76_txq_schedule_pending(struct mt76_phy *phy);
 void mt76_txq_purge_pending(struct mt76_phy *phy);
 void mt76_tx_worker_run(struct mt76_dev *dev);
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index c448b0036855..04a4de04d573 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -733,6 +733,47 @@ void mt76_txq_schedule(struct mt76_phy *phy, enum mt76_txq_id qid)
 }
 EXPORT_SYMBOL_GPL(mt76_txq_schedule);
 
+static void
+mt76_txq_return_phy(struct mt76_phy *phy, struct ieee80211_txq *txq)
+{
+	struct mt76_txq *mtxq;
+	struct mt76_wcid *wcid;
+
+	if (!txq)
+		return;
+
+	mtxq = (struct mt76_txq *)txq->drv_priv;
+	wcid = __mt76_wcid_ptr(phy->dev, mtxq->wcid);
+	if (wcid && mt76_dev_phy(phy->dev, wcid->phy_idx) == phy)
+		ieee80211_return_txq(phy->hw, txq, false);
+}
+
+static void mt76_txq_return_sta(void *data, struct ieee80211_sta *sta)
+{
+	struct mt76_phy *phy = data;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(sta->txq); i++)
+		mt76_txq_return_phy(phy, sta->txq[i]);
+}
+
+static void
+mt76_txq_return_vif(void *data, u8 *mac, struct ieee80211_vif *vif)
+{
+	struct mt76_phy *phy = data;
+
+	mt76_txq_return_phy(phy, vif->txq);
+	mt76_txq_return_phy(phy, vif->txq_mgmt);
+}
+
+void mt76_txq_return_all(struct mt76_phy *phy)
+{
+	ieee80211_iterate_stations_atomic(phy->hw, mt76_txq_return_sta, phy);
+	ieee80211_iterate_active_interfaces_atomic(phy->hw,
+						   IEEE80211_IFACE_ITER_NORMAL,
+						   mt76_txq_return_vif, phy);
+}
+
 static bool
 mt76_tx_ps_bufferable(struct sk_buff *skb)
 {
-- 
2.47.3

