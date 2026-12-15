Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374356;
	b=cUAkqa+ZxhKTUvJmzw/4Xav8V4GaA7RVpDycyedqjPdrptLQwyOYBYUUSlBCvS7KgXkz
	 vDYBgLB5VsUDrf/uCMUh2kPnCPYSFnG7MP86It4VL386p/tAI4Gmrq53HDgB1KMW11c43
	 mxJ3MxwyL1HhdcUKtOTo+L4piXoH7vdwOHAI+82RplEY5M8t7U22M6erYnKalf5a6EPn5
	 EF83E91kNzNhbjLNkg/LEONPuUP4efb+nntbKcPfTh//wIoK8fw+tKr3Vpemocmfp7nw2
	 FUQZGBpinDlBtARD8OG1v03JryKQTnxhC+6yX50QN4II/OWUl9cXsHfB5TIpjrZjNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
	b=TkuGDPD+Ljjf+6ikHMOMwIanaYK8Y7430+aciXSInuvnAqlGBO8KTarytlNWdYGCxwYv
	 NFEbazaJyO09ldojndukmo9czMv0m4ctEw24Ydn+ljtQ/6L4GOgvfyMu1eJxGEBdi4glz
	 9WAnZd4zCjInEdwzvgKtTRANQ/5PVA2HDOcmdpcWpqvs8peKjst6cu5EJNw5CLqi9ob3R
	 s6BJx1xAOb9A6DMC7SLKbdQmcssqqthLmMjpfF8tJvcMnFYPoPdLK6LPpeRPVPHpP8mcX
	 aAlc6cI+W740hmZaLTcDZ8dz/HDNeijJO6ZjgT6EnV7JoVQctwBSw7OBqfn54J4hpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24814606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24814606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMZ6sCvA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so833949f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374354; x=1797979154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=LMZ6sCvAoDvath4/512N9JW46394ByJnIsWAr4YS5CoyBce46UGobARBezWXwPh8Na
         LWTLcsHp2UlBrLPoTor9Rf+nAvapKnQC/Ylg3BOQ1gEaGPS3eCPbF4P/xBX6Wp36ZRI1
         gLu/lLE468vVhjq5ZRiAqeqlx1Jp5qRtjniL82xJGPqspIC64AZsmJeqq8hfID43hYx0
         acy4Y/j/JTkkQdmpyzzrTe0QmM96u/2TMBQ5A+HqzyRWHDpuFdU6r2mR5wyydPYuCiUz
         6mws9rf5HPYrQM6Fm5fc7nYdwJahpbbBMTGlHBdyK61IV5pMtSZGb9CIf4k+yurh4ta+
         aV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374354; x=1797979154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wh325NMQvR4UvHagIrpocMMtMb9iv0lS1FO164U11Ak=;
        b=sdexF2NukClS0JLURz0I0kiue3NxcsItbJzNq3i4cdHFJ5FOT/9FfnwBXdpowCC8jm
         lmoR9CUtanBW8M5Tayrm5vapbiMWCjDHs7N+cxU5Azy33lxvxrRCrMJ3hx7t1zXoWAZV
         I8NiWqD6z8B5JSkWaurZ8o6RIDA2mgAFnw0R7LmpBAh4v0qejX5B7F7o2VbFnF29YTGk
         YUYa/vu0AsPacjUUv+rvFDoEg+IFRa4DeEtmByGd4hABS7vV1YjI7Oq97T+fzUxGyO/T
         lHnOef+D8rTcuelxDOBTR+ru25mlR1Vr8eWnXESiiGfsZU6lqMoEEJLMlYInlZGOEJ8k
         ccgw==
X-Gm-Message-State: AB4q+uHXLQLls9Ax3yL8EUSYDPbTXlhF5Yl5tIsEad5mRc1/A3WRdNhb
	tCAWFLWg0GA+42ohfs6qr8vYkekt7+usBe6K/qdgi+NO5E6DHN3PbIfgFzERv+N8
X-Gm-Gg: AZFdTZch9EM6BW/I22EXk5lhoZ9az+MilXk9F1qokurT6fVWUT8xOu+lb9dX1W0DGib
	qpQSQ6FYSNZ8jU5bQ/epFkgmZZB8Fzd7TYMxUYu9yla1ixcb6+Im79j13FjdesAI6kLVPFJ8mAH
	pqTAtYx5Vq2LWWSln4sLWtBdPAOqNmbejQND9Mp0bQXWTbiZXkxR4oQo1EeDFIl2ExQhdx8Q6jR
	P5svXLshxnfH1SjF+Vlqt9Xe6pgWVAvRM90zKvCBWvMXOJ2Xr8E7nltpVOxs5oSu46r2ks8Xd9W
	SN1h0E3gvk+zBC5OYsUEGlWYxosLcA9LHt8VabY41uezVi1TmaQzh3gSHksppJcicyhl0wynmC8
	CTTBJODaGBK1T2TYABpUaS2puZP+1j4MrzJLTMTYcXC/MupSUUwgYfjo63qOkJIyn6UGLvgKdbw
	2LojFK0y9Jk/CTKpqTqdnCvfYBjKNIK/f0Jjp051qhROwWIhbz9qVcc2ZHNPysxIg5P7omcnMH+
	noPl526gKt7tggoY9W/JiowWhG/TevROYE9qzMn4N8hcwrb7JvUaYo/SFKF4Vy19SZOBmn/yvBG
	degS1ZUXQIQu9jQzu2xe79yFrQ==
X-Received: by 2002:a05:6000:2087:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4ea7dd6a0e4mr478033f8f.45.1797374354577;
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1254287f8f.20.2026.12.15.14.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:14 -0800 (PST)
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
Subject: [PATCH wireless-next v2 02/10] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:38:59 +0100
Message-ID: <20261215223908.177979-3-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 53 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index fa2c59f1f432..82e14bb3f0ac 100644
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
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+        - power-domains
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -99,3 +128,25 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic1: interrupt-controller {
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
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
+        power-domains = <&pmb 6>;
+    };
-- 
2.56.1

