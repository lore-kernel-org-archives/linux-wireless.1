Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912249;
	b=MGD0A2stajEXwFGwjTTG9Y1jLiYrFxNNYP1f7GPjQlSBhBeIuP/PFGkpeEVSpKVHw89U
	 iMwrInDWtNBWZTomO1juv40CZLj3uke86LX4hJHVeIQVf7k/vKADS8tpOGINMQ3EouauM
	 m1P0OvXe9PnjvjUQGXwvJckmTyEDNxSR0zcBnL4QieWx0l0G2pow9JnVQKO7op6ee9DAq
	 3McNybOlESMxIlA/kqFHYX2GN0MFoueKOFwwviQFN+o5bUT/jSDkrRtAbmqjamF6cZzih
	 EtlcK9vKUJ4JdgtcM7o/zUyMAv47+sqZTPUOl+8PLthgUj1bAmD8lJvsnNu8GWNvbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
	b=hazVrZpFwLexZixb0X8xF7fX8oU0qTIZS/pfeOLNu+JhYdHC0X4tvnwCYy2ApxkjUOBv
	 LN10Ou19SIn+sPGvDAXbBxWq5y6fL74g7p6iOxnd8ERHb/hqpj7sAgZ5v29E+3aek+hfT
	 imMyhoxgzw8J9IQE9NYaFi7dvi/AbwSeJe/fKQ+V+Yhv7VVF70yr21qRnMviclWFyaIge
	 /cl4+vGcrYLuGN/ESWlz34LgReaIyGy/ujSlgoj8BHc+Y6h3naMnu1aTCSIH/d1hfSxrU
	 vRIjaKRTYRAnlJIl1DUUYKCHk7KxEwbQOO0r6Lcbx6x9p9M71YR5VxK1NCFs3ke5vxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PNFauSxa;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6069F606A68D
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6069F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PNFauSxa
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso13055955a12.3
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 16:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912248; x=1796517048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=PNFauSxaKCiuqrEe4FGvDUNofXTMXw927TYnDJKsGIWoLkhbFKEr3unyit+2xg3Dib
         oxI16AwIJOtFdSEOuzPtTbOJH/rOIKMsHgLrgAPb4x8oXogiJQF/z24Yc7R9M6ml5+LA
         jPQt5l8vXQtSyw3JE93rMqyx5nqLCxGmhg2swdUd/MbyGFI9hwwgQD1f8e6qy98dJY8G
         WneXm3Q0Mpt8idOsQv0NQ7Kjf+Rga3ZtFo5UCJcfSrDB+gTMfwxM0CkN4GGa1zwm4xoV
         kav/LOa1J9pAv4H0rTK+yWaksLDfwk9vYK/MoQshMqFSTzMsuMAJk7DsNBUFF8fi0PPL
         uurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912248; x=1796517048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=fysK6EB/uYwi/DOJZMWnwa13zt6WTRyVbEkGEwy5SWCQguVIxv8NgK0bqDLupgvfH7
         lopPx3a4uPUziMCk8QpLf3guVqBgSMrascvXDgzqfbE/nLaOHkTWoKZgSqi8/C+JN+c8
         WvE9WB4myihBjUtA8tMGWZzsWbwsN2c6wb18tei3h3p1XeeHqo1XTt/grW7yqwiWxOxq
         E1jbAQlR+AuJGQgJoh/793BMv47Zoj6AIJcUrOxOFhXKKNz/PKuGmg7zvEyXiekOhl6I
         VrHA4RHri7LHMIddIDtgxT5fppcWUJNrpxtYBHrx/4M7LbkIvvgk7SjnXqy90ij0Bw9I
         gyWQ==
X-Gm-Message-State: APuU4Z9F8x6Y/d8LfTrB+oWeVr1XXDqFyqtQoJ7H/h06mMFjCURLdHHF
	WpZAYmFGsEdG3lIPfSt9O3sGd2SozeJBQICPF4XR+5CE1/T03yF8DwA5Ol+/OCkCHg==
X-Gm-Gg: AZFdTZf86V6BfqofY4DsXWwE+yBGer9/He40ki0K0HGIRcYRGmy51IMasJhdlao3u46
	lJyr8oXktst8+yUL4ZSn7tEWcY+LEeYgV9mxy36NwJdhM3TPiaGq0HZulCYfWDkfUBz+3bm7OlA
	GhPmbKRW0J8gLGsPuL46U/hY0r9f1vCkLTCm/TeT1Um2IQ0fJJ9+NtvUOB29+FA79lZg6ELL4aH
	BV1cWGuCbVKaEq/Yu9A6ca15jeWrX96g/IgUTZjACEj7t397KdfIK41gS9rvLMF+Tw+cfp023A1
	tlDx3RStO+1TV1wTX6/8u7RMNUF0Jm9gi4+Z1BsziXA5czkF6rlOSX2R/6aRh5tQ/xaP2Xy1h40
	oYYDKcQpInrlij/7oEmLgxtRON41dwpYMB7XxpYww5ggSwq/zMERT3N43RRE0PHagqVuUk/5/Z9
	/hkTT+Lfu/IocRv6P9czucv5OJTGN7VojFxN/Sp0PHE4wqWhI+Wz6wlZzEUoNnGFl1P4XIzb1wM
	4rAEHX3y1rKYYg9mploMowevKdN+n2s83vEOEP0DF4vRLIx96qjrLfEcoeG2mZDXt5xtbJ/MQlx
	2CKgJWm7E9V0ldhjpAtht3LEOpgegUTkkpnfwmUufaK7LuTaioY1F82mA1Gz+fFo/Vh5Cc4JQ9p
	a6ZnHVKAdBE43Qf3KmnKhXkM6c2FzPEh7kGYbC9BCLJ73rkGpq2Re9aFQiBtpOEODRtv3HBWxK2
	CiLUNjjyaaKAzeWHGoNFKwxW15cIUVWmAwA4MLzbjmJE5tAa0S56GUY/KiORMHt7EZOX9xCFt05
	6Xt6FRX3dZVy1PXD455qZfgMDkH47nuyW550X4+DC0VC1xU5Jp6rSp4cQ7cfJTKrv9TvutGOfgZ
	mccGtpzw/Hd8
X-Received: by 2002:aa7:c690:0:b0:6b5:9849:e335 with SMTP id 4fb4d7f45d1cf-6ba37c7c3b2mr15831814a12.1.1795912247771;
        Sat, 28 Nov 2026 16:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Sun, 29 Nov 2026 01:30:33 +0100
Message-ID: <20261129003035.214349-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0

