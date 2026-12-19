Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682925;
	b=lFxNJIOARJHnR5aKxSyZNPxrfPP5/prWmomfyuRseOwOomrBYD7pTeFWYGRTL16tNfBt
	 NeH9FU62yDUsxXfqynrjKybOZxcbrWWTn195+pFBNkdgAjifaQz34MpBHLZO46ixolcaS
	 a/tRo26VDOwf4cBMpnbady9UOF+PzpU336syre0eJ384yO9ASS4AhOXFbJ9M+PIAeZE1Y
	 1W1tFyFh7FqXz19zWKW53oRpMk6GpwkO+LIook9pml0vBxYjvQkPH55Wslv0qeA7fFCnW
	 FBcOpXGuyseA1pq0xueWNG3PumkUxetWaRlHIa0bCLp84s/ULl5bwOC2aohDVI1XQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
	b=h4h7yMEI2NxvVZMP/x3JWOgVpnDtytwBIZ1Waw9ekSCW52ZvLo2EYCJ4w2rWCzQBVv7T
	 wbdVH0ppR7gCH6fvBlzzK50t1C2s+UTiAORM+scv6IYDd/KWSwW6xcnBys2z2rxUrUmia
	 boGD0OjY90haSWeOvrAIGh1HgQ/BILhgVIB2r2sVLm/KIrY1YD7uCuOibV2y5extn/4nv
	 i4md3E2BVxECMDB5yWXNZS+xzA0t7wmfg9UtOAR8VeCBeF3xTrgEvxWvkSY1rSe9ZeJm1
	 dj3gvvu+zy7TTy4GyDG3W8YZHkhhFxJSUU6g/8vJERPMwRmakvKq6TXHTfYWqj5v1iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A537E60A2609
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A537E60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so11207755e9.0
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682923; x=1798287723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=xyRUJwVGRNSAiPj14ib2JTQujeARHsn94jQqcWXxCdPO7B9Meatg+pjYAURiVyRmjP
         2BOgTG5bKx2nQRhca749I6eRRfXu3txUmZKCjfmp0DRNKuD+jAeo9m+Vhfxv8tW2/9+A
         yeL75OwyIQFMnugSjtejzHQgOOlvJzOuzxEk83lUTH4nJagGFP2fc1lmk9lB1ALaj1vO
         cKWIaulQhnh9HsSvx9RDskW9FffOpgyr1hO4Lm9d8VoIj96Tr8Zo6BvVswsNwCkNDjRY
         7GqCv4rQ/3zEOwzUZJ17JsnwoAPYdw88+xmGyQvNpfEWMSxRbfuJ89cChFb9h1J7X0Yf
         eQWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682923; x=1798287723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=mJXwUX9yzjKhOYePLTUMRh7ssoS84KhKvVRRsgm2tk/saXcZqx5sVhml+HO4TOGzfi
         HxYFnmbwUarthKwTqshGsvAag/lP0nDtapQJ9PdeShyoB39sVd3kumvtfS3D+8rZavWv
         3Mcxd2YCr1rdcXU90I4I4djLUY1FlfdcErRyUO/LCxirhC+IUzy0wCDjAGeRqNHJsv6M
         0hxEfl0BswUUGdaD1Gsk4SAdcQyTHkryklWkTHbvq8YPJ/x3bOASl5IcWoO3KzQNyHKV
         r50S54DuLZPvugSPOigMK36850dzjTPbOrc2aGBn1p1w9ONJND7lkA2TFulxX28+CA6g
         sNeA==
X-Gm-Message-State: AB4q+uEOGbn3p46P2oJHdKwLbFA9ek40mAQfld2EyMZaNgUstwN+fVo1
	ur2w4QXSRk2mADashzBc4VWV0NmLTQHv/08nOd/7GMEFd1zbU1CaO55a2O2aBZY=
X-Gm-Gg: AZFdTZf42re+m2yKzlPD7WFGkBO7rhD+CvefeQdWlAKH629gahojGXveGsMj4skrH60
	TPnSX+GMUTjh7ZI0JzTwj10TweoCwoDOeRPi9r+nKSW1YdiyzZU4vULW2mY1eXq/fTYDm/pxDI3
	eQcbTvlEpgHrgoOAdKyU4gdSIysBhIuwh8whY8QxniLfeTboMlhv6XrOvGSe+nYKIR8M0ncmNo4
	i7iTUrRSxEfDaMvQQ0Y9kyQOwYUSpnookNCHpIz5f0fQ1FsRVLCEpZGn8U6wHyjshOoCHcnUMKw
	Hc+06yj35usUbeXjRni6V8RMPCZWg+eYI3I+En7C0xNn7bP6JQqqFiGyb+0NjZ8mKVQfxzguFGu
	puQ1WeW/hfUgnupMgehKTbc7o+WR3bu2YueWgTJMevIsfrDf87VXg2s2Wb8x0/8f+1q0IfxSVN0
	DozwYhC12l3W9idg8TzlEYu+JVt+FXW6Yphj8Y9BlE22b0yLH+BjLtPB8tb06DEPlfoXdFWVgjP
	8ZcEtKxMEpqwmqqYDd8Co16IL2Co8Udu8F8moYepeS8L8X09YZX4FZErbHjIEQF2u6kK8UDj4CR
	PYAKOr6nCuq80ki9JFu1gFg18sOq7PhEDugaWUOHS7oAFHqzBfDEOdhZg49pk400AcQy8UFL981
	Op2WuFsbyku6+NiCDa+WtXtTq/HMnNtDcfztado1Sgu6Na12EFNz0+rStKI4q11agEA==
X-Received: by 2002:a05:600c:4e91:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdb24eee71mr24583215e9.2.1797682923153;
        Sat, 19 Dec 2026 04:22:03 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 7/7] wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes
Date: Sat, 19 Dec 2026 14:21:45 +0200
Message-ID: <20261219122145.2089392-8-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_hw_reset() reads the noise floor of the channel it is leaving,
three register reads on an AR9271 and each a WMI round trip. ath9k_htc
asks for a fast change only on off-channel hops, where there is no
calibration data and the reading only sets the channel's noisefloor.
On an AR9271 that value never changes the reported noise: the reading
is limited to -116 and ath9k_hw_getchan_noise() adds to the default
only above -112.

Skip the readout when a fast change is requested on an AR9271. Leaving
the operating channel no longer adds one sample to its history. The
arriving channel's noise floor is loaded as before, and other chips
are unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4dd042b45e7b..8e8d3790aca2 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1903,7 +1903,8 @@ int ath9k_hw_reset(struct ath_hw *ah, struct ath9k_channel *chan,
 	if (!ath9k_hw_setpower(ah, ATH9K_PM_AWAKE))
 		return -EIO;
 
-	if (ah->curchan && !ah->chip_fullsleep)
+	if (ah->curchan && !ah->chip_fullsleep &&
+	    !(fastcc && AR_SREV_9271(ah)))
 		ath9k_hw_getnf(ah, ah->curchan);
 
 	ah->caldata = caldata;
-- 
2.56.1

