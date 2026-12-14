Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285441;
	b=m9sGMnWUpeJg5mhHGNWL3/HuHc7TLJmI1zmvxLlAdQ45TqhqtO+tml08qQAJ20L2uywk
	 /qQd7t/gyAUpSUEz1JdH1YqrhPXoag7+EdCjFGKbZEuMkvxFnW0WQEJpu81ju4hPUFLs1
	 +nLYQ2fmTZbAx/DD2D1cigklY1wEcQ9Ej2JIwQ/MFo6C/X46wxpq3HXvImYscnYqIJxZh
	 AQORGuo/sDJ6htsQ3m9iCledaQpNjNKEEXs61qKQ7TwOHjfuVGhJpRVUGIOIOt4PjdK0e
	 35H0pRiXkg+YOR9D8Du36LzEBRLKK7vGuFgDpnKVyZ75kYJEdHvet4/cGLkxQwRrnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
	b=ceYa3+0W+lhYrdyw0vqgjSjWp+VbI0fZ6WZloWuhkF3Gi6cTiWu9JTuTFuQMqZ5h2rLO
	 wuv/wu8tWUuzo0ZUAC4/hU7Cw0+WhUIfrOmxuHvwpdQ/+ZZuNDIxFFtfxTjoSWZVOm3zh
	 pwJEs3TMzc6A+aZ9bFPoaZfLjQHjFNK4zTgQLujsBoJ9nCDZDfixoM/ZLYfvS5CGfPO6O
	 y1aPxY93ScaFXPM5URFXaLsZC75f1EWifTuKpFxJa7iftSkurASMeWmua0kqUuNar/BCV
	 UF+SYdFeCdkbL1zOI8bVOwRQfaU9Cj7j+98je+6/ulqUj/5yTAFMZxIF95zmBUCydKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SI/7ggno";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AD2606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI/7ggno
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so94955c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 13:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285440; x=1797890240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
        b=SI/7ggno7S6A/EueuQSQG/gsamU8EX86KB4dvJrbOFTTkU116+eEIvE/k8UmfcDvSY
         kw3L+XTfzJCCFMAK1AEtAhhXBW+/gLEDgZfwYPSI6ssh6pXsr547AogG/hxbizOgYlbM
         8GbFbvBnYqQVTW0GH01tq0lrp8y9BWI5ELfd515rFEzH4N7y81P7P7CcEBFdLv4syscQ
         VzTf5Jt3oXdoOfRB5UHI/T6FukkhTxb4MwD2aQEyZ6S39rvbuNehiFj7fspszFjZhhiJ
         Zw/ExTlP5LRw5RPo1r9jeVZn0pxrBmG6A70mRq2ldDOezqqqs4GWiRhv37x4fqDLfU13
         zFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285440; x=1797890240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
        b=a+9Sa1gAro6k0t9+UvaDBspMDyZYDBXHsu/xe00ogFkoLLOs71KvpE2JQD5iD/7KOh
         Wx6XWSrHqe5z1p/mcBFXjYdezmmZPhA/LkcZJJFZU+bXQKNJIYRZUz0fuNPz7CeDD51Z
         q90Ma1/SnY3ZTLUbNIsHNszrmySW7Sf1XZYMAt8grs2b7dSjUl6+9mnSJYBces6ZTlKH
         qUvWNajbeSZ4XpfJDrbjdUpUjC2Csldj9JnwCQ3cRqlDStqwO5Ba0LEvsarAAEZagffu
         huh0QrTYOjX06MU8roMcCrErZhpld8caQDfuPzDYJnWb7xKjYWba6xTL0VUXDOYpcZwS
         Fskw==
X-Gm-Message-State: APuU4Z9HpN0YufsN94QQKgZfGoFuFi5ft5aAzU409wg8TEdpRJQW5r/8
	9LxGpkNxYfJ71X0kDM8B1J067EqrRJQ8Oc97PlK2rzXK8HkC8224fAIy
