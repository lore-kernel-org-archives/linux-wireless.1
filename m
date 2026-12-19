Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639565;
	b=sRHk9J4YAVsyxnybNHJK3a6b8J4OW4P8RbAkDnPj4Mmbty0xaza0/q8Ol9sNEq/CuhUd
	 q3xiXE39Du8apUSPqrcudWsCkeuyv/KfTeA0v7XV5bdamtFzt8sjzl6Y+QWF3UHMmqXvK
	 erQwUKb4fOxVXE3+3T9BuO38Dxt1UJS7TkFSDg4V6xChgSfJPxfslM7VDlWtpthrjVVYn
	 WTP6a8T3wXaMRtWZ3jHMZ06eNSPYCQOfMC0iEWpMl343E9bWB2jhZ9VwdO9q7r8YQ5TH4
	 Ym5h66LYANMMi8JMbdTb8TE7kmkannhERsAjWvceOEF2QprzdzYYHHPwneio+EzrhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
	b=JXF63a2OOWUBy7Co1EeomBPYeYiPnth/GzZGeNGSdPiLcATYhuMubf1iKIwL4lbY5Wlw
	 xPTtfyXAX6uLi2X1NOqHiPXqF0zXwfz2w33/bwgyYygyYbtMJEoaJtSyBUlcmBu6rv4Hx
	 QMUA27VdmD2JwI+ME72WRVdjJIlM5eVSQYZh3PGUhpfCsa0be04+kkXautOGagXkq/yOD
	 LU4nBrm35KcYOFMJX+O0lLQHEpvdbpsOA1DCOeKo5mujvMFlso7YF+25tgJFga9indgKq
	 RGS1a2nG/CxNMKJP1IZU6KMJvU6wA4r1R9WR7yLFTJhIyLhIEBi0xUvsYMaAexfJz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U10pWttN;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59EE606A6A5
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59EE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U10pWttN
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso282200366b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639563; x=1798244363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=U10pWttNS3NDogRvKqQYr2GxfZ/KQzTvpxvquKJnqfK0ilJC4+mlcpcoOMEbYS/1ez
         J4zHMNG6SZuulBPrrzMGQ7zr+0uFu8nFaDpa00Arer+rm1IACuWY67Ug7+v3CV5WoHw8
         mDDJuPHmIX/AgNLCgxEGxfmrrAWxsB4+sEE8JoUzlFSPK8BhL2zK34D94j4fcsrNbbml
         K5TftlC1ripUaIbEN5Nno3x29kM0811UBLyIxwhOGEAboG55ZJHvUYmwcwhuJJdNOxcK
         0ApIPLqdwAhug0iMs8tzfzMmhOXuczLNNfALqjWfM1sxPg/zz7eQIsPfak+S7a/nAH/u
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639563; x=1798244363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=g2BrIpmDn4J0oaByLJk6v4FeM57iukn6M85cK3Sjxhbqw3aSZZBqAdGlBdI6nSVRmn
         JS6yQQ1wbfOWANnHqd2VB6r248ApIwKiPNNM4eWWRXzmCWDTXZFvJJT5N1tZe2r61inG
         NOwg0/EcI6UCcYml60zOPPm9PFzn9QfY0sQSK2TwvDcvvT72FYld7GTpmDnTG9vs+gCQ
         xkzS9jJEYKLJnjtJtAOC3CliQzeu3iVKJB3njGCr3GMowSWppM+lJG8MkcTIZcOUR7qR
         xDlB/29a05lL2ot09c1CJTv86Z/+z0rGP8QZe4HU12M7mLfYIXSrPqAoU4KloFOjXoDt
         pjOw==
X-Gm-Message-State: AB4q+uHrDFKMYMGXdhZgtkzImYP4ii11SZhT+F/6EcjO6hOFC7eKikxj
	BVbkzlb0YQc0qX64e7DEAtZXmCRA8h5xVk7Kpp4NfwgUVXeF3xyj6ldyq3aWUY1sVQ==
X-Gm-Gg: AZFdTZfEsbjYGtSaFUbK9QhkRu5RkPTDQWPBpYQOUeKgc/5VZp+UkFSa0vlY219NOsh
	eIhqedLa0VVIyQmWcfXR0m2Ba3joBb8wZex6RCVnIP8+U2AKt2V3J12T+vKKjrD4prIHfDjsQ92
	rtuqEw77e/zKGBDCJ9tgBzPZbNst+PNwK8IkljyK8pfcV1oOVcYl3X6OHHN7sOze28d7VnwKtBR
	/fPnt9MlujJHwSQ45vLBtWEnRGUItZ8WSKvNmhTlvZwLHqpiaQJd6xdjHHeAbwqKzS4V4LHa5FD
	lujAyDf1dgG9bqiiBuvnnrQqmjrNjbTK5iVxwnT5Deyhj5l4SbkoWlOFL/lm4m5PmXuvbrzsjC4
	yHMiO9aZs0ycBAPr0QUWE32xaTDhG760UHT4kP0kwCE/DVsEt1tw7yXoalTicmL4fFO7emyoRUD
	szvqWac+eCsLHzMBo/YLk+qIqCyffzDq0UtkH3MDDJUVn2jNJ0AsLoxvZaoaIPzX1W9Pqd5rcbc
	nGf+eU93Y6xA3prve+UACVXKYpqVTyBX/M5K2ySD+2blu5vZ3TU7bpCFxmEyuAAY9iSnReuprQg
	5aLM85s4QvsBDAyixuq6pFdS0qlpXuhEz5YVhFFnr0jpJKIjyhDpWeeq823PVq+28XKZYnBuW89
	+T2Dv9XQ9A3KQQU13cGD5o1e8FmrKrBcJNm9GtxgXE/JpDVlekGhlvuOnuh3m6ZRJT3Hh7no/Bw
	Vamxbr6CfZfCwHmsYHPmbrk6bmse2n0z6gEfnFpzv3X20t2RlKnsS8W8rgr/GmFKreoQ1sJ/RXg
	X3dBWWeSx4NXKkYTQVjbiKZ41epevJfgliFvdo6tX7F68LEa49N+9TEvLFOTC/xj6F087wI9ByV
	kjFACttU64i+KfsUE6rR7bAZu4aDYfoloA==
X-Received: by 2002:a17:907:3e0b:b0:c56:79cf:1b11 with SMTP id a640c23a62f3a-c59913be7abmr105446566b.9.1797639562746;
        Fri, 18 Dec 2026 16:19:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:21 -0800 (PST)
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
Subject: [PATCH wireless-next v4 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sat, 19 Dec 2026 01:19:09 +0100
Message-ID: <20261219001911.4120896-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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
seqno_idx from skb->priority on the 802.3 path, so a driver passes the
TID in the field the native path fills, and document that for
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
 net/mac80211/rx.c      | 5 +++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index b4af72708ef0a..5d50c396bb7ed 100644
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
index fb65a87b63cdb..f639b4b7159ee 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,11 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/*
+	 * The driver puts the TID into skb->priority, as ieee80211_parse_qos()
+	 * does on the native path; the MSDU count of the station is per TID.
+	 */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

