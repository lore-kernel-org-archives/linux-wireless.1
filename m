Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639556;
	b=UxHAZbuVUjqIKwUfGHIQvJDkYepF9Fk8nG+eXHiuHHYsB4djxyRaatI8Jr3FCk5MjyI/
	 XxPX+NQ6y9Z2yelqWNppw5j2hLiHz93zEeqWUe7UztLfQL+8+KhA4TZ0vdo0rvqs0BlHw
	 J0RZfcjQEEzvq9GYrpPpBUuorutor7X+4DexqZaM+SFkynG0pNlam41F9uRZzmPeVXEby
	 OpAMjpPs9ueP9byCKl16U58BcYeZWGFDJK5wfAqAiCS2muHIz807Iwyx11GSf2DhW7I0k
	 8s7Juc+jp5rETdbIGY7OwHpOeuyDMLWhUSDducioqxVQoiJQyWqBsxHz+ssjnLlRymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
	b=HOHJLYYaM9XiAYHe0sU9WFwLacA49lQsmdN9GCAN0kUi7z72TC8yQDQ+3Pt5NvzZ5k84
	 Hc1b3gCm2eb077E3aCN42NQEChRbg8ifvkj4KmUlPWGdl5RKMxNICIVjnKHC/L+Gc+e5h
	 jN6HeY/uPJIZpl5TPs8o2aRveCMjgSQk3pEluClolMAHCs1gfHrsw2OBKhpw+2LOnOiiy
	 7lqp8etRIZe4pgMy9m8ya6aibfVYRg6JNLKtbY5yHzyDZIu4upGy3tnNc0rzvJy0Psaak
	 v9lY1jQgm3hJA8GIlZQjpYFBJVfsa1cG3tmPAxtlNv88bCRaPRoARPytLDwzcdyqfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lC7n025F;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4729E606A337
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4729E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lC7n025F
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1833578a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639555; x=1798244355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=lC7n025FA8hgSvcNRXAcVwU1biuwhBaNFACC2O8m8sURdXca4B7NF/Daix8JDdWaUB
         EbPBtNYTnQlaRPc3vwrBLtxVe3b21l3Lruaq3QlvmfaYePvSPqI3vmr5/OlWKCIsKIVJ
         MX2UikLSSe+dtB9HeKiBh1g02DmeSisdyZ4iwZTejjFqilNPWuGcOJao/22aRGNF5aQT
         O8O0yR4uR3YadubaZ9TP3hEqqjyS+oCEDAZOYMw3pTBv63oNeWOk/wdjsFtx2L2kYu/1
         pLlG55DDSnOHavrVz53XfZ1BVpw1hXC3kefUgDsDU7smn7FeGgWUoXDK6a20MO0biH4U
         aAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639555; x=1798244355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=AlLFGLbiUuj3Wvcio1woYUBy6NvSJx1LIC8wHhXZUc3UxjT5mPbi89tN+espBXD+4u
         cL3/AsaIcd3/Qm8kc3OgONmR7VLYksd/L6g+O2GK+/UnNMoQ4pD0YLfHqddAVnQTcFuc
         ZVrIEFmHIWHLqS/ENFYvNHsA6CV+zHvlBMxJhwqf41Uq3PzB4pTR3lQUZ/PklJPgJbLr
         mhB6Q+zlnDwulM54BDtVLKmtsW9Z4bb1xV2wa6qiU3F+MwgLSjC6CD+ztr70TyKlQXeq
         GmtCHop+4YoandQbdxqOwO4goLylxsiFEc2+tXjU9UcNwvrpg9zvXv9jzVd5dUywA1+4
         IV2A==
X-Gm-Message-State: AB4q+uFBGc5iiOUutMNC3NYuEXvw2H4Tf30GwHS1bMyKoNFyBpMcnNae
	jjm+O0Sj6IbMolTRmVLxKzj+oLYMiuRygMGziKaq9280pJHquSTTEfxnm0YM4oTlDA==
X-Gm-Gg: AZFdTZfdziJrCiQEBhSif6dortqeJj96GmMsRResYOdQemg9iTMUglbkO+HVpM1pEb1
	c12nAG/sFJ3Q0M3k+K99MAB8OxKGOtPdrC52vI4IuDDsQ3XN1O+YVTb1rP4Lr6VSPC1FJSKMvs8
	RKCKgFO/+lQ51nFQK8gIkKR+m/Th7CR6eq+Q3d+2cOBEg52eRWxql+zq44HAf3q9k0RzyS7Z0PX
	Y7QvjRtLCGeXaFElA/PtLoruCmdOUcKn2guwUe3fCSC3fNbtVm4rtN1XR1pB366y/1oF4Zu340w
	jLnJlc89z8XFoEDelibhWBkeA4zRqYy9jQWKkjczz7C5BhhQdBEdm1V9FYtK68s44sjG4okrT/k
	mvQatMlCe6OmurVdj9hI0pDxWTS7+KJFiDX6+0zSSaHA/hS9VIsW2isytjEKfdUjFqCngod32Ev
	AN/bv73ff23fkIl3bcMG8mtD0TFZfkT4brvAVpiIP3D3vitIV03iMsQfwBSL+xKXNB0c/wq3jgK
	7sIAqI7RTR67xRrK75CfxOMV7rkD+jjuLF3CSDqF0zc8MZXesi6uXskQE8N73PgGG+GLFlq9zFC
	B/Pqs0gkG8j/mvOXr9vc31W37uYIfI2CKmMumyuPMiC4RzmYpR3sty553XsEKS3XxCseKLS8Mom
	7DjK4o/FYI3gHtPspQFSl6WxC9f7t9qM0e1jkP89osLffHmF+q2OQLqS8gqi8APhZaqea8tS6KS
	/tEz+WuP5f1NvbcK4RLKo6+9VXw3C9ATFvhmN8LOqXhj4w0P25y/aizb1OOYb385UYpYPlql48s
	D1QT3eJBhbkBenBk1jVQ6kmL+oi+TmEvGnaPkYGAeuWz51LMKL+hAUbVxJjbJHxrwRWA09R2Dq9
	/M3twc5U6N03EILyKm45zjreU89xjQ8QMA==
X-Received: by 2002:a05:6402:ce4b:b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6cdb8a5a66dmr634457a12.20.1797639554674;
        Fri, 18 Dec 2026 16:19:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:13 -0800 (PST)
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
Subject: [PATCH wireless-next v4 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sat, 19 Dec 2026 01:19:04 +0100
Message-ID: <20261219001911.4120896-2-julius@bairaktaris.de>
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
v4:
- No change.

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

