Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374359;
	b=EtGW/SfBHDvgZQ4rRkObDNH8JeXmS0QClHYOwxF2irSG68k+kOupo8xpv1Yz8dYA6cyp
	 MXD9c9KTuUiloiH0kHCTiF/cwV7cveE77w3VqWZAM7AoRfzeeC5OFHAhSvid80dBjNcmZ
	 3NNmgB/uiQfjI57Iou5UHL1lQFvuuddvQoAoeEC1hHMCY6Nt1Ib2txocdkPkSpqVkK8gd
	 Y+I4fEomJOv4resCI67p0EPLb4rP3YffPVA86yvIYpo4p7azNh/zMSB1PQr5JWQ5RjR4v
	 /JuguMVGAic4rxOkKew6aKEPmuSnzVgRuuTMsPJ1+JFiKJrqu6PE65EyFCJ5L98RGkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
	b=FSPRgabvNymGvFsrR/1n3Bryd4HmvX++q91kwXW8s3yW1pOTH7Q+kZ/RsrQBxW0pTXSm
	 s/t+SVjg7vooStp5v6p/0Upa3e2Ml2MSYvPlqusmcTwuEU8Jhztugh1ksZjQeVUqITeWf
	 utMMMGo9tR6aotCNgwFtVvEPEhhcMyWUBeTCzczZV0Ne6JMf/7zbiTJnbLwzAj1bXBHlL
	 gSByFrXm1L613kOjI0fMvyxbGqh0bNqHPaOGwcUdMtqrjRFZ7CRQCDkEULCXLKmmX/Tzs
	 XOG6Oefv6A8QBx3n4xY7V5dE0Lvyxskj6q/kRHDPi9zDeOeO3PSoqSjlZvpQkUbwPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40E4606A689
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40E4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso952086f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374357; x=1797979157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=iAic6oPNgRBUvgNtpM0NJ2sZU8CsgXcIne95hXYa0z7zWpOG5zuYeLIEDHCjGDPrBN
         BkYWL/iN7zhxY1xi+32NIec7r0+CmJJ+CM9ubdzvJ7YWtXM3nbIadrzosqVP/PiBqN3n
         ZS6/7c3hGwDfN6TNG5zW3ewp1ThBBSTed144zZTFtuCPTg2I4M8ErQWU7TmdA8UH1fPs
         +Xz1dD4wP3Nk9EDYYttaMFAGd4taOhd7mQvHs+dByeGwQjZajPEavlguaRw+B3/RKNyk
         pUmzSHWZfHJyn7VOXozSiBHQsmsjSuopOiWgW5fFx3Bo2r6IORcTHzQAxSYq6v9uFISf
         flog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374357; x=1797979157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=QbaoKCTYaq7wvh+f2Shey2J4Re2agYcsx4/uLKeYLJWgSFu7FKqbRmMrNhl9EXcMQk
         YSUzfdqHmbmIqDqRM7wOMbbKUNGoISUWH+HWvOVjZbuWzYtJIxYDBvhzCxh0QlzYXMBv
         ZTxR4JTCunsfrPMO1ZKfGj5QgyNqo4KFHNfC0WWQh8KogAo0bECiLMGtfd5Ee19BV0Fh
         7q5hS995Sz651WTlCujJnIRVA7JHSh/6KLXbVPAeu/5z1acPZY5kSxpxgM7Gygbkj/Aw
         i471eAtNuSO9qmJfaojjIqbDknMgJjAFTs69dDDULPrwsCWVv4ZL2DqmXgm0V4q6KSFr
         F9yA==
X-Gm-Message-State: AB4q+uEfksp6IBe5Fo0oeSlabIHhr52VID+aebSvf8IQxkO/5f2EhCRw
	vd2gIbxrfvz0ARKjUBIr3+FLI4i7uPzpICge0ZyVtre1AbDWarpZ+z6w+noI5gLr
X-Gm-Gg: AZFdTZfovxpQcsa7CnHQf9UWF+7vjjVjrCDGR5azpYWKUBaE3COuEHqJ+eP9OGIgP4z
	Xa1R5+MdBsUvnUY6RpTXKbskChjhjDWXBHJZuXEIAHq+8FDxdMz3PFAEdspqDi+rLGaH/YfhF3m
	S0Hgn5RbIbhCZRyhTivnZnmeVtU/LBuSlsveeMG1bcjYQb8/UO6ygNyPosehdVPgbEFF16F9meS
	F7JqiY/hwVzQVBuZ6w0SFYOsIOJWLQzkHKhWJsSt19B/pt6Eo+gqs0X+UXjHP8DC+KoEaYG6EwV
	VggjU+676AnEsBpu6f+hLkCdfV+R/UhU8t2tVSXFv8W2iOQtAqnKUzGa9CqYNz72ZKnLj5dqjmx
	O8EoTkICTVNWSN8qbL64D3WR2j0oNtYzTyOE2v2Ir0eIRU+XMXbuw4rG6VzSyYNR+KEnJXZBVuh
	0h2fSA/2JwFxJwoXnUwgHiMq1TN37WWJnm5zH19a9UMZeyb+7p99Z/MPS4kESwbwzRjJwkVK3ur
	+DfMINo36J8ORbOX7uQDnF8/YLbgdistIKRrTEvEXhG4XlH1O/WhkJgoORFpi0V/cL5drr2qnya
	fn0vdjjLoLZ9IpimJ4RX0IoReLvhQQSy06EQOfTMWSLcUPlO
X-Received: by 2002:a05:6000:e51:b0:4cb:7c18:892f with SMTP id ffacd0b85a97d-4ea7c851508mr426176f8f.15.1797374357253;
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm1327116f8f.33.2026.12.15.14.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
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
Subject: [PATCH wireless-next v2 05/10] bcma: scan: Fix core revisions of 128 and above
Date: Tue, 15 Dec 2026 23:39:02 +0100
Message-ID: <20261215223908.177979-6-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 5bbc70dbdc47..8b00b0d142cf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -316,14 +316,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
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

