Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594775;
	b=WwkboUNhJP2HpemYZMZ4jaNCun1vdAafUmUUsKO2QyHs/ymNbx1svk9RbvrbbYMi7rQc
	 puZ5AHCMCwlZoX1DZOVxK5LVQ83LIMVayPD6K2O5qTnTvEoHuKYlHrkFguGKRntPY+wvX
	 PJzT+SQhmZTdqEodn/RZMapn+dCCPHFA3wH/FYB1bgHby7UqxILNtdIKCVsgu8M64K3yg
	 h5XGtrNrvIf68sCbkfuyNWjdyYOwTiW5jGacfv4+TGy6/h5u0DQzpOjdUfu2D/c8B351J
	 p82TcgNnXO3w3UkDVuMDs9G5YIqZTlT64mogk0Wz78riMNba1p5KRp2uZ7gwE3Sxn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
	b=ndrKmMcpwtF7t/tp9+etRRuskB9EWoNoa9KHqoW1oU63vTqZNLrJGjvkLsAHQWEBHHLv
	 lG9v3HgtdOqt0yJ8Q8Jpzn4c0uf+7OayLZRh1zS5Q8jtQ19sbH/QTUJZmOGIU2a26yjG3
	 2MyYrBQXd2SkaW2wVMXCUyQb7yqyOzEVk/F3g/o5R8ocvW2T+HTZJKsV+JgzrAN4NYTmK
	 v4LCT4kds0nG9L+7fEcmh78UZ4d/Nsp6GSdSSmKZ7uP8kD+58dhRh6bIzHLBtYszVDyuN
	 XWZQiX8uyPo92wxRlzBtf9M9LRbsLHWNnUjf4M+QmQarjvO1Rdb4+hHyKVz+8eJYpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ELHAe2FB;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42862606A334
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42862606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ELHAe2FB
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c530a7692bcso269005566b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594773; x=1798199573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=ELHAe2FBnHWVtIh7km7JXSno0fTUmrT/qoZuEo7LLvd97jnZaAKaI1jAaNDmqzKwk2
         LKdCLYfXifZunEl9ovBAa4yuB+E+T/rZLD5jiH/qwH7IoGk+oXl1oxDz1Oy9H1J2EkDM
         XQjkdpfW7dKHuSLoSOfBN7uwgwJAJv9AYNu/sfFJmw46E7PZ+xn1VB3V87VHVjErBAY+
         Z1atQIDIgmdZscgHSPpWu9i29O9avlOytdmN4irs2FZfU4umt/aobp3oRk90RV+LW3uM
         YIPhbXAhKCGZXA20PCF/+zyJQ7yanw+pizn72F6hWz+gyarthJzl44i+grxQ1nFeasul
         fI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594773; x=1798199573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=RlDboGKiLt7cf3gh8JYOkkcBSB0NzGCQcmOkVOZwO1yVMoAiAzbjkBy6LzLd29qTEp
         JbjtZwp5lYmqRAMzPi/yQwMgArS1/beN5+xYRL2MwGfE/RsgzlVG/bo7KjL95MOv07wX
         n0xFqh5HuckZzQyNz/mdx2hsQZR0gi6yb+4BYv7i6KY8QxNopiNbysikPs9atxAoEMXM
         +JRJ93wRMevZXoTAdt8EUWGRdxUtOXzchT0Sw1ctO8YsnHfg+iYQ2Vv9gDLVr0ONxDZv
         Gzsv/Xm1FTyv8ZU9EBwPFmecZumzBySen/k1xTY/9RdBg8Zhj+ElWjnfG/9E71+81qVK
         GCNQ==
X-Gm-Message-State: AB4q+uF/NRuNHcNyIzKKciyHiRz8DTtKUF3RiXgS88niXEK6wFsi2Kly
	vVumiJ5AzXr3CF8v10wMtmLeYYK+9IokGwy1iMlwFm4izsRGvpx/pLjb/4r6s1Ix2A==
