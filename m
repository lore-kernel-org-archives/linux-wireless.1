Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161675;
	b=XO+ixuuxjkO6JSs91UD3Jm15ZZoqklBKal7hIVUo1SK5NgSZqfgS857o62OOKRyh0CWA
	 81lQ0dJ+qg9BbRrMPko0jC3aabbMLA1VgMuueNMmyYx1dkCUoTLwERKlHb7WY2tnpIwb4
	 Uk0ZF+uDRiDUmWZXmFqEMOOkOhHVWAIYHy6Y550zpvDXprAeumqchWybBr+b5qvfqfGBd
	 PENw/IIw/8NyfvQ8ZezuH82XptTokIMvN6hPJmrIsUEpFJQ7llRERSWWEje4UG7vqagQz
	 UDxJEv1+Jo0YnF8u66x+MiDCKfP4J5xEtla1ZdMA0KGVFhxiE9EZM/Sf0vp5LPy4Tkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
	b=3XCTIKX34aiKQhnhjKbTxtw8A03JJjr2H8rIPEl1BUtjKVuGdoDwjR77hNVxdDbwPtjg
	 GfLWwq4H5c/vHy04EZofWlzFujeoyRoCPG/0md45JertaxKJeudOhZmt3hR/xT4oWS0le
	 6o43Mvi/4CXbM/dUa0DSszK42Fi0qAEUWSLFPgpgQRib0y61LP8mFSS9NwevVAEO0G1HL
	 fh+CagzyGbrStbV/sQyD2pLJztN5DVMndT7D0NCr/XVhO+jlwIcvXrDRLKA2V8S4W+4uD
	 wuItxPYKBt1yBFFInxSvX8K4EqTFtzp9RI/CcoRHOY7O6SdILL2I+VVcaF8xjdQ51Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8630A60A3817
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8630A60A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55410acdb0so330442266b.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161674; x=1797766474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=zuNtbYjF1BtfkFTkg1dXNh0dtS9SLgTkvCwA1os7Z3iMKaDsbZobb87cCLyyy9hlkx
         tJAJ0JsJrHPyEyqqFoxBwMdVqtuSx4XeukLrfJryDpT6AIM7lZZLEwgYH2OScEQYzkxY
         QDlyBHFRpYsD22PnXGo7ILZtXuFwFBhR9nTqLBbEFiMglUb+r/tH89VEyfbc68jeTSBg
         gOJeD3zYP2/cgQCZKU2z3VB6FhHjEGyXxESQFxbwEVphPLtOwVCitHtPZdKIMZzo4YOj
         qX3Kbc7FdWXRCXFqOnSHRi9o61jljUb5xwgeqPC3AP2LbMHrAp2HoPSY/Vz4tJfW7KUy
         ymug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161674; x=1797766474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=aBtPj5TSIsV8ZKKmcDMUYP3e06ZvPHv7WU9Ap0l+lZI94W8/5QNga40rcJNTTsTLwa
         rKSqQGk1Jv0mipCdoWNraG/kyyx65Esh/FO9h35BsrPWy4dV834GJN8w1zJhQ3ELjJS4
         IXQ2bsAJ6qKM4+mevKbs57uY2Eu0E0ZEd8oZxqiFqyB6KIvRJbOu4+zmM05BPJElYmAc
         o32mw4mwlUXvSRZhttAK8UpdT0Lt6eYvF8oDqyY7eI/Ur40rQyg6g8hxPhycPsXdL7WK
         XGOz1uuBQh56HrITfjmhxhzHPZ2PIE/JlBqt3EWXD3hpdb219LortvsnKLvvzhsEjoy/
         aDJA==
X-Gm-Message-State: AB4q+uGfLoQA3hvADNVaY9vQOJZK1aXwONbpKanGJoQQR0WtjF/aud+u
	DBt4HjcYtfj9QJj+K/xxB2KebeZTNUiO8wJb7XUxeYEbAcHoJqvv0O0otq9Tx/qS
X-Gm-Gg: AZFdTZd+hjNquXhS5D/O0tMEUKTe0T/IAolQ4/m7B51o/g5nAN5d+w2aZ4Bav8BrBOj
	FBaZgozhpTzmghpIqex+DKNvfwNzJFh+wC8YYwDJMZXdBQ1capFNPgf1aYG2iGM+wIbQkQ1I7s8
	EgnjOLBaUq2/XJXNdzLa+SP97U2EvVYotFra5ViCF2r6Otk897IQEJudQSWQ2/+xGlpG2F6FQcR
	INT9GSpsSfB0J2UnnzSfmiFK9eMcLhBH7aQbYfgNNlgQvco6X9NNVQtmUIP8jeqe3ONvsubOxPR
	N3yyKhtuPfWW+kRT6mdzMLN2Tvoo/JAmDN6k+BlBR23jr3p6gP5ZhMNwC1GhciJKib58YBgL28Z
	rm6F3fXorDwcCfqeV+Q0Dv69se3dmwLyT2VVSpWsAf5PD50zHG/b0u06oMUAkFdqsGuLAxw983m
	jhZY+BeyV969HARJxyDYeqxil5eeWwzylzJKtsqY/hUJ4PvxcTYllC4HYAuCeGHYDnPooTDoYGg
	8FJPJqObPpe1RmtWAIXrMR4oz4niOYrMAGtDDKcTeRo7S114lQWvvbZAn7DcuXgWGdA0Qq3YenY
	W/72VK6MY4Bdi1vjLbOgadgtBI4/hQDKJO/PzY5ocPUAEdo=
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr193809066b.6.1797161673623;
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm58094366b.22.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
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
Subject: [RFC PATCH 10/25] bcma: Add BCM63178 chip ID
Date: Sun, 13 Dec 2026 12:33:45 +0100
Message-ID: <20261213113411.2139181-11-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index 263ef6fa1d0f..9100783dca20 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

