Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114396;
	b=OHR05DNGLLdcg0av2K9+OHBOcdZ53w16pHTywmXfpW9iDbZqrNBGE0EagMfvaMKjwrGH
	 iom1/Bo5ju3u94haLREbDYhxYcA1ax0ssjU3V77PpI4sMa4HQwKNp+bv4Afb5ldbZB9RU
	 RUqs5IOEXHIIAfPIgfRgNWMmntp7E/b99HgpQhI8zhFPI8xu/NRL4GpXTQ3HDB+S3+QYh
	 123wukqEMdfYwmVeN/5fBTbGwBLMmAodSfYV/BoVemAO58atjZpLIzm2s8sAaWqFdZD4g
	 SbspkvQK8BvqJ92gjVL4GvUkNAhz4GHnNzr8vCpiIqvTlhWPN75N0UPQA1+bQdot12A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
	b=DCii0oExqfOI/aaOSv8KIfxfa70puw1tbHE6nuvYeKX+tI0YY/6M2PqQ2Y0+s3lZQw85
	 Dn/30WbD7tQfHK9wBnFTpL1452KLWWaAMjWsTbcxoLmbqABp10rHCIbR6ykshNnHjtNxX
	 ckF93Tdtlf9iLMfSRlxU6lcDz/LykbVIUY7wMuasWb8JgHtnsgbz6GAM6xwuWVOSNgfQ/
	 ZSHBR9RuA1fk4VeMdU5syM2XfNm7SHwIxxFvMRxCcyNDe1fUYllDhh7ronxlOjjwsd4s1
	 ILW9rNbY/SplbL1GeF9UjujTvEIDB7KWWvJmm9PyS/fRYFhdgIxJLYrW3IrCexcP8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E2660A2608
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E2660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5880242f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=ch+bEt9OJyZpAJfnVlDPV4l1KR9hOIekVOfPZXxNnUzLfZFxONzMVI3I7qCaXBy/6I
         qSyeLG5OHsgLHR/gp8da8YqaCyVqBSOz2cOD1pHUg6BcuuRbQXpGG4/i/jmuhBZb+8wO
         wWM23kVhPIq6kPDZzn/uapQ4YhpmHZFQ+vO7vO0QuKljQYF3b04PQOAsZuU/2BSyKU1I
         Tz9QdVHSjF2tnqr1YIns+tFbRCtJgLkWGKiRElShyLhFG4JSaxj89lIh8Wct5jXseBDK
         PjStZER2dwNnqwvT2NrgJxBRnudaiJl8PBo7dPCrnorqlRjihT+sHmrUkG0QbRPCWvTy
         CiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=FJDrr7fTmWXY7pHCkzcEvfm/oCH+0/16kMY4XM9giek7VWo1hHus591ajeilq4h29e
         FX9IKzycBQl6I3s+ZussHN0FSike9t7BVQNW+e+7mndvD9h2hUGGVYWEMF3lCUnUQLXs
         lcgrDBRaJtmPP95OZMw7PL5RoIeNU15S0Q8ACoAbv0AAIeGVdcV11MBPNt4G5Gx0LgPC
         jRgBhWQ28F+8j8lYkw0B13XXdCSKlAylWVuAfHu1VXd1hmrLOEfaKvU+uhrVT4c1Wktz
         6HLcB1Sh6uK7u3SPS2gT9sUKqnXZalhl5POON4+NWLuPUndwh7RmgYUMTmwPZXbWYXFF
         c/4g==
X-Gm-Message-State: APuU4Z8g3hunnpaES6QxS9wU257XEvGfxcnZsmLzrj46yHcmUJk6vAad
	0k85Vg9AOfu7TCRKZgm1DAQxsZvaC1VYe06pmsEiaWClHM5deAN/WYBd7KbBSWh47aPYF1C0Dyn
	T4SQJhmM=
X-Gm-Gg: AZFdTZeqQSeiUgLDq4x92C6zCm8T0mz1BCd5qnB2JfSBgrxmCVrHwZ08/ku21ZxxCmN
	m7FM1WwioX9kHRk46gGK0fsTqB8jGLHv1V2qZkEPmeQlgCGa2D6624ePlUJTuMyYxn5BZ0ipIHq
	H0IPOhDKExs5KSW3+HaavxfawvSQYRVzcdQulmMLc+Yd63Lak8gD/vMg+LoqGZO27U5UmoqBqVh
	M9QOFc3vpZRGfpz7ZvlgpXufOJ0NO1nwc7aZIQ0cb30MpJgPVLvuw++YAPegChJl5Xb2zXyBE/U
	O5PivQLlxQOyo4qJQBUuapx68W0K5B0N7DTBp7YbRTD8WJxsjSK4EQHgVsk4Ep1MYzp4b8YKVPb
	+WcCtM/Fu4nc+MeseOaP15rg3lHW7aHC4wZrust3Hkxx4TsmcmHuenj1dSxA45Lyk3dDtgDGn+0
	LtpTdWgqg8mVCEZE75okCc05dUHzkNGN7ZANAepV1Lg7C1qO3b/KjumlnF/1AWY5ugIV9A2n2eT
	Qx3LJcgpQQj3SJ+jed4O67kZsbMtafmIbLOF/OuSbG2GxbCXZqCwyuY+8KX1LxLaVZpuZ1jo3MC
	23yWWMya2vjMsLgVN36K+Zlcs628XnuTZOn+tYKuElBxt/Y4yP8PAKYzEhy6Ad6MWbLySOrdNgX
	YohKaZ2Fq0wQkc3wyzwOE5FwIFCPeu6KIqb78rFb++/Mn1d1maq8sSammrXXeMTM+9qqtCKBxi+
	m62dBGlWIpsC0yLLldXfB3wFspKA7/QUlVmPY07ZZw7HkjxAsDI0aHge8NYNPqx4Hj6w==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr67380398f8f.36.1796114394359;
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm55756220f8f.19.2026.12.01.00.39.54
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
Subject: [PATCH wireless-next v2 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Tue,  1 Dec 2026 09:39:42 +0100
Message-ID: <20261201083948.2283803-7-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.0

