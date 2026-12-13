Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161669;
	b=DXWoIqm6ZsZwGyml2Ynnyb/nut9htqHwhhlKraOBABbv9p6cOMB3wacsgoAIBjhQXutv
	 3GrgJR3NeOWyt7UQ1VlbXYzZcubvEo6MwjjGOXSFWmyZNZGigRsMgiDf8O1uct9FOa2v8
	 GgGdWOBHyzJJR4s9qTU2XIQFTq9g0bgqKHYCvresz0is9dVGDIiXbHgEu6Pz36detmH6Z
	 ByYw3eFwtG3FWxeW0nganZkVZXO+e/gxzJt3niycTo9EYySRFOBLMC8lgehDt1Eucng+q
	 IZhi02AbcQbOqa2CQ722YlNPXR4X4b/pg6kR1qd25TpABYe0Uv8Pnf7XZScBKHcqx/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
	b=UCC3bHBEWyT7Xz14sSjTm/rcssnfo2L1ebkRFPWpMNtt4os7DwmWvj/ZpVt3Kf7HEZ/i
	 8fTaCLI7X6nDv/N/CHX0JK0gRZN8lATrAORam1KzM6qgVdwu4rVgFfhQRGq+0r2IWAAuI
	 vBiyn+mF9qXrrxKOG9Ki2AkuSwSsShLNQr0hKTcfDn7M45OIQQXtDoh8Iz4gi3xa+fFN1
	 YuG6EV9UQvt10ouePgf96mL8ITRrAMrXBy7yhCjeE5hvkyP1a1npu/0o7M7lykIXviwZ5
	 LYxQPTJgbS1EVcrSnb+//JTW1f56IdQaB/yFPLSPfMWLlvoTNrQOcK7JZsgNcolOTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA78A60A2606
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA78A60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3057898a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=bFdcLwk4a1wXWLJlowvMxe4SfPr8D0alay4quJaIuwHhOFxWldXtVIc/c7d/dXc4p5
         43dtNnpX35906NRWeLrOBGadgRbCXqhAgDtI41Bp6VZQdByiglPG9ASEbIjyhFoHu2vN
         Qt/wy2NmjxRaI1tkSfonvrYgtKKTZOQrjiteenEbrLl/W6bXMJQvKxLCVL/TLxJi1t5R
         yxzwEcXQcEV+shP8FuLNTBtL4kL8YMph3I1mk5qPc7bXcxl44yw6tAOkCHfDn5CSbWLR
         ajcTLSvvSnXHloWC3d3tj8yTv3pSDwMvv+TqgQvK4xaalbDxkPCIREZSTkgLQ8+9VGru
         Dxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=TtnPNvA+lEUJbEw0y64rHJE8PRwS+gFvXZDyWAqXXmeVR4B5jJUcjZ4IO+pPz8FrRv
         rwGTx1nBS4FvJsFVpdtDj+B8ud1fLQYJnjmkZeoFkPpatf6D/NG5c8iE7Ac1w1/biR9Z
         6uRDxGlmjDfAyTwkZi2QlIHSQ5WSg7ARikAEj/noGMqsO6Gnh7uBU2b+iFbVLfTvB59U
         RvyZWyUF8eAurWkWa4TxXM09p1MmpVeCNY045q6uFdJVjuxgTsOIEfXZkAhv426Okt/Q
         kRQBLFIHfrnd+1AgCjNbTt8red+39yNUQJ0zC6il+3Z6wE3ihUWvsScAuXkEsLKmnjac
         /gpQ==
X-Gm-Message-State: AB4q+uFhCla8j4D1o5VVhHeJhLE9Zqxf6DSHfXeB9Li8S3PP4gLnPm9v
	GRAvTydcwr8Qf2Q54mArW/jSUH+wBrV4V8JlvN7KsTjWRBIsgK1gq9463v+ZFAyT
X-Gm-Gg: AZFdTZcKCNrYrV0pel0t5lCLTOlMVJze1p8N957fO5zq8kttWC452BOj/al9lLfTf9x
	tzboMrfK0L2gLIEbBaiv5DKocKk5cBBLWXKzObaQONwN2mAeWbsdFP4PdbaRHnqOUrMeDbUkW+5
	5rBlVAWktH5q1BQB9cOzNHzFHTr5xMkEm3Ja8Het76GCIqMBi6MapPLbJFJHjfMkEuDP2rcZI/Y
	Ly7HRFy6mzGLOl4XWHuIVTHanpYVKIP0SzW7RJuIM0Dgb7ITl5swH/0bleCjjtdabG1+tsTgtUG
	l6CnQPOFGieONUqNw/0YkpEuM7bX+fAz9aw/eUjlVB2HpeLwnKni6GVh77bFYUiJ15lIVtM2SgU
	Sbq9J7ct8U+Dhg456DrMmkZ8+RCkKPmftGvBVi3WjCk39Iwy+UEzihGXxc/ymRavxNwXhjzOEoY
	8UVpYIGC3uv3Yp36VzSw4bC0iIV3r0vEssbyq4p++0kBIYAPPEIwoVuVgZ4vVzoVcbxJVXg9MdU
	Xk3zj4WpYHXNrj8PGuOa8eBjZaTHGrZZZiv3YmHtzgNNWUxGvctbCj6Ou0cZypOdo0FINAmmY3V
	WanH4Zxmu/jX8DeRIEV+hy1FEA==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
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
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1

