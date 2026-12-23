Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994867;
	b=yNfW1EXUJSVpmGVnuwJE/jvB0ywuczPoF/d/U9aBA505d7bGniP/ImEzWsL6kqJL1raK
	 SyK5bdhqXt6YMmBqu6Xab4pA6ZCjEK8dH/Tah4+Gb4usx/2LJ6tWK3l6HHYrDx0tqLxZM
	 Zo36dH1VD3ATcCDUWoxLfOIzBAMW+73cOzzAD+9T3wCQDfGsXIkZU7EJ1PoAUL4yUtt0o
	 bTeWBCe/V7CEkwyRXxdWD/tnPePsCpw7BEorHQSe1kqnl1/q1YROwmkNevMcI1DMrWHB4
	 x2oDBXqeTJ2eZo8c0W3l2bKdvtoXn3GKlIG4igTRIeIcwvocUGHZSEBjFp6TKRI1p9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
	b=fkPRkkhFiLAF3V5sdH1Gu4b2BHN/SOEkHgHrGzONjWvrLiXg6Lt//FRu4qJH/+oZn0DT
	 0FgJjM/ZTA0mdpG8R5fkJdnwT4ZHxmnsGn7NzIWAktzvaYrBRjnkQD8zWGWAtkQWSbipC
	 cuPusxrgl1JAhFEd+7+zAPfedkzZiTREsJpXhscTNgFd4+Z3sE03sg8ha966jJCDN4LNN
	 NnCF/QYviMnSar4a5EtgKmb1PWtrDZ2hhqCz1X6fkv3ApABV5FpTI7xcA3z7fiIXUybmw
	 3v2YjIYZd6hq5mratlhZrLs/6pZyPj9BdhSOSQYhUaCmDBqf5Cs3yi8r5NVdygUw3Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qsuSLSqW;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F2E606A699
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F2E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qsuSLSqW
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59a3761303so230319866b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994864; x=1798599664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=qsuSLSqWJd1oQOsaciK3bU16wkCpv1AiVzorzmfiAbfQhUiWsBkwCXJQG9DCbDwviU
         KyzTMicX79agBNgPR6eDRrKbXn1WXQoyR+hkdfOBzahNR2EKfmCe0hUv2lZzLRO3krvr
         NZCjbbyfp1iSBWwR/O3RQQlgEGrehsgh1OgoMSStJnHZJ81nvp4uLXI9AogaEJjn6FXV
         7fTwEAds0unk/Ys1u1HO+TN5+/XjUZCpc6jTc6mG4LqDvKjPrA2oNeV3a32mtW8e7Une
         46ApDQxeiZe0hoE47h4uZD5ixieRpLUNUIgttLofYNv8RrZ0zTTjTm4+yytWy0ST28WQ
         bnnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994864; x=1798599664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=rDq2C1BVtA7kL0psf4XOeBJUTBrtkCz9PUJ6W9bSTi0vMasoj535xVsQ4C7fk31YG0
         ZZqxBVhlovkjYPbuCVmTDqsGpqzn6Q8UqZ/7u7PiLtq6Tybttch53ImuVAWOM41GCE8e
         4K4ihN+VL4qn+ujnEffpz72Xb0MduweT4zA9ekVuIsQOWl8XVY0oljaynK3zeD6cNCnz
         eLmKFiOk8C5KE87qllVoN44JvcAH8Ayiqo9et83qypsxhjjhz4e4uVtrGCYqaOOnNiER
         Vf4T8yWkoSo1lZtvpQeA5p+1fzaU2dxAJJssP+yrI2y+0eYjyPRYKJv9g7C+UJRSDZS4
         WcVQ==
X-Gm-Message-State: AB4q+uHFwgV7X2T25HuLVBU86Kstu4DXgxykW+Nrv8UUiPKZOgjc06bC
	PUMM35ENk/dIK2Vd5jDcbmQvqtK49ppe2rMOxN+bZa1bTTRPVjR7lOlkqW6OX26c1g==
X-Gm-Gg: AZFdTZdEkSlc8uxLKnONqRsbg+7x39n62ebiNeFx30ObTDqu5fW3+vJIU8JSWPSDzlx
	RJ7brwZgSJovrARVZB+gkbNSBxW4lZJ+KDZ7lvf5ouYybWxpntKgbEfzJqhZUqHUaAgNbRICM8s
	JcBUSTiIjGbpeCv69NRuS5ry72U3NqL0PzOTEvnXHHbuOeAyptQpvJaezkqL4p7Ug8txbPHoZ18
	GBu9Ezq0i7mPIl02YxMn/4BKRg98XWXw0io9noAZG0C+Gw9q7gjv0cYb9o5xQH5mRy7GzEDJFJe
	7jH6Pel/YaDF7c7KIo6uKeREkt8LLy9ySXghFii2mpuPw6gMYiPLYpIgCGGydoFsBkh3RKi6lL6
	Vx7fxH60T4OK+QIFZMo9dPGz1HRYTo9/6/JPIJ23wWG++JqLEZb6tlcfRxnX3K63kXVcPSXCd9c
	I5tNonYI/h4ap4VI5sVCQuiOTYWEZ86JDSt7Tl/AtX6ktguJkwVH9oqBWqwlCk6t2vDKyYPsmau
	H3DUZJ9PfCbbdJk8W++yQf1d99ELdCgIOLbNQ9mLrm66hXjittCtGkcie1zFUnjcJ5k0HThgvcl
	M+PhYmUVIwTa7eqqpoOp5hhlCFf3XPUP2FO/ViSWiQqTFZAPh9mx+MU1yihsGkPW0HEYOinExjm
	GoOEEi++H4qyqBsU3tEu6qS3ghQBszi8eYN4HSynVcUU2B3mvNpya0z25W3vdjeQ5Lirr2V1c3F
	0PvwR50JNvzOb1WyZlzg+gyeTjeuJTOhXTCKS1D2UmaMyfmHTifKFrTCAznv0m776MMWx85XNW0
	DSjsb8zPRDL9N2K0m4muDm47JI3aa1c3tsyVRxRV1fF/DUQiNIVZAs50Gw/lMzgPJ02t7xCqr3g
	hqmF88a35WbWsNEUQg6Oo9yZ0YV7Fohzyw==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr319875266b.45.1797994864449;
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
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
Subject: [PATCH ath-next v5 05/15] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:39 +0100
Message-ID: <d7e55770a9a5320ab808d6248b7c9aea95d6f993.1797994596.git.julius@bairaktaris.de>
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

As in ath11k, ath12k uses one ieee80211_rx_status for all MSDUs of a REO
reap, and does not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU in native Wi-Fi
decap behind a unicast one would reach mac80211 with RX_FLAG_PN_VALIDATED,
and mac80211 would skip the replay check.

Clear the three flags with the others.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index e6590fddacc98..a7d27f28caa85 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -407,7 +407,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

