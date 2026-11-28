Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909249;
	b=OPF2yeElFNX41lRd8045t+/r5Ve6LPVHUqU/5mqc/biO80kXWv0cSuwaKGMyMDqms090
	 bbJFh4LfkT6HUOGRNqYht9QWDN1X4akGN5kWcJmELyu0zyR899KvxcIOxHsl5+t4Rglgc
	 El/0J1Avwpo7cZi/nHebsLBomz/W8U3p4wma9LR86aU2zP71TPGqyfonw1e7v6jsQ0mqj
	 ajM9HXCUiUYbBIyYFZpLrKilaccFAlTbFFgTG55hM4VhOX2yhIESmhRm33XxuSDWwc0xl
	 JfynXKZz6fh5MDy4BtD6GvSlaY5/APGHfZ24WOzxEGdrTSujj8SLxkm+yfcTL2ZUkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
	b=1Tv6tUMC1hFTxC8Q7okDofa/DPJcLB6D5dTgGjnQN07bDXRLjyEKDi/gbWrlflavniLu
	 9IxeqGhKYywjsCpzdlv58+51Fw5IMDoLWQn11RK/2u5+YQZM9dVh+uspLeCgGwVtZ7ovb
	 VcxbVRRwD480EuHwyYc5u1edngHNk1z6y9eKyJDr19iCJJErKoMtLm8mETx5yyEx6XDMJ
	 tY0JATzZ37sfne9I5UBtGQLUWmKnf3ODJOW+fZID4cFa/+4sAFGBPimOEuDa9QygQuJvb
	 IOLTZG/VhjxOHGXYJrfpQQlwPEKhQuB5lJuyLqJxmBdTNfUkjrmtoqVu2IT5B1O6CUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sUkN9DBK;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D3B60A262D
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D3B60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sUkN9DBK
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1745912066b.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909247; x=1796514047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=sUkN9DBKEhhP6MgPrKb4AevMPz19rnhXLO6/wMnwtNwXhAVflVyFrI7kJgbV0uIFdh
         FF5wvkZv+/7GFOBeNC0uCd1dMeGVMQmSBSIN7nJ5NKidWmuviuNwNSKkMBrfOxeV9DB2
         KJPsSJETyBaqOjFX45jcKg4A1keFJzbOPea8Zy7H+G+fIE3Y8grCaDSNKPDhSkT2vB/q
         9EnkxawZlq5pgpE0Jg8wdhEPSbj42VPqnXmdHLWjIx1yyRdcDAyu9xfTevGT/n1l8KLS
         87lx6D3wigblixISm+3rZGfx4uUz9uZtscGtzPHgO1haNFDaw3RUkDoSoFOUSaxqok0/
         ndwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909247; x=1796514047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJjOGPN0lNv5QXjpYmNCa5RdoiNVEERQYE+3CTIr9zI=;
        b=2SNxMvoMOVehMq8Y94MkLdUYQffThS1iWULWst01T82E5cZ0vH6WYowlBuYVyyFEHQ
         MfPEQdXnsMdl0KDk/pOVnVFTFVYaNwCdRunKTOsXK8EBDQ9UFihas8yr6rHXglHp7nyX
         alBXvB8oSmS6VjxUcQ4IBuFJxU7y9ABdjR1ZFveX0EpbLYpn/H+GazcHToy9+kEN4en6
         07TzzZ9B0lJt0qQMMxCrUxXRoFPbThj//CB7kuG9TjNjDSksArTkls+KkUS4vLCJO7I/
         dba/fjbayNp4+NvziVrAdJP+UkTH+tOV3BPVS0dfc0whJ0EiwY+ks4U07khKoaHOQcDp
         iOXQ==
X-Gm-Message-State: APuU4Z+J1gMDgF2qNMPsXu2S4ynRyRYJAnUsOhcB0qYdh9Y1koHf/RA5
	ql/umAiTmOXHuEdKgMHQjBMUfs8gPb3VAFnomSkkUEUdvbXv6dfrjKiizYHFcMlg2g==
X-Gm-Gg: AZFdTZe3sfB3ntwQrvoPHyG8VDmF0n2L1fV3zcrallSPNq5DznWjsEgpOMedfNBH2Of
	fObDLwqW9zxERJzFVfpPaCrW5bTxvEn9ziHwBV0jz/JuVPpA2+JTgacosIRJfiZU9wjJNiB57KP
	VN4UFOJvbznNqrp5DhwZSFAJwqT0YWWGN476IOf/wLv0wLTSNVgK9XZjzkJZ1coL1USysaRHiJ8
	QQq6aM0V6EegHTf5CRZ6Hk3WgNWV+q742ZA1ZFkEXSVTAavh9WrOEgFcSCT/mxVi+hkG0kSTHjD
	c+5sK2F47RP9hMuL50kSdsjk8RclE1yLZxFVeyRLaNfeQBORY5gN6WjUpHOIlpWFHc2KqCHggrN
	pxKHzO9vaNLj0m3Ehk2aMe4fVdABEw7EqYPZV483z2lt6wStmXkjZB2D4STrJarO2d47GnBOrLZ
	rHcS/xDr8PEnzqi1wA1yi93MTwYeX6ETWUmNhtboBnrqj8CVLVNdmSVz42pGKsbYurqzbO20+dD
	5ALIo41Q+yGM+Lrn8JR8/rZxIvEsPj3sqggMLc/aIav89EoonraNOaHdJRzcramjvzq1TlhUgUO
	1rzusnQJWDxiHO6wdCO3A74nmsoOG+fTnlHDlnAoWp9rIs1sNTDuWjTvbr3gyjjuvL1uRmpQIGq
	ABYE+wrTrj0HV2mAMihosGlsePSEdckygclq3ikO/vJQcQlY2Oqt4PienKSiYY71Oh4CRtC6ges
	nxHQdYhszDxJlX/nWVa+gvs3wz0tflwR46TXViSzjGp/IrlhL53BFqiqgTbiFTVoKO1WtaZB6vA
	/XiQNf8BusnKUJ+GyqSiy+4w4HuuEvUWAhlX03YhBDb4jyPh0f/BolgvDXU3y5tf/dHy1yHP1/B
	CyjLVRmVtCUUwg==
