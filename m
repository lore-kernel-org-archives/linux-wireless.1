Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207681;
	b=ccJNHD1uz15KKqiErMxa56aNVsDl63wuz9GrEeBigDK7Zo24g03edRygwthm+DIvwV3o
	 FbNXb84CchhiaeLpaZH+kUFA5/+Dj7DgotWOCoh8KaFL+2oVaFLD5D+KXnqZ1vU2g/Glg
	 E58OYlAFp91YiY2O5rlPvhfrBgplBXLPER3iP8iZA3lyTHnvahVDeh2i+toTmCHRGnRMt
	 ElU5TLnLfkVwrKskh2qojcpvTvBax5iuJQ2HFIpU+bBgq8Jvw0LZxuf1Uoh7PnAUmPoO1
	 vdLKRwgavYgZpeOKKK9Shxw05Lnu+pIL3HXsviPV+4j6LtGxg8b4PNgbd/gG3yYtFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
	b=pr+eUZWP1QrUktxxgS/PqhN5UzUnRKkGlh4cYF0WfyR0KfNsD02L0ZYNpssFEPIHUCCb
	 zNG7wZ2sv9gWrXOc8J9RHq/dFypWsW4GbJgYOn2iyEziZs76ST9OjVE0jGIuSYk76ZZ0u
	 hYlPSkGPSqtT4S1rnYwfpNPsssgusFxSh7k3BSZLfy+IH8ZKlB4oN/W8+YR6+ciKGyRpm
	 rU6oNPhqNBkq8Zct+clJaqXFSs1c8yvNBWzPgFtCcokKZMy8grwdeTaZdzTHl5RUfMcIu
	 PjkPnxY1OdQW5CkFf89s6U1RP64Mi70mtawztGhBsPdDbRTBUvjBDZNIo7lmxQh19Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEez+2tA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4C160A5BC0
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4C160A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEez+2tA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2078046f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=HEez+2tAuiF2TrIydW7Ev1qSyC2PzVvasJYrPAXwzjNJ9pavqBPVZQSYe0dWwfD7Hj
         /GP8VnFcklLW7YaAH9mYxXZE7nzPHA3KMNaaTRXx/mKGJfpb4z3+CfJnKqN40P8jc4y8
         WNRzG8UomFmTUQlmR1ytrSjtm0qzZRggLPaZl/Ose1rrwEvaHzVYSGnKvYeTrbtakmIK
         TwZjo6alQkPYDbdwyV0FEEtX6gnk1CEFIUCnGyt5IayQKqojCOVewQGXCr51nrMofxLJ
         LZghBsK+RWr+CsQRnhXxoQc47fT/nLi0cJFk2Gx6UQBnkhXVZC27T2Cuhl/fBTr/lhjQ
         1+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207680; x=1796812480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=oquCSqC/GCZDaslkF/2iwP0iVgJnVPUvaCDERuEkHRMb33DNFOoUgH+R7ROnNzgxam
         DgyDuc1P/hFWmucRUeGdqlmXnrOBq8JLUIn/UgZf184AMsf7cay7uV0cjYPbF1kX35at
         zqlF30WXxmre/sXb114vDqbpYXQpbTP8GEUmDoRqfwNIlFxSNU+piwmon/POwK7PTpWp
         dPWRT6Wzh5StuB1pfx8Mxwsk08hHBbCy5id5y8Hh6LIDum+gM+EbyMi77jL+CBIgS5tB
         N4xVL/ouYZUG88Ma+vih4yvXWkLA28YuLnSzVsbP/QiSQBiB8tBfevhiA5Jy7sTPFmQO
         VVLA==
X-Gm-Message-State: APuU4Z8LXAK1vsUFc/bh0cIrWyVG3HMFDoARqNzD2DUUgvo+z8UEuRnS
	zmyH8SMSJfOqX+0tPWc2+9NbRksitGK19C+KG9y3cOvK1Sr14suVVcsEmVuDR6omXInqeX143Gy
	CNe1GfCU=
X-Gm-Gg: AZFdTZfi/Qm93+6vFghJ23V6QD0xXCiO5PSCxf2NOuOfnr6rpfNMAjORwLu8l/PsydK
	QyXeHgoR1v5sj6sE1ypOafy93Yw5QmWc7ImFzRxiINuXJpnXGPOrrHIbGOFBcJ8ae7cx2jnQjhT
	SBNP3U23dE+6fv+KEqKqHGKMdKU8w7msvb2xb+NEGrk1dH1AhPddDQKoGtcytQ3tnInsYa4MrsD
	eSK1Xm3Tpzz86x0LD/a91Z+dSNh75S6vwtqgo8eEn/wOeoiuuhV1wZDauMmoa9fWnLvZKUw7+vm
	sP8Q7XJ0fPcF4okt5wet35n2Jf7tPm0T3fFCQjSOsZGhJv5bSAIiN2XeIoZtLQWnphbG0VaBPd4
	KUJwawQV3qthBKHx5u6sV2znvLUjis6VBQeV2LX0eX97CSmdWII4SnqYxWYan+p47tJ0N+jGJAl
	GR9YMXql1suxt07PK+l9CeK2TJjkVLRqGhU6J4xhCK9mwAivKbEFk3E+ClwmSMADRTuR7kfhlGf
	zgaBrZKeW7mAm/pE/+aU+3FfA0QHDhJkb+MwGrKKv90OtjW110lygBE8Xmy8HDT9BIHZBiZP1Er
	uWY8+Psyq10iNTYc5NUwkaIgIpX+XQP1f1o54odi9zN0iYvZT+1Q10KQslpkIoteSOIcCM2BE2f
	oHbBAjTWjZO5B0WY5eePf33me+M/y9INV8keZZEA58pe1cybn+0kxrP4mxnnFeq3K1eqXtKq0dN
	fGKXN3kf1aUVtYCageqbHkkbCoF4FAVmpiybUAVGXR0uNnRhszQZRWciplIRrYewsiXEk=
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr56805973f8f.32.1796207679491;
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm73585160f8f.6.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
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
Subject: [PATCH wireless-next v3 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Wed,  2 Dec 2026 11:34:29 +0100
Message-ID: <20261202103431.3727508-11-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.1

