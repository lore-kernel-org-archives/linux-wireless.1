Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207677;
	b=FWyyVWWX+EP93HZJx9lLeB43Vz/TBwuJIS91+Ci4JwzaSS5mn4xRlL/2LkRvQ2uTXerU
	 B32IucaJYev3L7YtJpjPiaquqtihwCQI+8ip8591aHBID2ZNS0S27tzQno85z9szzKr6s
	 z9+aGtc/0fgyuhmsycFeibpa7E4TWk7pSnrsB0CsqqVQAmjT1BBKyOT2doBzqjzjmWrug
	 lI7lrzXAMbGrKQHuQnu2EKVRSNjLJDHPPI3m3qFB7Uwez0pCLtGtihCMOt6vm/r4niTjZ
	 u5M59wV4bfWv5fts7+VUeA3NavAtf/VV1AXFZtyN/itZ6ifK/6UQVYY6fu+6QnMd7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
	b=MunqoJc0Xal5arDZg5MY1SzDyvHduxg+bja6xoUpeNfBJ/WncthoJv7miJJUif/wKyPe
	 S0Gxr19yOr8DpQnolu4f2XUEiaKXJk+Zw+1VsvHxNSZZRuZTYGlgJoM00EfKd4zRSQc3i
	 f/QVuGPvecYzw1arxNp21SjQHUcZBCOAY3qKROgG3nCUXD989Ip3kKEcDV/52HGayLBbv
	 LNAOeIfQqMmcdI3+LAAVJvQDYpXbtOiuz4T+9bU4mu2ng1zoCLPlPPd9IKTVHf2SRdk10
	 saZxLWJH6GXc6i4K960p6Gkw8VXNnC5tWLqk5JNv86JFDJcSs43nQg+l82FtnZbs8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FD2606A6BF
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FD2606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10891840f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207675; x=1796812475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=sCH5zCiSctcNEhJgo6J6+iPfhugspm1F+B/r5dvtiOmsNelR6Ivlh2Zq6vtWkX4ytw
         6ZhwmZZuM/Q1oIsvvZqje/zR6C2C48jmyL27eXwP0VaJmFsCu2aem7t5neSxbBWvVWTf
         ikH31KnXupzqbD/f4tQ3wOC4k/cNE+gsfGvl8AtuSuRzD/VdMRJX62lXujm0Vyi9I4Na
         XySdASiYkeUCCVIktENYUPi8bLChSXSIfbSnyKeSc2epYQDOPAf3/1fl5twVI4mipRkc
         0yGtdIyRTgrzvfZTji2UFD0oTlPDUxfb/WJ/zoqapqpVm6YjR+RFTowxTzJnscFPQUtG
         1ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207675; x=1796812475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=tv40PAem5gXlM44uRFqS8SblOdFhzHPLIOeHqPBoDKDUclHiYBFshIjm4RCadm4M/X
         rl4KA8MlKnDJ/LNLapmk8PVD9IDwrWNrgxHkG1poUzSXfgaSq2Km6dT/rgtGlFWkVWMI
         wRv6XxgDQDeacvkizO6gj4pGZuBdfrIiGuJLK6S5CvRYgi5Uk7L/YKYhfjaEpo8R2WRr
         r2526QHHF3bFYpEtyBZOjUvjqx5uyhektJ1Sy8tjzVh3g3zY9efdNPU2LFCXPmukfYHN
         ve/akgCwIvA4ckECterAvzrUqv6g65fp9r9qeo+mLJswvxoG+KJOYB0GQlbAMjyctvL/
         Jllg==
X-Gm-Message-State: APuU4Z9ZGinlOxsujA/HVGrvOkGUtmlvk2NmoMOBXAxt3K7drlTgygVu
	chAsTRcYwGZBWFS7ctHAsbdgqImZZsAqXOs1bubCr3Ey5bkbTaQEs21AIvDesqxhREmKx3rFxYt
	cs0OlXjk=
X-Gm-Gg: AZFdTZcq3hTGqv/yL0AXCI2ziPVEUDDoTH55SrQM2hyy57LDG7QQjPQtgymi4nG9iYa
	LlJk2gMmaV0zgbvsqw3RVg+FdTYz5/5z87swZ5V338+QvKf2IisjiDTxTiLlCOBfX96VqPTxpXd
	T6T/QOwcguqsZ/FkcXx7zA9RmJcy/Jr6dV4Wp8G+LNwrXD+WBXhnrngI1YfTSywyGEYCx4x3zaF
	uOjoE+gGYH1hSN1E1kJwDEtkJg9872L/o9gAMtPE3/SAKP1P0secOfvmhg/uBUTGA3jWE6LMD8M
	h6WXx89zv5KR/ymmLOhg7ctCvrJTI8CyoyBM/WdfHAWiC4rOzuWn47uDnZ16reZrowBFWbOPDxo
	f6YsBrUkixIezGRhBWj0jy3+bsqWE8i/PcCx2/thJJr0tEIpe75oepvi0NW6UQl7SA+iW0uTJVB
	n9UWQM5kDkWtCw3fI/5N7gwFjZv03I5vj8RARj4X2LhyhSW8CIJZb+al+CYnQJ1NZFld1Q/FK40
	1F8jE9Bw99han4owSgnCwk2cTtUKX9ZjWBSIByTLlMjfuCWdySki8gejiow180SxZlZNMRN3PCz
	gcDp+tT3ABMAHmzOspBzwnHNEFYtfN6VkvfvFLB7hcnlm0rRTyuMNvytDfQbBwEN0U+8JsIWjVY
	k2JqHfeGmon6uwBYY+5k01UuHlTv76uBmPo828R9lgxMH5Up5EIsAwQZO8kyt977SmQ/Bo3OrdG
	EBm00C+ZtGw3vfWHengI1bkTSBlUXDZkV8lXfIg+qBec5esBvveWlnYWKW90t9kIFRQQ==
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4abb18cbe21mr76892681f8f.26.1796207675037;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm75374594f8f.1.2026.12.02.02.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Wed,  2 Dec 2026 11:34:23 +0100
Message-ID: <20261202103431.3727508-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

If requesting the GPIO interrupt fails, the wake reference and the
card interrupt enables remain set. Drop the wake reference and restore
the original CCCR interrupt-enable byte on the error paths.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 38 ++++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 1894359ee9b4..dda201e69735 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -143,37 +143,35 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
 	int ret;
-	u8 cccr;
+	int err;
+	u8 ien;
 
-	cccr = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
-
-	/* Master interrupt enable ... */
-	cccr |= BIT(0);
-
-	/* ... for our function */
-	cccr |= BIT(self->func->num);
+	ien = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
-	sdio_f0_writeb(self->func, cccr, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
+	sdio_f0_writeb(self->func, ien | BIT(0) | BIT(self->func->num),
+		       SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
 	ret = enable_irq_wake(self->pdata->irq);
-	if (WARN_ON(ret))
-		goto err;
+	if (ret)
+		goto restore_ien;
 
 	/* Request the IRQ */
 	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
 				    cw1200_gpio_irq,
 				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
 				    "cw1200_wlan_irq", self);
-	if (WARN_ON(ret))
-		goto err;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-err:
+	disable_irq_wake(self->pdata->irq);
+restore_ien:
+	sdio_f0_writeb(self->func, ien, SDIO_CCCR_IENx, &err);
+	if (err)
+		dev_warn(&self->func->dev, "cannot restore interrupt enables: %d\n", err);
 	return ret;
 }
 
-- 
2.56.1

