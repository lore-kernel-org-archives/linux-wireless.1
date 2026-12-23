Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028503;
	b=h+xK0v3gRWWOkNR8nHWOe9aUEoRKnV/Zlyo6ZHVEx3cYuMq15a4P4av4OFzvVmB6ZcTp
	 k1YESHbzUoAHbrTTyWWgqf7UptcyCnvyPwOemyI/8oLlPBILr+0i1q7d3UJC2XWc5fwjf
	 Kdrlp8topS6+lTkjJjcffOlJMi1+kBbNA5LL6JOJPEHlOMODUpbr/wghhhchpHai6n4qA
	 9iUxh6M18TSipIQ65zBTG0C+PXAXuzzuKpoetiWVuKWQbTzE0dGf3Imq85mGfIoXE7XDv
	 c2v0jawaowA+pR7N6gUYv3AplEQAw2ErQhjQk16x1oB+aWVJ0DPlgqOcVEpKJpZOsrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
	b=Y9HYLdARqaeek3utmziWE+O1pyDjqEcb0hZGtsNeYOa5JLJxfxesgYnclALLzQB1fFnF
	 nWPTdTI8X0v0tkIL6HfMoX4cKTnbdODG5eqdE1PXKVyDRf7JPp0ePZfxMU45G9WiAaztv
	 cURBOpXZuHtvOA9mMHH74J/pnOkUHl1tQ63mDM8/IRThMu6lR4nb+K6AwWFUtNIA7pPsN
	 hvj5KWaSfhORGyy2yKefpxaJ70p/eCULyQ05qkby99HanA5YrWhCVPP10AmmOeWp8c1V/
	 NmaS4IEzZ6v4PRLLxy+RogtIl3mdIztYIV1/rhPtSCkP4cjDr/i86zY4MuPK31KpJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s1GVm66A;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B4260A6F70
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B4260A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s1GVm66A
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2375173a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028501; x=1798633301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=s1GVm66AxZg78GtOitpiExwOkCdRlYbJGPRv3ToW9QtGXh83ZGxu3w9ON4tR1IWUmR
         KwSEGuXewBhl8jLTwYj4ObuA+MGdiMaijdKdh9BlY3mqorAfycH5QqPDiyv4f5NgYHXM
         9XfNMrMmYGDS5SV+cLvQdY5UlxgTiPpLp/gMK14/KuzaFnZ3cvMbeg5tHI+mV0cf58Cf
         dJi2uC13IFiudujJCaT7By6imuM5bp4DEsyRY24YSbQUIi5eyBy411ttGTuE7gn1L0Eg
         qk5YWwGxHQdYCriyAJD3pXr4FPENaZi+PKSXvMxoX4zlXod+/Xtlgav+Vw/mcqSOcyCf
         75EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028501; x=1798633301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=JKESXXaz5TsZ/zX23L/1gdHU9InAYPBwByNeAR5HzRuGQUt8j3HVfvebU2X8y6MhE3
         LahKuH7K9GscUgxRXJis5jQtg3JmZ+wBt8BPH1a8ePa+yOYjxcTnbTxEYtXCL0lqqV1E
         HU7R73auHtAtRPsbHQhYLJYQzpQ+8sa0ZhSEqBYcNRuyFB7xowDmyFs2xbo6Y94ybFyt
         t2fP0CsG7njrf/A3xtjFocKWnwGSRCQJ4fGK0NGBJevoKT8VtWvKxuqN9N9h3Zo6Acwu
         7YVBr7ae/D1ZMVed6sXCeD2ZILPF6m0zWaofGcaCE7Ym6lz1H3hvYIW8053hNbUhziok
         dAPg==
X-Gm-Message-State: AB4q+uHLUG8jvh/IxtoP/qrIuzsypMDgKMncpzl2nTaaZcLhl4iISbvc
	OVqKirJnlqB3LU1zwngZmuYspDPwMcoeS8GwB3NpYgAQ+if94KhpeeBvvcw/DFlKXw==
X-Gm-Gg: AZFdTZdWYjEjP8faq3ouIcTnTQ7J/t5ZfyDCm0376yplHRPLo59kcDako2xF6VWbGoz
	ywPUU3klM3TkP7F0BvmL7TTr5mFQGvJvEj34b6BKpiA4437+jrEfub1DfbiTxhx4t4Nxfcba5pr
	0VLFE4k+t7b/vefhO1c4W2BpLxforf0M5gF/0S7ZUEJU3ln9n20OaB6PJuYL6qhZ+6r2lpspwGM
	WZ5Im2KEzwO9BxCtOFD7QaJ7tFTf/VhgXTybyIKaYPSqOUX7rTdwUbhHKGiByvA0AMaKR1E0oC7
	mDLqlLoUDVtFozMADpqyxObgzFMZ9cXsIHhPJrScj3a2Qvnss/CdAEcO2ysdTdWWT0Sz1b5XB15
	i98EVitZcQwXh0VDJofP0mdb2GAFFNROJ9t5x0fE1OZDFLhYnMPgmCQ3iRdyiVG1fdFSE1ye9Wo
	Drrfr7oNXJoh2w3iAWOQ4cBYLcAwDMSeIKgBYJ2kijThi/qJDEAK0dFf3MwiOHsZrjKfJJocS+G
	X7HsTmyqtNSr/jE0PnYeiVx4bE9nfVenOqt/EcdcDo+O6JmKSNUjlAxyrJ01h71ClGH/LKsHvw8
	8jDglr5mhoG2V3sI7FmKE8RN9z1OnIei1b3nAZGMutgZl1ENGOOo2Ln5EHE5GWOTTe13yznmAdy
	e+x49BFewVlBKvD8EqDgraeZ/1zqG5t4OhDhCYS/dYUp9NCjoDWbyhdVKLCsV+7kl4fgNyIx08K
	PB3D9aR5aC4tDy8parFSlteZkpYNibfoGbuJVjKLNIZOQpZfjKJ0+FVnhL/C/zwqZ2Xf2BeJLlm
	tp4mE9SakP7wgn3mge2Z1dHRhcMOB+g3fD4UBrTvQWakEK62c+4DB7E1P+pfBxGoGVaKUPJQocm
	OptG+miSgAk8vInBtILNlWwwrFJOmgujrw==
X-Received: by 2002:a05:6402:450c:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6d2ff4f0375mr3428542a12.8.1798028501039;
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 1/6] wifi: ath11k: shift the receive chain mask by its own offset
Date: Wed, 23 Dec 2026 13:21:33 +0100
Message-ID: <481cac2a4af720f2fa47824c4b9876c9aa28ee8c.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

The HE receive MCS map takes the mask of the receive chains, but shifts it
by the position of the first transmit chain. The two are reported apart by
the firmware. If they differ, the map has the wrong number of spatial
streams.

Fixes: ebf82988f844 ("wifi: ath11k: generate rx and tx mcs maps for supported HE mcs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..3ce0dcf90543b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5953,7 +5953,7 @@ static void ath11k_mac_set_hemcsmap(struct ath11k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0

