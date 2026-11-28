Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909251;
	b=ALFJNzxIVfJahFqAy1ZQjyNR1pUj0eYKvclL8Bp1NWrXkDfChBpj//IQ9E5grozS1VUv
	 O/KYtlHr0xpFWttzzP4PvS7GFGPbuh8Vqrl4sGh2676jwoFOZazdmDCa1w8TvYZMePwju
	 O9IZh/KCj5d54M/o7QoqwRPkPBD76Hk4MWMzAY6YEV3DVJ1YyYQhW7t2My8SK3RiBC6yj
	 Faa1g3igogDmFTchITY3Hh4iCUWqJm5/poZj7hc01Mp6ti/uBdOMjTtxgVC5uiXsrY13K
	 SdXbyhSjA5RkDncGfCiNxur2JNNvJfs/ztzl6pbwwbvivGPCGOVv/bVEkLHVRTGcPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=;
	b=Kbskxo5/ZmYFhkBrMBPKP0wjJL8IU9sFlmDzr8zcApK1epoizjIQjtaOdPOGndMtAKY+
	 yGTWoTL8113Y31Zs0BSUc6+91G8Cec76fffN0z2Fu3byotF01U76HI2nsd1r3SacYaKDk
	 ywwna5Ucnxc6yDgAnAOEuUI1A4UdY27BBYtLw1aktOqP3Ad8RVT59du+KhorFvKs/0LCP
	 X8G3OghdWGFQYzueOC4AjO/zI1VgHVObioIQNqbDGMYA/pyFogdeyaJkLlmSrsoNu7n57
	 9NcAqDEe11PcdWCIW0WtJW+/Sw+4MzPn3hW5uKdTRZUoyq6zcKCEo9Y+4QfmvsHcLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PsAspCg6;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43438606A6A6
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43438606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PsAspCg6
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso625418866b.2
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909249; x=1796514049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=;
        b=PsAspCg6DZo68U4hNwy/ad0OcIU3YyP/VWjoVjrV6GM2ZEUjYeFs5dVBUNVqa7rs44
         A7FzvTATZVg9iWze0yMx1eDcmNMe8glQy7/iv4lzDihfxT5CUEVnHFls8GkVY0wF09Et
         9quuZ2P68pTxEc3ZGUw8TnB9QkjHDBqRqBwbIHFiVPRkCmdswGyLC5FBxnKTPVRB0axq
         3vgr6Rs3xnKX2YPkJfUWyWZgEMXlNd5RUzCbEaI4yvJgjtO3BR8taBXkt1xLUqGXYds/
         A8B8ZBHFx3VBrlDOQrDWO6LfTo1NR9Q4j+GPWdZe18ASwJLfedQ+ZCLa/uzMW+0y8ear
         NXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909249; x=1796514049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hrQw2p3Jwj2b1QFHUzeXlt3tHoR32NtdMWum2pR2PA=;
        b=ZEuWI2Jb/ivNd9JXhBVOqBlgG20U0jgIAHTGttgebGdP5aw5Zw12/1S85JyY0ZSegV
         iO/veZxh7eseizySUeYJpkzXzJmB/nEZ/DBlhMfSuy8ouzuqMSLzAcsY9T7mPo0bYnCG
         AIe8207jRk6z6Jr+Nt/VqnpBl90Dekxjupt8RobxPHHJAd2sg/AcAUiUR4OdYukfMTEz
         omxqOV9pWwzlUn9rL1hhvmiLpwhm7/hp6NBGGMtWRiPwfH2drF9kyxHJXX6CzqF/vKEt
         m0nPRsswFAYrXOLWc+DGEHbjMy7SMgBMbN2K8BUt4Vz1zsVuP2zvr5zLA6p65c9dLmYm
         0MsQ==
X-Gm-Message-State: APuU4Z/PPSc4t1P1wa+T+pl1u915oGJn14FYqsgnN82HgIUJJgAC58so
	B+meBFG9oFAa1u5JVjB6ZdPdqgzToBV2xXylZB6ykGzPKsyDBAaHPj/CrsJWh9ITdg==
