Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909256;
	b=aRrztPuIliE8vD2Ddxd7Iv7BcJS+TJ73zfkx8RbMOI0doJb2gFJC53x9cTM0hEPYbdDY
	 bjmqt6MXmDimrcvGYl9jdb8oJvdgkhTX9aDeFkB9LnKZ9cZqgWuQp21MUpgEfyM8moq0b
	 cY+qnsLl946gsJ5cWLhJx82dxvrOlNDousl6srhn8cwcuVERvc6s1fjBzHK6Oehp4eRXe
	 gKAXO7BXhqACQ9osHfyWNhA/OJpA9nzHWis7VDsnRpRN3qKmI1ENGQccFL8VOlkAzwhTi
	 DZzwVe2cHI5btlUPq6yFtbUgvjkW0LKEC/34szDJaTvSnywlvjGBVWBS/odK5R7Il4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
	b=204l9C1G1KW3y7Af8TfKwtWPuNrjwcaOXy1j9UvXZRAOXD01eo8UVGzZfvpSr490souh
	 buAd4wRklfmhy7Xr085xYPtQG9tBFm8ZaVz5jwsMcvBgi7nE3IVonHjV+UbyOXji/cmAY
	 Wa6RYS4F9WlK36Hmkz+ghThZHfae+3zlXo52TuDzjselF2/kFf6jIE1Uq7DUCEg30tCZA
	 KKi71mtZvNxpK/JFy5u1TY31CY1jo266V9dXG7zrhgC61TtYkbyK6OTai0DGuPuuJ6LC/
	 9hQYxu5D8VBNulH/6eIUkhAuQp8nDq1yiYZL8pqFaQQHzWDsVqGRDo5IuvqVoYVjDCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zYBr5SLI;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A800606A6BF
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A800606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zYBr5SLI
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4395d31228so1583594366b.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909255; x=1796514055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=zYBr5SLIVGF3OSJ7iTUMYV/lliSpvO8xYVAsP9ZxVsWtrjN/B4aScWfHypU4J554aU
         cVxImMO38gMSZq2AzR/szItxIKupbm1rcSBKPlJWuIDuF4dF5KndSGhCBn9nysQf3di8
         p4g0ZY0tX+4qcnt5Y8s4MKJgacSPuhKTWUbLgvvW2iX6VTLa4ELmIOfG5NPuJQU2pJa8
         RMi17fn5z09TCw1SbT+HZBj1uaPWqpr6WMDbCS151EYssduOaLei44tyKh2laLDE/Onn
         hDlD4gD2R26hGZnVJ+oh3ZZ9dr9bhPznmKiuebxUe7/cNnjOf/3a59e26UmzEQHHZNIc
         3U7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909255; x=1796514055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=gV5PlECbOelQTiLP98Lj3d2IvXF8vgBEboEyClwkBm1shnQct13pgM3wZBXCf7yyDZ
         e7G+qRP1HEMztX+yhJHlPadDCqQUAbowrDCAzsyKLEN4mYH/R58x7rIDVzDw2KxaNkSU
         3Vb9M9QLTRFgaGbAerB6QB9lKet+x5kDUkUQ4Fw2JAs9AxruPXPCBaTFxcjGSVaA1hM+
         H2A0vQgXYmZHgnjr2V6QgqHkkK52+mPiFhscyjaQNlNltmuNrWKrELLdtufAgyTEdi2W
         q/ASg91JT2eg5Fzp9a0hhfA9+kZru5tGkG0x2Mw27cs4JZBQvaRPAtnCKYiBuywTQeU+
         WEHA==
X-Gm-Message-State: APuU4Z/z+ltvlDVTo1tZXG/Z6Gxp5ioFW1gTL1vSa1hcIMklqu06wPNz
	+EibE3BVsdPa9BuWoDEuIQVq4r/JPfuuetebQ8pDowDW9P7iEx5hlYu4sHow/jfsSQ==
