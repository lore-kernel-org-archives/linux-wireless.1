Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272020;
	b=rxoy6VJDYuFLjAQMXxz9UOKI9EwCwi+UXBJhOKXuTvN51n5khSxXIPxDkBfnyEVPXUQI
	 q8vJJ8jCkRNOhamL76sW8xniD+8kD6jvBYu1lJoxTmPOycEQ+P7zEYdq5XuDBi0Gn/MZN
	 FTSX0Ua06XYzJ6IeP0BzIdDDeR9kk1yjogRJ7PKAj545cvz6fbywt3yZiOJHB5V8WsuWv
	 YKwcn8xYv4/wD+Jd2oX9ybVmlWidVFdnOEf62Qh/u+b4BVlc8RnYHn2Jm7lk70n+SOks9
	 VdzHyTOl5o2S1V77VJWdMnk3+yIlHjMy0VnTiXMMKg3zXd0Zf7xx2QKICRQXkkm8W7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
	b=Ytkfuu6mC1jq16mS+sGNik35+tIzPzf5PJXnpIa2vzNIDvOIxKT4+BCFWlgaxJUGqSz7
	 KkQC69yoCmJ7cKaxdDdfp+IkQ0Kj9ms1X9/SASvMSQbe3iYjNFkPZiSUXUKwJbxv80fT8
	 b/dtJMnLhYQVK5lonoj+OzXQGixqFSSLfMpAnbgxb/G66UhxkBgUlkkykfqcQrFUFbGw5
	 jT73CfKgrc1GwssTRI+ZOS+d6JNenrmuiPNuONfYGWLIyOZfQOLm2WLJSWxiouukqZZse
	 l4OeH8JTWoBFyZXDigb09RnCA/xJgZATvRkHSNt8yWZ1hwV98mkVvsd8YZcrI9E1NGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1782B606A326
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 18:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1782B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5207305eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272019; x=1797876819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=iIa9NhfTSPp1OAPtVni1BorbEjGe1u9YI7fFPhO6z/M0XsOerIPyEGE1ptadC3FIeE
         lxQGP9Uv2MU7+bZSFaQcIXDnMTtZa2mgqNhKQGVHaAXFB2MTiQEpZ4s8grhXq7dQfiJG
         Ind6X/76SADj72b8kCdB2K/90JfA1dSaSJ0Nuv+a6b8q1FnzJJFHEN2JefSzeVkmKXVE
         wzPiFv3KoLFPswa0i70GX6LwYAkanBSnWDjjyVLpARDObDOMRCQvmK+LPkncCTgxS7BQ
         g2MezBSL+YgZPkZpZEum80wL4zneRzYKm6QxYRI2lNf8JZpd0wGmlaN6XI5on7l/zabk
         AL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272019; x=1797876819;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=MDwnJgcJB0s1UpxD57Y7Q6JUcVmS4c+hm3ww9sl05dUkDx/ie6o9tVZALTux2yLN1B
         0l2DrLfwWay1u6zz81NOU0oEyKZ8Al0Grq1asegpO9579REKEFJVeT3oDigDwRYrCHr7
         1czd6SSKrknpulUlFjgZ2p3N1ewx3yg3GoQZM+SX9wz2RIN3X/fm37EOfN59O14YAJ/w
         R2HGwuvlowdD4sX/UBCHF5Yb6cAersaYEHvM8GDligG1MM/qRk7ohaWJGoJyGpS3o2c+
         QsBZ0hrZOKILl5lerYQuGdZwEyMIone8mZcuTKcqAyvsYzGD0gGyAvxrW00Qwta/ob+e
         /hvg==
X-Gm-Message-State: AB4q+uEW+eHyP2oZY33ngTnkiZ+4qjLEgXtuk58Nxbg/COT7J3EG/5k8
	OlG/McJSWfOwDN6ZtEbfzDfC4ivgBisZuM1r32sbfkiBy28q3/p0KI10zapgwYu2jOcv9LTJXXu
	nUs9M3e87Zw==
X-Received: from dyaz16-n1.prod.google.com ([2002:a05:693c:6390:10b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ec09:b0:386:b950:6ed
 with SMTP id 5a478bee46e88-389f6479526mr10271522eec.38.1797272018832; Mon, 14
 Dec 2026 10:13:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:36 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181336.532457-1-irogers@google.com>
Subject: [PATCH wireless] wifi: mac80211: Don't enqueue skb on stack queue
 before checking sdata
From: Ian Rogers <irogers@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ieee80211_encrypt_tx_skb(), `skb` is linked onto the local stack
queue `tx.skbs` via __skb_queue_tail(&tx.skbs, skb) before checking
`if (WARN_ON(!sdata)) return -EINVAL;`. If that error path is taken,
`skb->next` and `skb->prev` are left pointing to the dead stack object
`&tx.skbs` (and `info->control.hw_key` has already been cleared).

Resolve and validate `sdata` before initializing `tx`, clearing
`info->control.hw_key`, and enqueuing `skb` on `tx.skbs`.

Fixes: ad3d4d3d897f ("wifi: mac80211: Fix a kernel panic in ieee80211_encrypt_tx_skb()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on an x86_64 allyesconfig
build; Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling ieee80211_encrypt_tx_skb() with skb->dev=NULL, vif=NULL, and
hw_key!=NULL: before the patch, it returned -EINVAL with skb->next and
skb->prev pointing to the dead stack queue (object_is_on_stack() ==
true) and hw_key cleared to NULL; after the patch, skb->next/prev remain
NULL and hw_key is preserved.

 net/mac80211/tx.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 77d03251f613..c04c9f1860c2 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -5592,13 +5592,6 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (!info->control.hw_key)
 		return 0;
 
-	memset(&tx, 0, sizeof(tx));
-	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
-	/* NULL it out now so we do full SW crypto */
-	info->control.hw_key = NULL;
-	__skb_queue_head_init(&tx.skbs);
-	__skb_queue_tail(&tx.skbs, skb);
-
 	if (skb->dev)
 		sdata = IEEE80211_DEV_TO_SUB_IF(skb->dev);
 	else if (info->control.vif)
@@ -5607,6 +5600,13 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (WARN_ON(!sdata))
 		return -EINVAL;
 
+	memset(&tx, 0, sizeof(tx));
+	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
+	/* NULL it out now so we do full SW crypto */
+	info->control.hw_key = NULL;
+	__skb_queue_head_init(&tx.skbs);
+	__skb_queue_tail(&tx.skbs, skb);
+
 	tx.sdata = sdata;
 	tx.local = sdata->local;
 	res = ieee80211_tx_h_encrypt(&tx);
-- 
2.56.1.987.g2ec0ab4260-goog

