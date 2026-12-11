Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953786;
	b=MkgDv49mWiVK46s1NYNml+4tuqEJ0ZnbB2gKCo9S0yvJxIbCxv3jjoPzL2EuJkoaC0OP
	 dL7HSAOlpthUQLKSBaMnaCb9rj1gJiyFiJdcVx0x6oMITeJ9ZqflrR59zvRxsKKlrF5aA
	 y+XVzgEndVVYQeGqLzvzyo0XQmX3hQ2WXGFkeFP5G2QxUFs1IlXuWG3FMQNUtOh206LC+
	 730VAELUGNI4UAtEDr17NN1ooHKYznZDCWOq/5/rn0v1taTOr0+QWMiz7gwKV8rJhtKMR
	 aiaRod157WTa2ZBAPI9I/UHivk6KSMEOBLBFfBzVXljVmx5boxRUEAgscaw2CdDtgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=;
	b=l7BtCnx9ffYZmlswMIE1eSshW4nabAtvFCQqUZJ4pEA+KGfvEDh3z+3TRoha9cTYq+hs
	 OhK+lBXZhpMjr1uVgRrxGtvOINAfPxNJkMjDGDWINcYkTjM/UEQTTF/7by4oFidmoofIz
	 pJ1WM7Xn2CbqTV5buDq9ivBoi0W7IMdAdkBGBmMAktVoOTmTZgN3ZoCoc3hWtjkjFD3jK
	 OXbvKnEyPZie22oaqQXsotHr2cfmb9xGc/F9PJTlldQttI5C7UZGEHheElawYduffLste
	 w3ClRpJ1v3vUSrCPjYhzte3dYj9JnUStWKJUuAtDTU2QYU3krPUaXGfI/3gSqO5oz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKXmioMz;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E371606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E371606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKXmioMz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so1194232c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953785; x=1797558585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=;
        b=XKXmioMzXH8gaRam0FqQB9HbmSUqLRuXe0CWqPH32wx40MZw9A2L4Z9XFrSom/1Moi
         IKdKnukSuXm7NqoZnnvlMi2vtJqWLIsOP3AMUIUmGWufr9WehHwHjOzt5cF/c3+kj9GL
         zHzWPOax4nX/9/+VckbAmedQC+naIlg8UwapxoIJeVWPQYhnQlsSxUG+ueEI/YV1e8Xr
         vSjdwv5dzAA2lWl0rfvKkiujF4TO7XGo8t73zGl6F0MrgUWXTa67PMCsMfHd0tcWP5a0
         78Hnyon4SBLgK3UJ69lNgx2tmdYA3OveOJWfNECAXKnbqq/tb4F912auS2YPfAk0TjT3
         VMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953785; x=1797558585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=;
        b=CckYil0Jl5HwgLGOkKtjmrA4TZ8SOkJGGRvPE34Yq29kAhngbe70kpHaKV4JsKqZOv
         z4rxwgl2snlXu0m7yfE5R3Rr7BtpfQTwro/EOJCMoQYdCPkdXMilNwJyV7mNyBgVGXEg
         Njfn7gEsq54AFCSV200MeW3egsWb99nHSZ7+pq6/wNK3hf/EQNwuLS+/9BDjg/77daPe
         brw6A4GGeMVE3Lx7Ey1uH8Sqp92bKSGPvMwnIbnGa1juW8IXkeyh8elUOnjBg6Y3MwxY
         21wJwiNKnpfWYsdqirFDJUtZpmrvBGKGwPBfe/UjJ/5aMKjqdRUJUowb5aOgug8uMmbe
         2Jvg==
X-Forwarded-Encrypted: i=1; AL+hErFbLQGNTpMUD0l9DO8p9DhCSTNt/oxHEco9qxG7iI0wZAo1IvQ2kJI4xY/JmnQDK/8Oqv3q2QR7FR6N/AZfdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8toniG8RGi4HAAUsLqvG4AVmO6/X35JrFxboVDV9SKn9/y67Pp
	Efvgdv7wcQRtfbO/KVCWAlLuO+R4A5OoRwr95WeTuudJ5DJUCK1Qlq4P