X-Gm-Gg: AZFdTZcKGx3jRCsaorZPebcl/i80MBlBPTkLzvDJwXrp83c/i6LxW14x4RPkNe8iwZ3
	rIZWw427E2Kgz6DwCzEQp1oKp4EPy6C5yaZhosD+7Id3okG3wYIubL9/zBK+i1ZxARarIm+RZ3L
	blRV2pizPDFh4VjtHzGDxuNnG2fCuc/k6aiNGeGPE4aKH1uk+wMpUQQ8AFpELGRFzQxSdkVfokB
	+THQRei9tg05LWZZJZYpsN5xIn81rcwa/vCntEmXRVQRs6Usa36qZrbo2JR6FWkjHZAd/kfebxh
	wWkZZS3r7mH4YYpP/QuKUAVXqvtH4qRW6wVoYyvIK4jC1FJzabOdxrARXNJqioZHm9Q47vUzgz4
	CrrXFXADvU09/YbaJDR6TLgUXJBhKbz77FcUxmofDfIfhsJ2MxGqQSip3oHnAVfzC3Ae1y6Pz+w
	fw6n6luncJ4yOl6jfnf80T+WWql0O21aSU+6KhvYFd5AehGqtE1R66XyVvQMDWujmEri58tMKcc
	u8vK//I4/BGEnAGmnS2T1hBR//A+d/InO3nFSvcJ5NGcyOthLWbnChlgiTMJD/T5eNY8lmB4ShF
	nZhdtnsTJMa5JHXi50ByHEj/L5qDkzPI6e9O3Jtjb0huLE5P3qY+kUSjtIIFxn2Rqdcau56wtWo
	DjRSB7C5F9Kww2VC4MOIdl4E400uv/LvhSbt9YTdBd2QbwjS/lboYykJ5+NS7LtXNh9N1Zdbs35
	mRbvcd17aQlIrsqLdp5Q+bndNRPS0+8pGALornRPnFSvaWXLLcWc7cZe4MP7nsHW5UJfXoLHJLT
	jiTHz6+k7FekOjie/iA2NikH4cbwrkOQ02iHM9gniIu4FpyZNbGUejZRYxamrIMqI4sighIkbR8
	S1YNCMYus48nZw==
X-Received: by 2002:a17:907:a88f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c513a8410d9mr2481146966b.22.1795909255000;
        Sat, 28 Nov 2026 15:40:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:53 -0800 (PST)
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
Subject: [PATCH ath-next v7 10/10] wifi: ath11k: budget the tx completion handler
Date: Sun, 29 Nov 2026 00:40:39 +0100
Message-ID: <20261128234039.2255455-11-julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() reaps the whole release ring, and
ath11k_dp_service_srng() charges none of it against the NAPI budget,
unlike the receive handlers. Since the handler now ends in a scheduling
round, a full ring gets one round for all of it. Reap at most the budget
per poll and return the count, so a round runs once per budget of
completions; NAPI polls again at once for the rest.

BE aql_txq_limit 500/1000 us, three interleaved runs per arm: both arms
reach 94.4 to 94.8 Mbit/s, and the sender retransmits 4, 6 and 8
segments with this patch against 8, 644 and 296 without.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/dp.c    | 10 ++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h |  3 ++-
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 615384a4bb75e..833feb981cfc0 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -783,8 +783,14 @@ int ath11k_dp_service_srng(struct ath11k_base *ab,
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		if (BIT(ab->hw_params.hal_params->tcl2wbm_rbm_map[i].wbm_ring_num) &
-		    ab->hw_params.ring_mask->tx[grp_id])
-			ath11k_dp_tx_completion_handler(ab, i);
+		    ab->hw_params.ring_mask->tx[grp_id]) {
+			work_done =
+				ath11k_dp_tx_completion_handler(ab, i, budget);
+			budget -= work_done;
+			tot_work_done += work_done;
+			if (budget <= 0)
+				goto done;
+		}
 	}
 
 	if (ab->hw_params.ring_mask->rx_err[grp_id]) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e193aea6cf6f1..fc3e3cb8f8b29 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -846,7 +846,8 @@ static inline void ath11k_dp_tx_status_parse(struct ath11k_base *ab,
 		ts->rate_stats = 0;
 }
 
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget)
 {
 	struct ath11k *ar;
 	struct ath11k_dp *dp = &ab->dp;
@@ -856,6 +857,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	unsigned long push = 0;
+	int done = 0;
 	u32 *desc;
 	u32 msdu_id;
 	u8 mac_id, i;
@@ -884,10 +886,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	spin_unlock_bh(&status_ring->lock);
 
-	while (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
+	while (done < budget &&
+	       ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) !=
+	       tx_ring->tx_status_head) {
 		struct hal_wbm_release_ring *tx_status;
 		u32 desc_id;
 
+		done++;
 		tx_ring->tx_status_tail =
 			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail);
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
@@ -945,6 +950,8 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
 		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
 					   i % IEEE80211_NUM_ACS);
+
+	return done;
 }
 
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 54c6f7363dcec..9d2cb2a2a1e16 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,7 +22,8 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
 		       struct sk_buff *msdu);
-- 
2.53.0

