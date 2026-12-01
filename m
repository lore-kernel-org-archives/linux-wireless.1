Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114394;
	b=p+37sTfRb2PkDbIRD2Sxot/mJUBwpnzDm/bKfwj26LHgWhLnyIoLgQdn50t/2IgnDo+k
	 SveRm5tXPx3mWSpn9lYvi5Hl9ENL/+8/87GfxzTCYsqYC8aDlTbVqDUO2zy8cakA2FcUq
	 xmnatZ/tu66naSOfnuQl2jCfus0vkbL6ozGv7wa7LRqQkd+TJCS2XkL0zNLe+q79ZdQcC
	 1EaUpvi/RM1fb18H2BFOE3XOPkBSREVErEacmWku25LO8RSpngCooJFPzcsHVmxU5PzGj
	 LHZjk6UK3Ltusov1W5D1Z/LXWUTdEztJ2ZfGHm5NoDqj0ACIUToVRDCstVHg83lzOrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
	b=r9pwbs8RJ61tDz71Izi/naAFVZS6G1iRhWcEYqJYYtYezS76cAWMaqWje1AkOp+q3gx4
	 Vfuw/hWNZRRqJRnKTs7IIQi3Kwr9y2v/GwEjuHqGJ85qT+3ODHNQMkQP8n1/WjG0hIQ22
	 v6DtrnVDckzXmLBMi+FzYMMiUHpdoLg7aVmWAchkvkgpynLAz4JgjfU0zBJ47ABSGF2cb
	 wMl0nU6xqCfRY/o7jPeoguv5Ga05laVcOvmSsfWW74pMwLU34zrAnHgZ8ywRUEjZfQz+r
	 GBsx032l1GP5XhfbC7xbf+uSl2D/I5SJfNk4hCVrcouOoneqLU5kOwh7dHPXXwo1jlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4FB60A2608
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4FB60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso8876438f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114393; x=1796719193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=iQvplWGt4OPSOZyXpjY6hEg//Z9kBdMKNc0/UPKvUxTQ4eqZRSsDRLWDau4fUX69+n
         uwghIDIwPECwFyEFBm4vTy6CSUrI4fRmsWV9+dkqcyIX9XowVWaXKScOv8hryCqgHtgr
         MvAryx4oDlRqgG3619KKXphObC775rLWhagQk9Y5LY2yOmoiPIqu0nk1jxV68F2a/jFG
         /PMj170ugBSv/qkSd0lL3dXRCFJEx/gJ78PasNl6XnZRW0Y7MhrEyopfMi/FXQbAIxg2
         i3mgclV7vtfERhjOsPV0JRbChVfgZm/Q1kkf0kj1tiM5UWA/UHrs7Q7GGxgoi9B5I+BG
         /uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114393; x=1796719193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=BiZ/9JaKFYFmkflx3vWM0+YvNktOBtVBoSjQjEKPDNRUB2EBAI+2ujS95AsngS+qUH
         UOrDs8+3W5cwFbJ884Jm4CUbWA2xWBdazfMsuZf7a2c3wS7Mh9/zqWERoW+AynVrTjid
         3tHRc9vHc235TRD7oTdhd6OxbG9WDTCwZUTB3aH1A9S1Kbb0g3iCN+qLf6ha0wnzud2N
         QvFRUuF3gBzm/mnGnMaePJFIZWtsXJfN0/cdb4H0Ele/SYRBuC97w/KaNELLeRu/jD8d
         ZwnDwoXnkCGFCVeUb1kNOFOTHGVb5+wTzFQ0MKIwTKsOyX0L1c1lW83DcAVAxrJA+Jve
         nPyg==
X-Gm-Message-State: APuU4Z9nYv1D11fgZbr5Fz0OlDKGaVHdG6+7iKpnUlfYj4B+23SJSw35
	/GcXgMWdUkyv1ekMoqE7C3kiIBjj+vQ2lHmNy8BKH76xjJ1XdiK8aT4aWbIf41ilDWq62YA7yhx
	V8bzHyqU=
X-Gm-Gg: AZFdTZfe6Kge1AD0IbACjPJ/xWmhK2iBdJqdeF1xOPtSkT2VNKS4+wvSZHsrW4emfI1
	5wCNj4SxTX4ViFoYpnMyXjf+qs7z7GMZXH20gn0nljtCxRZNKJSqWJzeoVyWOY5myiK8IzbIv95
	JhSBO3th1MNGFBSIn9Ps7R425fHlO9zem6L1eEMGoDvnVrG5XqYrTwI8Vs12B90fyXiXiHKg/S7
	vXKdQTNTE9fx1mVsAUk4b9bPikd8bUf6KtKzy6NWRS/EP0dLXWR3on/QFbvVr1ccAJ3qKdmGwOL
	SPaA7+yEchkhxljZ0QGTMOgYB6A8gaNyDZvDaiKh+RaP2mw19BeiBr9gNfNvEJxFxddrb7cmhe6
	z0dIopMEFRyGZ0CdxZkC42+Eu5LCa6mQLQaQOE5reVl+pX4mhwczdxSjre7qrppDP8lF1jkLRtN
	dlZGuWQ1U0x7eb//G18VyG7M1h8s9XTVU88RJ9qJVKNRHnWqIGSdMFlHS1s9O6ODlm4CAEvnSXl
	QFC+XtE5OuUNcPDC0hfZGufiPwV8tL/uw4NcRLfoVzjoWkQjZZ+m3T57hk8UH2tld2KJjh/WcjL
	BqioY4cwnCPcyBI6TBglEiHoRl+Zzy08d+s4pISmIf4A4j3zb3MDx75Lvve+kqzeTNGVwvqXWkW
	FJ9wYPfkdT7VZrO0629ehKaRtepDYH8fg4rODsyc3KmfTzJgYR3KMsdswrtuGEAEGmewQtJl9LD
	lSeI+3F/xOwyr4pmm7gD1mHAXFZUBpkMoPON7anqKcwja3iKo2CzFcV4voFfWiP0G3iQ==
X-Received: by 2002:a05:6000:4303:b0:492:46e:d4ce with SMTP id ffacd0b85a97d-4abb2168e19mr67792691f8f.13.1796114392507;
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859942f8f.1.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Tue,  1 Dec 2026 09:39:40 +0100
Message-ID: <20261201083948.2283803-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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
2.56.0