X-Gm-Gg: AZFdTZfo+FJHZCBF/eqLFlUBpxPmq3Mu4bPq7D/ACLYt5MYFvaND37eveyfg3ZKVxFz
	eNkADFNP4jZUhopB2HRGrI8JR4yraBxt+l1FMDuKokuzzHHhFzMon2b9b97sj8NLY6EWlwFICqa
	bdhj5RGErroyBbcfBt7PPSgbpQYeIythKashAegMuiLr8dMmUcsVmYKmsOLxnpSe5B1zI9gj4Bx
	mBF6q6N49qhIiTU9OCbz4Cld7D3RSG1e/VNX6sOgzBPDT5104RKzcCwLIjCZIS9Ui+L1gRpsb9a
	GyaIGBCkDmR8ZTJYxyVQlQYxNy7JKX10P3O4rFYQsSVePczynlbzcjVF4aVKoJ5DmqSJzMQyzkl
	s6EV3fwJ1xq/93DCgyCnMr5NKqfsP6FGSIv67QNShEeWEfo6FPYiK6Rr0KTWZ29K9XP21WElj8l
	JLNWi9u1k/9oqJgFPSg53j++GkJ2pHQsyarqkj8zagN8AiUjfFji9jZKVS1mbJi3Ks85UNU3s3Y
	VYRYaG7JpvuVrZ3KhRJTfRFh040SCdw6b/aREYsLlvF792Z6q7jKhTJs7mVt8egBTOD8OgswaLi
	1tRiOtAuaweKXvM9hGh0vbgZsgFL200nvBtnMB4Uu8X6WOphMuZCXDbwwI51RNfI6EWQT1aMbNU
	dHpp6VrjmKc4wmK7pQh026JH+TiRlzbLOwOb/UfZ2wPZ0Gc2qDd9qa/i9sExh6pYDzCehfqm8Iw
	luvgfmQDFCZfwwcDZhH8V+TSDKYEnvL20SjZo4y9UmdMPcWqQsiuDQNAR6QZ+uHKPWo/+hMIb+U
	8cwgSkIFWA2/nFltcofIO2mFifCOecfRCbsgD0zGTtaPSjTzt+Q5KE7nqsJ7tl25N0LEBxcePhB
	Kt/jDqFNK2ksJA==
X-Received: by 2002:a17:906:2ed1:b0:c46:8909:963b with SMTP id a640c23a62f3a-c513a5ec7f6mr1889470766b.9.1795909249589;
        Sat, 28 Nov 2026 15:40:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:48 -0800 (PST)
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
Subject: [PATCH ath-next v7 07/10] wifi: ath11k: run the TXQ scheduler on tx completion
Date: Sun, 29 Nov 2026 00:40:36 +0100
Message-ID: <20261128234039.2255455-8-julius@bairaktaris.de>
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

A station at its airtime queue limit gets airtime back only when the
hardware completes its frames, but ath11k starts a round only from
wake_tx_queue, so the backlog waits for the next frame from the stack.
Start a round for each access category, taken from the frame's queue
mapping, that a reaped completion belonged to, whether the hardware or
the firmware released the frame.

TCP download from a wired host to one 1x1 VHT80 station, BE
aql_txq_limit 500/1000 us, 20 s, three interleaved runs per arm, sender
RTT:

                    Mbit/s              RTT mean ms   RTT max ms
  with this patch   94.5, 94.4, 94.6    68, 62, 67    126, 135, 121
  without           74.0, 78.5, 72.4    28, 27, 27     55,  40,  40

Without it the link idles between arrivals, which also lowers its RTT.
At the default limits both arms reach 88 to 95 Mbit/s.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change; rebased over patch 2

 drivers/net/wireless/ath/ath11k/dp_tx.c | 33 +++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   |  7 ++++++
 drivers/net/wireless/ath/ath11k/mac.h   |  1 +
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d4c98a2459ff0..d4c6367f6d79e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -346,7 +346,8 @@ static void ath11k_dp_tx_drop_queued(struct ath11k *ar, struct sk_buff *msdu)
 
 static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 				    int msdu_id,
