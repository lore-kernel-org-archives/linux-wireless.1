Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912243;
	b=obM0jWhRTVb32fAZ6/t2FteJBrRK/vbmGSpaWRzuwybKwx97K/sf5Z+pKPbgqSAni7k/
	 1ZUE6E3qRw7k/trW09UGTNmLWXBrZ9SHKAbJ52xEB5fcAgEN7EX39xXVj545cEh1Kgk3s
	 gdBZ0l5+BddfuuPb2M5PbiuYuvHX813ViH3OVUQ5ZrNeeo3m29a6IpejLs01R1iVaPh3A
	 PoLa10bpAgr9xpcIr5toYhdQ3cEmvziUqN93KzPiWuO8FyKf2yAz+2BUCCLn++aAo8lAb
	 o8yn4uVqL8Pa+gHunUHuAfjFqmoRQKpem/1ws4q78UiIXmRz7k6tICRsImrg6cskMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x2nS4fVxNWQIC7se4JOIddN+zQmsAXdjnswnOp7GCEM=;
	b=X4hvZeTPw+urt0MsQfPZOXjQEethRdSOZl3fjEjWaB1XK+Xjk9+UC99XnHcRXG47Z2ai
	 h3SVOh2abf5tLYzSf/40+2mm14DOkSIEQMXUPHBtggwzTHkLsE3WmrjKwlpHOSF9bmLU+
	 WRs1Zlb/AqUo7GyfLKPlft9WV0St24uAKIAfwJrpy0PlIuMOI91HAsPunl9apWk7SpXFy
	 OkXD3zKHZKKtNnt9sDkrBSwlVEUkSS5QoYSrICDiFiq6r7TexYOpJEt0vxnmfnJtObgsP
	 ibIr+Ql89Ri4EURBH4D5jY6NlrltytkBwPdnK6h7Ct2iBA+d2J6MehlSffVjcKayqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Flf841pS;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3361E606A33D
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3361E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Flf841pS
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso1387221666b.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 16:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912241; x=1796517041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2nS4fVxNWQIC7se4JOIddN+zQmsAXdjnswnOp7GCEM=;
        b=Flf841pStY4t8NULUZXxJH6/KtcdBdaaIjPiHnFfQjH8ykeKbDXbsHt7vtfYdY2Z0S
         3+amNfi6eg66e2sT3JJ2yl0YT4Lpihi7vuUZj5o3DbRbz3WgJ0NLRlWVIJhnJf3BGDdq
         TO9u0mUCnG4x/JxkSrEIFb7TUQw0E+SAuZHZlWCQNXYyLI5B9hDgB7CNt2Tw7n2NJTTZ
         JeGZWsmAqjJifM4gTpkOHqGh+7Gdf/tflXezft5Y5dluFeqch07sVI59jGBJpuKXtQP8
         fzlWcx96/jM/sCWRAE2LRaznY8y1+EU/xHCPfzn/3y32AFd7OyPAwTXea9J4GvOo6foj
         ohhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912241; x=1796517041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x2nS4fVxNWQIC7se4JOIddN+zQmsAXdjnswnOp7GCEM=;
        b=0o0d/BtD2X8mzicBuw9QDPrmbDmNWOq1s9A5IOysW+/Jc8080x7b5Ch5Uxz/Sl+3uS
         mueCchklx1wq9iyF1I8X5AZPipOBXhzgf1pULclTRIo+iThQSUR25yyNvKZoCsLHWEVT
         5Vi/5407rqVX4Z1czCaHoj6KptIT3iXp9QdWXn+dwbOXZlivwATu44gU9DLJ0lJ9N1zt
         NcXjMy6dwvpQAkx8Ccw+RVKkmRfAGWEA5bWa+Ee5GadhHQ+SdJc1KOCJmWNEl/DXgwU4
         aT32CoQVcBPIg3Vi1ryaZXpBv7Y49TxMhnD6n7E3K3EAIw+GfnmOLXAZVFLwmgkYkw3G
         PpSg==
X-Gm-Message-State: APuU4Z85Sy7Nviv76J7pP1Bdc08m09Y14SaC0q74hI3H83/6LrKfhTR7
	7/H1fWWVGColZ+5iHaP8uk7Eol8IKwumKrK3C3dC6tSyMcjU4Slu6TdFGm3kygRhFv+/o2kYcOM
	V6dkEvbDo
