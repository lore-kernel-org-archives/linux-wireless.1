Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372480;
	b=pLoQUqosHdjPKml2QDl3FkaIU4u0R8gW2LBFYOGHQMHzhos94ftA7s1scPM1VbAKkfjY
	 WJNkXL2h8kk6Jg5KbCNi74ERhK/T3T9OwjNnakjhPfcTo5MQ1CCGL8cveRhSwUOm10nee
	 cFZw5gs3o9SIhkzcucKJjLp6lsZQp5GWg/0fKtxzb0WeUJNTuvnBpzrL1GPdSnOpk1Gqe
	 QoilLu0f009pugfG8goRAL6Vk23/W88Jv9Nvy8SgciNYhbabyGzSVrQez3ml0i2RX+mCm
	 o9FnR0kRpMfmrC0TUwCpBSwZaQKeDnF9ChL5SPcbQ0U9Xdvrx6BM3SikX1eH/fv5yOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sKsdIsfJF7+frFKm8NnKp9Cg+hSJwxjDIePgluscTJA=;
	b=wlS5OR1LyBFOMJlzO90RsfcQi5p4ZehT1fW72PPNheOga12wvythGJgnSTQ3EHtB6k8D
	 MvAeA3bIDefVwFJuqr6c57Z70TiCoWM3y+3NScbyvQ6QNL8WeXBE1XXG/jj68b553LQCF
	 52/aXlos3/zVobNY/fNz414uzT3E33tORka6/9F8JeV5JZic1k9QuCg+b77P0dv+yfmnb
	 vIogpAyftBKBt/sAMLCwf5x1JBV1/sgronTPqwFZcIZdqkZmo/poEICxIYZot2AYJMKtJ
	 q686yaMgN3XCKzAP5ghs1KGifPT8aA5P9GuTnaqMp0cRX8U+Xyv2gQExadzSYmN0A4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2Vm7Nvn;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378DE606A337
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 08:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378DE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2Vm7Nvn
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so365840a91.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 00:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372479; x=1796977279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKsdIsfJF7+frFKm8NnKp9Cg+hSJwxjDIePgluscTJA=;
        b=V2Vm7NvnxnCbF8z2lpw4AZpLKQ6k9obDxCvltrBG7F/BlHIK4/ec1+R9lo659uExoZ
         268SBBBZSG9LcP8cVsvv2d/13y8z7fDxw20gTqA2lHL8eoP8jD2NJunB8HnILrNXzlb4
         OfzE4V21HjBBY6IQ2f5wO2p4g9QZDYed8YuykEjg8ilpPXKTDYtDziBBWhR8jWpiEnyE
         5q+ww4rF81HaKrSbsCtWuRquOUXN5atDlB2JkgOOBepBb0+zVmUUMcOtSjYARHFWIQfk
         AqX9dqBjT+vffJ8Q8UXpNkeka5tEV2wABUwJHE4OEKqwxVj2a+9HCFuqVH6EwlE9d6Fp
         aHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372479; x=1796977279;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKsdIsfJF7+frFKm8NnKp9Cg+hSJwxjDIePgluscTJA=;
        b=HYpOqy2LHdJXfd3YRQ2T3J3qYCQA+szgeiE90CGRxYnl1DI9ONjb2YoIYNHx7VR0Ol
         qOaIuG+gmxdSWlEX2AmIB60O0LYJRoZU7KQ70uH4bCql2dCjnoy5F3wLjGaXp22e/D/j
         JlZ6eklc4JqbQ2evfZMzxuFgpn9pxRbM9gKawHlRChCSFZ/ohf6uVuvbJfKt23elyDLM
         4+8hU7z3waKA6ziE44qoseg6PV2WE25cSkhrfrVIkGMwLY3eysOFNb08b468xtt4Bp4O
         j4jHSJz0h4phmNBuJK05CxVv8TRxvPfdQ9FAH6hNRWOPPU19clU2enMtnJBumG2jlnot
         J06A==