-				    struct dp_tx_ring *tx_ring)
+				    struct dp_tx_ring *tx_ring,
+				    unsigned long *push)
 {
 	struct ath11k *ar;
 	struct sk_buff *msdu;
@@ -367,6 +368,8 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	ar = ab->pdevs[mac_id].ar;
+	__set_bit(mac_id * IEEE80211_NUM_ACS + skb_get_queue_mapping(msdu),
+		  push);
 	ath11k_dp_tx_drop_queued(ar, msdu);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
@@ -416,7 +419,8 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 static void
 ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 				 struct dp_tx_ring *tx_ring,
-				 struct ath11k_dp_htt_wbm_tx_status *ts)
+				 struct ath11k_dp_htt_wbm_tx_status *ts,
+				 unsigned long *push)
 {
 	struct ieee80211_tx_status status = {};
 	struct sk_buff *msdu;
@@ -446,6 +450,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	vif = skb_cb->vif;
 	flags = skb_cb->flags;
 	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
+	__set_bit(ar->pdev_idx * IEEE80211_NUM_ACS +
+		  skb_get_queue_mapping(msdu), push);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
@@ -498,7 +504,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     u32 msdu_id, struct dp_tx_ring *tx_ring,
+				     unsigned long *push)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -523,12 +530,12 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		else
 			ts.peer_id = HTT_INVALID_PEER_ID;
 
-		ath11k_dp_tx_htt_tx_complete_buf(ab, tx_ring, &ts);
+		ath11k_dp_tx_htt_tx_complete_buf(ab, tx_ring, &ts, push);
 
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring, push);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -817,9 +824,10 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct sk_buff *msdu;
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
+	unsigned long push = 0;
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
+	u8 mac_id, i;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -863,7 +871,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 			ath11k_dp_tx_process_htt_tx_complete(ab,
 							     (void *)tx_status,
 							     mac_id, msdu_id,
-							     tx_ring);
+							     tx_ring, &push);
 			continue;
 		}
 
@@ -879,12 +887,23 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		spin_unlock(&tx_ring->tx_idr_lock);
 
 		ar = ab->pdevs[mac_id].ar;
+		__set_bit(mac_id * IEEE80211_NUM_ACS + skb_get_queue_mapping(msdu),
+			  &push);
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
 
 		ath11k_dp_tx_complete_msdu(ar, msdu, &ts);
 	}
+
+	/* A completion returns the airtime the frame was charged, which is
+	 * what an airtime-limited station in that access category is waiting
+	 * on. The arrivals that would otherwise start a round are themselves
+	 * queued behind that limit.
+	 */
+	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
+		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
+					   i % IEEE80211_NUM_ACS);
 }
 
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0744d02b8dc84..5312f0d8faf34 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10159,6 +10159,13 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 	ath11k_mac_schedule_txq(hw->priv, txq->ac);
 }
 
+void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac)
+{
+	rcu_read_lock();
+	ath11k_mac_schedule_txq(ar, ac);
+	rcu_read_unlock();
+}
+
 static const struct ieee80211_ops ath11k_ops = {
 	.tx				= ath11k_mac_op_tx,
 	.wake_tx_queue			= ath11k_mac_op_wake_tx_queue,
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index 127cb476b44b7..b78a357b5472e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -161,6 +161,7 @@ struct ath11k *ath11k_mac_get_ar_by_vdev_id(struct ath11k_base *ab, u32 vdev_id)
 struct ath11k *ath11k_mac_get_ar_by_pdev_id(struct ath11k_base *ab, u32 pdev_id);
 
 void ath11k_mac_drain_tx(struct ath11k *ar);
+void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac);
 void ath11k_mac_peer_cleanup_all(struct ath11k *ar);
 void ath11k_mac_tx_mgmt_pending_free(struct ath11k *ar);
 u8 ath11k_mac_bw_to_mac80211_bw(u8 bw);
-- 
2.53.0

