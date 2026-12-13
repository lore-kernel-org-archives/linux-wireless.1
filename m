Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=Znq/sixFvavMkP9X8JpjbvUfnu4yEARuCPqqF217gpOELHoPIBdBFqyZ3cy3fMxMWZxP
	 r9woYKKT9+ZDggCR9YNsUf3JadQdPqLfcy4ZR3YvsgPQT8TVBxxyz0sD2/8KJ7Tx5bo3C
	 yB5zNaXgulUnufuvI5kc517i7DZena6hYLsEzhbsF248XJBr4zlNIFhiQwSi7PV36E+3c
	 iBRg2qfLo7AkpkwikibtD8FYUvBW5uBEvVPNoPtvQT8teBaeHPv5reoFArh+XJr3x28Uz
	 7I3q66bpo7reaV3Lu5YVaFXpBrikXdZ3/4MGggUGQRpaQ6jWFAgo3/sGGwMxBN6FkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
	b=KYXLLPMhFcQ9LaZP5m00IB1KpbtjDxaU58Rwvxpyzl6A3wIq7I9asvpOgk8ckHoFR54O
	 29P7attrww9m+1IZ2lFxW1WmDxOO37EocWpQ46Ja1dUtTUuET10P16VFOqaurmcOmqdCN
	 fgDwu8X+omnZAyKQMcSZNaJ97wOu8uJkPl75nw4hZiZjGE8ZhP2Fx7jgL+y1zJs/yrG9f
	 i6EAmrUGkhmhyR5+59QIR8wCSNyJjWALo1xiPUf2Qa1Id+hVobwwsSLEw5Hl8h4zpERtw
	 QE9nsTIF6OmW1Qz8bHEICiX6TFkbBnOa4SzjAT9k1RC4x46g377/4Xae3JjuNPlgQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB10D606A685
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB10D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXRTDFCh
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so396448366b.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161681; x=1797766481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=VXRTDFChouo+V3yiIT/KThLVyuzIO1vODQOj2uJ/pkol1ERNKeSEfsEabZMYpmn5Ud
         kaNEVwH26ILoOOuoi3Vogi2aLcg25vZPSOKtoB5kKBJ2z4RPMSGL9liFphO1n0+XOSe+
         JdIEZ6DZRgjmIadRzuxIkUc86X6GMwOsyzP0kyQ/M81ph7LfiEMDAPC7Wgmh+9HImqgJ
         piIrkE/cvPg2lIIAQ+mkp+S6sTGRddlXIP5S+VHjhRMm6YhiywMSQyNbDKmo35iHey3d
         QYxYxyzGkP/HkeFja7CEwCy+I9s+jfHGtl/TN4OPpy2aR/Bpm3c4xVAqaBTTqwVaaLzn
         wpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161681; x=1797766481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=uX9erc2mkoJ9xazPeNRNiILJqTFODCpP0qXb34wJqlGntUQpHzIfhjAP28i3t5HBTJ
         /bljh76M/1t4u+ClFvuaryARwHu4b4eNhm8jQNb+KCy9KtcXctTePr7Ku2ClAu8NDH++
         70zYj0MOXQesXy5K95IYmDDBtfc3BqiXKXytwXaJuS/IgLA5R9m9U18MfhLsFsd5en3/
         S8x8J2zLgIyfvMNE45SzEf2IyJ169M73DQHHIuqWyNP10NkENgoAmbN0w08fJh5z4Noq
         odKdwOTC+LevPBRYO4LCe8Twj1fBNIJsD7ZBgYbK7i9vHREZTNKbtfzbmiEHtW5DZNiC
         5PBw==
X-Gm-Message-State: AB4q+uEpio27KB7RdEpr7JZXBiw9neDI06BQC6DGD/SY1/85fHTamJ4J
	pBrtbW9k5jdD26hy0SGzY+H2I1xzcCCK05AnSkWm6uNdkyty6c8lRsRJjah7d5bg
X-Gm-Gg: AZFdTZfqvpVdcbYEW1pr2r0+8DEXGuW84zPbI46upmcPuGtZFRdvPOBw+QwUn9Ofreo
	EEbeGftt7UA01p127DyXdlVvs1g4kVKkL9i8/h5JMoJWnbBdkeZnVb3NrGQcwvqt0xFBu64zk9U
	ykD5O1K/4T+L5Kh98jf5i1vHgZNLojITTYL12UA2du+bV4E1uklxqQu4fbxjFEtD5HoIEwXQvkF
	EZy/avD+Ry4dD0g/Wsg0xUxD7SWUIQmlH78ZE/jbE4JJWd0z+n26e+WEQGLcPcq2UkizWAyhoX5
	OPYxezw/5+n6CTApTqrZHT1rQIRt1+PmVCtGaiM8mtSHHYZlYqal5TfRJgRJGGbdkUP8TDfgCRo
	ZE+IMKyNb+BFd/ENRQKt4yMVfHOgBVDLDbcPGXMzDg4AClA1t76xVBne4bvE3WwyPbGG57GNsfO
	Vqqcd374WYRtLl6fvsTYceRJjdh0RwO31oUZiu1YjbEwh7h7JyH8x/lD3QfryqI7m3OHzSQeDY8
	RWJB/FUaai5JuJuIGHcJocbEVEf1ae5LBcFNoDvlIwYdUwcIyZb7kbv8nn5UqOjwSXfF5SLkEcw
	F0anWQmUpREbo6LWvllWWcl8kYQnAwEgYFZw10joGhozNC01
X-Received: by 2002:a17:907:d8e:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55edda78c8mr221303166b.20.1797161681064;
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181bb60sm56431466b.87.2026.12.13.03.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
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
Subject: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Sun, 13 Dec 2026 12:33:48 +0100
Message-ID: <20261213113411.2139181-14-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index d42777b7df8f..069e5417e10c 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -170,6 +170,10 @@ struct bcma_host_soc_data {
 	bool embedded_wlan;
 };
 
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -296,6 +300,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

