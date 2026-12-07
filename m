Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603467;
	b=pR4D8Oo1qspKJQNCuvqAasl1K3znWt5W1/EwRtlKJFwRsuUam/SOBKCQ2UtsHh78QBn+
	 RlaBKufCd+jrpxqkrNTtP0XleaoEaM3rVqR/6wFz3N6kKTYS6Mj5Do2B+HyM33c1t/VZf
	 uqb0Wz5oEWQMdZOISXvLCIMi8I+LvNDdnhJGK3hUsRQ0c0ZhnrYKgBOpGFom2JQ6cwtmY
	 jkmu48Ab74HdBNqCUDYZv6kYeNZEgWm7z0JzlXWjLRYwh7ROrsuXJc9o8fSYZk5hr6sxh
	 mtUzNw9sQyhuFx40ad1OSKFoKRmfsV3FCn3bxKbdju9efuAmBD6tOK7hEOiJRAqJTQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
	b=nP7Wc4mv8TTMtf6FV0a3zu4vsJ21RAf5XRGowoMuXG0loTQ7TUcd18L/EdKpSvKziDgf
	 QlNEswIyB2D6RZJBIV/w2OfDhhwu34cqSAt3Hm2Zb74X1FTVUPe7QZX7MS8IZZEJ8MU5n
	 PPqytgeT+Z1iCEmB6f9PoXcnaqvn2uq4cshNQfu6zboxDpetFVm5jQcGBKYO70mkS+9jI
	 9ABG4b4KgR3wDhZxmaJSXRmVmxK6fKnc4qljB4mC8DiY+Qj03ctktEnGZb7CwWfPwllz1
	 tE0oeqFE4VxF7Tm9XDphcmnIS5ehie3KK2BJEFw6PZwChUlz4BytfcwsFstINZkri9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jjdev.com;
	spf=none smtp.mailfrom=jjdev.com;
	dkim=pass header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KjA3ayxG;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF04606A324
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 00:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF04606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jjdev.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=jjdev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jjdev-com.20260707.gappssmtp.com header.i=@jjdev-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KjA3ayxG
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso3407160eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 16:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jjdev-com.20260707.gappssmtp.com; s=20260707; t=1796603466; x=1797208266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
        b=KjA3ayxGIxN8yoOqDpGnjyEgElYYRKO3CeRU3W5C8QCxULgSqNS3S2IuflSMveFY8r
         IijQM54Asn5RCjtcSS/pPiH8UWe17qtM9wx58oGcaIsp1PLH28rHHTSb8PYRcraaNPk9
         3enjtiANzr+Zhrp8CXJcONzisUIanPYN7d26ExS+lde2IOIxNesRNfFIxS/+XBIo6uqJ
         nn0e6CFDcT+QG5+H0Bam8juvkpSdWYukAEspMwfVBoA3Pkq9B/JPAPqU8qs0YpRq5Ynm
         J5IY5gfP1mSPDA5oDH2LbXToel0T1rAmUrO3P6L66ojUJyKJLn3h6X6QB8LVEJ05kRMy
         7AUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603466; x=1797208266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zH5F14XA7sfjXvXirnO1iwrvqi7lv3xnyjaD0YPAvM=;
        b=xmv7CHpiSMqCWQ1dgxv7LwGpBZMHuLmwrpFrdCtYXdpJTrT0H+vy4AFzDsgf6bDN2g
         WWWXUA1jMoZsYqpFfW96lWaorR1qnJGr+3/mrjT4WJpolrNsQ6TrLuyxDdLFEWDkkURl
         2X1dV0JjDVeMWjl1MadeYLhqw93wYG9qElywh8ypkitZ9fsS0IxWptmu16tXJFlrx+Hx
         ekFzVtLQeevQiPCoHkoUbGTpOf3SAsggCXIwXs5bSr0fxcSK3Yh9RtDiBBQ7SqWaVSTV
         v8xS71lNUL4l+qfX2e0a0L2sXb5TN73/p7Fd6zy7t50eUYLUP5Drrt23xWBsKnxZWJsh
         ex/Q==
X-Forwarded-Encrypted: i=1; AL+hErGDnRJAs8As5pp5V2WNcLPieu2CyIrH3adj3dCDHpAbDFSyAHF5K+/zLohhtA/IJr37xRqfWDjF631l/Pt3UA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFflMgrU4mb5G5V+CDE4oEA4s4y9F8g1G8tZpxX6OmZBzYa3rSx
	6YI5sSDJjd2RfWXBArlfAW+bpBuY4O/k1SP2cioxDTzK7coNZOVkBspRaXK7kS4kdQ==
X-Gm-Gg: AZFdTZeyAl7x6kyoE51Bv672czL/pDROQQdpXELHlgbragaKUUoxdD+23jatG3rJVJ5
	TI/8RxMqptO09UXqoaJ+vc15D6uC25y0c2+0O9DWURwPjsR10KMqAY2bF0/KdRizAKUkexbUuCl
	S5yGqFbq2zQafulioS/VZBHK74ivyTDhqEprURW4zQ3HTDQN84L9Aj3rZaXSGq9/1Wt/kUEoQjr
	Vw3BuM9exkQJMaTuRP7stXuoEVT6T3WfDWxN9bRnKKsJkagMbSaMeJdaAMK4w9EaL6mLs/4lHta
	WRHsWxr5pIDmhRTi5lBmfgma0HN+imEb+QZnyUu7WovK+bAmU8lHMs0kSn9hbVnj6VAIGwy3oYj
	etC5DmosA07DBycPND68byt+qRTE0rWBdOX8g8h89WUXSro+Bbg2W2cGIn42UanwGKxcLN7r0H7
	zHbpeLjSa/qPqW93riHqIp7FD3Aoq/nPSpXoT/8+p4YYTSDzg3oO1u5xVj3gRCdKyxljjNSs50J
	IqhKEza+48Ask/6UV/fyzd/ZDyFEByIy7/0gsdESsq9PFvgC5E2uOsSvjglx9bwbK5D+FJudsc0
	1/nTzgXq1xQhScKjvas0LDOAgPg7eVyYt0TqTQjwSZFHqgzodnUHVA+zs5o2x5Qlu25ihH5SJ3s
	kleWQk+Id0IrGth38Ojpg+mEWayVhAc9Xj+4/mhaPiUVW7g==
X-Received: by 2002:a05:693c:811a:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38751fc26femr8963523eec.1.1796603466054;
        Sun, 06 Dec 2026 16:31:06 -0800 (PST)
Received: from jjbox.local.ftr ([47.154.8.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm36238065eec.26.2026.12.06.16.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:31:05 -0800 (PST)
From: John de la Garza <john@jjdev.com>
To: lkundrak@v3.sk
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John de la Garza <john@jjdev.com>
Subject: Re: [PATCH] zd1211rw/mac: Fix out-of-bounds upon RX when unassociated
Date: Sun,  6 Dec 2026 16:28:26 -0800
Message-ID: <20261207002826.54290-1-john@jjdev.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260415170810.1809398-1-lkundrak@v3.sk>
References: <20260415170810.1809398-1-lkundrak@v3.sk>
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

On Wed, Apr 15, 2026 at 07:08:10PM +0200, Lubomir Rintel wrote:
> Upon plugging the adapter, UBSAN complains about an out of bounds read:

Tested on a ZD1211B (0ace:1215), arm64. Without the patch UBSAN reports
index -1 at zd_mac.c:1058 on plug-in. Patch fixes it.

Tested-by: John de la Garza <john@jjdev.com>