X-Gm-Gg: AZFdTZfUpBDkjLWj6eDuekjhS3lcNpPK4gLdcG1+gfG/LQDZKHdpbSdrxCvtgaBPhZu
	HxVzh5Fnx52mDA5GTLkPKHNrhLMwY5dCDuJo3uFyomWfWGuj3F2lomFBJbzVkqNc/MSWMZfpniN
	Rq5x6zDLvlP3tm8RUO7YifhT2HJ4KycsJ6I/9cbLy7YvCsDIUtK+b8tMKiij63GFiyo8EaH4QvI
	xCYgVNYMy372P4o7p63TUbSK/Jrxnnz65r5tGj7F+fBCGk8ktTYLBaU2v10qrx5CJ7N36v64qv+
	1fXSEb1YsDryhhm5DlWh6d7W17KQ9CdVfcOEkuIOW1RQlSPI4DJGmzV3GhFzyNmmirIBHcymmKf
	8kCEqy3BV9NO2RP0cqKKckHHgFAjWBUm4fY+RH9gd44VSo54IBDkO+Vw3aZhSejpXDCFIIeFoqE
	vmDiQ5jFIxTXHLuq9DREfWu79fvCXbggAcjkt3O3xEpGKlXA5c4yf9PbLjmu0WUdDwyRXFPbnvl
	gnF5B7MqhC4cEbFJc5cjWliPE/YEcXIRJZP4thlKfOihO4CD0qL+BfDj+vu3BJuL3jaNok1w6Kp
	Ul+ISylVoIppBLOfh09BJ79yM2XECztsmJ6FCWZaa0ptTvtngZaAEesEoGLnkIenLISqMO9NND4
	uOGR6EgwmZnZtgOPGlKPK4tRAfXSn6UNKALNW4vDNHpR1zNSs4WwHgdr+FkXXNJB3z4iRXJcWCd
	6txXC4RsKZVBJZlrscyyQW4mYWDpBnmv4KsVVwFsmAvY2K74lp866cTY6LS7qhcewsMC+CHHyNp
	Bx8mLBtP/1VAuF7gmktZ06R/erQ03M8y4qZyhXc27aezT/73L30riz0PfdjIBCR0OnKB1+KG8qh
	AXU8K0gAyLxcTXtsvH7CUme9unvGMRA47P5bN8amb1nc5GqXOVBz1+qB
X-Received: by 2002:a17:907:60d0:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c56a36dec65mr345147766b.13.1797594772638;
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 1/8] wifi: ath11k: take the radio of a TX completion from the frame
Date: Fri, 18 Dec 2026 12:52:44 +0100
Message-ID: <20261218115251.1475297-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

The software cookie of a TX descriptor carries the pdev index of its
radio in DP_TX_DESC_ID_MAC_ID, a 2-bit field.
ath11k_dp_tx_completion_handler() reads it back from the WBM release
entry the device writes and uses it unchecked as an index into
ab->pdevs[], which has MAX_RADIOS (3) entries: for a release by the TQM
directly, and for a release by the firmware through
ath11k_dp_tx_free_txbuf(). A MAC id of 3 reads past ab->pdevs[] and
takes what follows as the radio; a MAC id for which no radio exists
gives a NULL radio. Either is dereferenced.

The frame names its radio itself: ath11k_dp_tx() stores it in the
frame's control block before it queues the frame, and
ath11k_dp_tx_htt_tx_complete_buf() already takes it from there. Take it
from there on the other two paths too, and stop reading the MAC id on
the completion path.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..5b357a7f1d1f5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -284,8 +284,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -303,11 +302,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -388,8 +387,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -419,7 +418,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -695,7 +694,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -732,14 +730,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
-		mac_id = FIELD_GET(DP_TX_DESC_ID_MAC_ID, desc_id);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
 
 		if (unlikely(ts.buf_rel_source == HAL_WBM_REL_SRC_MODULE_FW)) {
 			ath11k_dp_tx_process_htt_tx_complete(ab,
 							     (void *)tx_status,
-							     mac_id, msdu_id,
-							     tx_ring);
+							     msdu_id, tx_ring);
 			continue;
 		}
 
@@ -754,7 +750,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0

