Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032250;
	b=JSC3GMZ3UQYy3I/JW9CaJBj1PcublWtw6bVC2UBSB0rpTvJDuFnsPieH6ZVXsoTerM/8
	 y43zPP/txqiHLI+ZAt8BoFcZRt8slttnIieuKS3Wg8Udp/vmKw6l1suCiOVq+EIW7SB/o
	 WJBl3l2LLVsNXbQKA7Otub03BQEKVkExUiB2fZp8kbLQQrT2yI/TEZMAnt9nEx20ias/7
	 Omslx1mREF7SHkq41ldX/bkurdM4RK1mIXas54j1YUZysEKpjn+A3yy9OXLTHsZnjwpVO
	 W7V9+o1VTWovk1RN+WIqF7mIeqxk4oK6oan2bGyMTVUFuGu2Q2s7y47e2V+wmqUsN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
	b=Vuk54QoR/GIDzhF2HKRQFimaWcH/11CAxVUje8m279e5uu9szkO3KCXsarn9wBJqcaxB
	 xA4wO0av54kvEIOEYIxtbSWC2KQPuI6xl+x6Xr2AKjccMk8o0NzfgRHkoqbmpGousrhvq
	 /BPZ2auf3YwQxESF+H4kqr7CGOBiQGkoItred0wrA8D+K8Q093L4NPkb3pnd2eaSk0P2o
	 sWSJHGvbxisUGO3dDitXVTkZcg7iqlW9Ow9yDL0z86vEnLi2jC/7OH/IFfaXIfQ/FVAeh
	 T7Kwmg/kYxuF5GX1LUkXTYbYpglgifUILZV9e2Dd6Gg7mEIPiIS2VrRUTJAIU2Z3c9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF8E606A329
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF8E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so107830695e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032249; x=1796637049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=pkYcq1y9GHRe/MrMEGzZzga3KpMn/uEcGpx05nkqAIkehukWk+uC0ys8hAAcJE5fRh
         BchgRiOfN3eCm4FdHzlYxHXFvJrBLxpbOazQuavY6ycwpOQKeXQLfTbi2EzJOqECWnXw
         fWhFis8w513F01y8giAbSFZCobtm4o3uk0BL4F6G9+ahoE7YoplUHL364CjJ0c78CzsC
         yu9mzFofow3KV39CSfOPcjWpSCJNhM72MvEHlDltJR6t75VUOP+kWNm0V3HQY0hUxLFJ
         TEoaSByddQKaC+/BKEPDCVYsLqyfiwqKP/76t7dCMmEFdh7Shh849aVfn9pTvxS4ufNy
         babg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032249; x=1796637049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=QivYu3re0swSuOWKzZwqD3Dtx5j+TNrmbXgDWQ6jW0MffWtwtu93ZIyHA/8V32/fuk
         00fHtvVGo5AkYQHVAuoGQomYDB7EVd4D3R3cy1oSdZF76JwLvLHSejfNdfJeoylRtmqU
         4ihUD0BneuqrEuif6xiEr3QnIkRPsq/DBGZSzP3xmHjYXMz++kMw7rBknpneJwa0kPWB
         jBRNJOK+cNjR00oMy3m59CJmj+ZFSm6xAGEtbUmCrRDdneL6AetrzytAWrJbyTGsJQ1K
         +JSVrwCEEpjaP2FV3y5xYH7w+NJJnHQ0wYd/QRNXQSQHVdA1phg8/AvXDd6oT1mLZttM
         w5xw==
X-Gm-Message-State: APuU4Z+exOitzLGlKWIVAYGpoIMBqmRhLYMIYhbExowLULTcq+d/1/uV
	4ZgKkHkHGLCfIHO8dk+NERvxXVTLL+XKbM17Z4Lv8AN5s5zpwq4kLwHT
