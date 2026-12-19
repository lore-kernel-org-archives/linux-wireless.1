Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639558;
	b=zPug7gnz7YKkkHKd9x6bIHIsXs88QemC2zufhVhXrVBNkzcCzJD5kJSTkA1AKbo/c+zc
	 1RuJIVwIlVdckqAI7kPm1VaxJkq3vMv+ibuQTTyVA7IcMYWZf51I5WiNMKjRlvsCYlX7K
	 X2k5Q86ORFm2TuvDXjvBpfTILoMzCLorYjPov8LH1walzrd6eKc51bhSWDRh0b6VypG7E
	 xwLzIJOzNAH30+TmTRDul9xFVqUm1o9xEzI+bugvzGWIsZ99Vts3j8+AN/69ZawBfJtzB
	 SZmZ5GuxLr5VnisFFy7VOZgDB9/qXGCi/zC9f/6Co1UwxlRoOcvFXTJBEYn+c5hD1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
	b=q61YCKxPgm94Cb1gP74TvDXbVBDhtPKJHk4SpVqy0cu3KF82zI4Js46Wo/zzyggijlBC
	 PdKFDgX1ZVDxeUNQrtxU4acEJ1a+NDeQcuwfVekhgigSqf89kEiMKi6+59FHPFQ6VvXgO
	 ge4V/sKr2TIXWVEatAwSjn6BIstDysduuRCbA8DSl8SNDOq9NIA080SHwtfqySAEjX+8x
	 WLJQt7FYf1fpQhWmc9PXnmiWSKkoUHdxWDJsCS8jnVQ0X9HwTeayEin3kYqVML2n7qrDH
	 goW+cA1eXnKGTvUBYDSs5p4e0kc0PmWEjYlqxtirq2hg4+6LZLzhayWnf2KofIOsKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZaT0TiKj;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E0B606A338
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E0B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZaT0TiKj
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so3434477a12.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639557; x=1798244357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=ZaT0TiKjh0oAALOK5e4TNHAcrVGhmmkvCNyfpkkAoW5QLGyeiyTd4NmqDGZM0N/WCY
         eXsbXHIoLbf2ulD9+Z1ix07bNy/Q8yMfdalPjQhkhS1sFf0uqegKFT/sqIKH0F94byIa
         NHuB2BWihyMWo2Mm9381qhu/B7jSrkZxaWzsBFGv4yZ3Wiq8Gk9FXCthiCx1v1hYcMAa
         yh/qzgToM3JIDlPDicetFMyRcANuWah2sHVvUAvdfY3DfaBm/9fYzVAt0elWKjyjjGDA
         +/lBoarlR+69noCRP251WKw995rD5U6zSBUklAlB+MHyT5M37Py4oyqYcdw6fRyXraap
         tjwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639557; x=1798244357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=XR9mztFxmPG0gQXKPV5JCPrlf6kYXskmEtRKdpoUSS3RVA/YWvuVP0v5jzKOnnXSzt
         JOeVjImmOSz7uud2Yq/7qSpPPeniu5HqtjG7+SLvYuyit9a6aJDxq5sNilKw4lUL9LdS
         562QJrdv4SxbaFaxV8/EVs2LkX0n5AenscM5Rj5MLKlOOhtIiurA0Aiv/A4Ifpx+Kpyn
         p7kbk670AGQC5pVTZH5KEhCKv8Qbh9iqoiax3vFe54BULwXYFjH1zduAyBA9AE2epcLA
         0odNjSMLHi0CLEpVRLVq1sXS5vyr+lNTpykFSwmv2fHIJYHcSe5+K81YFagHmUoSdozz
         FpXw==
X-Gm-Message-State: AB4q+uF2ZbX13Q9SuFtrIEjKtinDHzgKPIv0CxhlgFJom1LB5tBhNUpU
	NKcWjFnk5C8MswjUF9Q0VwXLwYgyod4whc9oyCjinbgAvxzrNG4vi7y1vWN2GiD78ojVcpM0mX2
	jp5gDLA==
X-Gm-Gg: AZFdTZc/uTkLVw82sQ2OH0V8Lbxsd6yRHqsGblXR3SbzljZUlkRNrssAOieBt4FecVl
	ZF4VXhegHmikUQR5qeAsyGzznk225tFNEMcEtbuQt5HriLpyIbSEG+NihRD7HwoNbg7Fd2WBPEG
	s6Hj28/cYfCX5kANtmQYLkCiDcbv8tUrafssI+jfqpzPA4g4+VOnfBDNdlNLYytGjxh0tv6Ccuz
	KerZsPmBwugdb3tkYdHqH7AP3LVChvGiHXOCC/eublhmGiiCnDa4jjRs+9M1XsyZK1amuXl224Q
	kvrqnUOTYNBaed/OKu/bVb5vf0M7zmwjNttFy0KcaKyk5OrqvkmcAOuJWMeOfDIf1PlP/lFnQ7B
	lxKN7l/JaW6TEZuFUJcsrMWEDMqH+QFfJnUMcQQVI5ANDoD+uZlB3mfhwLDNOKMW4iOVdTTJqRz
	VArUqVR1ypEInchWz8MXbvc/HvN4xY4p7pYYkW/yctyOAALGCy241PeDuxkw1/VSe2a52hMk2c0
	djWo+CVniQkGp4+KNzW0gvRr2sxNMvLLMvIXquKNXhUXy0XD/yAMQMw9Z0W3gp0G1FeGYsSKQvi
	xcRL5OeO6lXpVd7uHXDF4VkxAy3VKXaXCiGL0sSmsK1ETCPfXRRBQnX3wLmfVaKcZZyxLNbnTUO
	lDVZsoUNvBzoSY4/pNloTN0GJlexEEkuopacspbqBXS71D3i7wdmg2QfxOIHgnkFcEt9itJiiMl
	jvv3vzz3tgn0dnt/R2Kew3fJFLs00XU1VN5jQ6w+NOVHrFxRwqv+Vvn2KuiGTjDGJgzln2BA7cB
	qr2gzdYcnxDLo77rjapNLqAuaujl95ifCv33nWFrgtBJP4EqsXoyO0OLh4b36pvXnT5Sqr9zF9/
	nVHi2+a3bamS1WN6N+q5V0/HDMWt7A/1Ig==
X-Received: by 2002:a05:6402:1954:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6cb3634b328mr4187557a12.32.1797639556852;
        Fri, 18 Dec 2026 16:19:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sat, 19 Dec 2026 01:19:05 +0100
Message-ID: <20261219001911.4120896-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

