Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592878;
	b=ii8rMN06RvCgHdppfiKRldFPV6cV9MdVpZtxq0YpIk0R1e0tB2PJphanQGTDlbiMoxQP
	 cYaGuhABScsULtEgqmRXXeLPEmMmP/p7qlP8ghE7FzBuhUCB+4vcW9isOqmEzettTTiiC
	 sdRRv/y1NK68zVWkEduejHNv8ibhYvPlCgC+lrZ2iDsKpXUovgr6iygOrr6MKcouSMYPE
	 r2qfUrx3IZUZY0cSpbrDcriW18BgAXlrojuCBCOfTw0v+R5r0yQ9mZugVK1ITE8pVc1nk
	 TK0+RLzofaSS2gTva9QiRpVvsHXR+kIx1QuK+ceP+vIS1ZLB9s3x3OQx/uMNQvf2fbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
	b=A0aC068UmuNoPZJPS7EEiKzrmNTRrWyyna5Yj0aBvbEVQGOPuW6BQGwCJJi6J0VO2I9X
	 +Dh6k7+QbhgeAt/3sh5crrXAEdGMFoKT4e0D2RqB+rNVjsEdoyZ5KUit+OPe5X6aWzZ+l
	 4MWGr8JJaexcDYNVHFa7dnyMBPyS0fPDqByTJZeQYTM8qsqSP964/+n5i8I6AoJKwx69l
	 kIYZfQcGRIwoMgVFXcpGAd7t3LpVPUihnCi8p/nUjl5QP9wsLxd035GYQAwzAALMIll2y
	 PZAlmkZwGVFDljOONcSjr0KFifjTkxv4kIjqp0RHJnX0WP9E4cvtPzfko5W8fsSnlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xUIaneg/";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B98606A324
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B98606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xUIaneg/
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so4032220a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=xUIaneg/HQ0ShUiVrU76ArzC0/P8lt268OBpzDBpKp8fUSZHelSOZ8erbaz1V1z2yE
         wOZ78cBK2LV5ZRUVxSHyTBy+g2G1Ti+jbcT2PXYjkhyM6BLZR8MPzD3Fq0fswmZ7BKQs
         TsN2j4IhXu0Vc0G3HZX07fnZhWkIkn08Xsss30lYa856g15Z1mpmjrgKjSNy+cbIwlWM
         L0TNpuDSPhHHfH3V6+C1/lUimg1rA+R43e14PPXsmdfTZVj+thLMcqTL5uhF+BLK71Ch
         0+jgidxnlDYEI+YA3nnR1FAJmoHoK0YVkfbZcjxTHekcpSIbafO4HQqHWcnNxTNhCXoN
         qQxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=189GBIgYe1ptTTTOwdHkM9QVgHLarmlYbnZ1jMMGuEoC1O3VK0erhfJQmbH+lV+t24
         ywAh7vrN6Lyz/y0j5i7CApvWYB3ojffhPG0V0jKvax1uHdsjHHcHJCJbglc/Jfa2YMEZ
         wIqe37uCAX1t5SnHBzd2nhCqXYJXQC+uLbPxhwf1ymRbrgint64455gNAMA4d5oOAHzs
         IiLydGYtqTDP2DdaYf+9mmXUEVmTI2D9XmyyNtAl81e2ZlLye1EufL5a1IZdD/p/xiiv
         KTwqOtEFCAYknc8AcTOC96RQMw7n+8LAew9vMN1uRk370Op341SouROJTwWZyjY5mQp+
         4BpQ==
X-Gm-Message-State: AB4q+uHANDMqcXO5llDeuWzsiqNO7LbzCpnjImcisQkyEI/F/PdKSGrJ
	xhfkMt7zKAWMLPgELsnvfrqdlUw96JRbWGTBVoyv2Vl85vOim5lwmJuY7FY5VJJ0XA==
X-Gm-Gg: AZFdTZd62Zy/b4upBSISBH/168RcL1lq7ItXmm7th2sbn5HqDRmrMC4vr0uqPoGYZpI
	B6jOb5ntwO4AacAMg2DEJ8JSdqdcIAMvah45WoDnzp19JxTeLYpaXK9FQiztxbCLRGOc80xUsAT
	JfVwAN/vCbyB60U1XsaVTUi2j0wK0R3kDxstfpKoilkbjiShaj9YSgRoTO/yo799TU9ZkMJ2Vqz
	LI448rv0x2p4HuNA9RH5owI/EHDpXnWSW6vnF6n3jJcqk2ESpontwnxwVJB0vlqE0V8CX5Mnijo
	NGV/3h+kUGBOSOx8SiNA8MkpBQ7V1yklawre4y6cWBJ6YonEIpDLu1ZSMf005fy5gvgqDx2mClB
	+EmXgSjndzzOhNYbZA9onJrCGMCjsCaX6khin7gU2NMGeZT9aI1iHYj4KXD4C5a8p5gdyqVXNhc
	9oPYUGer85apb0ALj60/LMlFyIJc5lYz5fWBVaN22Sbdon/u8wb+I2BjcDhOLCDRKpM7AE7E9UC
	566gvhHoySDxpYlb+M8xKGo3cFeMkh4Oc8oONSeEvfpIZrKFCcBeVswjg7qILNYecaeS46l6tfa
	gZsC8rqGdukYcli78PYng/1kEBU77KFefaLPPrM6jvlj2BD93nT3mOT+FUJAYDgGQhfbbzhalrQ
	YqxyGSQR+X8dxcTdVbEsyA10/8VzW1JJmw3liYr13LZGXWphkKbWxng8pFcHqDRdfRD7NJIRhxX
	3uukXwIwz3R2BrxSUP1rBa5zpfLJCGu6d2/7DbVjnvgCsG7l+1xDArTq7aRiuVUloaVykoeZH5p
	z8HszJLFu8uw+dRTypq/N+h6qNgVqE6th2Fm/a5KI/l57PZutWpoE+NxBt/uxi7SImVwNKKDxVh
	BKVI8XYGcq49p29VjnZrF4vAtmrllsqYIueKFuXceTc=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bc9c465f10mr5163807a12.3.1796592876245;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sun,  6 Dec 2026 22:34:26 +0100
Message-ID: <20261206213433.2093409-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends at a low rate is charged a fraction of its airtime.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Found by the hosted Sashiko review of v1.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New. The GSO estimate of v1 1/4 wrapped here.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0

