Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207679;
	b=d4Ii0Rqm60hQrqj7DrEFstuuMaNBkMuPK5yf97w00SjTky5a/PhX5yRf0q8oIW5mOnnF
	 YEXEV6uFyFINJsoo+nXEYcsKB2Bjp5+Ym5sRCfK/uIyk2/zrWd3E0HHt8gthu7nV63Buy
	 AIauxXLwoXVvvOM5j1l3K5BojS83f0WpBMQcRiaLutmscShFF6J1X3aAt1abdoCTrP1Lr
	 I0srnvyzbapSWIftst7omPJ659A4sMy6iQegxhicJGFv7kQdhoy+uvGfPT2y3LOSG3ssZ
	 mkKXljWK7bkorgKgppGpL5C0UOC9YHMMyc5BhcnbHIHsjt23fmg5IH0ouHkAYn/iIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
	b=tcHsPRwPvZSsma/Ng8t4oqgI2qtbSgi6LDWgVRq5Seq/lXdVBjn6Ggbvt031JVaa9Tcx
	 2JDK5mD2FfYWGRkQY5GcO+PZ+BC82FfjntZYOrOdVKqwvogGb9eKO4TM+lLNff6Sy0AsH
	 oEQNVTBIeCNrPPNTVyFI1YfyxVj7VUMk6HieQ7ZvL5T8NB1yJHB1g8/1uZ/EFNIxBK3/C
	 IiSw4qBlvg3UnM3Haqr/66S6aHLmr6xcN6Bk8lIYyLUhI/b3WiNYMyueptJH4LMQgreo6
	 vS5yG6E433kYglhOkugLReB00GCBwPaJEev0XWWj0uGm59yMH5kxxN88oYOZ8srqOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B6760A3807
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B6760A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so11204488f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207678; x=1796812478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=Oubg94xVHVHoaQSmkf4V0jOdq1tbbl8JSKIcjtfqqNw5axpAhUtBDg0AZaeU37B9jB
         UiiIeD7BoHKwxFTqnu1koUZTFLHWg42KpJhFY7q+cgETtgrp9ztbxPEgPAaDlc/SF+vO
         zjBa3YVPKs/U0LzNMusgmrSxnYeWLbeBc4YmWK4Lwjb/syaMz3h/a7ZMMk4PgqjT6FSd
         5v2vgIK1Ud63ai12Nuha39WYumal5EPN5HBZH4NpMKjaB9/RiH/4tNC+PN9xe9J05WE+
         3BXAMCVB70suski7Ivn6tsFdM+gJJmeYAnyrM7pZpjIRipcN3VZfkxqD62XoJmaGdIKQ
         5Bdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207678; x=1796812478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=OLOlFdVFbVfuBZUfohArPA9MgFF7YrQHBgsgWSA6XvOtpxIKgkkBTAF/l94q/J/iWm
         F6Wz710VP//TRZxOWgTf7UGmb1Wu814x56DWGOM28hd4BxSdle8HPV7oHJT1nNFG+a3E
         5esPM/ScQEYPVVSBMKsene+XDARZbusKS3mhHSrXbto7FAYKCxqgpVtTfco0rRDwpD/w
         Gg++rQzxLavgc+Sr8Q9ImCjH6qrp6BRYYPh7Lv7T/YHKHY6vg7eGSRdtLbmLoi83Sc8M
         mwAPSE4rk46hYmYPlMDDTk2rpkIlKMv1W/XoAAjRUdUuyjg/gvTZ2VatlutJ5Q++C3/e
         ge+g==
X-Gm-Message-State: APuU4Z/94SVUdOrdQ+SM4bbyrSg5qEMAAt7m3bq4UFdHZ+ZQs5XMLZGL
	Bd/dHmAi23i19D4VVcfOVXfk1X10Wnw9YLN1W9iXzgWe2ha9TcHLogEzw2yWpxaRGjk3OCwrZ3c
	sJjxPlrU=
X-Gm-Gg: AZFdTZdfeUdp+zhfzrTfa4aqBFu4NPP6mRZdoQUNVgtwBr6DjCXMrXwNG9Kwif1q1T+
	NTg0b4qUOIPheyMjwyM/LuQmeLN9CEuN43zaoGQvfB3HSX8+uRPxY656VzKT4shg0D8Cualc9iF
	gs/5YZZqmOBFqoCi6LvYA9JYVgU0AIUl7zLcHk0ayUKVg53mwJo2Otgp80MEorBq+EXzeU7xtCO
	5ZnuqMpTme08BA0ng4CifQciawbxf/XRHf6cuNVph9FcBuuFMBtJFh5ktPNWL9XO4dd+VG7SGQv
	yQAzdqA8LEvljEGePCvO1iRVo8nKRtdxypKfR92hvg1YA56QjKjl04Ato861GOrovWuO9DEO8lU
	H1I7umSn8JeJ4IRQd+itcHCA7qQsdVhG0nLkzrMucOaDU38o9K1Mwc18+p1PRYoGyXLMLR0j+Ds
	OuFeKYCsYzMcKmr7jjfiGSUE1EralcsgMj8DY5eN2lwvN+OnW9IlLUOjwbQCgRvkFPBud35w1Vp
	vkGtXyNrN7zfSWBwg2cyrpgBJPNfR1CJLvgFeL+3N0LOG5sp68Ubl83Y7zMf5guZ72YTzLlo/xU
	x5jbaAs7ydo00bsh31foLRi9d+ELbc7aTdBfe2V+q2eu9YRXhe7IAGpGZXcIfFCuAcSYyqT3daU
	LfjDz24uzEX3O83ZUulx205sGsiQXmFiPD6pASrrCrxRpfk5Z83OfkFXj+98Yb5jO1q8mBC0P8P
	ufxYBIIiNT1DpD3IovGcgfspmDr32Qfzx7aaTLPIRuEUK3esUzcQt/azKiFkY2GvfB/XQIq1ESO
	zlqzDCxWRRkFEc=
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr810115855e9.9.1796207677570;
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm77011795f8f.3.2026.12.02.02.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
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
Subject: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Wed,  2 Dec 2026 11:34:26 +0100
Message-ID: <20261202103431.3727508-8-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address,
clocks, supplies, and wire a GPIO interrupt instead of using the SDIO
interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 92 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 93 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..afb640ebad6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock may be managed by the parent MMC controller using
+  vmmc-supply/vqmmc-supply and mmc-pwrseq-simple when required before SDIO
+  enumeration.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: 13-52 MHz reference clock (XTAL2)
+      - description: 32.768 kHz low-power sleep clock (LPCLK)
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: xtal
+      - const: lpclk
+
+  ana-v18-supply:
+    description: 1.8 V analog supply (ANA_V18)
+
+  dig-v18-supply:
+    description: 1.8 V digital LDO supply (DIG_V18)
+
+  pll-v18-supply:
+    description: 1.8 V RF PLL supply (PLL_V18)
+
+  rx-v18-supply:
+    description: 1.8 V receiver supply (RX_V18)
+
+  tx-v18-supply:
+    description: 1.8 V transmitter supply (TX_V18)
+
+  tx-v33-supply:
+    description: 3.3 V power amplifier supply (TX_V33)
+
+  vdd-io-supply:
+    description: Digital and SDIO I/O supply (VDD_IO)
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  clocks: [ clock-names ]
+  clock-names: [ clocks ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.1

