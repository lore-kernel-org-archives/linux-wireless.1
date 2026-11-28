Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909255;
	b=5W/IneNbd1Tx7cZx5E85RS3rd/tN7MCac7tVZjNnK5/YMxHCQVFEDiP25gjtsj+z7Pcv
	 VDfna3V4oKOzB11DpmfO1CQdZz6l2Yz5OFbpDSJP+050MsTO/dSfruxUIXRhmFwqqyiQ+
	 OL8ecTS2zNV1jIk5dTRH03oGEn4mfEG7hRVNL89KsvC/rsGNrFgmQEnX8Y1enNGhxtrV0
	 Lrdd2rC7cUB6FiRrIKcwKP51/v6/oWw1xFCKHBJ2+D4pMqHWdVJSNZCFqdBzMeD52xMNX
	 WaMPewmf/8wi8HB0yNU0A16JEPS6smnJsGin8HqxXdiytN2HuTw1yrerQ7DOsHuAKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vn7wmncLguXmH8vr23NHCIVGlXntMKRP/OqIRW6rzuo=;
	b=Rvr6Qi06s1P6zMMmCt7PUFWbe7p9PZ4A44M2Vn6VtorY7NVVS2cPe2Q2ag+WHX6th83z
	 yllOdYrB2Cj1zsNQxYlGoDDBhrR95CUYZi86sNfQBLTsQr3f3Wy2GfrFvd//nKioMPXhm
	 W5wvLyCtjRNyg43e5B3GF62H05rRFoCSuoZ4EfOafoG/0mzK3xYMJMrmKHgeGuBfHh6yK
	 fpZ4S4QNk8Sn2KYBVubPaQhrr0CZ98GkH//QCJftlj93CnLq2b/JvAphSk6hqX5G76UZY
	 BvGIYlwbU1bDbamYhU6f6oCzi6xn0BiLvj93y0xRTLUPq2SvRHrnZaUgxpAnN3s9SwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P214D04k;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B13A606A32A
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B13A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P214D04k
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a574bffso533488066b.3
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909253; x=1796514053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vn7wmncLguXmH8vr23NHCIVGlXntMKRP/OqIRW6rzuo=;
        b=P214D04kLvzlXQ3LJ0mckk+zZ8Tnn1mb0YyZRCo88R0ru3vlbgh4D+SQphxaZXS/FR
         xy1hdb7HIjIK0MvYKU5/vb1um+uucTsCIxx1l1iWVJAIrxWUPeyrYDU2fSGOHDnd6rRX
         yFNXpoIpGn4wdcKiFVIMzj43FYsM+AFXixhxAwcFs2tHJvTZz+pYe/mav3JFOv7IZQns
         xXyhumD1efr60icdxOWuGNT+8cknUPlMjkWkQw2SSFeUqVt6jmFcu60iwsHlq3CT4CVV
         dXY44ZvJMqHaZdWMq1DNd5Uk6+uCMTVhpx2SF+rHL2c1HTAqk1FFEql7wZ1Zg+sa+XMK
         VF8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909253; x=1796514053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vn7wmncLguXmH8vr23NHCIVGlXntMKRP/OqIRW6rzuo=;
        b=FHlbg4lA0VU7O5gIxxNxHQBlHNKbFRxoKI8c8F/EITIBxGV0FZ85liDb3ZPXdT5i4g
         S12GOpHw4hMv8XaO5Y7W99lt14/TXpTg1JWlt6ToQlRdSZVRat1S5MW8r9B3kSFNb8Q6
         wnrjGY7sNj3pQoTFBeTp0r5cG7z5GH5ePPwCvztM7+KVxKdltpve7w0U2OyOT0IT0vkL
         fZuM5qBF6y0RTgnlZhGfRNg8n0fFrM1tuGVBrcOn2P0BqWp6GsQmL/lZ2T5espZkkfg6
         um38ee12uVGMh4WkMl4Z8U+InWevclA/fJVPWS5I3nrUVvyVLK0aNXuRmL9YAz0EXEsl
         altQ==
X-Gm-Message-State: APuU4Z9YMBPxc6zg0mZhgTPyRXw2ZcrEit9TDNR14rPMCQwOy+ehoDFr
	dXg90W3zFFLclYSPIPwg60HQ+j6i6PrxTyv9Zn749F4ur0ioPJRVj47Gsn787hCITQ==
