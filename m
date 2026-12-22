Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967360;
	b=IwnCopWNx9La70KvSq+N8P5lM/5zBVEjQVaRnLJRbzWg11baR94McQUnGZ0hifGp5TBR
	 nlRsGslgE0e1VvQFS0s6H5CpF7SXXs/u3Z30cAiqZPYGHaiEh8Q4vVmG6ferhwTWcrd6W
	 NPkpu7C47mOuGFUVG3ph3VYENmKyJxiS3hStYJ8PzYU8o2+Euef7UOOGcsnmEHMbRMz/t
	 PqPU8YdSBHiHidx1gDFIrVgFjViA5+YB29FKDpYf/xVccyzDGJFc3S/eem94kyp3PYmP6
	 nQ/1hMYA46xWasnjKz9vG1OAzP0hYwRVczqOQoiPU2sSkGxTqq6sNaqeHMRkjFP2a+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
	b=Q7oxWM0XlhJCQp1F6wpL+nRXIvSL8ueV8bNOFd01gKBm5T2hQb1v8vlyKHK00vS9/j4e
	 BxkpF2S9toFP5kiTrree6oxFNDhoOyQTxzp2XOiKI2ScB3pdgJmnpR4PDN56kWHjRCb4F
	 Haaz575OYwJ6/ENRgIk/PH+3LC6c+hfRgSa/vjcNKDf62WlTlXWeRcQrche2aGLFsbOu2
	 hX0GP+vgsbekRQ4GjkQ5Z0B1L59G88h4744rl+QXQBOGpYJ/r9TMiv/fHtCDhXLjr6rAx
	 p8OSjC2cSG4Gnl0xNGqIkZF6Q1IZaVULmsKw+08aAsboXTJNsAmXbYsC84svY49YVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BaR5iYH5;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAFC606A33F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAFC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BaR5iYH5
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1197262a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967359; x=1798572159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=BaR5iYH5rip886YCfQWdHlSkE+ZXjVNhCVhivBpeovP2Jc6WLBlSv67f/ihn2+cP8z
         aUkP0RsWOnyXBvb9XQPX57eyco1ovOqXqTxGGxclBKsmOh6YGa6LmhSCW43pvCiObn2V
         qlUKwngBi5iWKWtBiY6L1cv/60fGMnS2YyYRd18wrxYz8eEBAklJ6Gsp4oABjrV6xNKO
         m8Z9p6Q19GqlmnqanGKzFCg96qd3L4THNU7fa7d+pe+ZjhGMPZDdRDqFZ89oXUeWgKjo
         tlQ77OZmxrGOLsUkt73DJL51pdVoOK02qDAwnbePAulqjj0J5fFtunOTh4OlZrIJ1Y3r
         0mUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967359; x=1798572159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=D6stkQGPrBe/0nykiXgcx3wWQOYmFGINqoQlOaefsFeltfcy6DTdP8Ar5H5nTr6Q49
         ouIwpFeeapvbjYdwG8Y1oapB+uz3iiAvjt0qPAZDh3gHqWRkE+HN4scmUsPsrAY86ESY
         vjtFX3Ym6D7h9Sx5jeMmChjxJy1l72uihJEb3AZPeUqpVJUjJCE3aikSisIJQ5QhHNRu
         pKGgNuge5+5AvyzmBEFzFBOrzNy/dNbm6QHfaZlmCekVJ8O3qfKYWcCwPr4VL8RWCjAo
         hsnjltvbA4QGdqN0viCW+kzPEK9OQLHxxGng1ws5+Uu9RMuhC2o9dE1Vqg0X30t7ucrJ
         KF3A==
X-Gm-Message-State: AB4q+uFnI8NHH3umExpK0CgtLWn3N3bZKY4cK/glcYdjZAq6IvATHhu8
	8UD8r5zPC05OX8JPKhF9t+5dUQoLLAjF3Dnqf83eEd87Ii0/tAqeR/8CfhB8a8BvRA==
