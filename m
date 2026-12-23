Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028491;
	b=KkFAqa403EPDTQ5+plNwVlrSo2o3BVfGRgS3A2JYPYSApU/RUlMLSBM8+xENYorxDmzF
	 JtKshVaLZg+rkHGQ1s0B6Fi7U4qChKTa+FOwuotXyHmXsQVHQ1Ideb4gJDc4abf1RHdXJ
	 2xfYkGm1P3b39/JjCkSbDKnzpb2vwHEwkXWGblc56x8sP/fo3t+6kfMTHWAypzgKG05wa
	 4S2rUBFgAPMUlsChlNZDJJbGJENCwgB0zETvErImSwuGvkueSfM+pV4L0o5nPHgQSiLcK
	 Dm73waiGA/PN6UcmJU4nl6ZtidE+Mf9ZPBlLE+NLj9+Nc0H9A79P9TorFG9bRGxf4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
	b=qmBs++phxeXweXg7n2lD6pUMxcdByL6uMj5M3DIVHmWeqWg8EGC6yTVzTNpw0j3jsMTy
	 yzb7tPx210rBxY+EcyBxpArgs5ZElfjvFzaZgC7OtFcvH79mNxp3X1UoDoIc/ehUUfVAI
	 t/4yuMDE8PPPunnCwRZdHZl+P0+k7q2bXcFl/U56E2ycqmYIC1hQ7rdpL5RApbzbcsFyj
	 wFE/fNmeAkAPNyGpPgvALh2aqYVNZgtk+QOIXpGJFaTRUuBrPpncm48ZhvaHvsDU7TTSC
	 ntOk7vcBdEUaZ4ntlrI9SKJMbmacwspEM6a6W1ELbn8xoJW5XlKtsP7UawbVoGDlxCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QcIRB2Vq;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527D5606A68A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527D5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QcIRB2Vq
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59f95a796eso132624166b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=QcIRB2Vq5Jo8476V07Q3ee3bFBPhDp17QtK05TDOHXxg44vkgrPuMIW+muE0izLRAI
         Qr5eCCiU6IDBQwLeX5zMVoL+dMs/b5x8kvn5GFcbg4i1By4daOT4/zjyazcjjdZlJ2rk
         lhOY+paapIZICeVF1zY503lvA8A/zz6pXwgGAN+rzjKpCh6JbtcLu2nNxBGC/NZXwkM9
         +374jjzz6OFe8cOacr88+V7AlqPZQ/bTwlgvWKMdfUnMj6de+6m8uUNOjI+U9JqCXORI
         EfoMbfBqRK/1H7cVkob2aHL5rKidGxgSoY0x+bIpxEm9QY6Dfb9FXb1f802BmpftAXut
         BhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=KwIuppmRKir8KxF7uTRJSa3feDWQHH875THiu9f0apiu81U2xHDaVxCiu/nhhDYYHa
         GmlAwbj2EOzFw7CRGC5fTBvw5V7MAihbZRmIhTLDdcsBGo6PZm/gc3VLPc2EW1R+4OpI
         ExV7TQNKHiPM3sg6m/oQKfkIviwmY/kZ5VJCzYnis9s1uvP68ePWGNJYzM8CMMQ8WGnw
         Oh+7uwAWrNYfy9pTf7NDj8Y5FyNsVCpEdFmSIeMVHsYDI1/DOkMo3R99hsUlJDXVUpUA
         BmHw5BSrjqedbE/lEZXIsA5ziSIDs75ZyKjrYfjucassebANfYsqTEFtyi96Ma5aLPDi
         60Tg==
X-Gm-Message-State: AB4q+uEhUSg3EBorDnHexA8BYhSbcPe3kej7QwUJBCTkL28EAbNyp9f5
	lNgsD9UJZiaKeUlNNURE90VClZSj+DwQ4aYDpQ1UczQ+5YsF5A2DzxTfxqqhTayBig==
X-Gm-Gg: AZFdTZezAZF8SxYpvDnzPO0OiOiop4Mx5YLIbVtyaHpB2WkG0mymVXmv9EN8a4tO5/W
	h9rSU9kHwUzqkjn39FogwSkk2Xfd10ePFJTUov4FwhCQfuRIzyTeZnJhJZ2Dv/5bRCohgg3rQAq
	Z02zbMZFZwUdX8Uda6cLApl8Mxbl6Pz0RgC1GSTh2m2C18E+pHDtJPDUnzd5ssWOk+VT7C1+upI
	REHS38jw0jtekg2EmuBwmGbYxRhaeF7ZmOtwDmpUdu+0E6ccYSnEceGBHJw057+cEYi0uyUzz7/
	YdfEpgfbL7EMJHbmkTN2fi8g+Ve4hRrG5IfDeqUSxP6ddYkLxLmG2MBr0sOhqzA4gk7VjY3egiF
	KmlWM5hPkOiDcqdy2Q/HZu8WYQRuHsEBF5KngPmMb9vbEOo61XXqeKDMsYB37XomwwYhsD9fPJS
	mIp/nlSG8rE8et0wEoMxsBI0Z4HeiW0hN/SDtSjGTkNUv3bALynFoh07nYwX1G764ohyMaG7NSu
	qchJvr73d9l3ugSW06O3bwIoFNUdF3QY+6yDrjwSr5SE+l3CWCRrV7TCXk5hzQn/clTLvHLsyTV
	DnJtMuHRd4IgeAlgMulCzu3Z5LF72CNcbuJH5HeNTZ9Om1fO4Hvuhtr2QkGyecU4RoNns9mUZJ7
	DQaC2GrfSrW6B1zGFyARQLgEdP99GFD/tGHOOuhe0XGotJ4CvhQds89Y4tFoESQOvybM/o1dtPo
	ILfcYBoT0iz35lv3wjtaonyChu6mBNMvrCGGIL5C9Q0152ho1uOJSMix+ZfsieWYuqu98v8gg8P
	5VxVtav0k6Fi4udKlSr7mSyx42zlq8ynf6bvz+DHEtuBr3IZeMnti1Gw6G3iX+psX0kmNur8b+c
	CAxc4DwtpavGjD870gk7cNEbtevZi0cSAw==
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr397768266b.41.1798028489554;
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 02/11] wifi: ath11k: tell the firmware the real size of the RX buffers in monitor mode
Date: Wed, 23 Dec 2026 13:21:17 +0100
Message-ID: <29a8b068c10e63208f6368162b6e003fb550f1b7.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k sends a new filter for this ring and gives 1024 as the
size of a buffer. That is the number of entries in the ring. The buffers
have 2048 bytes, so the hardware uses only half of each and spreads a
longer frame over several, for the monitor as for the traffic of a
station.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..d0015ace5db21 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1232,7 +1232,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
 							       dp->mac_id + i,
 							       HAL_RXDMA_BUF,
-							       1024,
+							       DP_RX_BUFFER_SIZE,
 							       &tlv_filter);
 		}
 	}
-- 
2.53.0