X-Gm-Gg: AZFdTZdDwAudH7aCF/85cp2EpUpuJXEXnPcQSWbUmmf2CyuwcuTOIaQ+rY1HTk80m/C
	+OihfYVG+npmq9UnA3FaHkl15FVsVzkHPBufDWjqcTz8EpH/J8aJKiJ9qEAG+BURlmUnTkLzvuo
	1qORAUDczbIpFQANs42+eYZk6Kqy96xJipXfPMuofhLx8p8P9ME7UAFEJHmFdysxtXnkiC9hzXU
	l7XQlx6ZU3xDoFuOxlmrUoDo9s0HUBhUagdzM2RHp0B+v3wBB4aRIh4rwTrDGvOVWwwNIGfN3oK
	sicZLLjZgBgEDlMtFBrdON2WoaK9Af2ZV1+Ub1imIyAvuOUW7ewjNg2Ky8I/9pTODdHrDO9Q5BY
	BjbevZJ3qiT/KNdjgntyCsMFYoVvWfsroBl7Sh9z3nCkBNuzerYNZUqrz/GklpMJeiSFGBuwUal
	A7eCYV778PlwwWCGu6zW/+cnaj54xdURdXXzE5JzkLW18QluTD/EM8Dw1DSa32hNxWTBn74wFll
	Oexvc27a8oDE0H7ncOg90LMHLIEaQDVYXOU1hrnKGTleP5Og3W5HfPjkeni0YQXqKoKlZHJ4rT0
	2rjEc71/j4fLQ2+h2CyBHHrGImeHt72nICfoZ5WsfQ44idXKCHbTZ8mjTrcXbLUuDA0N6q5j8/+
	mwzr9TwzJ8TI=
X-Received: by 2002:a05:7022:b14f:10b0:1b3:8814:8383 with SMTP id a92af1059eb24-1b621b0e99fmr6278375c88.9.1797285440246;
        Mon, 14 Dec 2026 13:57:20 -0800 (PST)
Received: from anbernal-thinkpadp1gen7.redhat.corp ([144.121.20.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm7431620c88.12.2026.12.14.13.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:57:19 -0800 (PST)
From: Andrew Bernal <andrewlbernal@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	nbd@nbd.name,
	Andrew Bernal <andrewlbernal@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: fix data frame check for RX throughput LED trigger
Date: Mon, 14 Dec 2026 16:56:42 -0500
Message-ID: <20261214215642.3945477-1-andrewlbernal@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 30f6cf96912b ("mac80211: fix throughput LED trigger"),
ieee80211_rx_list() takes the 802.11 header pointer from skb->data
before calling ieee80211_rx_monitor(). This is wrong: drivers may
prepend radiotap data to the skb (e.g. RX_FLAG_RADIOTAP_HE in mt76),
and ieee80211_rx_monitor() pulls that data off and may reallocate the
skb head via pskb_may_pull(). As a result, hdr can point at the
radiotap header instead of the 802.11 MAC header, or become a
dangling pointer (use-after-free).

With mt76 (e.g. mt7915, mt7921), every HE frame received without
decap offload has radiotap data in front of the 802.11 header, and
its first 16 bits always have bit 0x0040 set (the "DCM known" flag
of ieee80211_radiotap_he.data1, or of ieee80211_radiotap_he_mu.flags1
for MU PPDUs). ieee80211_is_data_present() requires that bit to be
clear, so these frames are never added to rx_bytes and the throughput
LED trigger under-reports RX traffic.

Fetch the 802.11 header pointer from skb->data only after
ieee80211_rx_monitor() completes, restoring the pre-30f6cf96912b
ordering.

Fixes: 30f6cf96912b ("mac80211: fix throughput LED trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Bernal <andrewlbernal@gmail.com>
---
 net/mac80211/rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0c6c..979930ebe883 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5645,7 +5645,6 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	struct ieee80211_rate *rate = NULL;
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
-	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 
 	WARN_ON_ONCE(softirq_count() == 0);
 
@@ -5789,6 +5788,8 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	if (!(status->flag & RX_FLAG_8023))
 		skb = ieee80211_rx_monitor(local, skb, rate);
 	if (skb) {
+		struct ieee80211_hdr *hdr = (void *)skb->data;
+
 		if ((status->flag & RX_FLAG_8023) ||
 			ieee80211_is_data_present(hdr->frame_control))
 			ieee80211_tpt_led_trig_rx(local, skb->len);
-- 
2.56.1

