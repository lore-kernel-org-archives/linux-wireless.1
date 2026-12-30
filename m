Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645524;
	b=M1ty9CVlTeP3k+oyjTFKAh5TB5pNf/f1HAM6UIBZRxVojLxLLH/TRmAjVVZKGtQT621V
	 oLFoQwjVLoheTX6NBaNAmIpQnLXHcz2FtgY5XoZb03PVZHhH6gTuv27eIgn366qyiibsl
	 CDX/aZ7vZr+vuzn9QlTn6O4kK4StvjhW9nX8pPJOmag6qxiIyA4ieU7UxE0Uj0TfDE7AI
	 N1+rN29anIsIVyFXcBZlhHUTvXqJO2PRWIKN2jbcrTpOWhlMKOfwyu4IbsMzwA7P1Imb2
	 D8qJOu15sspL7BjwwsTfXViEByTdVWnot6mltkksr3h/CdsNnlTUWIMU75urWhfEKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
	b=EFqGrM7VCo4QcW+rlj6d/gQi8S9FTnnZKafqd/dz7FjXajzeA37Re9Z+UVfPYUFLfr0Q
	 s7ipF9R+CNgXnBzI5dMIbVj02B9Qh+aISfOIO8hyDr3K6NcWvZWYu6ZtTtdv0CjEEI6Ip
	 rO5+/eaB7qJwPLKZnlRizzSs34Pa7gdRxu4BLlS92TnRV58AloxACLIaPTp3b9U9RFuXT
	 SSidXc7kw1yxb6ePuuNVXI61Cxdtm1hrowbTbQrVJhqNa0tDQsN2H9e9g5Y5ZZJ9Fz/d5
	 OlA0KjJf0KgmhWCnyqAd6bfrPmP9l98oEcuFo8j9oQ405Wmc3mGqemydQMd2sBFrSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLmCi7ig;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A4B606A684
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 15:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A4B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLmCi7ig
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3327725f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645522; x=1799250322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
        b=gLmCi7igiGGrMWMhJEVX7yvG+EMBAsGjzbbmjIFxuHzzLd62l8pRPpeelfZOpaWY9A
         RzeA+NHUFv+so8hOu9vt0ofX2LZJmlvZJ9/OS7iZ/c+1cfDTvTaRT9dUzLvjwOfk9iuM
         KCM9o5/EQbxMJ8dZsLN0aZ4vuUpHr9/MUQOlNSDzVyRqnqf3XT1KaPXBvo5ag5PCbLdF
         P4XVPzvW243PyJP7C3TuvZz+zWyLmKmv39TPnvA7SA4uyF0pBVRqD9qQjRZ11Emsr3bw
         7TVoQViZqNnEg+7U4/MvCcB2U/2QGV3RsotpFz9fgMlfcLV4Bt+XzyOKkTyVaBEsXsIG
         9fKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645522; x=1799250322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vFoZFjW5AeP4j1nP33IyZUPq4ZsLsFJLXqYrQYsFz8=;
        b=Ih7FLZ+/Nv3++ZwBRAAE8houJlye1BI3Qww5lOErLcUrbqeYv6WbCKef6tKbK15r9H
         S8uodmqNA3vCVJ3t/YO3TiUhYPErauabqS79IiPWQJKUS/mo4W37wcLKh7gnkE5po0Vs
         25o0dG1e5E1pZ04XwX2b9r+Fg6SC703r4nQyPdOMQ+HXy2S7H5EzfXC6dyxaexK/nxII
         a2uM7vLvXEfB5ZF52Hgrh4NbBKTacBrY2wBsebvjovMFx1hPPuRzEH/ua5XQHgoIPMER
         GCnLfVHReOwaK7m7VoSD7ZAE5m8RCX0I1JBpf+vHIdv45cdmU7/UUI4QJExonjqkr1Kv
         P+NQ==
X-Gm-Message-State: AB4q+uF0jAkN60mK1ycEpKgJp1tcPCv4ynXr/uRsUQWwR8+DYJPK5391
	VgHF3bum7asg3nYjYLZ1vJFGmJHBceTTaZoSAT6rf+696anAMKsrwBEN
X-Gm-Gg: AZFdTZdFiy/gvEqCT8/xlpWs1T47YhpmduWjMybpDuBZnt0N9pGdxGhmP9b+iUmdMgO
	oZO5QMKh21bfdQtw5HmwLwx3UVWSmjquAId7JDNnvryLIdZlBMm3fZviJ7iSx5hDor6OHh+ftyU
	zKIP2IpXuybUJP8Zv7iWvHbd/xcL2mCl+SLPZ/iy4h5OMTALNTLP41tElMZInN0WQ846oe1ZVFo
	LsjYCSTVVwvp/7sF3am3G+l883E1KU6MoIUURefmFPAUBsKQAjyRfsuc8O3Sl9AschSBkvb8hLU
	JUf4Cj4uBWYhDxUTCJbf+/FGvNTyZBhe+RHpgY6r/1iZtEHWGtTQUjpp8UZUIOiv+359nHygChZ
	eikozF/NiHrkipass6R2esYf+fFcIgsbNhI2yfuQ7rqbxmmRo46QYaEWCm+a1LSJ7c4VqNf6U3E
	yaTO4bUXzAm09ZMhbh5hIujgZe8qO88Co8sTd/G/Am4mLfb2Geyl7gkjR4FtrJfYp95rQz2WUlz
	EiSn+vGVCOtlU2j4l+BDWI5IWf7LJx1AOD2r6OsTu6ewRuMfodbkfiMcpTz6SXHeiVjL3W2T9F2
	8se3c4Y2vQ1FXiBtgRFUF3/gpIS9yjCsoGQtAAO+gsG88Nvdgj2ulZ6PTiQP8CkvBOXARzhXHdm
	LQw==
X-Received: by 2002:a05:6000:310e:b0:4f1:3d91:4a9 with SMTP id ffacd0b85a97d-4f13d9104cbmr32151901f8f.47.1798645522077;
        Wed, 30 Dec 2026 07:45:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm51995639f8f.7.2026.12.30.07.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:45:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next] wifi: ath9k: do not wake up an unplugged device
Date: Wed, 30 Dec 2026 16:45:20 +0100
Message-ID: <20261230154520.3812472-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

When a USB device is gone, at reboot for example, ath9k_htc still tries
to wake the chip while it stops the interface and logs an error twice:

  ath: phy2: Failed to wakeup in 500us

Return early when AH_UNPLUGGED is set.

Tested with an AR9271 on a Colibri VF50.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4519f7246332..fec983accc7d 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -2171,6 +2171,9 @@ static bool ath9k_hw_set_power_awake(struct ath_hw *ah)
 	u32 val;
 	int i;
 
+	if (ah->ah_flags & AH_UNPLUGGED)
+		return false;
+
 	/* Set Bits 14 and 17 of AR_WA(ah) before powering on the chip. */
 	if (AR_SREV_9300_20_OR_LATER(ah)) {
 		REG_WRITE(ah, AR_WA(ah), ah->WARegVal);

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.0