X-Gm-Gg: AZFdTZfIo8+c09MafP7H4lfCO0tmJQkMLS1Pk0xYxYBsNFOA0Lu1yZBirDay10hdJi4
	6QzIModOdDFiRdbqxTKz19iLXCl26wa/1qbn4du00waQ/OQ+02IBjzlH1Ts+q9vN1vsbzTn7vna
	g5wYXgDNk0Aw4rR/sdU5iEmE5C6YrWk+uUA6SYcWgsxlsDNUHriPEl3j28koYd1RX1dIi6eQa6Q
	YNBW40nIOC0WnEXXoxZEcVhot8eicN0hftoxNrsKqzIHN4xf/JJ8IzmksvGV6xNo7URFRbIbWTT
	cwDPgOONu64ggCc6jSQslG6QjKqy9pvh2O2gv6RhtRWX4G6xnbTZU4cFEdEjrwzp3gQ11FpYPoe
	XBo+Fy+EZA1GtjuhOeDTTg3GIhUGwTOzdqjDOWqTlPyWIIt2KD9cBlh1UXs2bNLP+hbeHG1odrq
	4ptan9mpqlGlYKQXu2CMD1HzX1eQqUpzIgVNSjahz4Bam40rhy5XrebeXcjSNYgguR5uOcpf5i/
	uKkf6P/Y6M6FlK+HIIJFwJNzVykjr5vx3VfBdvzyW2uD12/MQEVb0uG251LMopEM6EpITzMb3YW
	iwcewHKAmJ7Ih6ypf93ZLkqoaqjbkg1ZIi31P5lTRQLrw3/Is1OtuHfZXySJ6ROgjFJ1SPqjK92
	HGGelnp+hZEiDpINSdJiavgpsIsrRO9UZSHGpNot3uqw8kuHQi2AyzuuYv03CO3yoMjsQannQEf
	lR2+8tyzU/c0PO3hlhiqkNVXFVmJwVYwQ/IAS1KqFoT4FxYSszqbkcgWaYVEQ8pyg5lMMOe+a5i
	9KrAsMMdeL0fXnnxCaqwPHUdFiUKrmnYELYCLGekdX1JfILYAiIowPHHjBEbHimaNX+OhVbZ41F
	IWSFTUjs38FZY2aWd0rE5ARi19Sc/bZ/Yj4=
X-Received: by 2002:a17:906:785:b0:c50:5e10:71b3 with SMTP id a640c23a62f3a-c513a999557mr1812014666b.10.1795909253459;
        Sat, 28 Nov 2026 15:40:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 09/10] wifi: ath11k: stop a scheduling round when the hardware is full
Date: Sun, 29 Nov 2026 00:40:38 +0100
Message-ID: <20261128234039.2255455-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

A round dequeues a frame from mac80211 before ath11k_dp_tx() can refuse
it, and ath11k_mac_tx() then frees it. ath11k_dp_tx() returns -ENOSPC
when the ring's MSDU idr, DP_TX_IDR_SIZE - 1 ids, is full and -ENOMEM
when no TCL descriptor is free or a DMA mapping fails. Without airtime
queue limits, as with aql_enable off, nothing keeps the frames in flight
below that.

Count the ids in use per ring and end the round before a dequeue when
the idr or the TCL ring has no room, so a frame leaves the queue only
when it can be sent. A frame refused anyway, because one sent outside a
round took the last slot, still ends the round and leaves the frames
behind it queued; other errors concern only the frame. A category whose
round ended this way may have nothing of its own in flight, so mark it
and start its round from the next tx completion on the device.

