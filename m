Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975001;
	b=ImjPOuT34tS+KPaYynH1EmY2ddfA1IqKL5zqXMDa5sBjwP0zYqYhYmXmtLITxS5RBjuO
	 5MsEnvKh0Ecn5s2IDRLJ/oLcCMKTfVsbvcY8gBNlfYATg1T81ydBCucxc4hnzBYa/lCrA
	 RMOtABNGFiyKINqfd/QZVrsIF0im16hjxP9dDJBr8VMmbuFl0iNHPoRyIEyZFB0fvpzA0
	 i8SOhsjJDh7pMETPanuBiva7lr0+4MAa/waCGH/AB5ioLjn1H6tX41sKf84kAKEHWWS7q
	 J09l2iGRPb0pEZFdJ6AQAgPsvbtZ0JuqYLKgl3Mo2ByofL/9Yr5+Ua7HP1kIrSTq9+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
	b=l6TJciZ1yUmiAfbb99IpQjkR+LlYP+G7imZj1egk2neTrTT52X4sKmrZl66dShP5lM2E
	 /GRnSaCWvMmZyNR0KLfm/fGAKFKRm/zOacOVYt4/Uark7YyFcG4aPOPFwjfd5pI5AJhl9
	 3O+Poe1JkHOJq053ps1vGaDeWZvFhsioNhBd14UyUyrBvqTINdFpGlhpop/ge0V1aHZFP
	 N5fvivLW9jnuLLErntTWdFX0ER4o4cYGq/plVVmDzV9lAQUVA/awPA0qWWKwHj6bk+YAb
	 PhDAUGmTi05EwpAJtAabqua/5PcMmpdR6ae+qnhqaWOqsdat1FNqKFwAVbDkW+YFpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1273F606A338
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1273F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1394863a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974999; x=1798579799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=smkDxx+zEPsm5ReJYC+rT4IeQmFISxAeMO7/5Q3CZXUkwt3E336mx/V1iO52oLLQpy
         u2SORMO0WBbbTdOsMf7YSA/JJQI31/1YgykdJkV9pLHLC1pgcjKDL13SDa2WggUBN8KG
         M11RPZMXbRHUq5K0RPeynpbKkc3AWAZN9U6geTXpfFqEfL369Uqy3wduOUHWYaakkiBH
         90DxpbQ1qRhs8h+0RfuWpa9LPS5GnhqF6O/hCFLKHdevO6v/OmW45484HDXQqLXlcYVi
         wP/wvbAHHqG5+1QvUfQDPtMnTcYG/2Wswz9iYBjVGFHpflh7GkcSWlOtOuaXamOz+QT0
         6Bew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974999; x=1798579799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=1Tv95kZNh/44Jkxr6f7CqEyvYTbQ4vqyQi20MU8msOC5+f6kNoSniFYoE2xyVDnMYU
         p7Ac6yT30z7MMZeXCdn5lM3hpqaLZJodDDj+ZKBaBXGEdAG1YvA1n7HdPdd3qcG2MZtt
         vVDc95INJ2P7kBV706TyM2zBgtrq3tAR4Y3bl/TzyEK3VEzMiUXiWQM+zLEAj9Ukc9OY
         ukYMgP1AyGJxYJIvk0NvKggkySomY8FKzaVkefVnmpPrtNWEpNtmcqT+/B0D+45Aizq1
         PhH1RqY+nDtGgs8t3oKCx4ne8aWWaU+QyY4pb9zqDe5qSmu5x9YCuKcUkidtOKH8BQD5
         TqkQ==
X-Forwarded-Encrypted: i=1; AL+hErH6AHS5kFIPzE9IjNODkp/wtbgzbFVVR7/+ftE92glGFl/EUzhJPb5FBbdbwmJ/c2DqCph2oaMukshZwiHhkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGx2PC8bItBNKyorCZXyLopIOwitOAPQrYDAI7WCBE825xCdKdQ
	RpOFm6kA+aqvboaVgJ4/7x0QNpTCwTUj0AXdiR0ys7D/YoacUM/nWIJelHl/J8sFMQdtjlZUDZy
	grfoIDM8C
X-Gm-Gg: AZFdTZcLEphrJ+FHhIwsgaW7b6RAfZHsc5p/j+w4jySoNQkHba2nMomy3w1K/nZWgyW
	S6ood5dztQOO++rFpqDfY2DDmbQxBfkeSCJ/v01TBHqu+FK7oCDG7L5Sz+pT2qcC/ww0r1VV1MX
	DUbqdl95TXRb9H0HrWFVK+cTy23zxEyDi9Fyfc26IOxT+GmA9NierRpEoH78ll6Bh7V8D5FRYo9
	PYkNAWJDem1+N5Y9KMzhAQnMkKseYZCZiIUwEfcGpuZyYi+oODOrumUZ9CZB3B/rIj8GpOnxR3j
	P3p+hwy9v7X1fwaauTaT8l/LWO1m8EvFVP8MHghN5akWZztlsKHUQozldrN4h8QPEqql6o4MoKX
	Ik59ubjPKBuPqlGiBuZ3lyTRIktsyWhUEIY3x+mhl9kChVLvY3kL+hVqvHfOl7C49uE17O4peZR
	NYEuA+wwa0y0LLo1g8Kws3AOPdEEUhd5Ekf8IcgU4d3Dm4bZjoq8NL814/4c6lka7UgTti/t32b
	ZooTI5Oj0zqljmg61rmV9RdM73Ae+8aBCfZE/aIZ9UuN0OgH9/otxI9WGAlca/Dgoaij6gkPske
	Y1mwWjvzZ401e/n31g8iCscAfI/76KvZnxuu1JHxNCJJ693lfsn14LOkL/ne+zPSnsAtC3dKJfx
	CtIHS2BXge4zVdagiDXYKw193FZb/NPBYFHl5Gnqpfhk/mp6oc412TITdOE7l8ovBDUMrVk/m+X
	wyuDovmI5sCvYeHJM+bJ/v8Lgz8ijaOOQUX6UYNq3EhxRi4LI/UAE4iUg0Y3ajXTpEepwBim7bs
	yhgqdAWLeujWy7OtjSGY87iKneD+/g9LMc1lRRo9R4D6Iv1sTKgFqmyQySjNfg2tc8T1aPzUG74
	tSetwHw03VgnwaJ578g7sq5FDN8QbxVeA8Nrel7bpvh5Z49+/egs
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6d2fcc616c2mr1938555a12.2.1797974999585;
        Tue, 22 Dec 2026 13:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k: describe the nvmem cells
Date: Tue, 22 Dec 2026 22:29:53 +0100
Message-ID: <20261222212954.1594349-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

The calibration data of the AHB radios is in a flash partition on many
boards. Describe it as an nvmem cell named "calibration", the name that
qcom,ath10k.yaml uses for the same data.

ath11k already takes its MAC address from a "mac-address" cell through
device_get_mac_address(). List that one as well.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
index 929a3d60aaefe..35d4c0bc7f922 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
@@ -73,6 +73,20 @@ properties:
 
   ieee80211-freq-limit: true
 
+  nvmem-cells:
+    minItems: 1
+    maxItems: 2
+    description:
+      References to nvmem cells for MAC address and/or calibration data.
+
+  nvmem-cell-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - mac-address
+        - calibration
+
   wifi-firmware:
     type: object
     description: |
-- 
2.53.0

