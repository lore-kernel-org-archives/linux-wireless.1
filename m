Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977742;
	b=vaS9jcPQMC5JaqtTdSvovMq/iGcJoyFzdLlwtio1Tr+CcRns1o1nrENaqUcOZsjKSH6z
	 3uSMmZagshfZVztEccVD5S9sSuWcNYqluXVWaIpoMJr7edXLNixynB9yJwOx7+Yniwd5T
	 5wnsECscxpuhT1SqTaUZMU8gwk8H1V4PGt3W+70Nq1jt+6dCbDr3gSyLKP6O/y67f/3dS
	 yV5HzekZpGAxgImE6BkbjVBTm6VEe+hfpvLikcca4J+XgIqqgKkgvswjKE60ifR/DloXK
	 wlSuGe44N7CT7zxG73VCuKo+sF6MPbOx9dc5B0LXV/vH3BNx+ImwmYgacmcFg4F1KIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
	b=nOFqRgGGi/SUBCCFXzEKeXLSIigan7ii/D9UiN1iJBiUzGxcwV9EgbSxx/rfeJbkwX2i
	 3Dpf6Laxt5QFJLupC5h99dw+LKNrlrBO5T4BYoSvKyjVm0FvnfHkLgamI9VfSZtc0r8An
	 Je8SlgBVIL3H2q6hx+gLCP/LKWGK1Mi3GmOjcBttbG7WceJyQoTB3qqybs9XihsrWh9dh
	 E5aX6JSKvJ0zUMOg1Zv693xjSCGpG3DofmxYFQlIIO77XvOZwxit2YCwdQ7izbS14vKdy
	 hKuhgMU0Aerix7w9LySjhVShNCUFAlCrS4jExpZ9QnoXqfClEIJI3finLHypO9PfEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yQWqkm30;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA66D606A33C
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA66D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yQWqkm30
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5678b92ac1so190496366b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977740; x=1798582540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=yQWqkm30v5cxDa4mbVObElR7xKmglH5BhKQACL8lySSlf2yhQ+tX3CdNml/IYuPMD6
         ncEyaNsmyZtE+s5e6ziQYCM21uKZfHlV65AHvvHWhthPWPoRrjaDRhFDtNeuO/kLh694
         fdI+GeeIDdnVap9c2iIOxBSXi9G8T5D7vTK0/yuvafRX9qwkdpErEXFtKYsWpHeu/JO0
         vOSktbxoIMKHzgNmaee4TTv8EYpvIv0qrwBReL/8Yzz71kQIre/PhOEPRohGMGz0fX7z
         mVjPP5i56Knmurqec2spS2NGz8LE/st17Zv1Uaf03Q5ExdIS09HnsdHB07JI1ew490HC
         qGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977740; x=1798582540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=kqtmZQWlZ2J4oR3utBTMmjwJmANIXN1QEEP5o40CUyazlppcT2XTdk/4ylbvqver9b
         IB8wkWq0AqIecxdUOzkcAA6gOETjslBpRFxLbvlaa8oRu+Ru6benCfAAbtzRpNY3q8Ax
         JCinM08hi76AXWnm+01cGTuJph7kBT856MyqELmYOK6f1nV/8+wvDSaPYkR6kYqmt7IA
         klZfSrwZBitzPnOACa/HmRYaQeYQvQVW1HfdROs3NFxUyZAwR6rE9NHc4Osws6KyfUL7
         vmFv++M6NV1WnZUGw7jv7EyZK0kdvQjd5M7AgvWGJng2WxhEdU7FOHuSUFNVXrSqYpTJ
         7+Jw==
X-Gm-Message-State: AB4q+uGTFGzLf4Y+33ZTcAn8t/fPSTRJ3R5MYiWEoNuY13OYwjaMzv+V
	sSzOTJXLVhuaVb/pAI1S7/scXFECqmD/xUtCPZrSTl1soFVxeOO0hAZ+Ty5eMTIpcQ==
X-Gm-Gg: AZFdTZcmtUM3LbR9AIjOxqWP+/GXfm1Uh4QfvHZ0MXniye+JfxrbL/0S4i2K0N8lJro
	J5aZUCpjrel5IvXVQi4teiIMSIqsdP+/icF/Rpqa6AcwyeIcvg11FvCr98kU96ED0O+u1FAQgJM
	dk9P6FQzcN9T+srER6XyZxvlZ7ykWb0eDF8TaADOfc+EYAC1qRdxv3wy2ofn4vQXTCaLEFfQvnX
	1F2S87TSySYqyat6mje4VX4AFylDCt/cYUNWdY3yqbYkfden+fWC70yFafDibqgC46AQX5x2/fr
	9/yVtb92AmNnwR6u0hJ6rdAz3Llgmmp3T/wR/nFlOLLJ1tla41xudd6b8Um++dQR4JWmsR1uErY
	L71oP/DoeEaI2jAYL5X/rqmfa4szjNzMs0Zw4uLcVE28JIWYRNThz7GFqZQQaj/sDkcmTmFrGXC
	sQq6bWMhgMWuw5NXi6OGop+1fU7u0d08NBlKnlkdzQs8oKsVYDxUj2lLQR2PDcGo+drRqyW12bg
	+D3orT+ZgtZRqvMfBlK7d31ix74ZFZBIylwG4G1N6flhfRN5AXmIWG/MWyq9w5woVjQ0umf9N8j
	SUZHI41K/PJ6cNVS3GEwiKjoAWx3xXnyIaVsYbbn90eqpTGSCbxfov/RsWw/okVv7b0SGNEvoRa
	KTW5pJfLKu2cTxAH6G466wD9/TnukYkf16W7EiYgMlVaUchOIA8Wv0EtV751ZeGACGH6dF/loRV
	IwNCGQ3zvQ8Xc953DzeVAmcMj2b6Zt+2GIQ91sh9KkXI0Ev6g2RYirKAoR0+x31uA0YNL7swN08
	tvvKdx1npk+9XfA//ecwQTidr4M8ngqCAgYMGPIc+TC5lmMHAJX+kCmnO5VN5R/mgeDSvCV6IHC
	clW0dFnHsCFuvhso+clmVYS20CUfAbw=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr203277166b.40.1797977739858;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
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
Subject: [PATCH wireless-next v5 1/6] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Tue, 22 Dec 2026 23:15:30 +0100
Message-ID: <20261222221535.3685834-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends A-MPDUs longer than 4 ms is charged a fraction of their
airtime. The TX estimate wraps for an A-MSDU of more than about 3300
bytes at HT MCS0.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Describe the A-MPDU length that wraps, and the TX case, in the message.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0

