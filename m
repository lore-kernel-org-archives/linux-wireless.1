Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967360;
	b=4Tp/XumOl5edPworuGY1HmvW4+36/tSw3uVdQLxudJNHl+KiFKEIfHbp6QHSxp2YMYdr
	 8J/fV+j/6Kea7YW3UuqfRRhGmqKsMVCQrSENd7yLUOSBCTZLUVrmlA+ErqSW4lP+w7+iF
	 tLyxBaJGwfWcdXVQceJnCgVDbUViny+ouq4oys5daCTPi7yewc8tQvmTBrdey/AY2L06L
	 D2WaLDorBMmUsL2i2kAAo4waVYSgk59jjdDhwNPniGwIAyldoriaHYiXCq2JOWvFNkblW
	 HIu7ZswkCdh3BtI1tx5gtvNpTWQsvUE8HXgyLiUyEoKYgyCnBvug755QBXuHk7d3MqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
	b=RJQAd7ziLxjDoYexWjab6Ui303X76OiVPyM9xpb65soVR21K5yEaUkBjWHjC1N3QwYpy
	 wv+NJ1IskIFQTVV30YtF7Vo2aQTtISKX/ocEwhsjQTsOA1OHIwKpyy6TpZPxqK9wvHsnM
	 nyeAYlfvDJxpk9aj26glcXONxExpElCXDWuQxJW8pC1llWNuaKmfa/elFCFeOEhlAPmiD
	 1g+8t8oWp5y/DQyiimd1kDZes/smY1HHFwUQgJXxIrG4SNV5HhpTDV8vs/4t7+swm7Bsx
	 lSenzEZye3BSCP45PJnFpDb6eywBoGNAdjt1B8cnj3DO+SgDN9pxtTMvRek3jUSIORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UqnTtgaR;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4639606A339
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4639606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UqnTtgaR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1654719a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967358; x=1798572158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=UqnTtgaRiHeFNjDcwqgDdR91HkkWGJTHAstcJImQTrBw8+VTIEJCT2TcyrV3353sNo
         YX6JDl7boSz0lkBjtgv5u7vdfhJu0x1Imae51qWMgdoKeOjl0cjPd02GzW/Y7RkZGJFl
         USxL5nR12fSUbZMaGBITd8ovglq9KuF+t2DXpKp1eVsyJkr4mKBtTKrwsLPMGbBDa7TZ
         VZXulwNvZANz7Iz94yNIfQTm03UxQvWBb/kcOFLPUjceLz6w/tVKRlNEytQsqPDDDXrQ
         X+Fm7uirs/gpCaAo5BV7hDzv9y3xTpXn/t+OaMgUal8t46023iuaTfyrrhMzVo+XXSOB
         17vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967358; x=1798572158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=iGCj64bPr9+91pabvxDvABPNwBP7OH5+P7tWtDJZsRFAqXYjWyWOysTe4YHweajw1V
         cT6Km1kAjcayLNYl95K860MmufrprOx30TZ6pyko6Nae3//1kjBxX8o9rzMujnOoM3cq
         t0gsd3Fp1WzjeM1lFcPBi2W5gTawOWPzJPQTMwtTdfKq0jUyQlh9TetpRvZG1cllgNii
         8cSBhd5Fr2EcllZk3qyJ/cap+loG4w/5CaQrKKgJ81oeb5ncnf0DasJHKD1MtCCjZ536
         FxHwasZxvOf5yvheInOogHUCcEUOFPNxz9F1d+66Q+QlEuAbu8d8QQ742dLl9/z+vc6Y
         Q3gg==
X-Gm-Message-State: AB4q+uGNEj9gXuyrxlAEQumi/Htw9QfoaM4Dtqac77UmNl7CCRl0fPeQ
	yyTtLgD6Gvar5Os9phgzLncgl90p/hL/aReUhZMbdZv7pVszxcY/fX6/6BwwLt4Igg==
