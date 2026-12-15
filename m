Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339357;
	b=eJNFItDcbm+DTifQYketJymY4ItarGPQlPEhIP3bTjdsr9eKPwArWI5XmIcchIgYZLz7
	 NU6tQZL1ZlRbRLDUVSE4D15d2OuVaTljx6lbJWqAMX3BPxp+C55hXgtDkEnBAjnXTd2tC
	 PgPptY9pd5Or+reNEqTYybIgtDRZIvWx72HaaoRWboXmCbv+3g+3vEALCKpDjva3AMwo0
	 TzXJaNwmJb5srtEW/uOxX+Egza5dTeMYWW0z4df1MyuzLEPf/GjLSloTz7Qpr1G8W1O90
	 f4/moXr+hQHBW1Ys+m8Y5XXPu8vRxmI+HdnnwWFHaJFRigX8jNrYllhcVBVn8oPz6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N4xXhCfGShoN4OjuvRlNFcjYJfMT5DOHjXev+zCRUPA=;
	b=NZN8Rnco1dM67lRneq2v5Ey4Cqlwz9FIjs5tI1hlG+q5mnjlKRBMX4rclLFE4MJR0g1E
	 KJwGR8H+8uXtT1jFRTGtlnL6NzBrITLD1nUv34Ss5Buu6K06V+xPxdZEfCNzl3n7y46UE
	 HzSy8ppdwmRF9g8wrFJc3e0VJGSE+Q3Mkc5frqdIDrIGzPcoT3MiYvznmTEOtfsr48Pof
	 Z5mxleszsGNR7R61XgMOd0zhKkQuA1T4oljT0iArfWEtc3NgrVIfjCDvhQ1gJkEOKc9nw
	 zVyFUsALxHDPXGR2MMOQe79D8VnupMq4t9bgi1/jm/ocl+DiCoiObf/1wg5kyHG5kKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAdNAb1;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2996E606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2996E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAdNAb1
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so637636f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339356; x=1797944156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4xXhCfGShoN4OjuvRlNFcjYJfMT5DOHjXev+zCRUPA=;
        b=WIAdNAb1N4M/GpGK4yEVBrWlLXE5ksyrQlzRJEh55xSz6IMlv03mk2m7EHpHHYO8e1
         n5+37pYwHn48Nl5UOq0dpLbJ3oi0tDZxgN0OJigKPUdjfDzV0rAUdn9QW+rq4g8hhMj4
         v0kqql+1xyar3Wv8lSkeBNM0mf+M1P9th8sDFNFgqvRF0Aeigx05wncEPZrlJTivECIY
         pqY1t8mGPTyaI852ER4pOVlYGDtM4cJFkXJOoU7xRUS/K0ftlPZXX4Qu0N1L5kXKoX2W
         rzlGTV5NANipXwt3vEP/Y7VtMPfRDqxuRb99O2Ht+4G4zVr9/nAEKiGgPzXBV1I4Gs4o
         uXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339356; x=1797944156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4xXhCfGShoN4OjuvRlNFcjYJfMT5DOHjXev+zCRUPA=;
        b=Ynrgnqx5ujfj2/vwT6AW+X5lVc83RrCqWpTwm7RGxzWi6lwQquAa1+yGzfQSzAHigF
         57OhDwcF+WTVoiIZsV3GKHbpMre0YOaicrYElYCWlYcs1EsrigP8S6iZM66Z04iuQhO0
         LkoTavEjxdJuchcB6tT/h9PCNS11crtePqYfJonvyngAcBDqzMKZKZ+FUP08fqJHaAor
         E5/F54SzSlwKLYLP7t2Xa6/fxURFPvm8JWRz5yuwposPDrHMX1L1Sqkv788TLznHtHDF
         Zcygt9iKc201r3rYnsOLmAE5WtukN7X7MYV49jYYOg1nwA//EeeRaXoqqzR+lT4FWdjr
         tM6A==
X-Forwarded-Encrypted: i=1; AL+hErFs7rvIfIymHR4guOct3y5jmIdynE9JFOXeO5cbs9acIC/Id9I7daZYQNH+p0xARRXvBuFglb4sAfNjkD9UfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrw7MQWTEfBjVjFabmoht2RF1uCLAzC/igFQj08iVagAQCdArU
	4kZrYtm9slY4svWx++QmrMusO9v1OURsuKf6gtbQ1H84pllOROAspXt5
X-Gm-Gg: AZFdTZepbfRVufOPctZZe7cutRHf7fgBPLbwEuhq1wdO9hB6/dsAsc9D4tjs/ShYNyc
	hOqL7lDkWlAIOs3rLvX7zzr10RN1dT2obSPTSrWOr00b0bBBJbPZp0YUCJ+tIzAeO4HMWRT2gfo
	e5VW9/kwKNeVBb9oot+GGIIZPUzqa5JRMDLFZn6xtN39ss4sMeooWQztUL7S3Wi2cl0YUR3Ezxr
	nCd/NKaadS5GbWH0xfzGNTK0Nb+yxDUbNNE9+L5tV2ZTtLUbGirBElM1JNwy4fKLwc7gSgVOMrQ
	jC1HP0Vt6cweFbV441eShQ3EToqcBUfljo0etQMevuI4iTZcS7n8HcuOjTfUbClXSs3lbc8XEhi
	jCryBnSS1cEQlgoFoozOM6h6YmWhpWT3Yfgc+MOC9tGfYNfLvc3JnGf6zhcfr1dZoVWWdna5CKY
	E8WQ5rqBzKumnQJuA3DCS2UaLCQuMxYhXXYaK34oeLdjmc6wY3drFi6vGwuLPipie00Eivmb95S
	KR2jjtlALJfaouPjtQ+c2DwmomRSqewcsBV8Sc2OT09lFCiEKf3Khh4rKnanwj8G0z/aZGpKFHh
	/qqbbz0EG/OVXVzLCDc0Uod8MRvGidlrZUs=
X-Received: by 2002:a05:600c:5251:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bd8c2ee7e6mr36562185e9.19.1797339355481;
        Tue, 15 Dec 2026 04:55:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v6 6/9] wifi: rtl8xxxu: log an invalid 8188e TX report item at debug level
Date: Tue, 15 Dec 2026 13:55:45 +0100
Message-ID: <20261215125548.2635981-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

In AP mode mac id 0 is the broadcast and multicast mac id, and a TX
report has no valid item for it whenever no such frame was sent in the
report period. rtl8188e_handle_ra_tx_report2() then warns about it
about once a second.

An invalid item only means that the report does not update the rate.
Log it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v6: dev_dbg() instead of a station mode check (Ping-Ke); his Reviewed-by
    of v5 not carried, as the change is a different one
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index e9c635e558ba..687bcdebf55d 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1759,7 +1759,7 @@ void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *s
 	}
 
 	if (tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
-		dev_warn(dev, "%s: TX report item 0 not valid\n", __func__);
+		dev_dbg(dev, "%s: TX report item 0 not valid\n", __func__);
 
 	ieee80211_iterate_stations_atomic(priv->hw,
 					  rtl8188e_handle_ra_tx_report_sta,
-- 
2.56.0

