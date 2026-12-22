Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977744;
	b=FKu1pLosvAXBdQN2gHgX0fVafCh7CDD6DFgFtt7UXMG+AMsKAgCLEkphyOmAhMb62SRp
	 X3JTtyJ/xUFcOobJydyI3tOP0X7fTFWQOCkAozAbJOzpPr6H3kW6aBOO2mOoEXY2WLShR
	 g7dENbNj7quVOtnU+2VIiAuxvFrIvzN1MHVFPM+BkWcczSlQebhEoL2JL2POepVmqnnWz
	 +ivrOIxs1LfP6vdUrWqwE4uaUvn9jna1BxRPLEOwXoRLAWJdjroYzVEZQNRa/P7rvkiPX
	 cdslQ6ruZP5T9L1+PCO6vpyHfJ4DmGNr0JnrPBx8sjaqVuEG+Ng1duwKVUC01PhoRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
	b=V+HTtdOPUl1AIhXN26so/uO4VVJMX0E0do5IsBaeankAxlayttv7CyYxVDeZpNX5Xqh/
	 XKxLWp9njKW+gBjGOk+OESq2j8vb9zK3Rw/H8Y723mKZM30oRC2m+Uu7f5Y55yx2Z6feR
	 eLVW3eXTVK1T5BrYUx7cNRaJKPWcnY4EQiFO31/rf39DHnjqJs75Ks/X4Nx5XiQepu9S9
	 /AyENeWWQ9Kc8gXj4k7ZKZwsM5nFlqjb/X3+g2AE0HZNm76EZ2jJ0x+ARLufY9EnK3p/f
	 U2ENhMprCcGUw2j8xVA0b/khPKLdWeDM4/8uK1qHTs+zWR4yS/NVNJS/u7A1gy7L+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kKyP6rGl;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40140606A6BA
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40140606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kKyP6rGl
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59f8a10782so55343666b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977743; x=1798582543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=kKyP6rGl31lv9JfIbaodJR8mF6hhKGu2mM+WigzdY5qPKY0SzrPVTaYU8s6Pit67qu
         c9eTb6cN60ZWMS4oFJQW1EkxQNWF6GZUuqx+BtZCHxRAb+jPxieRiUUb/taOamgdP85m
         qn/h1wUFgHPoEhFFdERBQPA/e76HR0qiK16TBhO/BmSlLdaMBGEd0XwLIfcR9Hx3doiL
         P8YDvHZBtRlGsqFh2iZV+BuSio2B5Z2is+y0nDHl9PlwfLNSAU0RyD75TPFm1gYHVRLL
         stzuqT2QqQXrD7yZEswMOfEhuZ1qCTeO/I4difDG3FEuNdN022pHBeT1cavNMhOrJSSz
         Pz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977743; x=1798582543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=vdNrH/FUmmTszBJEICj8PuCNKsGoZmQ55zXlFXEDoWaAd/Sn83eX7Y032i5TzLNWhO
         lsKI7u9SnaYHNFxEjvM/8mqBAJEAtZX906ju1S6xjCM+E+UHwfCJiENRqABVr45MheBy
         pJV2R/TRB+EeHzG2axBGA0PoQoHuMC0O0wflXFdrU2V4MEodWYbh90R2zlxme3DPBte1
         PoKdlrjRbHjVUc98Fuo+e8K93mbR1A7chA+tkILQXH5u2r9/lHh/Nxa/TscpiHC4WlD4
         IJJizecxiI2rsD6WvJRRG51j36g6ctOEQ44uM2zux7t2fzGpXuNCb/r2UiCz3txUmHEZ
         RxJA==
X-Gm-Message-State: AB4q+uGAQIrP3p8v9HHiEHNvwIQjgtkiEmECkmonhNIONhmc3gS5XfWV
	mpdQQyXAJsJrbHav0Vdap1dqQ8Nu0Pj4iz8/c/aZVT5ocOOHyXFfvDyTgjJg6huPLQ==