Such a completion is due only while a frame is pending, so the round
ends only then. It marks the category before it reads the pending
counts, and tx completion reads the marks after the fully ordered
decrement of its frame's count, so either the round sees no frame
pending and goes on, or a completion sees the mark. With no frame
pending, a refused frame is dropped and the round goes on, as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: end a round also when the ring's MSDU idr is full (reported by
Christopher Griffin); end a round only while a frame is pending and mark
the access category before reading the pending counts; drop the
management queue from the commit message

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp.c    |  1 +
 drivers/net/wireless/ath/ath11k/dp.h    |  6 ++-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 55 +++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 54 ++++++++++++++++++++----
 6 files changed, 103 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 9e81709b98099..d28e0c043f5ed 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -715,6 +715,8 @@ struct ath11k {
 	 * other contexts that drive it
 	 */
 	spinlock_t txq_lock[IEEE80211_NUM_ACS];
+	/* access categories whose round ended for lack of room */
+	unsigned long txq_starved;
 
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 3e0a6bdfa0505..615384a4bb75e 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -1088,6 +1088,7 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		idr_init(&dp->tx_ring[i].txbuf_idr);
+		atomic_set(&dp->tx_ring[i].num_txbuf, 0);
 		spin_lock_init(&dp->tx_ring[i].tx_idr_lock);
 		spin_lock_init(&dp->tx_ring[i].wake_tx_lock);
 		dp->tx_ring[i].tcl_data_ring_id = i;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 6d99501aa269c..bf7439e8b37d0 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -85,8 +85,12 @@ struct dp_tx_ring {
 	struct dp_srng tcl_data_ring;
 	struct dp_srng tcl_comp_ring;
 	struct idr txbuf_idr;
-	/* Protects txbuf_idr and num_pending */
+	/* Protects txbuf_idr; num_txbuf changes with it and is read without */
 	spinlock_t tx_idr_lock;
+	/* MSDU ids in use, one per frame between ath11k_dp_tx() and its
+	 * completion
+	 */
+	atomic_t num_txbuf;
 	/* Serializes wake_tx_queue operations for this ring */
 	spinlock_t wake_tx_lock;
 	struct hal_wbm_release_ring *tx_status;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d4c6367f6d79e..e193aea6cf6f1 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -79,6 +79,35 @@ enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher)
 	}
 }
 
+/* The caller holds tx_ring->tx_idr_lock. */
+static struct sk_buff *ath11k_dp_tx_idr_remove(struct dp_tx_ring *tx_ring,
+					       int msdu_id)
+{
+	struct sk_buff *msdu;
+
+	msdu = idr_remove(&tx_ring->txbuf_idr, msdu_id);
+	if (msdu)
+		atomic_dec(&tx_ring->num_txbuf);
+
+	return msdu;
+}
+
+/**
+ * ath11k_dp_tx_idr_has_room() - tell whether ath11k_dp_tx() can take a frame
+ * @tx_ring: the ring the frame would go to first
+ *
+ * ath11k_dp_tx() allocates the frame's MSDU id from the ring's idr, which
+ * holds DP_TX_IDR_SIZE - 1 ids and frees one when the frame completes. A
+ * caller that takes a frame from mac80211 only to have it refused for a full
+ * idr loses the frame, so it checks first.
+ *
+ * Return: true if the idr has an id free.
+ */
+bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring)
+{
+	return atomic_read(&tx_ring->num_txbuf) < DP_TX_IDR_SIZE - 1;
+}
+
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb)
 {
@@ -123,6 +152,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
 			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+	if (likely(ret >= 0))
+		atomic_inc(&tx_ring->num_txbuf);
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
@@ -274,8 +305,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	idr_remove(&tx_ring->txbuf_idr,
-		   FIELD_GET(DP_TX_DESC_ID_MSDU_ID, ti.desc_id));
+	ath11k_dp_tx_idr_remove(tx_ring,
+				FIELD_GET(DP_TX_DESC_ID_MSDU_ID, ti.desc_id));
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (tcl_ring_retry)
@@ -354,7 +385,7 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	struct ath11k_skb_cb *skb_cb;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = idr_remove(&tx_ring->txbuf_idr, msdu_id);
+	msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -400,7 +431,7 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 
 		spin_lock_bh(&tx_ring->tx_idr_lock);
 		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
-			idr_remove(&tx_ring->txbuf_idr, msdu_id);
+			ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
 			__skb_queue_tail(&pending, msdu);
 		}
 		spin_unlock_bh(&tx_ring->tx_idr_lock);
@@ -433,7 +464,7 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	u8 flags;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = idr_remove(&tx_ring->txbuf_idr, ts->msdu_id);
+	msdu = ath11k_dp_tx_idr_remove(tx_ring, ts->msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -876,7 +907,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		}
 
 		spin_lock(&tx_ring->tx_idr_lock);
-		msdu = idr_remove(&tx_ring->txbuf_idr, msdu_id);
+		msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "tx completion for unknown msdu_id %d\n",
 				    msdu_id);
@@ -899,8 +930,18 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	/* A completion returns the airtime the frame was charged, which is
 	 * what an airtime-limited station in that access category is waiting
 	 * on. The arrivals that would otherwise start a round are themselves
-	 * queued behind that limit.
+	 * queued behind that limit. It also frees the ring space and MSDU ids
+	 * that a round ended early on any radio is waiting on. The fully
+	 * ordered decrement of num_tx_pending orders the read of the mark
+	 * after the frame is counted done.
 	 */