X-Gm-Gg: AZFdTZd7nKxWojmdaM/ODejY0U9t4fKRXT+xwHjha1Iv8fVWNgZLhSNBy5UjEqQHpUB
	c2gfyCowst3BVR2eg5AGr9A1PGaCdEd7CQ1fuhaPWPUlNxj3jKnVncPuFb1GfLJFHUeMu/Fl/P0
	YxtGX81QvsuaqGE5RIP3/2gFoehKHkF1AnMiXjZ5c0Xd6DNWua1BbiQQ/qCIp9bXeUL8uFYFJ31
	pIGkTbkjUn2VGRWlqQTVEHquIBEQF30A8rz/N8yW3ZbNo15Nj7+aCmvgtEnjEp24ZtFGrZENKbo
	3033GkcpGC7hgSKPAZMxsyrU4nNqDRSIUN6Vpgyki3MEpHoshSzJhCjxTwrIBjF/n4gzyIEa5Zd
	Qdtg7a1RNsGiXtDiRX6m93EDaMaS4ds0/A6cBW4UJvkLJPRGrYA0q24D3tAKfjx56thH6GG4JPn
	KUGC1SO+fwEH4Jou0oQV/4FhfqIjyzCZ56JzRy2+DOpPqJ3IxU0N6CG9xSAM/MxqYRYqIHGDpSp
	Gl4cXfE6iof3GnFHgZbsy1ixJz7bNBIWhxaAKiOuDo10yx6h/pIozPKqQVHXE+4Q6ipPwjNtt1J
	z5ewSAa7Z8uajXs2ezne4Y4jP2QCgNzAv+JfTSxc9SZWbfEh5FTYRSyTGy+0KxDjPVrlHDBvbb5
	2DJCasTYjXVcpIBbX5XVRX/Bz1pJin+FYyy67+SQ/1k86TEhXTPrv3621jr7koVEOjgbiizgVO2
	fSa1jGxRnrGFo0ygB58RpHcHp1V3oa4RUr3Ma+KPDWNG4R9s0564Y8znqq1qvDhEtrdVNZdC5di
	qOvPN09NJt7LJppQmYkQzOAwkdwXAOcDk+gWZn75gpsZAmzqQWFDbx3mrNPX6zO8xEqzLzKqQAC
	EFo0xipqPdrITVFFay7B6Le0/xvCnLI=
X-Received: by 2002:a05:6402:4591:b0:6ba:38c1:57ea with SMTP id 4fb4d7f45d1cf-6d2ff4f0202mr1911744a12.13.1797967358779;
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 2/3] wifi: mac80211: keep the headers of a GSO frame between stations
Date: Tue, 22 Dec 2026 20:22:34 +0100
Message-ID: <20261222192235.294999-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192235.294999-1-julius@bairaktaris.de>
References: <20261222192235.294999-1-julius@bairaktaris.de>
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

A received 802.3 frame for another station of the same interface is sent
out again with ETH_P_802_3 as the protocol and the network header on the
MAC header. A GSO frame cannot be segmented like that and is dropped.

Leave the protocol of the frame and its network header in place then.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/rx.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 6201471f864ce..4ce44127e6f8a 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5059,9 +5059,15 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			 * reclassifying the frame (see cfg80211_classify8021d).
 			 */
 			xmit_skb->priority += 256;
-			xmit_skb->protocol = htons(ETH_P_802_3);
-			skb_reset_network_header(xmit_skb);
 			skb_reset_mac_header(xmit_skb);
+			if (skb_is_gso(xmit_skb)) {
+				/* needed to segment it */
+				xmit_skb->protocol = eth_hdr(xmit_skb)->h_proto;
+				skb_set_network_header(xmit_skb, ETH_HLEN);
+			} else {
+				xmit_skb->protocol = htons(ETH_P_802_3);
+				skb_reset_network_header(xmit_skb);
+			}
 			dev_queue_xmit(xmit_skb);
 		}
 
-- 
2.53.0

