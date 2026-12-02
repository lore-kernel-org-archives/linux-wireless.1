Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207683;
	b=n9ItTp+8ud+lLnsy05diAcavoPCoqGWYC3QETcdfDHMTwB0kmd343xSdq7DGqR4IlW3/
	 7esNQ7M6MteCZqCGzJ95NmWD05B4K2P4qb2VIP1BeA0WKxhJj3RNlZ4quXHPPiM3Un1SU
	 +Amosz5pBQPolzieaz0yTwNzbqfD38J2ZtX0p/p2DYrXoBAFo5GneC/qcXE0iYtvpYBvH
	 waM3O9NTce+pjIcNGENwBOexhaPw16et/dgaBERfwlfr63O3jiAngZEZt+GkdT6EkmAEJ
	 1/O/rbVL3G+31kORpinhuXpMYe3DkbqMY7brUgXRYTUt9mmGnJv9UvVmf+G133Fa0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
	b=RsyFAmi2GPuvKh6ak8cVC/X5TL+Pxt5s3AgZhBEslFNbLfV3rKTplL2fET8B2Gm/KCY+
	 y5qeSg6bIF+lJjO01xybfwco8Aas11/rUx1nMdKJ8++NW2wgP0+ZmMbHx1QIQTgzBHhqp
	 rNN1mtv3e42EZqgPNkb73UCAYbxsvgL4vhKeqRxDDA9WBiJh0W40N4Vgr2yGHTwaV+P7U
	 kJF/jOa91pi0uNHqjR8DvDjDjTMTCFfsfRu4m+hzqZNOQcINGXysRkyHY8HKchW6rr9Pa
	 HXx41V6RASbaQAOuBGk6VkAx11gYIv+rz9OImXvyMisY1okfgXbhPkaD/zarVyQVJtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B213E60A5BE8
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B213E60A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so11204556f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=XRmXTyuDpoDK86V6QeKNjFcBdcWEU+/+Ve3LKNgjrtLSQWOqhhrkwYrFZSnv6vHZEJ
         ql66r65jDreNKIjyNrAxAUUfMF5grLtO2q1VRhAMkPfPjbzlNYdzkZVdUZEaxjCmZzTw
         T35nld5ywxJZDr5sVVfGfKXCc2Gzu2ZJQ0dVBIswvgyqXQAPA1DaOCDaND0ShfQyY9mz
         AP+cqJAh33Lw8hQRFqM4LCEVr9rVvx0y4VQNS6somiku92Cr9v+dU3yKNwi3+7R4EnHp
         iZaHXMYcDJsIk1reGuX5MHqgvxRXpdWPtH3NHLVbkW0pc7gjFBfl7KSAlldiOQqk6Uv7
         /5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=KkFa+s3Z4q+k0d3HSJOJysl9mJmytnla39p6xLohrVVkM6Nij0splLNMJrIh3+Eh5W
         7l0zLXybgT/XgUtxDo6NtTWktTRR8I8E2koRjBJEia8kL04v62DlaItzl/uC8mqjK3CN
         DLoxiNYyQjlfs+suifQNvWvXLUcbNa5/bAC6iaYUUiWLP3NvRUNgiGq8IjrLpj+A/2tp
         wQ/YFtZCe4l1PqhBJSfmLDLiCz0PZb8ECaihRqkOyKoqYFxS+r4lu4iDf8KuH7xVo47X
         fpGsEVN+wy41giGP5bwTututpjWBEgXPoei2a9rBInZ7tTUjZgFgkTjKMYIxU21It/xu
         fNGw==
X-Gm-Message-State: APuU4Z8afQ18QYSOm62acN13cbyVaFvjKkPaYxCYI1Q6/JuFjzZXBnyz
	8vPE3c1BWNbFgGZumT4H8RT4Mn9/7YkUxWU23CFuh4tELW88Pwx6VQuCn0Dbzb2Cyu0O4o2K10Z
	Ipxr3alk=
X-Gm-Gg: AZFdTZfpYqX6HgLEbwQb2vezJFf55L8e4a1hfEKadEg9HZS0ZR1DnmTrtiEhBKMBXPS
	IvK+oBPqdd1w0eWSj1lNxcngkRg4TJqwXsvj5vkbX8fFvzET1iDZL88MXj/9B0fTYGSPsoe9A42
	j72g0qMy7JYJstNJvs9az2XAVI9FLjnMdinKJ8+5RcUGuFdGHMmrfyFh7MaXz/DnSVJMz3GtnXw
	DcH5UYCtu6hGl2LqBHElwZkTsOvPv5FU7SJyxplWp+aNLl1iR2CtIWkVljNB0gL6Yn6OEv01S5L
	uicozSfyOX/XPP+7EZWedCbTN9Cnyvi4dOu536S8UFd2D02D2XOl4/6TqkXzY4jqN89xDigUgO2
	rZBGNW3pGC3Wp3g/pQJk5G1L2L5GJnqt3DUflJCe1uOw5RzwwTUGhiluqyQOe7WR5xapOgq1XTs
	+6CHSTbKxvMnvU7YTSqt/A0BxmFrwhzG4MsYAlD7Us56qjZaOd4ovk+bQyYwKzFJkoxY1hEpD6d
	2bajkh7hhCwljraJanvmvVnVoHO7E5XDmfjwnN5fGnQXk0srdf1kQHBGkx2VHO8dxdoJwg0zPfJ
	SJOtWue6oeuvUA+ng67o6s8ZqRE+78AomNBUYK13gBaLhiL/5d4FjiHMytTcTcUK5IPzxfAi1m2
	Lh++uSfn2yhJwaGJwp1GCq+p+leIIMgRhjOmm4VnFRWaRqNshD5PtFw6rkC3KrcUzHQqP+C+0v4
	1SH7aRp8vw5+Z5qmmw5oboLFVopB9K8113tn0Og7J0U2GG3XbN+68D3exaeeLafDmoiA==
X-Received: by 2002:a05:6000:2507:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4b766fbb479mr57631304f8f.48.1796207681042;
        Wed, 02 Dec 2026 02:34:41 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm63682947f8f.19.2026.12.02.02.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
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
Subject: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Wed,  2 Dec 2026 11:34:31 +0100
Message-ID: <20261202103431.3727508-13-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.1