X-Received: by 2002:a17:907:1c8f:b0:c50:9412:93f0 with SMTP id a640c23a62f3a-c51317e3208mr2392295266b.8.1795909247297;
        Sat, 28 Nov 2026 15:40:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:46 -0800 (PST)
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
Subject: [PATCH ath-next v7 06/10] wifi: ath11k: schedule TXQs from the driver
Date: Sun, 29 Nov 2026 00:40:35 +0100
Message-ID: <20261128234039.2255455-7-julius@bairaktaris.de>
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

The wake_tx_queue handler serves only the txq mac80211 passes it, so
there is no deficit round robin between stations. Run the round in the
driver: walk the access category's active txqs with
ieee80211_next_txq() and drain each through the TCL ring check until the
airtime queue limit binds or the queue empties. A full ring ends the
round, since all txqs of a round share it. Each round holds a
per-category lock, as in ath10k, because mac80211 forbids concurrent
rounds on one category and the next patch also starts rounds from tx
completion. The design was proposed for ath11k in [1].

Link: https://lore.kernel.org/all/20230501130725.7171-1-quic_tamizhr@quicinc.com/ [1]

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/core.h |  5 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 44 +++++++++++++++++++++++---
 2 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 7fa93df81a41d..9e81709b98099 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -711,6 +711,11 @@ struct ath11k {
 	 */
 	spinlock_t data_lock;
 
+	/* serialises one scheduling round per access category against the
+	 * other contexts that drive it
+	 */
+	spinlock_t txq_lock[IEEE80211_NUM_ACS];
+
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
 	struct ieee80211_channel *rx_channel;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 244e2a5b27b1d..0744d02b8dc84 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10081,13 +10081,12 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	return ret;
 }
 
-static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
-					struct ieee80211_txq *txq)
+static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 {
 	struct ieee80211_tx_control control = {
 		.sta = txq->sta,
 	};
-	struct ath11k *ar = hw->priv;
+	struct ieee80211_hw *hw = ar->hw;
 	struct dp_tx_ring *tx_ring;
 	struct hal_srng *tcl_ring;
 	struct sk_buff *skb;
@@ -10100,6 +10099,10 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 	tx_ring = &ar->ab->dp.tx_ring[ring_id];
 	tcl_ring = &ar->ab->hal.srng_list[tx_ring->tcl_data_ring.ring_id];
 
+	/* ieee80211_tx_dequeue() applies the airtime queue limit, so a
+	 * selection ends where that limit binds or the queue empties. A full
+	 * TCL ring ends the whole round.
+	 */
 	while (1) {
 		if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH,
 				      &ar->ab->dev_flags)))
@@ -10113,7 +10116,7 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		if (num_free == 0) {
 			spin_unlock_bh(&tx_ring->wake_tx_lock);
-			break;
+			return -ENOSPC;
 		}
 
 		skb = ieee80211_tx_dequeue(hw, txq);
@@ -10126,6 +10129,34 @@ static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 
 		spin_unlock_bh(&tx_ring->wake_tx_lock);
 	}
+
+	return 0;
+}
+
+static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
+{
+	struct ieee80211_hw *hw = ar->hw;
+	struct ieee80211_txq *txq;
+
+	spin_lock_bh(&ar->txq_lock[ac]);
+
+	ieee80211_txq_schedule_start(hw, ac);
+	while ((txq = ieee80211_next_txq(hw, ac))) {
+		int ret = ath11k_mac_tx_push_txq(ar, txq);
+
+		ieee80211_return_txq(hw, txq, false);
+		if (unlikely(ret))
+			break;
+	}
+	ieee80211_txq_schedule_end(hw, ac);
+
+	spin_unlock_bh(&ar->txq_lock[ac]);
+}
+
+static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
+					struct ieee80211_txq *txq)
+{
+	ath11k_mac_schedule_txq(hw->priv, txq->ac);
 }
 
 static const struct ieee80211_ops ath11k_ops = {
@@ -10820,7 +10851,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
 	int ret;
-	int i;
+	int i, j;
 
 	if (test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		return 0;
@@ -10854,6 +10885,9 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		pdev->ar = ar;
 		spin_lock_init(&ar->data_lock);
+
+		for (j = 0; j < IEEE80211_NUM_ACS; j++)
+			spin_lock_init(&ar->txq_lock[j]);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0

