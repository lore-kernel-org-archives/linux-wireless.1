Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909253;
	b=WpnuixDmPTilNOy+FVZ7jg+RI/J3liFnar4A+/jXy0CYmrohvSbnJ+tBnfOQOBoH6O8d
	 QPuKfdCgtqHa4fm3j0Nwh6wuo1+Tu0RbxPicE4NJQDWyEN556DjjRT+0BBS8C1yEq2pph
	 z6o5OEhyhtKLqi3rTpWJVhWLohbh49YcWdZmUBQXdadISQSMwkVuwxAeNkuzOJroaQHUq
	 p5siM7lItszCsTLjQ7ad9h2YQH3vFwXtadii2qYamptKBo9LFTq2u7rydRABukXJSuQQk
	 Ia09dMWOu7ytiRPuYuGKAQTMHHxxpWkwLB3r2uC6ap8JVxlI0iFjWYX/MX0AZXfJOSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
	b=RWpQoP6gsYLzxUkZCmienmbn34V+tLYeoqHxO2yxpQmm848qeAQK4//1ipdd8dKPeSHe
	 Z3FNwtDs7fjRh8ln/EzE+rA0rMXRxkRsh5lWLkThOUb987XOcqpNG7LF0JDJtXHuPbKRy
	 t+u/oObLG4uEuoSicfdRN3QECnkx9nLzWuFrG0g+bb3a/iMrSKbsK4WskN2Un10bKCpjD
	 sutUDf0rV2LSMdsZLxTNVWhuvsFqmNo00IlAeBL2twQhY13qN3+PBgYsBeJ5KI0k/4vxE
	 i7m6OszHrstFR3xxMz+hcUy+bhJB0tAcSZaMfZ+joE1QNrfQGvSIiJ65n4eeZ8mb/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bfNkoxU2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B6160A380A
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B6160A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bfNkoxU2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1510724766b.0
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909251; x=1796514051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=bfNkoxU2ertQPbXtY0yAILYnN3+hawI5k8JGgUs1/ZUstZtiKri/y9UKZVftHTkfkQ
         cnrR1EP9frZZQk8uakQnSomlVG7x8oZlAbzYKZrfGTPZI7YEjs6l0soE39dIpkk3gqfl
         nuiU0dABmvADzuNBB+OXfesEYYqx+kR/gJB+jW5eSXoohP293jeQpGfmcgX+dIFhm8y8
         9cGYjBlTDKiSlKxStJc76lzaKxg2LM+rG32I0ornCFI1oWDGaioM651McQApDipgN2mI
         rm8z2jPyx4z7Z+zEREZ21LPFufhyQAWph7AUSZ0gb3S2hfsvYKzvIBGRevFVPa8Cd9HC
         rIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909251; x=1796514051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=pjOVyjkUQFWcViCStTiVjnDL1i+acNtoV7KeLUco4p8UV1HzPCGjOPgMLNGxkujJ5M
         Kz3HpIt5JkemzyueR8bZ8W0iUDTctiZ1ZlhhvlIJxKEmoW5X1A23SKgdNPa+vnCzc0kj
         ZWoN4fOUD4ZRZ1i0bNiCO4U3z7AVoebqoU8FoVctUnZ1oJwiJxLipiEhD9306DaDE0wF
         AhvdtSJSULXlHF9PFejIV70u5gu+eazxCRr/wPK1bj+xzj7Yi27j8uM4UMx1E4EAKk3p
         wgLzdoD2280t70AAkmDwDJWx+Sa6Qr1RKNVzixOOYe9clWDJnbm8QoydxoPApuMGpdLz
         cOBA==
X-Gm-Message-State: APuU4Z87mYZS3Yy5jxD9zMbkUwgBohXjzhKPmbTPy7jWjw4rEmEnIyin
	LFpMDAmQS/bJ1Jt+vDQ4CwL4z1yPMNh7KVAwnfmz4ELDI2Usly/SKAN+daC5T6yagw==
