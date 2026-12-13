Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161685;
	b=DfwtLTPd1YUYYoLzbYcas+In2WsoOLGgG9G6OdbONvfNVOOah+Im9QmsBtnlJ7qwiwRp
	 OTPpG4C5iT13kXbqKjNpW25axdqYk1QZv0TqODgqlXYkW/i3b16OB6KOUuswb61oL/2NX
	 sTuSf+PlFgotR49IjTrxiZEXkG7w+tN454cj8ZzIi9RS0Ws322jTS+/Myiym/tlmkXFT4
	 2WWSLQQvhwCR7eCB7iBIk/69GojXDyBX3BcKLgUbMEBcXZgtVwXzpVCgYmYdPeJeqaef1
	 /nBxHW083zX865ZVkBB56XJiQG5OQJ016ZtMLv4fdQbLgS9u0uYAe0YSdBSUoQ3n9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
	b=Go9bC6ifGlr289xGJSZl1N07RP238B47nLndl4UnVr38v+tXan/ox34Z9mUba17bWhwY
	 waTTjIDQaFxt5YO2G25El6oVaEM7gLJWnul3VFY3eELG66cnwAHzjXUus0itn6OOAzy0N
	 rjWLjku9iOxn0ugzuRBG8mhdBAcTWQv7Kd3XFlh1Pm9PgCLmV15hZBZutTH0Tqya2vnXn
	 pOYOivJEGOvdlGgjj5iwBrrem+wrA/5t5iDPde4BgnGQd4DobTtCReXbpDHFcfQBR3rij
	 mSyFkDNXXWf+oDv0OFcPCyEDSlRn+1cQSSY8IIva9dy4grkJhABUp4IRCavo2coBzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4AF60A2634
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4AF60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2326059a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=UV2s3YS4LhU1pFv2O/t+9Yze3kE+VcuiO/ypcWsZgTs9sj3rcQNp05nNSXVllgJ5OE
         AhZGzyGr8f+klqmnwkJx7nNWHh+XdiDzEvHXMvC6+M4Fxo6GiRIDRvcCqzBbku+4n93Z
         y0QjLQWZhtG8KgQP5UK4h8paPD3K555+PYqN8PmAFc27PEw5/rxtObnYrb35s1FmAH4B
         xdR5dgZ1QgXdnIL1QJCD8N6mPESqJ+dR3ft3ghW2KSCthniW7scwuxcWof4bQGBX/lSw
         gBnusD3akLOuZzogCFZvTpwrBNn6LmJ0mchR9pCRnG9oSOyQylM3SFAkVZoBJxUV9rf4
         Q9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=ufSCbvJ1FPloF5q/PgpAybuO7XzWUZObaa3eyyKpye/5EueaSDYvIcn/4cukCvFjyL
         VnRQxb7Qc449nHl/MvazahRKJqO4OEYo3S0qS3C/Yk+XXDaVzFA130a4MlY7r5PB83QD
         oJCr+g1f/n8oW4oQMdLp0TNJrnY7tzg4k548dwu2zzwqldWHxJMWqKC1RPM5uzI/6usB
         joQu5Y18wXTfezlgWJTHh6D5F1I+hWhInQtM6eMHmMmC5ngQy1P1EKnk7Zw+7jZIwRTo
         iU7lhMKKBD5m5q67x/yDruH9vn9OXgqMRgALQPBJRwBWZOFREctgmcFhA4ZPFPWPDm+4
         LVbA==
X-Gm-Message-State: AB4q+uEGr9VXO/MDoXfLPKaHUsZ7Xq9/lIaJNOqqRf0cswD5UpRKGODG
	raicBPzTC6qCtnM61ik+iTmOcopYzIiHQViwTqw9c9qrUd7SeY34qsQsE4vU7Ucn
X-Gm-Gg: AZFdTZdjP7EVCSLcv048VP/DLARFDTD9BIl3tsx+UZJavLZ/IMYACJCANGEZ5Lx2Rz+
	lCWdXmq0nYspJJFRQ1gU3bjKRnxHP7J1nc96ylO3FyPMvytgOJmDabRFRqAYljhcMOCuZSg66Rt
	klHJcd1zNscG4zKf2qQdRCMiYzAUhYdSOwuPrGrCCdwOeHnz47WHlJMGjlfcf3tgisRtYIS01an
	KTOTtS0kTU4AlHxHdKN1S4Ncg5K04T3ysNVrzsPHESF2Vr78uPT0anjkOeMNW1xrng1T4isrW6U
	xDvyugl15OcBnBacNJgme7JtnCBi/7AduxRveJIJVm3O7ugTNv2nB/fZQw4d9sBVA0o3TqLNwqx
	6h7UrsAPHGuRTvF7NhDoY0+PBzriL4B010IEFupt7qT97ajJAoea5Qw6pVEC9zFX4jJi9fJKqOq
	W5jpCkqAoZvLSOwiJHsRHFGjMysgaJ4vs0fKVL/v+Xu2gkcMOJgYHf6n/XJ/cHcX0gdMtkq3kIC
	1kk0PI/4oVFrdnkoGU22/qYMThHfnlwnK41vFixFyLr9IWmH92DQwTPhfLeBD9nzWMCCAcAJqM5
	FvXPFl/flF0Ie9k6I2rtQ1sJgxpMROO/OqP9wG4/0qq4ygc=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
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
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1