X-Gm-Gg: AZFdTZes6xSLtyy5mVHX0g9XE7s3xt7tkgIE0JcCia4ff/o8Pp//8MgPXsCgZeTpzMc
	kVsmvpiV3XvVjBMTae1S16kRbHhHnv6wSlI1VjqDmOR7duzDJKZ5waS5GD7rB59uRlqq1/hOysI
	R999yTOEWPphJymAV2W6rnHOaYJ3c27AtNt+cJhSKbHAsawrG6cNqYhl/HPA+EdjMKpHmQC8myc
	P/c1XHbEAYpj7WOj+8KXqeNDyekXAdM/kl7VVR4yfcVr/zBghnAaJLGbtkaEsv1aVhQDxEkV7P6
	lB7HRHU/MjTTFL+0aDLgStPs5NATxcyxC7N7k+1AUKUJK0gE19j1jcASapQk4J9PbHRG3lODZes
	x5lCRpaECRFfbBiCzSt9ogaPPSOa6WvWR43g3IHJXPyFU1abBBMO8mL3jvokfrFhvq6jYQtPIbs
	J21jIHrckfkf7+uE9LQHrByfk5RzjBi6h/r+inyJ54P9QFvrn0XQMcxWZJNBNf4QqnuBIJp2kH/
	w/sqIBhO6u0xgvFOqFtZeUilwzkxNDtx0zPJY5VpFBiTiZjIbIhzkxoNMcVJRTYTsa6/HgCVTFO
	ev0rRjNRvBiQ3F6qPoLqlEEJMjeIYZDLuGxwxTyMVcYLZMJKIP5V5bLLwEpL5wJv81eXzev7sdc
	EV+GxhYzeQMJp4wFXbdPSmCPSqwnGaWQJr+zW4ZVpIc775eNgq66KPKg7Tdia+uo09DXgVK54zI
	YyAe5lpl4bhSpMuQZF6DAGp44rAgRlRm04/0o+d1S5TA4+fGgUXzNhwiIQd6qaLQeijQzJkn+BZ
	g==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr646594165e9.32.1796032248729;
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 5/9] dt-bindings: net: wireless: add QCA6006 binding
Date: Mon, 30 Nov 2026 10:50:38 +0100
Message-ID: <20261130095042.41330-6-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

Describe the QCA6006 (AR6006 hw1.1) USB wireless chip as a USB device
node, so a board can give it a MAC address and an ieee80211-freq-limit.
The Xiaomi AIoT AC2350 router needs both. Its QCA6006 has only a
2.4 GHz front end, and its board data carries the Atheros default MAC
address.

The compatible follows usb-device.yaml, with VID and PID in lower case
and leading zeroes suppressed. The common wireless properties come
from wireless-controller.yaml.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 .../bindings/net/wireless/qcom,qca6006.yaml   | 56 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
new file mode 100644
index 000000000..3f727c368
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/qcom,qca6006.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Atheros QCA6006 USB wireless chip
+
+maintainers:
+  - Josef Schlehofer <pepe.schlehofer@gmail.com>
+
+description:
+  The QCA6006 (AR6006 hw1.1) is a wireless chip connected over USB. The
+  node describes the USB device on the port of its hub.
+
+allOf:
+  - $ref: /schemas/usb/usb-device.yaml#
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: usbcf3,9372  # QCA6006 (AR6006 hw1.1)
+
+  nvmem-cells:
+    maxItems: 1
+    description: Reference to an nvmem node for the MAC address
+
+  nvmem-cell-names:
+    items:
+      - const: mac-address
+
+required:
+  - compatible
+  - reg
+
+dependentRequired:
+  nvmem-cells: [nvmem-cell-names]
+  nvmem-cell-names: [nvmem-cells]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "usbcf3,9372";
+            reg = <1>;
+            ieee80211-freq-limit = <2400000 2483000>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index deb787820..7b9e18566 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4384,6 +4384,7 @@ ATHEROS ATH6KL WIRELESS DRIVER
 L:	linux-wireless@vger.kernel.org
 S:	Orphan
 W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath6kl.html
+F:	Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
 F:	drivers/net/wireless/ath/ath6kl/
 
 ATI_REMOTE2 DRIVER
-- 
2.54.0 (Apple Git-157)