X-Gm-Gg: AZFdTZcJX/BYbZaO57CIJY2+Tiqggq2RQCU5P043d70BYv9dW4KenApp5e9//WUd+tv
	n2Iz6vYErZZtyCPHf03Z1KEyOPmSF4JhfFiOWFUwaXRKo0LwqFE3bEpEC+RcHvCWW+uEi8A/0Pr
	ZD4tWHu6qPxam/rGUrDISnSvtRwY9dHTngNvUBCppHK2IrCJqW96NMYih+tjIEuP0Iw1+FiWIym
	Vqz5goBSJtd0n8RqXjFLNMtdQfCPpR7HpuBII2991h7j/e7KIBMro/g/VBwCl4fwf1SvO90fgK1
	HXjf5eqsEYSG0hEpSaNTYySrAgWtjvNyQAPCed7KCfBBvfakZO8DUGP0CBs1T99f/DjmCknRIfq
	jafwG57cJNKzOVcEi+2tf7wFltmi3Z2SM3qcNseABb4b2C34lvKPje6EkJzGI0rNPKJrmHlf742
	My9MeOExaFzn8aIWYG5Vg92dcAWdtTiD50kudaXa9hpLlFrByTXOFm9x8Ca7/3e7QUbOzy8yTkA
	GQHB00pNypEAy1VrgKAWXVPzihXApYfB81CvsEYRd4LpMcX6/tMmkP1m3FJMSXip9FHN/qR6z6C
	fCjJihyFHDsEr4XUNXTYOGHEEWR40llh/RdXGa23WisMkjEoDGWNjDjekeWLLDWIW0S/y3JNSEh
	G9LqOEkWMVxp4TJ0XX2iUVfTAN12NXeTef2+FPjTmf3vlOug8SjffmmqSlmpFIy24C5tggxZ7OE
	HP+L0SiQxT+SmcyhpHSogC4irrJq0qpzrz1KQw9nKGJYVnWsa/bfxN79iu9pboWLRFQITgDDk2o
	ivIVL7rgmhEhCYsBgO3OKHfmGkqA5ynSLebCnnMA+1iRb4HGHRflatpVb/BejalxhMeT2jkS6nT
	gzAMfNevls9k7AU3eUdMM+c7y2Fzs08=
X-Received: by 2002:a05:6402:1d53:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6d30055977amr1940216a12.44.1797967358056;
        Tue, 22 Dec 2026 11:22:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Tue, 22 Dec 2026 20:22:33 +0100
Message-ID: <20261222192235.294999-2-julius@bairaktaris.de>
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

A driver with RX decap offload can merge consecutive TCP segments of a
station into one GSO frame, as GRO does later in the stack. mac80211
counts it as one packet and misses the headers of the merged segments,
so the counters of the station and of the netdev come out too low.

Count the segments and their headers.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/rx.c | 40 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87b63cdb..6201471f864ce 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -19,6 +19,7 @@
 #include <linux/export.h>
 #include <linux/kcov.h>
 #include <linux/bitops.h>
+#include <linux/tcp.h>
 #include <kunit/visibility.h>
 #include <net/mac80211.h>
 #include <net/ieee80211_radiotap.h>
@@ -4946,6 +4947,28 @@ void ieee80211_check_fast_rx_iface(struct ieee80211_sub_if_data *sdata)
 	__ieee80211_check_fast_rx_iface(sdata);
 }
 
+/* @extra: bytes of the headers that merging the segments removed */
+static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
+					   unsigned int *extra)
+{
+	unsigned int segs, hdrlen;
+
+	*extra = 0;
+	if (!skb_is_gso(skb) || !skb_is_gso_tcp(skb) ||
+	    !skb_transport_header_was_set(skb))
+		return 1;
+
+	hdrlen = skb_transport_offset(skb) + sizeof(struct tcphdr);
+	if (skb_headlen(skb) < hdrlen)
+		return 1;
+
+	segs = max_t(unsigned int, skb_shinfo(skb)->gso_segs, 1);
+	hdrlen += tcp_hdrlen(skb) - sizeof(struct tcphdr);
+	*extra = (segs - 1) * hdrlen;
+
+	return segs;
+}
+
 static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			      struct ieee80211_fast_rx *fast_rx,
 			      int orig_len)
@@ -4956,6 +4979,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	struct sk_buff *skb = rx->skb;
 	void *sa = skb->data + ETH_ALEN;
 	void *da = skb->data;
+	struct pcpu_sw_netstats *tstats;
+	unsigned int segs, extra;
 
 	if (WARN_ON_ONCE(!link_sta)) {
 		dev_kfree_skb(rx->skb);
@@ -4995,12 +5020,17 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	stats->last_rx = jiffies;
 	stats->last_rate = sta_stats_encode_rate(status);
 
-	stats->fragments++;
-	stats->packets++;
+	segs = ieee80211_rx_8023_segs(skb, &extra);
+	stats->fragments += segs;
+	stats->packets += segs;
 
 	skb->dev = fast_rx->dev;
 
-	dev_sw_netstats_rx_add(fast_rx->dev, skb->len);
+	tstats = this_cpu_ptr(fast_rx->dev->tstats);
+	u64_stats_update_begin(&tstats->syncp);
+	u64_stats_add(&tstats->rx_packets, segs);
+	u64_stats_add(&tstats->rx_bytes, skb->len + extra);
+	u64_stats_update_end(&tstats->syncp);
 
 	/* The seqno index has the same property as needed
 	 * for the rx_msdu field, i.e. it is IEEE80211_NUM_TIDS
@@ -5008,8 +5038,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	 * frame, so count MSDUs.
 	 */
 	u64_stats_update_begin(&stats->syncp);
-	u64_stats_inc(&stats->msdu[rx->seqno_idx]);
-	u64_stats_add(&stats->bytes, orig_len);
+	u64_stats_add(&stats->msdu[rx->seqno_idx], segs);
+	u64_stats_add(&stats->bytes, orig_len + extra);
 	u64_stats_update_end(&stats->syncp);
 
 	if (fast_rx->internal_forward) {
-- 
2.53.0