X-Gm-Gg: AZFdTZdf4F81XzojbESu6TMw/+4mAOrQn4AcIWxoAErCuYOVixR2lcdUv8Ruz8+SR0N
	1a5bFi0LwT9hCloXWgcchmRJIRYfob3N1dShEfP2OzLYVk3DSKs9E7dWsLCJtgveoce9/CrsPS8
	MBwrZkHPmFVeHM1PjgCtsklwKofSDPyi67W9KyfUIj6c/E7jmqfSMJMUNccMPUzLMCiX/bMKH3I
	u1DYPvaeCqi0LJurorSddRXDW6MhlgNw8jPrr6xb6cM13ok3kOf2Pb0P8qV/K1fKdMDhaiffasD
	2T3WRt5uM94JoNHKwO/CNvdMSZyNfuR5IpMpeuqNnM58+18IX/DgtUk6JBSw6/P9cnAz+MtpRNw
	jlYaFxiwa0dAy9596dzdxYHH9CU/RDL3jNM/yjqloDo8W2w4KlIQCHMGApcu/tOCNzYkqXlbk1B
	BQSb53i4tjrjhs/V3T5TwYVWwRPG+KJLnvmTOhTdJ226Mv5dHvxd1GLyny91WSXHvLcPQ0OP+01
	iaDCtRkcexqhYD9lm3F5i0ciavg8lKoLQ6S91JUqUsFx2bT+fvnoMJ54cefr9v6CHyGBML6EVA9
	emrlphReH4xHfIZkOKHca2FRFqH1v7M7sNyXX6tE2H5lE5CnskM97KJDoy7EMbpPj7G9L2T/BzC
	9JHLiL75Lbpf7AWs5aOpQehclacA7ASXOkbyFwcLyhJUTXVJuRT1pnQUmdoSox5yhoHP6r11XL4
	gXu+0vYNt3C2IaXLvd/6cYUFjFzqaqss3xGkuwOMzkG2cIBLCHvxBKDtIOfbp5t0yDf4Pm0YYjf
	i78cREpQywJgHqpzF1xMjWlJXmjDXno6AqOjoh1hq0hbTUoVgaONdUtbjJDTAh4K9tGWg601Q96
	Ql5Ywk7gDwGnzmj5sgRGQr/XsBQasV0Cfg==
X-Received: by 2002:a05:6402:914:b0:6bb:db98:d965 with SMTP id 4fb4d7f45d1cf-6bbdb98dbc0mr274413a12.13.1795912241523;
        Sat, 28 Nov 2026 16:30:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 4/9] wifi: ath11k: replace the TX buffer IDR with a table
Date: Sun, 29 Nov 2026 01:30:30 +0100
Message-ID: <20261129003035.214349-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

Every transmitted frame took a buffer id from an IDR when it was queued
and gave it back on completion. Keep the ids of each TCL ring in a table
indexed by id with a stack of the free ones, so both steps take constant
time. The id range stays the one the IDR handed out. The recovery path
that returns the frames a crashed firmware holds walks the table as
well. ath11k_dp_tx_idr_has_room() now reads the count of free ids, and
the num_txbuf counter it read until now goes away.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: commit message: the paragraph that followed Tested-on moved above it.

 drivers/net/wireless/ath/ath11k/dp.c    |  30 ++++---
 drivers/net/wireless/ath/ath11k/dp.h    |  11 ++-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 104 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/dp_tx.h |   2 +
 drivers/net/wireless/ath/ath11k/mac.c   |  20 +++--
 5 files changed, 115 insertions(+), 52 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 833feb981cfc0..e7eab9857f291 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -1015,17 +1015,21 @@ void ath11k_dp_vdev_tx_attach(struct ath11k *ar, struct ath11k_vif *arvif)
 	ath11k_dp_update_vdev_search(arvif);
 }
 
-static int ath11k_dp_tx_pending_cleanup(int buf_id, void *skb, void *ctx)
+static void ath11k_dp_tx_pending_cleanup(struct ath11k_base *ab,
+					 struct dp_tx_ring *tx_ring)
 {
-	struct ath11k_base *ab = ctx;
-	struct sk_buff *msdu = skb;
+	struct sk_buff *msdu;
+	u32 id;
 
-	dma_unmap_single(ab->dev, ATH11K_SKB_CB(msdu)->paddr, msdu->len,
-			 DMA_TO_DEVICE);
-
-	dev_kfree_skb_any(msdu);
+	for (id = 0; tx_ring->bufs && id < DP_TX_IDR_SIZE - 1; id++) {
+		msdu = tx_ring->bufs[id];
+		if (!msdu)
+			continue;
 
-	return 0;
+		dma_unmap_single(ab->dev, ATH11K_SKB_CB(msdu)->paddr,
+				 msdu->len, DMA_TO_DEVICE);
+		dev_kfree_skb_any(msdu);
+	}
 }
 
 void ath11k_dp_free(struct ath11k_base *ab)
