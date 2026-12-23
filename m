Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032399;
	b=eL0PewGYb/mngqEikHx+EEc/YHdCQTKPp6d211ZIdwpNG7bQp93VidxAnq8yRvW1fDSx
	 f1P4OqwMOZywI3BaoTxZ1NiRvOV7ShMCo2HkHCa2xAg6JyvlHDdg7tlD+rCNYACnWd26a
	 Heo5ErubomEea5LZ5/N4cUKct6kcbrpRYEC7XAkp8uj738yEb/ljm70EUYpFFP3OzmK8P
	 5/HEpbERXeBTLgj+g/UT21wwZNoYdrN3jmhGNQbXMusPPI6h0ZnFja31fE8vEHXS+qJNi
	 H9MPPkstN6xCf+lep5aM6Q8ObS2z5PLED0hQK5pWS306zKSxU2EppszL9XZQbF89yGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
	b=fVY8WPPmj00xL5N5t9yvBx2oXoJ/iqgQYkJ1StO8c1FNVaTTU1TuquihF+meBJJ73NtV
	 xtZf1SzIOVF85m112hDHE3jQ8lIAb0xZSyTaaLFpQoG0xVJCssLiMXiRL/7NpLNUw5dfL
	 t2NXRTnY9RtiQwk34Lj8ZokFZf7batOleHjrzsm8Xo8hHwUcvUNkC7Q/pD5zCVgBkrwsL
	 YAONjAym+iXwT7ovOFkron1oWR8pcNjQrTPfLnvQ9g+OTW2yAzJnkbDjb+LoRVrU0Jwpg
	 j/gk2jLv3zersvlufuA43XFwQVH/IGii8aYBguGH0Stzj7+mFdW9PMsCZwoJZL16hRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HCT0b6lO;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9AE606A69B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9AE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HCT0b6lO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2124676a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032398; x=1798637198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=HCT0b6lOzBrxorjQa5AHgvI1pwa1tp26PwARZeiLwQPIWuQiigU4cE2Uk74KINL6Ka
         6AIp2ni+9jLfaF7dYrc0r+jZA9ArHZpRyyuJAMFkFcCRzVifw+SEch/2OUHnqkJYmWnQ
         jGReaeSuWbrkW12kNEL7fszCMwvj9sAB72K0qVK2Z+4gf8Hqy6h4SHTzuZr7ZsnB7c2l
         XCkiut9XZlos8x/frY9uGicadGLDRvljGXbhxEZLtHFzWO4HOHJBg34mX0kjOH12SbFw
         uaxTq42Qg8yz4QM2jb29+jXCqq8mQUh8xaDF/XFsjgvND7Iz2dzL/3il0ti40ju12fMp
         pnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032398; x=1798637198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=1Am3dFSTRfDTM5zxJOCL/x0Zx84PsaAsYpuRwi5LGPegWf0WMGcapoqHL0SzfqzPsr
         /kEnzo+USRasB7HDDLWwFWotxDao7t+P0dD/lhsFuWnSvExeDVwIGTnJhe/yqabJ/vsm
         49ReCzEnB7mwwhJZX9+cgLTEE0hUuawVgmYbecedyr72Ba6PS562sxxPyx5T1CuQRDSZ
         6v5OT1Aem3x1Vtwadyk7fnqiSxzsOo3NQ+GDf1+TqFFwCuROk2A3+LdfGEuQPiBjKg/t
         QT0+1mgwjPRXaggIrOMTpYVcuCYjC9N6YBsmANYePoJCcApymTz40sts3/UKTssSqEOA
         1Wrg==
X-Gm-Message-State: AB4q+uEM1wsxV6B1s60h+x0uXz0VlWTPBIQs7bJbQVtqq6Y+2HjrY9Tn
	eewoMotxmVflKPUOpEuwY68q6X2/n2rtJsOKk5WhY4xJwDK+/tuMcmgxsB0D/jTW8Q==
X-Gm-Gg: AZFdTZdk36EbXrklnFJrlzAGk5y6reY59bz1WAA60bvCRG4tOSiugUUDRzVrsCdMqjv
	WEvbRbf2r+ZixYtVOrpy+FO1aAL0iYSe36sOBqoIu6c9JaPNlaZVzGNOaf7Ck3a9d8G2Vvy7QrZ
	jZ2IY2jnRC1cDhcyqgA9EGXqtfL/4bG2pCeS+jwT4cRt6JuBoZfcBHQFeDAWO57DFPvvawpCe9H
	BRTMmdObDOa2DRDEBANn+vEt6eOnZ12SdmEUb/xcMChCdosCq0yocQQa2z8QhDgFisi/1xmYG1c
	16Gvvn41eBIawSGmarTRIMgmaV1sLrnHtFy86nwml/qKkpmT/yiwRurRFs5jVbkbbBK/DqRGFgO
	W3Yw/HU/SNhPOqT15+68swkMtktGDiJowgASrNO3bHguk7DBCON+IXq8rWd/eW0adBpEaQ0cdbb
	GaZ9vUbYKSquho1vLyeJg7Iz+reLkwXqma4fvNzIgDcOWI7T4zWe+XdPKI3QeL+wD2mfQFHpmYr
	fYiSdclkO6DTrIgmBBFcwwQq1vKO6Jtf9Jk4CnZLCtkNPBQhe0wyWSxkMPciw/38dv0DoVtxcgn
	tOlZ5SjIlDvyQTHzpueTjYS0vB55MjP+XxERGRF2C9YQ19QfMZUm7Ybq6K7TdVQ+TgeM6O2sTyF
	EEM4rbbxww9J1KdnIPI1AZhO19h1h0QBwC6Rn5f3NHtITtHvHaZa+A+v5I7v+MSdw45e5mdW3hL
	fLrX6uAMddnIbLclELajBtFGKy6cNXp3SbRVqpKw+6RZuCTB65VKIGPcllIqUW4yfftTD23C7Sq
	wjfCWQhRva1bEIanxhhzW2YMqcJ7CZTSn4SKcuCSxW1V8CAofc53p8Ypm4vsKkkHeQ/mCaI1Evx
	Xd8dXhXRlj6EKRlueLkomd88oX7RHgTNEg==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr374500666b.43.1798032397724;
        Wed, 23 Dec 2026 05:26:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:36 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 02/14] wifi: ath11k: take the radio of a TX completion from the frame
Date: Wed, 23 Dec 2026 14:26:21 +0100
Message-ID: <0297be9a65baed002f2b58220e9a5501267af7da.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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
index 057230da71f61..5d21d57015916 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -282,8 +282,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -301,11 +300,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -386,8 +385,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -417,7 +416,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -693,7 +692,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -730,14 +728,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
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
 
@@ -752,7 +748,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0

