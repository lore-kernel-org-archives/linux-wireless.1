Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161667;
	b=rXK5Y0MZcgwhgtlb2tdheDVggB9myXlihrH4MJJxSwDkL9UpZURr/OgPbGoE1IXFtBav
	 ghngwxZ38N96TQkgrPRx9MPlO5UX5zkOXQe8aklD4M6HzccYVnYtHsoS95MS7AgYLR6YS
	 GLVM45tfy3rnsomvN34CFHnvNkxsmWFSZfp2C4eL5GgZ/H7q0GeVfzmF5qFnWZXSAquAm
	 QcxP1czxujwP6VbnWfOk39gGKymo3rLjMVJ/FiwYD3OevYXqRQZjtT/m9D5io1A/eBadO
	 EMbEJhxV8aUw9H3nPH+oxxEysT4jheG52i6kEgKjv2mNp62l+EpPVL7JNvCGE8qs/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
	b=ucqg7gjhZOS4p6F/UviocrOxyRVa+b/XKJ3K9cw4hPZSI0luiMg8V0ucTQH8qf44cqG4
	 GdHsJO5nkbXWPQCFyWg5ZsunNjnn/rs1qIYTzmNsfjXuaTR5ALI8Nr8Qu6YoQA7FFs1/H
	 tDfxk6RlIymRLzWrW1+yrC7YEMTKDj7MdZeco9DEHQEgfqqMexIyDD8r7InNT2M6+5Fhd
	 aaoxrvWe+AH5KZPm47zmD1uq6eaXLSbD+3bpVdvH5fUIkEdVz0QfA5hvDYwE52V/R9mnz
	 qXyDdDSlsPQybsLfARfgWuBo0fpR7dp94e+4v897g0L9R5M+98uiR8mrf8jhaemwbzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ephJMYgK;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F5A60A2608
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F5A60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ephJMYgK
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so1149019a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161666; x=1797766466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=ephJMYgKHC7UitenQqvRnZUa9YGYcM8Gp7awfATLfNBuJOMhzCy01yQv9+BV+15ffe
         b2NdNrsfrK02QJq9DpKNydjK2Z4qJudGMTBOFFF//1RPVPdOpMnIDksDSeFitXPNA+BY
         SBrO1Z1FSC9udH0eRhV3hRyTfcFWkL17zNP9OtkqxAxYZ/a6s8m160p8Tgv7TgmObxMk
         4aQHHF+jH8GoObMckibddshIfZ3040JmRCBDcpi6AanOwDYssKccg1inoaZWWcbBLGPm
         nYSAuQ5X02SsGWfZQbmRthqpITSNrD/C0fbfQsvBUoeR8CQBiJfrUdP3IRMvB7i9VcLx
         E97g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161666; x=1797766466;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69DCl+Qo6LDRHFcnEi10yJIqhehE7aaX03vvqrUEVQ0=;
        b=wHUmYHrSzLek/HRo/TG8mgG2kzM47JSHh9Wm7O0MnCifjiJ08oY1vlPFJuE9RqQ2kT
         IZr26ObCEm+lRwqKj82RH4a9XKIVsIY/CC+kuLWcg1i87Gthk/6MqMg4IswvDMp8cSvV
         23l6SJzfIkB61Wi0LcS9btB5sNkwd42/XKcw+Rtw+e9iv+OtHy7FEHW0pxhnm28yFr3S
         T0GNGZA/K9+sYJFLTEQOlCQmzmvx3jb4SHQx1VoMwHBXFypVpy06tPfczuU3kFT2ctt8
         9HayKWe9JE0HK8/MI1IheT3nCXXzY5qf/cWtCIt10iv06FFTUSmtD9vHZCw4qgpROurE
         jIyg==
X-Gm-Message-State: AB4q+uFu+p4dj97OoD6zHOqVlOPk2uRrsaeXpfbkC6kvyon87z2Zhk9W
	dd2c7T9XdcZY7cGLpinDYE5c0bC4Vq+Fre8osVsBoM26PKtAvy6Zl33ssw4BrJT3
X-Gm-Gg: AZFdTZfsIfhvN9eYnkIIiNpLVNi005jiQRH0fRAhQDHEGRncZE95+iBehbOMQCk3D+m
	NkFeaiDdjQoCr2k9Z7GJAnpYUWzLxlWZ+rF3sgY/eAn6ishYT9gCV+nd+Dfr+REYtPzxqAgW8V3
	C6tBV89d6/Wh+HxnvPM68z2XEYGsccUj8/4SXkZIkLpVxJpmNA/clYbRgPeOdlB8Hiuv8OvmeCm
	xR/yAY3xz9N5WnIwx6uYNaV4G4knuQ5ZEWA9tqMQ40u3JGshGfI7VVWknWKFnMTlJ3DQJTMvXyL
	RTuvV9Uve4Agz8cUE2tcXB2pXKESfocEuA8nrSvfhKNy1bnYnTP8hc1BgZY9rawXDWdz2U5Tbb6
	lerbYtLJ0gAsHaX619ofkr2lTO5m7YjNSQINUs5yxCqvjunr6PGry7ZSscRNyDmeRdG3PYyB/Ze
	NVWw9rvHDSonmUbDHu/ux1sUevaEm6vpuQ5E4FQoMM+2c0hQz5PuuMOaPLSpMwnVstwoosZxL+i
	QnbkLkqnypYtO0gLlXZIV7s6VfLcjY/PnRTCK6n3v58k9xHuorok28Wng8poo+yyEK89YwDIyXi
	fPb7QDBPXq61/gtYQmREdrDMLA==