X-Gm-Gg: AZFdTZcauizG/cdf1RFfaVEvUPVLzvYjatSIHnZYoDvNdt7Xg0jpSm/QtN3CvcXKwe3
	wF9p5f74zBJkYuj5DrhKW4WnOPVMQFrTLTsy8WXAYk5YY3bATR5M4vz9Uj6bHzBocqotbT476QO
	JSRwBa/4kMsc6oqkAZirAwJc6I3fl957ujOdLFSkdjfBeHJ911sNshsTN84oXBGtfJ04R8yt4Zq
	bjMDuG+dtTIFZJmw7nTAd4a7OllGD4pirJ4YtFqin4H6yNjazTHcwN9i+QRbX/oA5AcwWrs8YxF
	A9iMy/f168DDt9HYoKhFlkQi+LcnRfCjbYuPr6PxJE97AZBnVUzPaccLRhyQgVfu/+507rs1tvj
	MiFx9JZzULe6cZMC65v5g1ynvZf5PWWm4bnhjCQmpLSfaXVmGO/UdIGzzjGvmpjzO8AnytaqyDE
	B17GkvybfLNYM8wc4Nevqv/EtD2kIrj9Db0dGCZGlgmQ+j8S+pe2Y0UqLJ0DUNDrvJiWeMeMVFu
	xmmBPbd1CicFhFD1u0cBRDzr7xt6cWmn/HvANoNuztTtEHf3DOB6+7cFyd4iA3I2PyALbqd48y6
	/hVumHK72RAoZFHLTEJOZYcBnkgnlCA04brGAg==
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b614f32638mr1055252c88.39.1796953784851;
        Thu, 10 Dec 2026 17:49:44 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:44 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7996: finish partial TX free batches
Date: Thu, 10 Dec 2026 17:49:36 -0800
Message-ID: <20261211014937.2958293-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014937.2958293-1-yyh94306@gmail.com>
References: <20261211014937.2958293-1-yyh94306@gmail.com>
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

When mt7996_mac_tx_free() encounters a truncated TXFREE notification
after releasing one or more tokens, it returns immediately and skips
mt7996_mac_sta_poll(), mt76_set_tx_blocked(false), scheduling tx_worker,
and consuming skbs queued on free_list. That leaks the already-completed
skbs and can leave TX blocked.

In addition, mt7996_mac_tx_free() dereferences tx_free[0..1] without
checking the 8-byte fixed header length and only checks the start of
cur_info (and cur_info + 1 for v7 lookahead) rather than the full 4-byte
word. In mt7996_queue_rx_skb(), passing skb->data and skb->len directly
can read past skb_headlen(skb) on a fragmented TXFREE skb, while ignoring
a failed pskb_may_pull() and truncating to skb_headlen() would discard
completions in non-linear fragments and strand their TX tokens.

Validate the fixed header and every 4-byte word (including the v7
lookahead word), break out of the loop on truncation so the cleanup and
wakeup epilogue still runs, and keep the linear fast path when
pskb_may_pull(skb, skb->len) succeeds while falling back to
allocation-free skb_header_pointer() word reads on fragmented skbs if
linearization fails.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 75 +++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..2e855a90 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1385,10 +1385,35 @@ out:
 	mt76_put_txwi(mdev, t);
 }
 
+static bool
+mt7996_mac_tx_free_word(const void *data, int len, const struct sk_buff *skb,
+			unsigned int off, u32 *val)
+{
+	__le32 word;
+
+	if (len < 0 || off > (unsigned int)len ||
+	    (unsigned int)len - off < sizeof(word))
+		return false;
+
+	if (skb) {
+		const __le32 *ptr;
+
+		ptr = skb_header_pointer(skb, off, sizeof(word), &word);
+		if (!ptr)
+			return false;
+		*val = le32_to_cpu(*ptr);
+	} else {
+		memcpy(&word, (const u8 *)data + off, sizeof(word));
+		*val = le32_to_cpu(word);
+	}
+
+	return true;
+}
+
 static void
-mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
+mt7996_mac_tx_free(struct mt7996_dev *dev, const void *data, int len,
+		   const struct sk_buff *skb)
 {
-	__le32 *tx_free = (__le32 *)data, *cur_info;
 	struct mt76_dev *mdev = &dev->mt76;
 	struct mt76_phy *phy2 = mdev->phys[MT_BAND1];
 	struct mt76_phy *phy3 = mdev->phys[MT_BAND2];
@@ -1396,12 +1421,17 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 	struct mt76_txwi_cache *txwi;
 	struct mt76_wcid *wcid = NULL;
 	LIST_HEAD(free_list);
-	struct sk_buff *skb, *tmp;
-	void *end = data + len;
+	struct sk_buff *free_skb, *tmp;
+	unsigned int off;
+	u32 hdr0, hdr1;
 	bool wake = false;
 	u16 total, count = 0;
 	u8 ver;
 
+	if (!mt7996_mac_tx_free_word(data, len, skb, 0, &hdr0) ||
+	    !mt7996_mac_tx_free_word(data, len, skb, sizeof(__le32), &hdr1))
+		return;
+
 	/* clean DMA queues and unmap buffers first */
 	mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[MT_TXQ_PSD], false);
 	mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[MT_TXQ_BE], false);
@@ -1414,21 +1444,21 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 		mt76_queue_tx_cleanup(dev, phy3->q_tx[MT_TXQ_BE], false);
 	}
 
-	ver = le32_get_bits(tx_free[1], MT_TXFREE1_VER);
+	ver = FIELD_GET(MT_TXFREE1_VER, hdr1);
 	if (WARN_ON_ONCE(ver < 5))
 		return;
 
-	total = le32_get_bits(tx_free[0], MT_TXFREE0_MSDU_CNT);
-	for (cur_info = &tx_free[2]; count < total; cur_info++) {
+	total = FIELD_GET(MT_TXFREE0_MSDU_CNT, hdr0);
+	for (off = 2 * sizeof(__le32); count < total; off += sizeof(__le32)) {
 		u32 msdu, info;
 		u8 i;
 
-		if (WARN_ON_ONCE((void *)cur_info >= end))
-			return;
+		if (WARN_ON_ONCE(!mt7996_mac_tx_free_word(data, len, skb,
+							  off, &info)))
+			break;
 		/* 1'b1: new wcid pair.
 		 * 1'b0: msdu_id with the same 'wcid pair' as above.
 		 */
-		info = le32_to_cpu(*cur_info);
 		if (info & MT_TXFREE_INFO_PAIR) {
 			struct ieee80211_sta *sta;
 			unsigned long valid_links;
@@ -1465,9 +1495,15 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 			}
 next:
 			/* ver 7 has a new DW with pair = 1, skip it */
-			if (ver == 7 && ((void *)(cur_info + 1) < end) &&
-			    (le32_to_cpu(*(cur_info + 1)) & MT_TXFREE_INFO_PAIR))
-				cur_info++;
+			if (ver == 7) {
+				u32 next_info;
+
+				if (mt7996_mac_tx_free_word(data, len, skb,
+							    off + sizeof(__le32),
+							    &next_info) &&
+				    (next_info & MT_TXFREE_INFO_PAIR))
+					off += sizeof(__le32);
+			}
 			continue;
 		} else if (info & MT_TXFREE_INFO_HEADER) {
 			u32 tx_retries = 0, tx_failed = 0, count;
@@ -1507,9 +1543,9 @@ next:
 
 	mt76_worker_schedule(&dev->mt76.tx_worker);
 
-	list_for_each_entry_safe(skb, tmp, &free_list, list) {
-		skb_list_del_init(skb);
-		napi_consume_skb(skb, 1);
+	list_for_each_entry_safe(free_skb, tmp, &free_list, list) {
+		skb_list_del_init(free_skb);
+		napi_consume_skb(free_skb, 1);
 	}
 }
 
@@ -1715,7 +1751,7 @@ bool mt7996_rx_check(struct mt76_dev *mdev, void *data, int len)
 
 	switch (type) {
 	case PKT_TYPE_TXRX_NOTIFY:
-		mt7996_mac_tx_free(dev, data, len);
+		mt7996_mac_tx_free(dev, data, len, NULL);
 		return false;
 	case PKT_TYPE_TXS:
 		for (rxd += MT_TXS_HDR_SIZE; rxd + MT_TXS_SIZE <= end; rxd += MT_TXS_SIZE)
@@ -1754,7 +1790,10 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 			break;
 		}
 
-		mt7996_mac_tx_free(dev, skb->data, skb->len);
+		if (pskb_may_pull(skb, skb->len))
+			mt7996_mac_tx_free(dev, skb->data, skb->len, NULL);
+		else
+			mt7996_mac_tx_free(dev, NULL, skb->len, skb);
 		napi_consume_skb(skb, 1);
 		break;
 	case PKT_TYPE_RX_EVENT:
-- 
2.43.0

