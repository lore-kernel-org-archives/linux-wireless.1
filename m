Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869859;
	b=Y5/AWwm+Tow2gt+Dl3kh7J6fbUpdY8el3SuFuyXH0n3o00CG5DekrIhpQF75IlDUIHFK
	 udlLQeZv2rFcZogitD2qLNiemrQZkmf9eol9mWEcM8WD0be8wsvv36a99gt7OdL2ZNU+1
	 154tettIqenyKnA6q7ShTzqM7uvrdB1CE58fs+P783sI7o0FntdfxhBfqPgZPSDN72l7j
	 CjU3CORjZq3vhgVJZYQh3PeTwfeu6nUiVOXxFP/dWHoRSewYONmG97Csdhy+g3id2j82A
	 Hq+a6ZLmdmerfJI9gqXhvKpyD0JkuTzCotstrSJ3WafO/FwDwjI89kXuoLpOmvsqwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
	b=JFOraQKDsdyS6rn8yzSLecxvcfBhn8CFWVACLIZxHZ4qksu74OdHJOEuiGnCon5h3yka
	 oXKsNvlxXEwKz1A1qxhHsFwuu+4+dYWOE+FCtxWH1Ig04mE3l4NPWccrigKV1y7S6Q4CC
	 pUdRXB00K2qRI8l6E08vQI8qkkvLtMniBhXJzDxU4Ubkm/JaoW+1IIqrc+zgpetGSndvg
	 yv0s64OQkrie88p/h/FRTp/+Xml+6OnZWHWrBqkftMGjW/2pvUe7MqoyEDe1UtvwJmDcH
	 Yqa6zIl0PQk/asm/6TDMs4AUhffWKNdkayLUuqafaOXfVYqqIA7gqTsNXkQRsO4Q4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=optictheory.com;
	spf=pass smtp.mailfrom=optictheory.com;
	dkim=pass header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=a08qtLMu;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC95606A339
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC95606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=optictheory.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=optictheory.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=a08qtLMu
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9528b562a48so198928285a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=optictheory.com; s=google; t=1797869858; x=1798474658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
        b=a08qtLMuikFGQC87BKBPFMUW7qC6SXsyIdh2VVzP+8xkbXS44r4OhAdzO+o6VYVHFs
         MAIcNPXfrFBZUZkpKqw1Fz49a3Q0zZcFaQMxKTSz5X3pBz/V/5k6uVgSCcA671Pf64g2
         u/AbKWLc76T6MqMsFV0Ts6j/RbUVCVem8Bw7QU7tIRoU/Jxm9xBtT1Nb0lbnuB0tX/9d
         7tuOEb+uLvsR5IRVm0srDTe/Y91wOOEzj/Cc4EuwZnHrSoeGxuT74gz0f0ZG5AgZ930r
         OLe3aLEf2ChK2jPW3E/DJY94toJCPoHT/fsDhdfrDYMWQ2perc9bYn7uZs2kzFz2ITzw
         OPxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869858; x=1798474658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
        b=HmAf1fGFpK8p5HoDNsQnCFPNzCKvJuF5hzPpG7o4CSfGCrdT4jGUJLbsFOuMrTIhoc
         aWZ3FztwT1fOPsiDtjWvGeanYUsHgs4KfHnZ3D2zLPXLZ9/VbdR9mTLIJLmKmOlhwrrH
         UmuvXYdpWlF/wOvHWEJQuDgcRJrMJiTW1z/lXpDT4LYyNKCKO+/klXXf1FM73vsn+JG1
         /C/IjnFNk4w7LZ57WpyawX2HxDwkQnk22Q+YTHRw16gZWkG3dxkGxgZWGrNLkHmP+nsb
         pjx9IHJ4Wpq2JFNk2sDNR5HAsEIDesOcXCZwQz9EvHC0eYESCpYmgFz0nM9EiuwQbHiK
         fo8A==
X-Gm-Message-State: AB4q+uFSplEYnDDuTNMnuX9SEWoYGWZSMd6CspLX9+kCu+KLtoe2I0wg
	ylPYDFwqB0aVgXEwrYOhFb2Wmb2zP7pWnE2xvVWSoPXiAzXdkQx+8uE36nlqIHJv2w==