X-Gm-Gg: AZFdTZex6UkOPfTmXtLt+/eewS21mcipz/raSbuqYAvtNY0frTx1+Dx9wHhwF5302oP
	ZV9yqJHCxRyCdBojIL3ILkpUtu/w9Mpv++7z4YeCKYyWRpkuTB6cuV8ZiYvYeYSfWRmXEz/Frs+
	PGvMxjJ9kvTKp/YIXisT4aeWCvu8QDDTJeUQE5+hjqu2PN6eVkQWGEQhXq7x1/OJO0RDHqWdbgb
	RNDxbdrf6KaIXHx53uOOlQA3fUUEOpy43z97NtGoX4zbEMgOa5p/AmfOaVmJY8orAyeGumCsl0P
	RSToKJ7beOu7B9ExluUL3ulZj9HhI3i4liJR2wYgbcbvegk+KBB7QIWlfniPPjbGdZU4K1i9qqG
	SFQTqUPJFceszBFxXks2c0jt5IilSxQvKCvKk1gXuFI8CQVTjQ2LVkF7P08hGMVMP70XhaLDUg4
	U89qJ3I5CJVEkToUxt53w7fdSEJC7UP+lw0uCEJ1zYMsocHvehzwYzt9PkhnwepTUqcASZA1hjl
	aWe9KfXq0kBI/Z12+3UyDXBuZx/OVCIWxVVxm/1LKxRxjVwJgcWTGoaPM/3MWfRJxmaufoRqWe8
	9l8nzcVD7S9oZhamCggLeDM06ADwdZ8Ass3wLhZhbh7EL5VLiutU1iOlUKhST7dJgAxu749XFWl
	pjN1aBE4yebnSjNWqg0ArIQ+4uFGeg0MidtFIpxUXO838b4nK1PTEdo9dksZZQvXh6wge7ekMI+
	0GhONQOmPqBkgWyKaOPI8nvb+ztPv/p31xu8zLAKd8unyF6vc1Jnj4aDantHKxMoSr6Gku6iqoN
	drC3+jVUoqzhNFgNzQjknrVB2MG9+HB+B4jHfJ9BYfBFAZtoEKlXf4YcuFRfl1OSu79SdjLFo7X
	pkvngQnEuExq8Q==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2153000266b.9.1795909251149;
        Sat, 28 Nov 2026 15:40:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:50 -0800 (PST)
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
Subject: [PATCH ath-next v7 08/10] wifi: ath11k: charge received airtime to the station deficit
Date: Sun, 29 Nov 2026 00:40:37 +0100
Message-ID: <20261128234039.2255455-9-julius@bairaktaris.de>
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

mac80211 charges received airtime to the same deficit, as AIRTIME_USE_RX
is set by default, but ath11k reports none. Register each received
PPDU's duration, which ath11k already adds to rx_duration, once against
the PPDU's first TID, or BE when it names none. The TID comes from the
PPDU end user stats TLV, which is added to the default monitor status
filter. The call runs under ab->base_lock, as on the transmit side:
ath11k_mac_op_sta_state() drops the station from its peer under that
lock, and mac80211 frees it after that without an RCU grace period.

A station uploading with DSCP CS5 moved its VI deficit in 3 of 3 runs;
uploads marked BE left it unchanged in 3 of 3.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: register rx airtime under ab->base_lock

 drivers/net/wireless/ath/ath11k/dp_rx.c | 11 +++++++++++
 drivers/net/wireless/ath/ath11k/mac.c   |  1 +
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 777c56e416aed..1e4080caaa80d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5280,6 +5280,7 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 	struct ath11k_peer *peer;
 	struct ath11k_sta *arsta;
 	int num_buffs_reaped = 0;
+	u8 tid;
 	u32 rx_buf_sz;
 	u16 log_type;
 	struct ath11k_mon_data *pmon = (struct ath11k_mon_data *)&ar->dp.mon_data;
@@ -5347,6 +5348,16 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 		arsta = ath11k_sta_to_arsta(peer->sta);
 		ath11k_dp_rx_update_peer_stats(arsta, ppdu_info);
 
+		/* Charged once per PPDU with the measured duration, as on
+		 * the transmit side, to the first TID of the PPDU; BE when
+		 * it names none. mac80211 frees the station without a grace
+		 * period after the peer drops it under base_lock.
+		 */
+		tid = ppdu_info->tid < IEEE80211_NUM_TIDS ? ppdu_info->tid : 0;
+		if (ppdu_info->rx_duration)
+			ieee80211_sta_register_airtime(peer->sta, tid, 0,
+						       ppdu_info->rx_duration);
+
 		if (ath11k_debugfs_is_pktlog_peer_valid(ar, peer->addr))
 			trace_ath11k_htt_rxdesc(ar, skb->data, log_type, rx_buf_sz);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 5312f0d8faf34..461f06336bea7 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -229,6 +229,7 @@ ath11k_phymodes[NUM_NL80211_BANDS][ATH11K_CHAN_WIDTH_NUM] = {
 const struct htt_rx_ring_tlv_filter ath11k_mac_mon_status_filter_default = {
 	.rx_filter = HTT_RX_FILTER_TLV_FLAGS_MPDU_START |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END |
+		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE,
 	.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0,
 	.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1,
-- 
2.53.0

