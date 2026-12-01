Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114401;
	b=emqiXmv4cXTzYBVDbzVLZ0ujuh9OoWXzUZ+VCJOG5EJ3rp1FGGQD/qG39XDnwkAJ60H2
	 LWbVd4VHJZ3UC3u7tYVPjE1p1Ndg55XGo/J3ePBsUCIAX0YB8sEALi3pP9HoDoK0pXzfA
	 tDNcGphZG+Vr3Ke3kIXEbRr8EH8x7WB37SddPy6mWYQMOBa7z/EBE+uG3ht1ZjKds5Bqo
	 RrNDlF/JX6PC3HFeNLtE3W07JoYnFN3gHykZEP7pczBxoFQWdVLEhqmeIAT6QdkJCEKM5
	 p+mXYI7ff43r75TEcD63jBZiX5UfV8SQmCFKumkb1Ovv3YNu3r4xgXO4reElhtMEA6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
	b=xEyeMhS07H3QIZmQbG9Pv7bprt2nWOr2IBKaadTTExkG0KvZ1fy/Mi4TghmqLGx7nqGZ
	 kqa7QemTtJUG56NhD1ltXSh8LHRvmcxC4eMsi+Ym2Z5tMDDEAj/PuDH6Efl9arvt+dF2P
	 5FwNIJNWRSQWEGlBQrFi1XS541pUn4fSFyLuq+jjYtiFpH+OGzd2mbOAMJy4sBDmYJatv
	 YpaFnUOwJ8rT6yfHplOobUqQ0YPa2Bfn0A6l8DD2k/IU1dtDlSQvGRh0P2YfWv77m6jc5
	 Jr4/DNxYgqHLjGDoHEEZsOgFgY5XOWtMoRwFSLilQGjbdRQAbcKH3VL3mHRnSYnOXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E560A6F55
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288E560A6F55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so84512045e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114400; x=1796719200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=ByWLIj7Y8pMlvGX05cIqbtdnzT5l+Y1qNB378ioSm9Md06nj9qjdyVNCHd0OKtjcpl
         uV7lrvHA3MovYkN3cs6/FBEXX32PZLv4qLT0H9KzTaSrLtMykNKHCnlh8f7Ugd0mvX3m
         9Odc62v0lDXdorq97hLKVPAd/JYqbfXcqJY/JbvjXMh5k0rwcFO+OGRQ+j+lIJQ7Bilz
         z1j+U9dwwKTsqjl9zafUis/HkpEL4YPAZvkBKuU8U6gIUKWpRiQvV1seVs9ZaVDzP0XJ
         wn9kxN91/9iku40FF5sEn+m98h6B8b/Owyr7HSPAVAhXmLnMPOXaCJ4TBIga8bHm+gUC
         bzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114400; x=1796719200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=ZVIsC/YW6WA1w24A0u3gM8E2gzxLD6A/sMfXDCrv/jaZb5F5sUyMicfpXoKHd5scc5
         UwLdsH/b2j1Y5Nzvo713mWIXehu01aBmij564OdLTrN7SfjKRs0aK06GXiiMGUCEGUi4
         fbRwa5Mh07evE3m+t2kv4sEHXFHiGy6n5kyzfpipYAN/FAXuZOYeDJN/ZIP2XBqHlWrj
         /CMLQDim2chNvA3NEnkiMAgTFdzWTMvykyLuJ2x5qIOhoraSWDcdRiFc78PbSxy1A6+l
         HmzpcxkUQ9yuAx+BZ9DPQ+oFU28i2BeIXc6p0aOfTBYRYSQ9YI6chw1DDZRQHV5V5U8k
         tyaA==
X-Gm-Message-State: APuU4Z993tTiPJeikzO71VlD6lgFTlXzl4slXnCWjBJ1hvdDE/v9COqR
	DV6+VXyRsjHWo1ertRcmtONSDiLNV6I6IlZGy3PQEe01AOxX3gcosLkDsvt4aPAOIwhxlKbSxnt
	44eMzs5Y=
X-Gm-Gg: AZFdTZdRZDOnfRz3rLl2dlk0SWUvbZJ1WQtYHGG7hmBlWdbaIcuVjs77igicBall6HJ
	vY1P7Id0ys8N+bHzGYTKm50Z4FTGwWIJYercB4+gG3Y8/ZipV0Ghng2us0DpXlOIX8mPBkJdeqs
	NZDLuS3Yc9bEVliSd4cnHI64NTS09wDjZ+SD9J1Ek5bRiXtt5jssrbdjig7g4vUYcmmU7wv8gPf
	fZhRoISk7MekEfwtqZsbDmOHHXSotdTZryMRtbe8R/dIW03x3wa292bdF8p8DkJdOSGvcsAxT8I
	nicMh5MMdfDRWBkVqJPuinF8ET6HrOZkjPedTXqErtg9UzxwIzVcdwYBewzfHXj16oKcB1LWbHo
	v6D7Iv/tOMqfBJjZdIxI95MUwk2InmTguH4iLJrLBaQAZctIGX4+dQu0e40IuiHMCLE0IU13I8c
	s/Q2pS72jIPDJxKVBxV7+lFIdZ5J5wXuMsYs/NGBhqPo59gEVQeqkp8TynGjr7othxuXNcBXH0f
	L0p6ZDDoJGYhvXYg0/N2ssY2QxAxFEJ16FSILZFG80/7a4DZvwtapNDEwvEmmRc6/MQScq8wIa6
	2TLn7F1S2IGozQy35EYQ2K9cht+k71oFKFpB0sXEc/fW9nDeLoLBJUpi0UR8/Y+OSmHriM2603V
	s3Q7OHH9+M+BJS1F4ecc5I3Mzy9H8/zhNuWwdpZhtnLuJibE4YRitQu2AcZ/WaIkve1SO0KwCwD
	tYbbd7OYvt+FrbNrjR6QnSzI9KqA2kqKk2Hsq79rDQ227RvgvB15c41uAv+U0yLPD3QA==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr829296685e9.27.1796114399433;
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm236328035e9.2.2026.12.01.00.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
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
Subject: [PATCH wireless-next v2 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Tue,  1 Dec 2026 09:39:48 +0100
Message-ID: <20261201083948.2283803-13-arthur@aheymans.xyz>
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
2.56.0

