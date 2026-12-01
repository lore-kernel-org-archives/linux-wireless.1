Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167260;
	b=nW0yvioPW9s6/SFq5sDm/n8Xx7RwgOiFz6+mS3EcSVqkyKNKokOptQGVYGfJuv3HyQCD
	 VE2jVYh4ZU3qFOKTLCKqW1Xf8480dx39osg3Gs5AgltY+4dTOwL9cmcrOMoi9sVSya+Yp
	 hryyYlL18gwu+6b5qAU1dLoNqSN76k5VsKDeF+smk7emaDR+cEQzrO9YSjcuFJDrWrgi4
	 zj8CESKXYezji+4bJqt0WI/oTrHgGLv6xQpbKQgN4L1R4288K0251Zhu7K22ntQ2328P3
	 Rljrs1a7wFH1Kkk1XV3zpgLUaFsQI0jQ9CBjMr9AlShNq0uxrlZfPyDrVzd8Oj93J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
	b=xstBu7ae3fAKRZcJkMPnAkufh5sxEQ3NU5fB6dxK/IRWDon4DjKWxLIL1s/UVRMJa3js
	 JWasTW5ydTFTdaD/CdSVHgPezhXt96j44qGDjBGE8AWU9xJ2HKHuL6W9qdsw4+orxP5Oj
	 bnKp8478EiLK29dTZnOUnoqpjMnj4cWEIiDxciHJIpu273ZLVXUtUlTEqEQJWS/7CGFo+
	 MOwH/Uoyp5NvmlHFfxBab0/cOjmwF7I2P2DD6zdphEYMWogHSdjTwCLW4NPtYshs9nUSZ
	 9i9ZUasNzBPU7ICxbU3SL1kpIWkPZ7m0/k5zEihTN7xMVr4bvpnnvbF4ebIshq7N7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4zXNN74;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBE7606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 23:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBE7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4zXNN74
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so104410285e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 15:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167259; x=1796772059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
        b=P4zXNN74NbN2xH5JXyRtKihSkckg+aFLcPZd1XoDlHN9zKN/PjwiPERL/uHXWzj8GT
         P5ik9vM8xlR7uuNkhp9UloUAJLZ+D4QQmo+Pz43YqrDDPR4F8CvvEo6jwxGalo+WG/Ju
         6Rs20D5jPj7RmLjPGGAnkjUTOmGEJ6sa7SLTz0fzL1pQG6aa+dB40NPnJpvNCL2siv52
         /++qViW6LSvElTV7hjllWxKQcypM5EnzMIZZaxiSy4V4toT4JrJmBEKrTTWYhXTdYr6v
         tGOcq0rhs76/DaZBR/8y6pmHAegYm1I00dw4+PSLjxdFWgm+MSIS1TljlMJcE7KpUUMf
         dqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167259; x=1796772059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GuMzufO5g6eMHLb4++nu92uHVG0yO3d0jVUAxoSSss0=;
        b=CYjwpJDLF213AyRYVaRRnGy37ogTx9iFksbxzzB0rRccZlcWyiazY0zzdN+uJP6W6I
         C9AURnfntadig36tPqdYyVwoSvJYQuJVXs6v6HF3uFYNlh+0IhE3HI7ezhkX5+hCY3GQ
         hqKYai5hHHSaAMeQd0w4dXwZ5s0Ax+llrbSmggzFVtw17q+TGtiJrrCDdxN9MXHe6jyz
         fTLkg7qZri/zmfjle8Uy3fwez/u0vB3Q00Ara1pqTbCq0fPD1Fh41EVcc/l9P0lmAmR5
         pN4WWAm9gANF01UZMwt8eRFKTEP0RnAOY7uKoY05DeOHdwFppqaeHmgGxs+iltqGu4Md
         Z60g==
