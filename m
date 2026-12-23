Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994877;
	b=Vvrla8zNPtLzGRNY94vC1N9f8hfzKASzN5UC2FT2JHzudcvfBUq73adI+rF6+9qxsB6M
	 zxF6ehzws2JSVN/0L2tNQE0l6x9LNmJSb/fN5P9Beo7/MqWaPQ6cXeOp4WtUMzDm6HJvV
	 s7mqZhnlk/i3m76IucQ5WLgja5rdnKI9zl3BNwqvKX128uruYeosVGFvbk3UAEhYPIz+R
	 PSxdEBXhc3ok2lvmhFXDpVgBGG+A1uVXL9bBgnrbK+voauJ2f98GEWaBHhMnb9wWjD+Rn
	 +RTa/p5oe3TMxeD3WWKuEwwxag8FIBGtacqBCvy6YGIFWldvV05QHA52r4A1X75LGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
	b=XuW6e7G44jDXHh0PfKq9nhVtbbyCG9X8aAhlFYkppZy+neOa+8A0yXkS/zCDhYBIzVnM
	 NzsZZYo4H0A8XKan7MSS9p6jc4b7KzVjJVrUnVmxLVBBSH2KhDDshEzoZGhrRG/cUptCG
	 cyQPlr8QDV3fz6pzbgovgVhqSDhKAzP39evGRqDB5trbGn9mTTCuKLp5TuE14yKn1bTIe
	 5L7+gSry4B4SJycvBR8pHaQGPyoqfk616U1+GKrK903UjPUcJ3DMxo0LnAT+6TT3HbbdP
	 zghPeFEsFFOtoefQJTVPFec9C33zyOC3U781e2HoPupEta9haX4tQtXc0RCyF+CbxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOMtFnaL;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBDB60A3825
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBDB60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOMtFnaL
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59fa9b695aso63964366b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994875; x=1798599675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=OOMtFnaLKYvrgVHYUeDKHE6SO0tS1N5b4UpBUTSQnKT0rGzH4AHyJ7dsfKz8P/wiwQ
         gf7wHiXiG4F8e33rVMB6TQkMlJPn0chwC6S4/EGtIRdmxJkYkKTBMVbdUcXIZN18jf6v
         id1nNwM/zhq3U6a95A3+YT4j7i/pQCkKZ8bQOwvekswz7gUsovBj4WGY+Yx+kIUlz9P2
         XoS0h5E3lhnYTayriBkl15xEXR9maSB8riSkDPXYUSdrCB4Cy8bJwfnXVHfJMoFbPt4B
         xnWFLFgRc+mP4ltU8f8Vp5qW4OS+mg8kqpbrJxdMGfFJj8zFzBDn2H5eIAxwyVEmO1AL
         9L1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994875; x=1798599675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=t77V6zmBJ7ZHxtt9V6ILpdqJII6Q8swjVbrTLnEgIs7mq4XbgWgVV3ZAiDnXmVjrGd
         CSiHzwCOXPIdh+YTHeheS3kTq79WUWIUpu5uva64y5Wwyh/qb6DmesoXOHmTsKXCi8+j
         +i7VvtbSH0NeWbcCBml2mrxaBx0YY4828n4mPvz7TlWt2/c0nPVtEW+rDqj+Bo8qZLvB
         GjKGRwojdl87AvyviLd0qzuLykWpgtpc+OkSdO6dCLjFHIVUF3Mck6xcVq/FvKPDpz2J
         Je/9G1E52tzOwjc2KpbUpXNN1TvjOzeC6UhhU7jy9YlDJadM8XvZ5oltRWrANs3aYmvK
         vq0A==
X-Gm-Message-State: AB4q+uFFpaHiBYcHttnxeYXZakC8pq/NUIlii/GDt+tLHUiMoZS3RryS
	IpkW87VnqmiVMqExNhaQG6xLGlyrCLv0j3vp382jlf/k2V/G8+eFh9uKV4fh220z/A==
X-Gm-Gg: AZFdTZe6R3IFCY3RQZYjk/gda1W5OPBF+X27WeOGbN3jcPz/UEqb5qU41gPbg8tM4NK
	fTGirMQFAllG3ybN3g76pOJghprTHsFWl1BQfBdlL4+jiPfqNX/ebBzeOyy/wNxsboYC0a6K86s
	Uwjlu/eoW52GODU2A44bCfypxN+rssCdzKJ1ZU0e73Mk/fBkKQAnIBPQX3fyG9Fy7qJPthbRDjf
	965/4DP67lxYvvwq0jEDoRfT0RBHw23c0tU4RikLatgux2tr0jGCmsoU+Mtoql1uFgsNdx40cSY
	eO0lcjiXrWpGdfcvTbxiV06DyjNI03Be+gnxfc8eTqkicz+cCI7nR9/75Ltltosv4m5CbmTVICv
	8VbM/QuxnZkuPOnDleRN1JPrCOp96tVQBWH46g3PoDrh5uAIXL5SGAfrI77WvLI5AsqNrwXGPp9
	j78g1ln7VFjxYcG2Vj6FW+Ob9ILmrDmUoEzAbAIBuoZrPSd68E0BrU9r1PZFSGFnBc6wcf3hDpp
	U2sKuD4cGk3AilEDcTxs9XDpEGBO+yUi49MoSDPvPfAu6Ev22alFIEtsJ6IC6fYD2fcD4c0zN6U
	sgr9ChOX4w9jG4yP9+8XDGDLjVpXVrx5XEvETZfUBKQdMY/nHr7hCmjGZ2eM8NbBjXzXUTvgr2/
	Z+Y0dXUHNVq2y0nl8/1bgCh1xb/r6eRRYZuP1hgTA2fzPXx5tZa+85dxBwaQpkSg9i4xXhrgXaW
	dqdGDdF7ctFbx3MV+y5/yq45PcFHJTJdwM4Tyi8Y8EzQxLle3FHlh0q/zWHdimrmRyRpR0Y9YC2
	Spy1Giqx3eeN32IZP1ugLyVB8YsLjhIVlBIWkyuZfNTYg3cZMLW6zJLdOs96ZyxKqb3ZX6JWYAD
	PVWwi5zluaj2sthCQGLiGqizRRnp1EpO6w==
X-Received: by 2002:a17:907:94cd:b0:c59:9aac:59e9 with SMTP id a640c23a62f3a-c59ea5d8262mr292033066b.2.1797994875205;
        Tue, 22 Dec 2026 19:01:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:14 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Wed, 23 Dec 2026 04:00:44 +0100
Message-ID: <ee657738cdefb2e48e872742df977291eb9b8c0c.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

The cookie of an RX buffer carries a 3-bit pdev id. Three RX paths take it
from the descriptor and use it unchecked as an index into ab->pdevs[],
which has 3 entries, and into arrays on their stacks. An id of 3 or more
reads and writes past them, and an id without a radio gives a NULL pointer.

Skip such an entry with a warning, and return the link descriptor of a
single fragment.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9040f0d5577a4..7036e37c1090a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2806,6 +2806,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		if (unlikely(buf_id == 0))
 			continue;
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "frame rx with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 		spin_lock_bh(&rx_ring->idr_lock);
@@ -3991,6 +3997,15 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				if (!drop)
+					ath11k_dp_rx_link_desc_return(ab, desc,
+								      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4285,6 +4300,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, err_info.cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, err_info.cookie);
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "wbm err buf with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-- 
2.53.0