+	for (i = 0; i < ab->num_radios; i++) {
+		ar = ab->pdevs[i].ar;
+		if (unlikely(READ_ONCE(ar->txq_starved)))
+			push |= xchg(&ar->txq_starved, 0) <<
+				(i * IEEE80211_NUM_ACS);
+	}
+
 	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
 		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
 					   i % IEEE80211_NUM_ACS);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 977cb48de7c0a..54c6f7363dcec 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -21,6 +21,7 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts);
 int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
+bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 461f06336bea7..e82efca9ac8d7 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6519,9 +6519,9 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 	return 0;
 }
 
-static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
-			     struct ieee80211_tx_control *control,
-			     struct sk_buff *skb)
+static int ath11k_mac_tx(struct ieee80211_hw *hw,
+			 struct ieee80211_tx_control *control,
+			 struct sk_buff *skb)
 {
 	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
 	struct ath11k *ar = hw->priv;
@@ -6553,7 +6553,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 				    ret);
 			ieee80211_free_txskb(ar->hw, skb);
 		}
-		return;
+		return ret;
 	}
 
 	if (control->sta) {
@@ -6567,6 +6567,15 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		ath11k_warn(ar->ab, "failed to transmit frame %d\n", ret);
 		ath11k_dp_tx_drop(ar, control->sta, skb);
 	}
+
+	return ret;
+}
+
+static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
+			     struct ieee80211_tx_control *control,
+			     struct sk_buff *skb)
+{
+	ath11k_mac_tx(hw, control, skb);
 }
 
 void ath11k_mac_drain_tx(struct ath11k *ar)
@@ -10082,6 +10091,26 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	return ret;
 }
 
+/* A round that stops for lack of room is restarted by the next tx completion
+ * on the device, which reads the mark after counting its frame done. Mark
+ * first, then check that a frame is still pending, or no completion is due.
+ */
+static bool ath11k_mac_mark_txq_starved(struct ath11k *ar, u8 ac)
+{
+	struct ath11k_base *ab = ar->ab;
+	int i;
+
+	set_bit(ac, &ar->txq_starved);
+	/* pairs with the decrement of num_tx_pending in tx completion */
+	smp_mb__after_atomic();
+
+	for (i = 0; i < ab->num_radios; i++)
+		if (atomic_read(&ab->pdevs[i].ar->dp.num_tx_pending))
+			return true;
+
+	return false;
+}
+
 static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 {
 	struct ieee80211_tx_control control = {
@@ -10093,6 +10122,7 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 	struct sk_buff *skb;
 	u32 ring_selector;
 	int num_free;
+	int ret;
 	u8 ring_id;
 
 	ring_selector = ar->ab->hw_params.hw_ops->get_ring_selector(txq->ac);
@@ -10102,7 +10132,9 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 
 	/* ieee80211_tx_dequeue() applies the airtime queue limit, so a
 	 * selection ends where that limit binds or the queue empties. A full
-	 * TCL ring ends the whole round.
+	 * TCL ring or MSDU idr ends the whole round before a frame is taken
+	 * from the queue, and so does a frame the hardware refuses anyway,
+	 * as long as a frame in flight will restart it.
 	 */
 	while (1) {
 		if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH,
@@ -10115,9 +10147,11 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 		num_free = ath11k_hal_srng_src_num_free(ar->ab, tcl_ring, true);
 		spin_unlock_bh(&tcl_ring->lock);
 
-		if (num_free == 0) {
+		if (num_free == 0 || !ath11k_dp_tx_idr_has_room(tx_ring)) {
 			spin_unlock_bh(&tx_ring->wake_tx_lock);
-			return -ENOSPC;
+			if (ath11k_mac_mark_txq_starved(ar, txq->ac))
+				return -ENOSPC;
+			continue;
 		}
 
 		skb = ieee80211_tx_dequeue(hw, txq);
@@ -10126,9 +10160,13 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 			break;
 		}
 
-		ath11k_mac_op_tx(hw, &control, skb);
+		ret = ath11k_mac_tx(hw, &control, skb);
 
 		spin_unlock_bh(&tx_ring->wake_tx_lock);
+
+		if (unlikely(ret == -ENOSPC || ret == -ENOMEM) &&
+		    ath11k_mac_mark_txq_starved(ar, txq->ac))
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