X-Received: by 2002:a05:6402:1f87:b0:6bd:304b:8cbe with SMTP id 4fb4d7f45d1cf-6c36c5708a3mr1810524a12.22.1797161665691;
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d533093sm1010559a12.17.2026.12.13.03.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:25 -0800 (PST)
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
Subject: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Sun, 13 Dec 2026 12:33:39 +0100
Message-ID: <20261213113411.2139181-5-wafgo01@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert the Broadcom AXI (bcma) bus binding to DT schema. I also
fixed the example, which had a stray semicolon in interrupt-map, and
added the missing node for the GIC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ---------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 102 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 3 files changed, 103 insertions(+), 53 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt b/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
deleted file mode 100644
index edd44d802139..000000000000
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
+++ /dev/null
@@ -1,53 +0,0 @@
-Driver for ARM AXI Bus with Broadcom Plugins (bcma)
-
-Required properties:
-
-- compatible : brcm,bus-axi
-
-- reg : iomem address range of chipcommon core
-
-The cores on the AXI bus are automatically detected by bcma with the
-memory ranges they are using and they get registered afterwards.
-Automatic detection of the IRQ number is not working on
-BCM47xx/BCM53xx ARM SoCs. To assign IRQ numbers to the cores, provide
-them manually through device tree. Use an interrupt-map to specify the
-IRQ used by the devices on the bus. The first address is just an index,
-because we do not have any special register.
-
-The top-level axi bus may contain children representing attached cores
-(devices). This is needed since some hardware details can't be auto
-detected (e.g. IRQ numbers). Also some of the cores may be responsible
-for extra things, e.g. ChipCommon providing access to the GPIO chip.
-
-Example:
-
-	axi@18000000 {
-		compatible = "brcm,bus-axi";
-		reg = <0x18000000 0x1000>;
-		ranges = <0x00000000 0x18000000 0x00100000>;
-		#address-cells = <1>;
-		#size-cells = <1>;
-		#interrupt-cells = <1>;
-		interrupt-map-mask = <0x000fffff 0xffff>;
-		interrupt-map =
-			/* Ethernet Controller 0 */
-			<0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
-
-			/* Ethernet Controller 1 */
-			<0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>;
-
-			/* PCIe Controller 0 */
-			<0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
-
-		chipcommon {
-			reg = <0x00000000 0x1000>;
-
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-	};
diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
new file mode 100644
index 000000000000..14a59b4828b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/brcm,bus-axi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom AMBA AXI bus with Broadcom plugins (BCMA)
+
+maintainers:
+  - Rafał Miłecki <rafal@milecki.pl>
+
+description: |
+  The cores on the AXI bus are automatically detected by bcma with the
+  memory ranges they are using and they get registered afterwards.
+
+  Automatic detection of the IRQ number is not working on BCM47xx/BCM53xx
+  ARM SoCs. To assign IRQ numbers to the cores, provide them manually
+  through device tree. Use an interrupt-map to specify the IRQ used by the
+  devices on the bus. The first address is just an index, because we do not
+  have any special register.
+
+  The top-level axi bus may contain children representing attached cores
+  (devices). This is needed since some hardware details can't be auto
+  detected (e.g. IRQ numbers). Also some of the cores may be responsible
+  for extra things, e.g. ChipCommon providing access to the GPIO chip.
+
+properties:
+  compatible:
+    const: brcm,bus-axi
+
+  reg:
+    description: ChipCommon core registers
+    maxItems: 1
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  "#interrupt-cells":
+    const: 1
+
+  interrupt-map: true
+
+  interrupt-map-mask: true
+
+patternProperties:
+  "@[0-9a-f]+$":
+    type: object
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    axi@18000000 {
+        compatible = "brcm,bus-axi";
+        reg = <0x18000000 0x1000>;
+        ranges = <0x00000000 0x18000000 0x00100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x000fffff 0xffff>;
+        interrupt-map =
+            /* Ethernet Controller 0 */
+            <0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* Ethernet Controller 1 */
+            <0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* PCIe Controller 0 */
+            <0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+
+        chipcommon@0 {
+            reg = <0x00000000 0x1000>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..9ce38a52a838 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5716,6 +5716,7 @@ BROADCOM SPECIFIC AMBA DRIVER (BCMA)
 M:	Rafał Miłecki <zajec5@gmail.com>
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 F:	drivers/bcma/
 F:	include/linux/bcma/
 
-- 
2.56.1

