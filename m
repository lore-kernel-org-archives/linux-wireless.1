Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967371;
	b=KvFdk0MAPEqLIadnDtjQVwOAegHw/rwpodUehOicqIK3QSOl4VeNDuVXqsJqSGA50mvj
	 NFjJ3dnYc+xVarOyxJIEkGIy7iHheRZBqAHGuarmDmhpFQ+7opyl5VJQVgOhX1Tj1YJQ6
	 hDTLuvUZI+ikw/3iwOfidnBp4Nan4EaOSpxBiPS3sl+zzMEuTTf4wXQqCTSTI5KHJ1l6K
	 I5rJ486myehcx9pVPG0aAJpeHqMi2MwVHr5vEy8NC9nrM9g8Jh3gcBHp3XjUhrDv6uXh8
	 AaXXN+8Os1DrYIWvCSB7H1ViKtsGYbPppunhezhOq8O+oNiWcuuAA/G1/lwKNyJKMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
	b=owLKep+3sDE+wkbA2FhWQnfSa5AZpE2ut5oil76pO83X9S+RULxVzoTPy5Bh5gYDXOOf
	 audVcmsWDDuhHKDu3YozsYbCTXr/A3THnIiDvHgzegN9wja46N/wF7jTjH/HSYJdhqrcE
	 oc7ag5HKlOYAuLOp8SW+nZoTjRWxkXFsryhf0UGINo6jCqCfliXRgR6Nea/ROZ5Ep4dD6
	 HBsswsh8HIZQQrONrbjV/CudtfoheDoDN+P5V8yWTmbfOapt+Bop6bqdfoeF6bs1/SXiN
	 IjXve/rlWZM3QYMfm2iNUeW43j/Fd1fQNVA50PVP2dS04PqQ+p4lW+vbi0GZ/HnMgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hsqLIO1W;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7063606A33C
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7063606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hsqLIO1W
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so152840766b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967369; x=1798572169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=hsqLIO1WqmPsGKgXQ6TXkPXM5l8wxy7vOnzlPK5osvEnJ4jxfn18dWMRAevN1mCk0B
         iqvSNT+4xwewltJ5FY/GzbjnLgp4bX8g6B0ZiVs0FY+r7fELiJwWN+glzRZoQVGX5aX3
         CZQcRHwpTJAf+Y2IcnNdHftu/Syj6zdsap/jD+U2K/wSBaJKk6H26LmHKTEWXeS0Ta+r
         Os0Ob8953FrfGAnbcX3TEska/44gjVrHJ27vEl2p7nseYlaym3Q+He9xEB/OzJeXjAM0
         2NzYhq9rWsuLAOjLS/ViB2S8ZbAeHv1i2BATmpM0ddegLqbC0XmpQFWpbJA2NeQmfIjf
         CCgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967369; x=1798572169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+1uF3T1V2AqXAUd8h2ZqsDJCMVA4qYKXRGf8s3qZzo=;
        b=xVjNDYzgClL914spDxyQEQuZotG7ZIX2wrSaA/NLTSP+eqmv+Wi1b6Tmy6gemTFA7H
         NnMQYwWNFoJV/RMLU2duvyggGUjBtDHbQ0U+H7hW+T+aGsk2Rsa7w2eMN/T8Eq7jEAvh
         0vvSncwWFgvZtr/d387CvALSd++2dbgJZFvi7h7D973LgTYfsSkiZg+WmzzJKeE7+4Ct
         53Ps9+oBRbv00DvQw7yJ8711944CpAgyf30tk9rhM7TALb0S4GguK8dbK1jDZ5OZlRtf
         T86bl726DKyYSTi/9UGuMoYbrHbHyAOgWYccaUfE3OJbth4/iL5wkghFXlmYqRVIOyGB
         iCMg==
X-Gm-Message-State: AB4q+uHWICwVoslwUYCVsPxut72AmLkq4BzCzII2xRncDlebVEqm2a/V
	I2z8Z1ogzl5VUm8ntfxLwciPI4uHDL8h2oDVF/XlkbwBoGg/HlgkvW1DkCLtHio5jQ==
X-Gm-Gg: AZFdTZf5pkGyhuE1kGMVuswy42B/+VjYB++lbJJ0T+pLoWIg8ksMLGqsMKtKGv8+kVL
	ctGKUBDn+FwlTdeCEM54nmkalofyIeQuCFllvRV0lQxIhrSwI9DnLHILeamLTFFpM7UTGA2Dk/O
	SVOd6UPv0b4rchWjWxSyk7Rc+QEUkrl7Mkov+dBWOaiZUXTjs7Cd3rJZvl7fcoq2pSkr+iLOiMK
	LAVHMZ8lYtv9majYReS+SW01XCzhgayseLZUw4PkFjtNHjXn+cmlXT8tzsx5j2pVi9CNRR3aByA
	4IP1VI7/2iUqFXmDXyZG1xXETY5+8GTyZXlIzcAdXpHWevGw3EtanMuv1uraKbn3qIvRXAt7y13
	/JVk3EpRptkq0Dej1avltVsUSJ4vPfNJSMPRsI20MJDx2t3YabLyymRzcZMHw3O+dyalV6+Kyyz
	qhETvDonOfBLm/8ma8PP9K/VowBboxRxoAIKz0KGf/147w3TgRak9+uCjWqMqy0HrnyN5CiXZo4
	tLhKHWwvbd+n5PTqPj8BbCuFoa3BQZDWNzY+TZFf3KRuLqudqeOFUxTlsgmlp0WXrje+qK8ibnb
	tEi/aRtBPHvLVje7tYXiwSbfe9OcSteISjWfZuf5SnvVo+WC0LNdmbOt9LH3O/VhZ5BpDy5E+b0
	cFg8wQcccf0AvcEDFGuhsK9wUtJIb9Jhk/ClqXFt/aMnzRKGmdWoQMVKs9IaMGKQ+DmAeiWyJ2k
	VEL3POzD4wMyO/KkhOwJ4XGbMB5e0ZX1CfGKGGJKZtXHJyGw+/23c8KBmenItHrfKiierogvWmm
	jLZDito6w7n3WCSUaQ+V+WQlMfeCwr0ACmnB4hQtdL1bO5uUh1Fo5m1U+XS8R+6rtlYNU2QLixK
	E8jjWhB68m618HjQD6gu+xbXIkO3g2c=
X-Received: by 2002:a17:907:3e83:b0:c56:8917:e372 with SMTP id a640c23a62f3a-c59ea5fd551mr226334466b.3.1797967369156;
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Tue, 22 Dec 2026 20:22:43 +0100
Message-ID: <20261222192245.297995-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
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

