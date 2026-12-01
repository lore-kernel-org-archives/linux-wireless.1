Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114397;
	b=qHJn4x6OUnPTp4FRGDT4MaL/hsTtbGqJJrOx4hAQVfx45f+pVPCnrClZeW2Bdh/XE/Pa
	 BbssElkpDiMdEJ4ShAqTayFBNYZ0YP8j4KjrMGfpE/eP6QzgbxQKPqCOSY8PfnYMQxhN2
	 siB0jBKuFPxsAT+fONmbO8XsDiX1kKNARR0IxbN5k8NMokDm8KcaTNZiUL4Y6F149rqVI
	 wXR6FPvP99O9bFUw4gMnQSuMHssTEtB8/O7P1i32slSm46yaEQ8PlDWF831GzX7RZv6o5
	 alGzQiP5rskFXuoGWCUqzHEFFtaoCl/z3eTMhafHBXnaYsc1kG90skOILYKHq2S+K3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
	b=Rdwutf2cEl6wqQQgN1o8YXYalMFpfHBnglNK54T9IIoaJ0sjKrS1z+F6aP15VCvYS5//
	 Gw5U5SfodPPzW2AbM3lbNgQIXoJmPp+ebiBCh/Cpwk7Rt9JcY5HFl7ru5FpzBYZhi1qVS
	 3qn2RUdrYDanPskGbx/pJZjH9DzBpO1gHIVEyapLbauzFO6y89g7T18WyOAGL8z0cl7ne
	 gaxcP7f+I3FZYIQx0QBsmFtFxRXauluupNLMNBOltPROl/CEe1f5WbkMD1WndAsPSVpAA
	 mJHubN6CDTPdXrSzF3S8mxlYUsYLX5YzN0mVB4s2VMInXsL33dUP6P1aOtj66L9rCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14F160A2603
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14F160A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so99308245e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114395; x=1796719195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=jF2IGwJ7itJd96njNw1zcqkqjNYrp8gbNv3tWGnUJoEYmx2yfdNecURdOyHCIlmts4
         09x835KbycknGzBtXtU3IISXWZbdhVXe4Jq7bfnSKWBhQ7PWu72SC0T6SCTOJTzUG2jL
         45oDatFKQ5VWGckqbS6avLhbf4LQfgJR4J5fyy/HUy8f/qCuYX694qAKSMEHom2GZu9/
         /YvdqD3YHqM/Mrfkl754CZcPNnxG3OtOTX0dD2Hs+pecb5Nj3HC0sVzkKa/LdjGzUfoA
         9TkkJsZlvrEz/9Pm52X/xF+gswQPUEv5K20tuNJcEq9lCKa4vDNSLv3Z41ahD932CYVQ
         jwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114395; x=1796719195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=OSLyBWp+F+zZHg1Uv1zDcDAQy388QNjXJaOJX2GZO3AKEij/gDFnzIJmwt5kROfp5X
         RvHrPZUWP27DU6ArJmvvdRN3Adn5zg8yO/7wd2ASGi0G56NFFl5/7OGQ4RDffSKhMiFS
         G9cn5rjpXPjGQ2wK5YknH6VckY7Ta3WKhL+JGOu1Y8EaNhoDzrfvX5o6K6AGTxIdTh/X
         3bdmlHCaGqtTHGfZF+T+93vpK7R+v8gG+JF73uU9ukcAALMHTqRe3hUTdHPYevgyAHeR
         2GZ2e+Yh6zwytCo5aSMDRhis++LsPH8JAise4XPKXnv2UntmB3E9HZIcItNlFQICcHTl
         4I4Q==
X-Gm-Message-State: APuU4Z8cojAStMcjG4FfhraTI2mdrQH27gJ9h1nhQfpt9WxA2FPuiQPh
	Tm1MN7EvxOqBz+RbXwZSdiTgZR+J+6DERqsEOIPYGWc047CBD0ni34/xmoR7Z1j4sJrpvyytuYL
	04w/7SAU=
X-Gm-Gg: AZFdTZcwF6dKMIwfz8RoUOuvBuhpcTZforBNbI4On76PJfl/yctkYgHw26C5+qUXcCT
	DrpqPQLjYIGn4Y6jgSMiZwIXrAVbxgDpEmYgnPz7YlSK1i+ADO/prGQDVT5CAP/3z8/QTAxY8Lq
	QP+6UZibFc2gRPzPsPfzWYbokQo9XB66tvG/wRzvchyyN1QA6wVc2adZzPz+qcdV/8Y5X5/tQrG
	qbZBfuMIB8SwoTV7gBuZ6MnnHF512pnDRHkXGQ6Gm9eqqzZKtKzXoZnm7gVECq/jTW8NlI4wjss
	doUu15FKbxCrN/gdqpXqh7E7Q1sKgXlLc4VW1B+acVhoRXMcgGy6dXsEwx0BOioFMBDc8hb4rF0
	p3dpjYURkiHgmQ26Dgzq21W3kj5H4l/+038T7oHutw7I3/rZkzwan/v/l7ynHCYDQbcFEEMLS0g
	URzBIrhsHegEhv/1LXNAMCwqJxCwKX99GdJgQ5KzefmcxNkTYPgwKgLT5vR3dqJc16VA5Sl8ixk
	f+vj/P5vxpC1AqoQdoeAzM2zGmwlA/2N7Rgwe/tXP6QQVkA5AM2VHaF6L+ak27lCghkh/EmPLIu
	uQT10/H2tUngrgAAoc5I5tNaFml1qnK4GI9ZiQIKVEbGxYTiKQXvoXmhHGlXitDVUfU/w7Ih9dl
	HbDhnKsKO8bBKLBOJqcxRNeTHmmF2l18ZvXddMGA0ujjkur4rvQQjpPz5uuygMz29EkCzMjIw3Z
	BTkY0EPVRSwjOhPNP55qsRIWq+7hhiUDDtJLN4HtPTdn4OGmlDjHZ7x6YgA5m/i2E66w==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr746605055e9.13.1796114395340;
        Tue, 01 Dec 2026 00:39:55 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960125085e9.1.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Tue,  1 Dec 2026 09:39:43 +0100
Message-ID: <20261201083948.2283803-8-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address
and wire a GPIO interrupt instead of using the SDIO interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 55 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..64cd8d5ad0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,55 @@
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
+  low-power clock are required before SDIO enumeration and are therefore
+  described on the parent MMC controller using vmmc-supply/vqmmc-supply and
+  mmc-pwrseq-simple.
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
+required:
+  - compatible
+  - reg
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
2.56.0

