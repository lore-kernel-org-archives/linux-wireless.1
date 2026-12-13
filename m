Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161665;
	b=aZsaeHyuCGnBwYlAjQPhtx8NmSKfPfiGGv4B+UC2BYEgZr2YoYXg0KNlyPr+DHJyt9/3
	 caIXm+bRT/FPdkx2UpJnZnbavCjJk1O6c/RJbnBYjzZtV+p0qYSW9NIQ7g2Erp3Rovf2A
	 x43o1fA3+QkQvwoqJoBZRIODw9VK8eHoomGoU8wx0ha1cj/gklEQDUyZ5L2Nfta9SL4io
	 DVcbNc/QX96fMqUtmJVkdmdiwMhX2WIvbKppTQGzxqlXRAtup3xhPD26ph4X2Z/V6LZ6E
	 7+Wfu2ZZaacgrKUk2kiQ8WjvYVtcHlahdZl9ApA0/tg7Kr1701TsmLMQJlQ8kylz1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=E3VZOJbNnKp3ni4WEgN/cwC7lsg/thNaAh3F9OaiIVz9ZniS2893/MCAWDcGr/lBFs4p
	 KN1N5GARdVlnBulVR5Bb/pEkaJ0Nvfu2yxyYaibS3Dr98heqx6Ace7PylBRntCHgBsly9
	 NiXKS4upqn80CrnYgra1krm7QlHvMOxbLzOaE59is2rCom61ROhZezlLe0CVWtplP8x08
	 NEnvIwKRVC6b9KcRAJJYoi8igslYMULeBEpLeI0Y14y4doiTcccflvTtT5yeu8tCD9kWW
	 CpiZF0MH3wEZiN6MP/4LnH1PO5V0VHEm4zhi2gUH79sktr6orBp4lVIQh1dTg7z6B8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AE2606A6A3
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AE2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so314078866b.2
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=gfoXPugZ2cN0DRRhhlM0XlgEb4hcAcgYHBAbb145Fzm2H2hO0VW6axQlSIVpw+oxYr
         uzv2752kgnf+/rzNbO696/9mr2fAy9uYwgfraGT5qmTrMa4kmwcDGiDbSXptp/3UEvoD
         9LHpaI5yElB6h8BCkPiuWutmw/rfinhHLVrgNuyvROPZ6nyv/RO+2D2EPEk9XP1tCkZQ
         if+tvhK922vwvrTEIIdMBvXbuumDfdEcrYoe1MhzFdHV4IUyH1SJKDGfsCwnofLpqh/1
         SSBAeSK2fYsm0PTBtcXQ0JGFd7N3XIYY2pH0HCHfnuYFdWFkooF0Ecsf2wLIyqLjRt8p
         V2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=cIRNnCI76LlLQWRsaXrWK7fjcBPae1fJ0I1xNbWmFMvl7Hm/3NN1/He0kYLQTqtpaU
         XQ8y+KHEC7LFiItNtuJ8X96yaBnTazxBGebWyOOcP+4omGoSEsb859wcw+O7+kV1QJ6D
         oyfqn7KpjJVGaiQDxX9N4RbdxxJTY7GTuCe2jmcjyWOj4vPWTw9VsvODMEPC8ZyHE5V+
         zn3quSsmNfzzD/1kh3K0yEVtxtjjDOr61uAx6ei9Hz8v6IKmyCG2Diw1F3S3ymPfw3Fn
         ZQC48nfyWrlRukvuK2t+CCCCLj8v8Drig0azrVwSjLV2kOmQl4ONIr19qfqOqdO1wMMi
         mtPg==
X-Gm-Message-State: APuU4Z95SaruFLHmN1wzQ+w1O0UqoJxV1F7Xowit6lxXpixGr/hwVGNr
	eVHAnjJNtcDX7J6sBEvlMULceN0NCHwiJYgiiIfEBfAB2F37ibgVTFJ9MK6K8tuj
X-Gm-Gg: AZFdTZeGs3hBpvX+khqCz+9/DPfVxgCD0HwG0WZTmCMcfnsZ7sX7jN+c0YJ11uGA+gH
	w/lWGjj6CMjSDVE1649vkYtmL/kc9EkoTbhtO5BzhecKR1PWZokc/BvPWmopUTBODK9OmL/ygb2
	0hgAVeusgl3RMc+2qcrp+14EzswhU8O012zRWtEcAsnIvy8qN7+9vjuIYOXQV3QemSsj7TRUFzQ
	wmhinvtmKMO6q7UA9TJiUyxrz3cw1h6cM4MmNtwVHp/U7mjMpJ7fM5eOTYVjmz7g59JNpRwe6Zf
	x41xa8QiKe3OGp85hd9/Y+kXjLfnIzu7Dgw4v8FrkqMj9Z0DrcwwhjsLJjoCsr44O3ZC1ecsMX/
	fmk1TZV7/IwQZbOJ4LjvJmMDgFaqYGhkLsUcxBCM3glhpwBt7pDut+4UpzRLJt5AbR0+eDcz1px
	fbyw/vHNqpt9oPkJa+uSWRAkXZUgErLC6KZCS+kj5XdwfPN2Nr65F9vohhh8qeCYjpAluNHuCiJ
	GeEefx0y6r27SIRDM28oMxkVIJoG1M7ut6c+6Muh8IEoLAphp18BW7z4ZYKzLfXPIsoh5bvKhDy
	5HSuaQ4kVvX/Ev0ysQ6qWd5VQCt8JWkTnRrSKP/0L22a1rk=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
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
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