X-Gm-Gg: AZFdTZds7ZO7gw72rrGK7s9qXv7UOjtzRdmjS5/AMKF0JFbnIgt6tCUpoWmxw4qt+k8
	1z410Ru77/TJXvSqt1yImC+aCg69hdQ5/zkMwvPezkF5Bm/ANVLj2//s7NSSDFStgqwDa4ryXKI
	e6G5eTXItQpJTs7zUc8qWElSx+lwYlMvf2Ic0qm73wXnoyM1Pn3l83MutJCBjK+vwA/ABIe8vso
	1kH1c/nzB06FJgVK2KnmS1o75K2Q2C/77ZwGV4n8CRG3czyEG9rbd/o5+D6j14OyUoJvyMyVLeY
	3g1GOV53krRVKOcJa2WaMH0mNav1W9tqK/X01FEYNSDJ9PoC3bA2VKLgvJvGBrzEs9BOQIVsNjE
	qXO5j3A3zxxZGY4kdZcM7dNrZqEcsB00qLXTtKtM8lYFMPU312/Is+Cel+ZoZmCWKpYMxRVVvU5
	s/wEBLzKkjUkmyjToUzCpLsv3F3byhDTKg/35MVHxkiS86itZA1EeH9faT4epXZvTnF8TXZhJsW
	ESOEhu82polcjzuvH1u27Ii8gQyRlmUE57EfC1hldV581yFOnV02fH4n8blfAYHJAaOtNBXzEvF
	vlTQtfCujUlVigA/M+8pljl07lyyoapyi+HCnv8R0h9R4SXs5TaApuT0dq+HgxJcXAeHKUao0Mp
	QKTkIFhRnA9XtERDuyxdDawVTNwekjrF6Rx70cWSgocbv+Q==
X-Received: by 2002:a05:620a:198a:b0:954:cf2e:d001 with SMTP id af79cd13be357-954cf2ed20cmr404349885a.65.1797869858281;
        Mon, 21 Dec 2026 08:17:38 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5e4e:5600:30a1:49f1:d05b:711])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm587684685a.23.2026.12.21.08.17.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:17:37 -0800 (PST)
From: John Beeler <cybom@optictheory.com>
To: toke@toke.dk
Cc: linux-wireless@vger.kernel.org,
	John Beeler <cybom@optictheory.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-current 2/2] wifi: ath9k_htc: reset with the driver's own caldata on start
Date: Mon, 21 Dec 2026 11:17:17 -0500
Message-ID: <20261221161717.86975-3-cybom@optictheory.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221161717.86975-1-cybom@optictheory.com>
References: <20261221161717.86975-1-cybom@optictheory.com>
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

ath9k_htc_start() passes ah->caldata to ath9k_hw_reset(). That is whatever
the previous reset left there: NULL after an off-channel (fast channel
change) reset, or before any channel was ever set. ath9k_hw_reset() then
initialises and starts the calibrations with nowhere to store their
results. In AP mode, ath9k_htc_bss_info_changed() arms the ANI work to
run them 100 ms after beaconing is enabled; without the previous patch,
the first calibration to complete then oopses on the NULL.

ath9k_htc_reset() already passes &priv->caldata for the same call. Do the
same on start, so calibrations never run against a stale pointer.

Fixes: 20bd2a0952d0 ("ath9k_hw: clean up per-channel calibration data")
Cc: stable@vger.kernel.org
Signed-off-by: John Beeler <cybom@optictheory.com>
---
 drivers/net/wireless/ath/ath9k/htc_drv_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_main.c b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
index 6578114a4..b81bfc213 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_main.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
@@ -929,7 +929,7 @@ static int ath9k_htc_start(struct ieee80211_hw *hw)
 	/* setup initial channel */
 	init_channel = ath9k_cmn_get_channel(hw, ah, &hw->conf.chandef);
 
-	ret = ath9k_hw_reset(ah, init_channel, ah->caldata, false);
+	ret = ath9k_hw_reset(ah, init_channel, &priv->caldata, false);
 	if (ret) {
 		ath_err(common,
 			"Unable to reset hardware; reset status %d (freq %u MHz)\n",
-- 
2.54.0 (Apple Git-157)

