Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207679;
	b=cvyOPPIxadJQB6tgyL4uKdeWwsHPtQSYXBaHoWiQLjZW6YnUvdeD82MNwMi9a8FgPEJi
	 OwWEczgL6SN4InHF5Qa74qVza5ljPZXz373JobX5NKDqS+qdYLu8mMcUFRgutqASH4dIx
	 DVNwF0VnQC7XGAX8biyg9fDlmjVEJ5glOuNG2FFl6ovEZcXr1JfJC+BUIXsjI3UFkyA2K
	 +/fX38qOQryZL9kmED/+4HoFXnvFuuXKDECS22zDzqxRIPQgBjPvFylWdk3Yk9lyqqQHf
	 8kW6vaTgjDbMPFENaVJlx8/r9pTjflIL0aehmulmHFem+hbpomuqRC8ficcfzB+bJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
	b=3UvnujYVE/JBhzvR1uDPS5qNX42/CkaBXIZI1J5LQcuZv0J0Itg2eaut7FTXnp3eVbXA
	 VMpB8cl0IpiQDXCz0y80yH+aeXXFK+ULd9SG72p4e1TZC0mfAU3hy+DYQueYkrTySBrna
	 9ZdU7j5UyJCcvGbJp4ljgy9Xug9LlQZLy+/mQ6p9qnZXFHGNJxJt3XCaV6ITb5howWQY3
	 Q3qzegVl9/RA/aKdWttEIHpP++uy2tNg0W4IvWywGQFwk/x59ME9fFKWYmKl5BN+ot+qt
	 e/inJDU62rqZcYR2SM+OMGJTeiya2+yokt0hTnxLzKtWRANZwZY1xDb/l+k2Yw6vNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5D160A2630
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5D160A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117820535e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207677; x=1796812477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=K2PjqQavhhkEk/9JLgDce0lNPtPVc9qQEcj5D6GXrP3+0nwgdYdoBRqULNlTeJ2V6r
         lYOY7MtKDfVeI5tVTJfXJi1OSMFpzdbyUgn6NckY4ultHLugAAys9bTzpKzEg9bdKSgM
         FY9lwOeD2dAQSjUE/gItcZKRmt8XZcp/NAKHs/D4MCtSCZixp0dKFdPqSBi36wtEl4Op
         dB3Qi0TzNTxrRtekvF5hm7F4v0kvrlntOiG44n3JNxYADKU86VMoafPx6vPszrmDtf7g
         BECnnvV3jXrQXc5KxUQcqH7O8shsZ6vq4ApJl5POFeyyaIqGIBbrNQszUF2Z0aXhMrBy
         8k6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207677; x=1796812477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=e/OALV2XjMNlUSzf1Zx8gw9xtuKN/Q+s2OkvK8ezxfqQwW1DF9a+WV+rs4YRRQ+q4s
         eDxVVJ1x+guculP9HJllZOFHsb6NL8gT1ZTHYR76ItUEIdhDtcl0aoEEXRO9KqOnAJaX
         xpd8JwoTEr/3KJtGHOHpEi60nx/+Mn8wpukRvmV8fWA2lN1GFSe+BjjFANtZ5hJaOU/y
         YbJ0faPZPwc4Y8SLh4MDXrgOLoUrrtNuIzezPFWTKtWTWUNhdpUfCbQOTofm2asKfPQN
         mwfVQAA/klmu/bV0bvqDeF9ezr1Mh8tpF79zHwiNDy4muNqeKa9EBcrf9NHsh+fjEq4A
         1faQ==
X-Gm-Message-State: APuU4Z/2o4hOXxccWxsXxZc6bk1b4CvpHMlPKLhXD5CWWM3SyNEYpeHH
	JwUKNt00GX2DzEhHE66mMBz3atzeW86u4OfYjwzszjeFqGm/Dta3F49Uo8xy3jvBV9oZ3xCodgZ
	FEb3m8Zg=
X-Gm-Gg: AZFdTZd5y/SVYVIuJKKQB32w0MxGfxq5AbouxjHmsMuSKdzyNnU8uW1D0DSidhNuoJ9
	KVtWai+8Sc0flYml3VZaP5h2iRHmqulJX3gMQdUd5sJFCooghhx7MFheUUAP++2sgqo0jJfm85K
	sGcvAB017k5Bp4uX5vxC/XuWahZYEp/3HQodJ1iQ8g7o84R0E2iQzbFqX8+MzcEI81c77hGVhkl
	TeavwV/kRpA8UbUylEw8lihh7190gBuIH6u6GzSliifSPj6/pb5CUztFagENle+KOCyLrfNspbC
	B+x4HZEoglDuqlP+s9GD9eRX0fpcBdRcLC/Qqhnd5pFz7VmNgrw7jcsUShCvlPrV0VkUDv2he8g
	RFJ2SlAUU+6uZVCq165m1h+5DvMdDvRpjJmyUaaD0d6u4TAtF8f04FKtwaG0dAx+baWnPkhtGjY
	WH7zE2pUqfgvkMyedW9/UXcTgN9oa6yXvPlgCAz9maxM3iCcpXpBCOTE4ih2gz8GvDC2ANWDj5z
	YTDhQUIrcPAIkNMxl49VpIs+7N72Irf33RJnggQJzRTxb2iY/H1wAwQd1jdlWZzk6H/ugwZzp23
	NSm8VeVGFW6SAQzZGr2Mto5UjWJsLPsTusmFGm+1UTB18zvJo0NWgmbIwQvobULdjEvQrzHnNgw
	qGKIY7vxZWT67nguH3gQR/UW99KkBhBdGADBLvIViIBMFRx24S7/c7w3nWZkZ/gY9QLH/8Wp5q+
	w9Zquwi3DRcv1hmy7pFaRbrVMxWcN+FHGYgIPzcI03Fby9bEzKhV5rokKhIdayk66vvoLB9P4Sj
	8z2f59n7kJ3bjE=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr814485625e9.18.1796207676862;
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1713304525e9.14.2026.12.02.02.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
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
Subject: [PATCH wireless-next v3 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Wed,  2 Dec 2026 11:34:25 +0100
Message-ID: <20261202103431.3727508-7-arthur@aheymans.xyz>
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
2.56.1