X-Forwarded-Encrypted: i=1; AL+hErFDERdDFdNEPQuay0xL4LS3ASd+LGNDqtpOtI2uVo9Bx4xMs49caaSa+NCdpRLbUN6JTQ+Jdb2ZWeLi2fBsNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+l+U/KKUwRxXtEBZgUWI/o16T+o7cTucUMehtOw3XHH12Dvsdd
	Y/HhHjEtM0hEEFJn953Jv4ek2wOOe+0cZnNJE0T9d4hb76zknDH2nKvwJwtlLg==
X-Gm-Gg: AZFdTZcHn5x6afS6wGY0oNSC5Lnlb5Uk4YnFkhrmtlZirRxftiPRKNXblL61cnR3l6J
	JcYw8Egf+C2NnFYBT0wo1CqFiAJf0dNPRNxIBlyo81fPG9BAVDJyDH9FOxRn8bfBt20D/9CBJFF
	vsinY/N0vwoaJq88vuUYRwYIZ3ckbD1jJiurlDy2CryjHP2UWNwU9pfb5aDQOiG+FqbFi2U5kE9
	1H1EmiDLqeYNvoQoq0g30f7vpxgjrY9p5GQVlB61vbnj1ZRP3S0hVnGqrYLs3VS3Y7XgG0fUDfk
	SHDfK8RtTC7/GMitVAZYOdgXymyFcfznhRUFHLh6E0c55z4XHXRf+35m2VsgREnLEfxg+yB1Qf9
	95c6/N0KcRSizwifeI0mvnRnaqn4ncw6yVii28W9qyh9RSeLlFcNacV/Ud3orssUY/Ava8U5rUI
	netEynPUqx4XUh3ZoNqUDZ/NyRlqC0NnztMxuMtgUrpeXWUv+gWh1OAFTwEKfuHZZmMapUj5tf2
	qZGXcXzUtE1OWkygRwySHncc5Um3J+wu/EZkqXCULKQn84mv2Znwa6Vrf2HFEWz6L3pmAU5HiTy
	zLU0JbkZ/wdEJGQg7CdwdWV7FW8EfcPpP+wNJ/mw0xfqeBfVvN+SIw==
X-Received: by 2002:a17:90b:528c:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b5e0694e15mr1146625a91.37.1796372479196;
        Fri, 04 Dec 2026 00:21:19 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm8240495a91.17.2026.12.04.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:18 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Dan Callaghan <dan.callaghan@morsemicro.com>
Cc: Arien Judge <arien.judge@morsemicro.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless-next] wifi: mm81x: reject short USB memory reads
Date: Fri,  4 Dec 2026 16:21:15 +0800
Message-Id: <20261204082115.2977679-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

mm81x_usb_mem_read() submits a bulk IN URB for size bytes and checks
only the URB status. A short transfer completes with status 0, so the
function still copies size bytes from the endpoint buffer and returns
size. The bytes past urb->actual_length are stale or uninitialized. The
YAPS receive path and the register reads then use them as chip data.

Fail the read with -EIO when the device sends fewer bytes than asked.

Found while checking a report from a CodeQL-based static analysis tool
that we are developing. Reproduced in a userspace harness under
MemorySanitizer. Not tested on hardware.

Assisted-by: LLM
Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
 drivers/net/wireless/morsemicro/mm81x/usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/morsemicro/mm81x/usb.c b/drivers/net/wireless/morsemicro/mm81x/usb.c
index b473a58e504f..5e6191dc3fae 100644
--- a/drivers/net/wireless/morsemicro/mm81x/usb.c
+++ b/drivers/net/wireless/morsemicro/mm81x/usb.c
@@ -380,6 +380,14 @@ static int mm81x_usb_mem_read(struct mm81x_usb *musb, u32 address, u8 *data,
 		goto error;
 	}
 
+	if (musb->endpoints[MM81X_EP_MEM_RD].urb->actual_length != size) {
+		dev_err(mors->dev, "short mem read %u of %zd",
+			musb->endpoints[MM81X_EP_MEM_RD].urb->actual_length,
+			size);
+		ret = -EIO;
+		goto error;
+	}
+
 	memcpy(data, musb->endpoints[MM81X_EP_MEM_RD].buffer, size);
 	ret = size;
 
-- 
2.34.1