X-Gm-Gg: AZFdTZcI8Nz9B8f4YtaLYMjo68HBD3h4EjVz21I9cmYrtYFVxqdxO176bqr0GxxVvSn
	Nn1xhQzkhkQZerFpzbrj9BaSoQ4abtv3Rllc3HH+kdDOXbd7sewxAx/ygjtWSA8bk/P4YHT/xz5
	iAIF9+uWM7SEbzG19dGlaMf22pcuxc0CoaQC3kQgtCRb0w5a4nSzKAt8//Dezg0IfMmpUGCc9SZ
	FjOn+yG3SHX3MWD6HTpWWozglNCjQI2yUCHFDdxxspPCR+vM0oR3vMS5jZfmaWxBROUjGCct6LZ
	0R3KfofZHEM54mUUgEpBV1I2EpOcbDvBrqrfYcQMDmQoTm7SmUIbw32tcZIanbCWt3oYxD/LTIO
	D/fPvdnweRWEmVr+VE5Gv2mCyreRT7YU5rs/BfDf/z0iA5aSeXar5YglGOUB3k2Y6k++Js+ewUM
	dHqnT3gWElP31Wx//xD8h4205wFpWCTOtexFI3b3chtk00aHp12sIt71uU8BOJG3qupLyvSZngx
	BZFGjAOKYTHwDe43GAZ/e6cVGaZvp+F3zS//Xu7Kk+wijv0VapLwpEiUvgbJCRGCs/6Xm8pjMCs
	AMM3l7+klvmPwI/UqfXXBZXe5pnDEHQKEWaIG8mrrPslJ7XSKzfvlxyjeeTJIWEBHPwdHbe/x31
	0ThPnsDCXL/WKZiHoTIcvPs+ClmNrmpt+jNwJd2B/2ECLrZ6V2BW/yGFO4CVYMIBDBvWvsYiELF
	97bdgY/dBLLIQdvBYvNFeuHNbutTEBP9VgDgjPyWsKvBGJ6L5ZgEM7gdDJnEwdjT6UKlrOpxLwx
	Oph+BYz8/ULwMx5klrdBw+44Ao2zqkRzwX5AsmX9mAfGO/5zYi9x8tJC4uBJ+q4L51JcX7QaMQ5
	9hfz6yApBfZvuPwFcAb06+RorPEso5Q=
X-Received: by 2002:a17:907:2d23:b0:c55:5357:607d with SMTP id a640c23a62f3a-c59ea7c03f8mr227944266b.15.1797977742660;
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 4/6] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Tue, 22 Dec 2026 23:15:33 +0100
Message-ID: <20261222221535.3685834-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

ieee80211_parse_qos() also puts the TID into skb->priority (0 for a TID
above 7), and mt76_rx_convert() already sets skb->priority from the QoS
control of every frame it passes up, 802.3 ones included. Take
seqno_idx from skb->priority on the 802.3 path and document that for
RX_FLAG_8023. A value above 7 counts on TID 0. ath11k and ath12k, the
other drivers that set RX_FLAG_8023, leave skb->priority at the 0 of a
new skb until the next two patches, which counts their frames on TID 0
as before.

skb->priority does not tell a non-QoS frame from one of TID 0, so on
this path a non-QoS Data frame counts on TID 0, where the native path
counts it in msdu[IEEE80211_NUM_TIDS].

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 6. Shorter comment.

v4:
- Take the TID from skb->priority instead of a new field in struct
  ieee80211_rx_status: ieee80211_parse_qos() fills skb->priority on the
  native path, and mt76 already sets it for 802.3 frames. A non-QoS
  Data frame now counts on TID 0.

v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 +++-
 net/mac80211/rx.c      | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..8b0aca262e189 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1645,7 +1645,9 @@ ieee80211_tx_info_clear_status(struct ieee80211_tx_info *info)
  *	in &struct ieee80211_rx_status.  Note that if this value isn't
  *	known the frame shouldn't be reported.
  * @RX_FLAG_8023: the frame has an 802.3 header (decap offload performed by
- *	hardware or driver)
+ *	hardware or driver). The driver sets skb->priority to the TID of a QoS
+ *	Data frame (0 to 7) and to 0 otherwise; mac80211 counts the frame on
+ *	that TID in the station statistics, and on TID 0 for any other value.
  * @RX_FLAG_RADIOTAP_VHT: VHT radiotap data is present
  */
 enum mac80211_rx_flags {
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87b63cdb..6cb8ce6c04dd7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* selects the per-TID MSDU counter of the station */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

