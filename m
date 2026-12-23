Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028523;
	b=bKc9Dgn3Zh5lJK29FBlepSSJzDG2tl/JDpnVukhzLR82Oka4bDESG5ggN2VXRBczMZj9
	 HHILK8qThRwtz6BL2+6APZ3Mq4yK2yPg+rWXUZ2CVi14UEQh2lPjFJuBwhhxByRwQUEys
	 VdqjRKtoKVWQfhR0zDRPDEfrke4Ckwd+Lle4194vrc/ftd6/SdTnehlWi32vDAwvyv/aN
	 t4/vTR1l/ZwPFXq7V2mJ7WG3GqljTqWMbPrFT1xwoVoz0HVtbdT3Lm5B7qwwHqQwXoTHc
	 dd5N6OCaqOTvlm43HfI6JZMQzHZCho+xhr7lmqykOwFNENufI4KqNoFFAqoCE0ezy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
	b=IZiEDKLWZdnArAldq6r/YCHdyQXT25vRGSsSxl3nnKoOIU+9irdUM4POlB25Hb/fqNJX
	 eg/6WeLD9kDHZgO8hiuBepfeo85CnjL3wUtqFFKh/VgebK5h+NEkfS2073Jb4BRrOoHIY
	 UwclsEKG5Ehb7GzdO1imvVEyRtX5ZlsrBKqD6RmQGZ74yYeyrLLUZsczg3H4DBdvpdVOm
	 2q6YnOEfBcrLAO19CLR4m7PLsGgA1bDCDu2SkEVYUx+gMqdroA7ncMnScF6h0IGc+hEE2
	 /9cmHHMvwssO4jWApcKJDEiMdqbZk/LMM95ydsk6JwZ3d6bk7GVq/WMpZDvUPRtcqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z+bOLjvt;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F524606B407
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F524606B407
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z+bOLjvt
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5678b92ac1so263404766b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028521; x=1798633321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=Z+bOLjvthiz6I4pYCM1gbzgGgMm3NZfjB1MJwBYtWLNrc8udnf2X7U5vBpCKeDC516
         Z8TV94Od1Qp4PS8BYVMXjfYIaekoIYFlvONQu+yCwWGcCuDWH0yy1Bcok2vW3Hx0AZkc
         8vCWE0mdjEK0ZDO+csREVAvb6EjQwT2WFwe6tiZcx1j/+Sdg7wC47RYk/NPEcOXBG7kZ
         l1EA+LU6o3HWusFjee4Wk3vl2Fiv7sXNIM356i8QvnGWYshvFYOuMM6nYiAz9X4XYRrl
         RDNVQ5PVgiZdwufhisTyo1ASMdgQBW9J2d7Unws6W/AGN9LUQ7+IJzgmrSJeyx4ue17T
         kaoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028521; x=1798633321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=gZgyOYHxvwQDemfmPyJuuNN4t3liDFzQQUqVOcOjgBYwnFgghnBObXMNUt9kW3bcx8
         0A/DjVikpwPEys10D2i2MjeWJBdX4cmwBXWWU7SxPG6q1qN4mLGGRiydNhYazlMFnHYn
         ZPFtzcceB9B+BKF0cyWwGaMdXUfNR3EIbPPJzEB0cCfTgl7Q/SYBKBL89LJj8Z8nbwce
         5KvDOBlS+zKFbonY04cvg8Rqhi0Njn7u8GkxZBVmCSruaPaqJ9Jgr6bLOnLpFaZ3+vyq
         VcNhV8MwihMhhhRQO9QuFnbGRmRjgSPZY3Tw8BPb6JXRRabLbGQhn2P0RNETB6IMp3ea
         tIjw==
X-Gm-Message-State: AB4q+uG7G9InqxxIcWTZBt7s2tF+zub0YsRy6pa4RMzPxu3MvKQOw/7r
	bCHDIzsw2+/4sZwdUbDDyxds/a5oQ8FKeLDRRkNy3imsMleNlrLE/q7u3x+qzoAYLQ==
X-Gm-Gg: AZFdTZd9tjXgMsEpqXP6yA9rbQCZ+cpi4zb65d7RIpKTCh6Vw82fRjgBrxM2GopSPhs
	danj2rJiOD53pGIJU5PU6qmVRo/i0wb5NgZEFaO0NlZyJLYnqEyHSDZZER9OGrPFTS+Zj5iYQL3
	dkW3T2l9XlGuqdDUBrmQvUSITrWsR2U+fLIEfHTOzs3NQgK2j5y0vwXz4y+57FSdsXpeu9IIOlV
	qFBnW1IyuXF40OxZjemzq6evl4ARtOaPAgJlUad4gCyOQjW+LHQkpuZ67kYIupQUKh4fVqFq4NM
	YEQQcyrUDYcweJaPgYgmTOC0ls5htNqPJ7WyXnEWx3HZ9s11Wq5OfARCO7jQBjej3ugHnvO643o
	Ps4Ye9/BSHn03H71Pw8vNX7bm6M8FX02BqVUqp7VM8yzRtbedMIsTswXBiT7ePFxnQVEkD5rdtz
	e84057wtK98vu3xKSmzKm8szYZxUeys4YjdYzmTGxquGK0fA4GyM6XiWvo15f1UulL4sD2DWiJH
	RoPLspdLGN3qDiRfd02JT9LV45M3E+mxH3kmW7IdnI1aSMoYCfONtvRfABUw7KljD5P72YN8EPS
	9s48ppHywsw9R7F7Nhyiljs3d9q3nZIHERX84u2KTRSWIU61L//nVM3YSgjZHcJGL25iEMzC5aw
	QQ0qmGwNeTjTtxvKDohPpQok9SHUufk/YmZMeab9HXaJcxgAWdCn439AmvGpr7E1j6WWf01S8D3
	4p2IYSlHmuza9J546eYWQvQq3e4cgv+1G7xXArHPZ/xLNFFnBuos6pJtAiD+jbIKE8Y1SLQ51sM
	S/Pnw00ig44I/Un6rmkvGwcf6/uHhfwAWyufs8XrGq2IaPS6hoANZ7N7+PdefuMJXSiyltD8m7J
	OmZpJA8RpAV5AhOJvDLvfMhHMH7pnI/P8jQ=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr318880366b.40.1798028521431;
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:21:45 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798009677.git.julius@bairaktaris.de>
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

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0

