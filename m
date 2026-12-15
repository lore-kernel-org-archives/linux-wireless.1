Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374371;
	b=ICc1PHvj0MEcl2NjxgDpWo+DoFVkjYq8Uunqh84iJSAtJOGn0ph291kD/T5ORg6fO85D
	 cNi4LHyS6+ZPjXVxHNaron382rrM/3gg11EUfEGd4xMaz/JZYvMDpGW4EjMagz64YPaIO
	 HxTpYaj+XAjBdCn7YvscyRl7uPKa8t7B+RBkw8tWQx3g+xZ+Ruo33i9HTBtHmW69qSiv3
	 FAGiSeo5QUgZqLGeXtnJvtAoUM5sXr6EJMPFx/Ljuj6bmGSWxlTpViroH5OrtcqP4luxR
	 sMZxzOAZtoaihZgRAnJut+WJXQnLy+TmRHa2XU8AAOzCCfdlG93L5RxyWbEwtAd9CDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
	b=FHY/YQR7o7FedxR+uq5uOPBQZ1uSQURYm/Xhr1lc3H+jrMS0Ll7s9BOf+9hu0o5U4srn
	 JqACo6DqK+cqiJ8Easy+HNC/x5e/7U9tfXhMagD9Rm7xwsnwtphwTysX+Jg4Qsn/Dnf4Q
	 V4X+S+CcjfTm/wpyc6t5FMLPN5Ic73Fasu4kcnWpohWKC+lIGwLos9dtElkZkfxXYVHf7
	 Xf2wIBpKckvDXPKC9M53kdADLruf4HR3ReCXYc0+sAB4jjDg3eqOmr4ODFmUgoyblwtt2
	 gW4amgBdOQrrCwuT99PImmsGlLflII8JlC4k4FSXyDNWJYgUVYkBYwMsCghNHEh8P8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012EC60A2600
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012EC60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso11913275e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374368; x=1797979168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=ycvrEM3cT9HY39bxsamVbkB+eVuAviELTFI5x+Zn31OPpfH3JNosNUQYKEJVUVKzQh
         3Tk9jePgHxJ3q8Tpfomw+cWfxKuayHWkr7SZQ+Pp5Gpz0Rg4ZpmZVDmN1uteGk2vcGOa
         cRRm3UeNfdoGLO7QjBhJr7D9vGI9bmzuw/y5PaYLgUZC9mWHVkDmPfR4+IGH1rFa3J3X
         870vmwSlZuO5gU7XatlFiQlOMmaq7PoISae79B80OqZDATcWI6zGxTZ1Y90BZOa+Mo9C
         RpssxNH1rEJQ8oLWGZMouRvETPIB/u6HCVaiOjFO6Qx/gxCBtrrQ6a8Bit3Eq2cxhmC2
         hvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374368; x=1797979168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=wbXS2AhOXqKOVN7BuDQczyjacuIoFzlcuAn7x/gD3BTZOewmJFy3+D6zYMIgwnP1BH
         KM2RJH+mvzDtCw3eUVkQiyw3nkJclTJbszrlJ7v+ZpxRMW9XQeYLEvjMdQy/ICvQ1+UZ
         q5sW20ggN1eoOBGzUJuxmJaJsVsw5Jsn/pSZnSOSjtUk2xoiC7o6PDefpflBmEo3Lfl+
         vX2IEWrBZPk/EuXFfVjIYD2ZYUEyT49mc3CFcj1eg+TRu2aDCJDBzHxFnTBSxcB9avFK
         LBw5A48TSIiyPW8Dk/4gY2uVITmLoXpGVp3BEBmGAqBr9sfvmokqKQHPCj0nNjtx9BEP
         xMjQ==
X-Gm-Message-State: AB4q+uHRURP1jXbhSCxxcXeNaxMz60z3pE3I+bU3Am+m0cX5TBxwZUU/
	MdC1Qj5TeHvcHa5cHls8D1Yej9u7UwOjYoyfcYzkIESOe64Hd+kph6TwDk7y8qPZ
X-Gm-Gg: AZFdTZfR28L/X27gPdolVKBGyYH7zV5NhlSBJpaN4mKUJ4yKEaFrEPzHPEeuh8VZpH8
	bK7VGRM/3fvs7n1/iQ7s2OrO7cL0xYn4KjywQtcb8P0Ae2SR/0CDlIJRsuTZjCNVd/zA5SY5qC2
	UwCs4DMOA7kQ1b0yo2zOqMQxS6fTkJsZd5VMDzmAR7ZQvtD9dmx1y829qxg/8acfg8L8T8k9sno
	Ej535RRcxZaQWlL2cgXkvPTw6UIcHOyrO3bFwFoRUKvZgEPBedcI08zCzpr+uTHlTttVlaihpEP
	SGQXLAO0nBRQvlIWzronk0LL8OgDB6p+cbzO/zZsknBpTturFcPXCnZuzu23woH8XN0ZsMxaljj
	2STY9Wsq4o3luFdZKUfmC9hprAl/sPT4TMxwAvpq20w6XHRdsoQoGiqMxCTBW+cyGI/NOkscU/f
	iunZcm6IZPrEOcNZEsoMSDFnEEagmclAIS50NOz7bkJ7Xq6mrq+37eobu5orJZ8Z4ExdxIDsjfv
	ie2TNnmAcz41sHSYPF3pUhZ2vIKqFc8ORqpkdPaSYx2BBrJgJjx3ro15L/MozlVq82P1VMzsDfQ
	NoiFdnTkHW3JEhsXq1MSIf8gcsM=
X-Received: by 2002:a05:600c:8883:b0:4bd:8709:6e8d with SMTP id 5b1f17b1804b1-4bd92d1b9d7mr10356225e9.17.1797374368398;
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134159155e9.4.2026.12.15.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 10/10] bcma: host_soc: Add BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:39:07 +0100
Message-ID: <20261215223908.177979-11-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index bfa533305588..49c0bbaeab96 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -166,10 +166,6 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
-struct bcma_host_soc_data {
-	bool embedded_wlan;
-};
-
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +201,14 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
 				      struct device_node *np)
 {
@@ -297,6 +301,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

