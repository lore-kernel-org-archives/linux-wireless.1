Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161673;
	b=L0hbGNT2qbhImaTq0eSDYzZNra+YdZGltqI/CcLgSLKRZxFRwxRF+9DC1H6CqInGLys/
	 UjuOKblgaNFUhDKZTOe46q8y5RGpVYiC4poQS3H7L1BGnQccKbNeCMKORywLW6Dk471/9
	 v4CJ0hGxIx9EznJqbf8RdyOwH5vUh1eyW8Q5CUqq+SM71XszDwIXM8/6pe1S3XpygoApM
	 5gdRxKqFfVn47g8ToNNKVPbzCeX8gcKD9jmYABzvOzgwcOZEcjg6jyOmVmcR7zMUOPBAF
	 bsGhpNo2ZGT9Lnv5pJsNCc8m7h5j95E7JvR5UrR2qaexol9iwS+9Ph6Ld2CgiUIEwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
	b=Vwc/2rVBCajI9pmDy4513phUKhoz+XeKSojYqhAc6J9ClyTFGk2bbospVVvr3kSWjiQ6
	 B9EIj0+9ivekXYHzMpHTUdoRYDfnlcHQGalLXyu9HC+4ML8+sAVvBsgghtR305YZi/OzJ
	 UrpUpYLu6vjjcc7cJW0xmbav1wTUdikutaONg46Ak1HXzxOB+9dp7d3dURHwMNF0IARIo
	 8X44+PbsgZBfHSDBpv4htqUp0SBequTqfBxTM/ME6SWG7LnGcQxa12+Zz3IlkhtnRq68c
	 eghQWDPUhB/0Und/BKtDSNWd986eqEqHT1/yUckcmENmiQzgd+Yh6OS2fxit872msiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5551C606A334
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5551C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c553eed3da8so322742766b.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=g4k362P3ATh4/rwIAERAVjpyOFWwUP9mUBYQ1hrJ4UsEomoTvHSmqwTr85QN0h2+I4
         g4pKm3mgTjMEIEiy3jop1G1Fdt6SaBvyi/E1RXIY6oh37KmHgg8FCDBeIMUK0KDseva9
         pgSeeg3YE406WkZaVk92NQTPVCzRa8WAjk/W37wgzPXxBIBXerG62grfFZmjvnoy/KMj
         j26jGevak0sjVGJpF5M4uF4nZJiHFdh6+nwya7IjsXlf3hxde314HpTBIj1sHVLwSN89
         /JAUjz90OjHblRRiW43JJi+q0f75s5/AKF5dfcnyI+KfOeKax3xAaw3SVNxI+MxFbDKe
         9xow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=XGucgo6PM4oTEtDoD5TUL53PCsKEXM2j9KU0QNlZeKYmx1CJ+I9UwvIFqIhKrlHHfD
         uGp6icSY+Bw2+5R2pFazBOf0MIeLJVENLU8ftliZd29aYvJ00qkof/zTdZjXWbTHPl5p
         +PEq1Sv1S3fe2KD4jGRN/B+KEHJptTrKXcKv7aUj4rxz2KbbVb9WXG1/bL+pLoy632w+
         ymBpCm6MjwlLrcdbgAIaNlFMIN6N0w9tjdypFXVFzH98tYRCOBsnnPnTntzJY9UA0haX
         OHaSgoU/uKmVmh+0oyEOqRJA3UfBVMfRNUr7zmdF3Vpzxtjwxu33zR2EAHkAyeOWBl5h
         wL5w==
X-Gm-Message-State: AB4q+uHW+Bw+XL9eM5ScvPIjTXRc9gi9K4KmwdcLtE72vHf7M1W3Atja
	JLx2L48HbGf+g/ySYkhmT7n6EUtpr+zlcGvGOLRp3D/FYua8yrE7dYBLwZ83Laqb
X-Gm-Gg: AZFdTZcW+91jR9BYwLBHc01IgcFUcsc2kh4nSldrtIlRDY+TmI4pp1Chk6aObNpzMDG
	qwca5Xglmp17YtZnkoY3BLlJClv9f+fSJ1/CU52oIKx/kLcuAwACo6gIfueY2cnf48fJxYeE+4w
	rEalvGAX1dpiCTjnKDKwRajiIVU3I4+N2Z3XygKqXdJVqcoQ8OWB+m+TfnNNu7p67y3lTZL89+d
	lX+YavXZHMeu8NUhoL9z0d2LAYsifKJqDAKp7wWOu76jcAENOKi4s93YGfOcvSL4ur8bxNjephV
	VqYfcew3fbhYLVg9Z/Jpxf7oPEdw8JQ4tZX0+g0Wqpt92nNdDRa51NBqyBmod0opiSsSf2PfzGL
	kqNPYS7lbyj/0A1V43w/XbXg7nWJ78xZ0/XgwuYeF09bx8aMJ4RsTqHvgQHocy206+MgU6gLQB2
	wWqemm9fUEnhucC5hWzlHytirDWsEqnjeUqEKvZrowYpS6h/kbUW5ncc3lzhUH6ScikJNDLDt0y
	7hfnECMkfRMA1hEoZNd/3KCqwgGxAscqzLndAOK/gMqBrwiZeiGItMron4jQY2bhFrNd21LR/1Z
	KOV2MDqakikQOD0XZIQMuthApPg=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