@@ -1042,9 +1046,8 @@ void ath11k_dp_free(struct ath11k_base *ab)
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		spin_lock_bh(&dp->tx_ring[i].tx_idr_lock);
-		idr_for_each(&dp->tx_ring[i].txbuf_idr,
-			     ath11k_dp_tx_pending_cleanup, ab);
-		idr_destroy(&dp->tx_ring[i].txbuf_idr);
+		ath11k_dp_tx_pending_cleanup(ab, &dp->tx_ring[i]);
+		ath11k_dp_tx_bufs_free(&dp->tx_ring[i]);
 		spin_unlock_bh(&dp->tx_ring[i].tx_idr_lock);
 		kfree(dp->tx_ring[i].tx_status);
 		dp->tx_ring[i].tx_status = NULL;
@@ -1093,8 +1096,9 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
-		idr_init(&dp->tx_ring[i].txbuf_idr);
-		atomic_set(&dp->tx_ring[i].num_txbuf, 0);
+		ret = ath11k_dp_tx_bufs_init(&dp->tx_ring[i]);
+		if (ret)
+			goto fail_cmn_srng_cleanup;
 		spin_lock_init(&dp->tx_ring[i].tx_idr_lock);
 		spin_lock_init(&dp->tx_ring[i].wake_tx_lock);
 		dp->tx_ring[i].tcl_data_ring_id = i;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index bf7439e8b37d0..f3dcba777a34d 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -84,13 +84,12 @@ struct dp_tx_ring {
 	u8 tcl_data_ring_id;
 	struct dp_srng tcl_data_ring;
 	struct dp_srng tcl_comp_ring;
-	struct idr txbuf_idr;
-	/* Protects txbuf_idr; num_txbuf changes with it and is read without */
+	/* Buffers by the id their descriptor carries, and the ids not in use */
+	struct sk_buff **bufs;
+	u32 *free_ids;
+	u32 num_free;
+	/* Protects bufs and free_ids */
 	spinlock_t tx_idr_lock;
-	/* MSDU ids in use, one per frame between ath11k_dp_tx() and its
-	 * completion
-	 */
-	atomic_t num_txbuf;
 	/* Serializes wake_tx_queue operations for this ring */
 	spinlock_t wake_tx_lock;
 	struct hal_wbm_release_ring *tx_status;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 9e753a0f0f35b..c30c65929e312 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -79,33 +79,88 @@ enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher)
 	}
 }
 