X-Forwarded-Encrypted: i=1; AL+hErFzX2BKte1Rbjy8nv2UbQ+hvFCrV0BNjjjZwrpX0bzC0wDZEGXB3YK+V7q7NFQZRld7ahlAO/pXPJ3qipqVGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CJo3ENKnf8dFfKAuoYPnFGxuEOdigMMy94gZHnoAuKv1v1Zvq
	SimfsEbc/JMrPYjXHTs/aezmmwRJFOCu1kzg/8e8zunhOHDqUO+J1EAd
X-Gm-Gg: AZFdTZdlxXqLTRvjPcfomaZpSS6u5yu1owuVeIaxOwVvJr8S5/fd8LW3bBHOWrlE0Am
	uZHQixItCf3R7bcKAT+3L5hGTbas2hTr6cUgVpPVHoxFHl4pC6GR5rGP1KVT9qIPCplbW2N9PVs
	ojvPcWBCYDwbLbleS1MbP5vbsn9LGl7hjHSXw6TAIDMR5wpUlmvOLk+tacUaD+KJs8sl8CkHoj4
	ItmkxsfXhS+seOU3lAB1BrXF/W3YMrl3p7J+bK8Pggtc6kPAry1AI+j2MBOG0uHrcMhSgP7cKvV
	ngXkFcMIYWyGki0NNp/12do69fgBtiHs3JikoDHN/3MHPP+K/hc/2iAayf3vn25O6CdfOFIuWOM
	gXlw00rK9DavgwO7x8Kx40nFRBM+TU2+FKyrr4z8vsWEqhwjFEVe0WPMqZV6ySQOq2UM8TtV7ZY
	9Ylm+Mj+kPKOzJc7tZsSRzuECvmnXHplJoB9WI+gjzpvUQR5gnmklxt/C67Z1ONlnd7wg6qxqd5
	AGzTU7G+4hPl9/YUscwfvRUZMPJC97KmzqvqevOspa6dMY3KfKQs16sgdMzwpbNVyDZI10LTT3U
	Gus41SzFGwi/nypVSK3LZvbLq/A9tZUM5F4LLi2MbohS8CbUg4kjNDj6ZbSQuvj+zYWFmAXtjqt
	3OANEug6N79CAyZaUMpiB9Q==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr771921725e9.6.1796167258482;
        Tue, 01 Dec 2026 15:20:58 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:20:58 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Wed,  2 Dec 2026 02:20:52 +0300
Message-ID: <20261201232054.412368-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201232054.412368-1-vlwwwwww@gmail.com>
References: <20261201232054.412368-1-vlwwwwww@gmail.com>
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

wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
regardless of whether hardware decryption actually took place.

This causes two issues:
- Management frames (which WCNSS firmware delivers untouched with
  bd->dpu_ne == 1 when rmf == 0) are falsely marked as decrypted,
  preventing mac80211 from performing software decryption/MIC
  verification on robust management frames and bypassing
  ieee80211_drop_unencrypted_mgmt().
- Unencrypted data frames such as 4-way handshake EAPOL frames
  (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne == 0, are
  falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Only set the hardware decryption flags when bd->dpu_ne is clear, the
frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
the 802.11 header (verified on WCN3620 that hardware preserves the
Protected bit on both CCMP and TKIP hardware-decrypted data frames).

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wireless/ath/wcn36xx/txrx.c
index 882699879..a554c59de 100644
--- a/drivers/net/wireless/ath/wcn36xx/txrx.c
+++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
@@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_buff *skb)
 	status.antenna = 1;
 	status.flag = 0;
 	status.rx_flags = 0;
-	status.flag |= RX_FLAG_IV_STRIPPED |
-		       RX_FLAG_MMIC_STRIPPED |
-		       RX_FLAG_DECRYPTED;
+	if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
+	    ieee80211_has_protected(hdr->frame_control))
+		status.flag |= RX_FLAG_IV_STRIPPED |
+			       RX_FLAG_MMIC_STRIPPED |
+			       RX_FLAG_DECRYPTED;
 
 	wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=%x\n", status.flag);
 
-- 
2.43.0