-/* The caller holds tx_ring->tx_idr_lock. */
-static struct sk_buff *ath11k_dp_tx_idr_remove(struct dp_tx_ring *tx_ring,
-					       int msdu_id)
+/*
+ * The ids a ring hands out, as a table indexed by id with a stack of the free
+ * ones: the completion's cookie names the buffer directly. Callers of the id
+ * helpers hold tx_idr_lock.
+ */
+int ath11k_dp_tx_bufs_init(struct dp_tx_ring *tx_ring)
 {
-	struct sk_buff *msdu;
+	u32 id;
+
+	tx_ring->bufs = kvcalloc(DP_TX_IDR_SIZE - 1, sizeof(*tx_ring->bufs),
+				 GFP_KERNEL);
+	tx_ring->free_ids = kvcalloc(DP_TX_IDR_SIZE - 1,
+				     sizeof(*tx_ring->free_ids), GFP_KERNEL);
+	if (!tx_ring->bufs || !tx_ring->free_ids) {
+		ath11k_dp_tx_bufs_free(tx_ring);
+		return -ENOMEM;
+	}
+
+	tx_ring->num_free = 0;
+	for (id = DP_TX_IDR_SIZE - 1; id--;)
+		tx_ring->free_ids[tx_ring->num_free++] = id;
+
+	return 0;
+}
+
+void ath11k_dp_tx_bufs_free(struct dp_tx_ring *tx_ring)
+{
+	kvfree(tx_ring->bufs);
+	kvfree(tx_ring->free_ids);
+	tx_ring->bufs = NULL;
+	tx_ring->free_ids = NULL;
+	tx_ring->num_free = 0;
+}
+
+static int ath11k_dp_tx_buf_get_id(struct dp_tx_ring *tx_ring,
+				   struct sk_buff *skb)
+{
+	u32 id;
+
+	if (unlikely(!tx_ring->num_free))
+		return -ENOSPC;
+
+	id = tx_ring->free_ids[--tx_ring->num_free];
+	tx_ring->bufs[id] = skb;
+
+	return id;
+}
+
+static struct sk_buff *ath11k_dp_tx_buf_put_id(struct dp_tx_ring *tx_ring,
+					       u32 id)
+{
+	struct sk_buff *skb;
+
+	if (unlikely(id >= DP_TX_IDR_SIZE - 1))
+		return NULL;
+
+	skb = tx_ring->bufs[id];
+	if (unlikely(!skb))
+		return NULL;
 
-	msdu = idr_remove(&tx_ring->txbuf_idr, msdu_id);
-	if (msdu)
-		atomic_dec(&tx_ring->num_txbuf);
+	tx_ring->bufs[id] = NULL;
+	tx_ring->free_ids[tx_ring->num_free++] = id;
 
-	return msdu;
+	return skb;
 }
 
 /**
  * ath11k_dp_tx_idr_has_room() - tell whether ath11k_dp_tx() can take a frame
  * @tx_ring: the ring the frame would go to first
  *
- * ath11k_dp_tx() allocates the frame's MSDU id from the ring's idr, which
- * holds DP_TX_IDR_SIZE - 1 ids and frees one when the frame completes. A
- * caller that takes a frame from mac80211 only to have it refused for a full
- * idr loses the frame, so it checks first.
+ * ath11k_dp_tx() takes the frame's MSDU id from the ring's free ids, of which
+ * there are DP_TX_IDR_SIZE - 1, and the frame's completion returns it. A caller
+ * that takes a frame from mac80211 only to have it refused for want of an id
+ * loses the frame, so it checks first. The count is read without tx_idr_lock:
+ * an id taken in between costs that one frame, as before the check.
  *
- * Return: true if the idr has an id free.
+ * Return: true if an id is free.
  */
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring)
 {
-	return atomic_read(&tx_ring->num_txbuf) < DP_TX_IDR_SIZE - 1;
+	/* Read without tx_idr_lock: a stale count costs at most one frame. */
+	return data_race(tx_ring->num_free) != 0;
 }
 
 /*
@@ -158,10 +213,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	tx_ring = &dp->tx_ring[ti.ring_id];
 
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	if (likely(ret >= 0))
-		atomic_inc(&tx_ring->num_txbuf);
+	ret = ath11k_dp_tx_buf_get_id(tx_ring, skb);
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
@@ -320,7 +372,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ath11k_dp_tx_idr_remove(tx_ring,
+	ath11k_dp_tx_buf_put_id(tx_ring,
 				FIELD_GET(DP_TX_DESC_ID_MSDU_ID, ti.desc_id));
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
@@ -400,7 +452,7 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	struct ath11k_skb_cb *skb_cb;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
+	msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -445,9 +497,11 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 		tx_ring = &ab->dp.tx_ring[i];
 
 		spin_lock_bh(&tx_ring->tx_idr_lock);
-		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
-			ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
-			__skb_queue_tail(&pending, msdu);
+		for (msdu_id = 0; tx_ring->bufs && msdu_id < DP_TX_IDR_SIZE - 1;
+		     msdu_id++) {
+			msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
+			if (msdu)
+				__skb_queue_tail(&pending, msdu);
 		}
 		spin_unlock_bh(&tx_ring->tx_idr_lock);
 	}
@@ -479,7 +533,7 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	u8 flags;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = ath11k_dp_tx_idr_remove(tx_ring, ts->msdu_id);
+	msdu = ath11k_dp_tx_buf_put_id(tx_ring, ts->msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -943,7 +997,7 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 		}
 
 		spin_lock(&tx_ring->tx_idr_lock);
-		msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
+		msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "tx completion for unknown msdu_id %d\n",
 				    msdu_id);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 35ec4e45af36d..252e0222e7076 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,8 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
+int ath11k_dp_tx_bufs_init(struct dp_tx_ring *tx_ring);
+void ath11k_dp_tx_bufs_free(struct dp_tx_ring *tx_ring);
 int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 				    int budget);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index cfbd80edeee42..93d9cb9d7038b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7364,15 +7364,20 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 	return ret;
 }
 
-static int ath11k_mac_vif_unref(int buf_id, void *skb, void *ctx)
+static void ath11k_mac_vif_unref(struct dp_tx_ring *tx_ring,
+				 struct ieee80211_vif *vif)
 {
-	struct ieee80211_vif *vif = ctx;
-	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
+	struct ath11k_skb_cb *skb_cb;
+	u32 id;
 
-	if (skb_cb->vif == vif)
-		skb_cb->vif = NULL;
+	for (id = 0; id < DP_TX_IDR_SIZE - 1; id++) {
+		if (!tx_ring->bufs[id])
+			continue;
 
-	return 0;
+		skb_cb = ATH11K_SKB_CB(tx_ring->bufs[id]);
+		if (skb_cb->vif == vif)
+			skb_cb->vif = NULL;
+	}
 }
 
 static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
@@ -7437,8 +7442,7 @@ static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		spin_lock_bh(&ab->dp.tx_ring[i].tx_idr_lock);
-		idr_for_each(&ab->dp.tx_ring[i].txbuf_idr,
-			     ath11k_mac_vif_unref, vif);
+		ath11k_mac_vif_unref(&ab->dp.tx_ring[i], vif);
 		spin_unlock_bh(&ab->dp.tx_ring[i].tx_idr_lock);
 	}
 
-- 
2.53.0

