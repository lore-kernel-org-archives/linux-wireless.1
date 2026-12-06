Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592880;
	b=g3Z3O6m4jqSBUtfJQI2Y3Qw5B3qxMXrmBPzQyU4m9EG2wyyBXMWUoA9KF4G4r+gPMaGl
	 ikrcVaQN+guyILMEg0Dx85BZ1sKRLbxJIbuG65avx3WMrUn63BeKWq2X3kJV8DHRYFHpg
	 w7m40oGjiy1Om4xMnqsBtXgXjW2rn2SJG5bDFU4fyjq7HdpbCuB45j8I9G1zJLi9nTTyM
	 Z8gGKpt0Tc0PyIE+qhpXMbhD+t2tYJS0kGILgTbdmmWNoGWNsq8m1Sv1g3jbisufU80p2
	 ytspIoCxce/AcI07bkjlRsSJZ+R9tnitmgX7vDNgo/bDk+x9c3zhbgYIfsGzCDTpQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
	b=cndr/qd0WFQ6AQtAvAR/6WbuKXFTn92d+d3pNsqBqmdB/ZG6o5BiAX5IfhIDmQuoJSjJ
	 MALcJPRtqJS3yF6qgQXG6MZI3WT0nBdEq8OhirlE2LwyND1eqzPlu2eqadzQYYPg98STZ
	 VgZ5g2TJ4gOIRDf8DdbMxDNCAtiASrqOjI8j5KZdXNoFaoNOnxHxmoeaust5w3afc4dG8
	 wLwfugC62Afvw4luBL6d7TLP4avetj1p7StSphrriUYEiKiuNqCvEZcFY3UAFCM4Wvs/4
	 dUFLS722kKWcpMguf2PVHlHzXU8dBLJtkkUd3a5/Ax1fPKFvK6KnHBRYy9Hxmzzd6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b0YOueQ+;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28B8606A33B
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28B8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b0YOueQ+
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2883780a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592878; x=1797197678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=b0YOueQ+MlSWiZWh56zNNMTfbEBG5+aLyOltrzFKSvGaeJ0sD0ixWYt7MMbofsPODf
         FOR4XoXmrhO4TrXpFTlnCl7w4yjHcA/Z4XgvlyPncSQG4mfjH/Fcu3vAAsqPY4uDZ0Fo
         KImRIWZrloT4Ixjh2GBYGYvbhY/JzWjQRAkipNzXeETPWifNMmh0DDismPxJIORGPArI
         DmZ6LJgpC0/CIOBFsz3QjmnoWvepVG3u86LWthpYrUje6tZs4a7bxUz6d8H0dQz2d5X8
         wt+VLMUduoI5QP/I3QbNfoajXAEejBIw1Wz4BsDYKIxNq5ECpEpMDeCmecE5dl73xQDY
         RMig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592878; x=1797197678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=ToArWoAf9dfSgziQIoNADFVAbsF59zmUgqFgQ89gVeqmWnCkKSZ0y1lwJdz1+VuY6y
         V8X1UE/y5XfT8zS21NEOHTbqrCEtF/u9cGx2dTerlVPm/4baDH8O7AFDidp77Ydr/QhV
         pZyLR4SdM0pTrm3C50X9m9pJaiaiNsOAeQOvf5D2GcbY/geeMmgZFuZOJOe9z3Gk7Gy8
         tQkJ7mp5DKnJYz3iqPfRpPmsZGKO7Dwzu2/H0uFDFnKKgZ8BncbMZmQxoEVaeph3x90J
         UJNDKBaELkRIlaWEjfcaiwxk/LbcGDP/C/EGk0uGRKqtioCkqoUkiCCI59GktBFyMF30
         HdKA==
X-Gm-Message-State: AB4q+uFOGQ0Xl7c1KHtRPQWBJigdXLvsN9MZG0jFrM1xQyQbP7pSnhli
	sR9U5aANI57BaCz64HUx2QTT2BoZsdOu3Nk+MlbbdgIsxg5GP4S/jNrPcOdjyR6sEg==
X-Gm-Gg: AZFdTZeUTDG5yt//DNv1B0xMtOM7z1Du6n/SHZW6VHjuBzELz5GnwAuUhTomQLJRRNY
	mI2GbHu0RWicTi6/hnFkMaoC54OvAF9izJbMj2wIpK83v70A77/AfzaS73/AE9GYnGUnGGgzs6J
	27wJ0LqIGv4g1pw3XUR65LCdxgoV6CHNfh3lUF0xFtKc1mIe4ezICDDL7wN9Rw21Fkz0hfssVXO
	dI6Lg3B+0/8tDi0QXttA2lyLh8cbLl6rY1YA9uEor46s332fpten4NDduGAcI15x/tY8AtWuCmL
	9tNxF2QkSTt+/3owU7i61ty3tyr7pDwWXzFwU8fE2c1iPrMDahwFQ3wiN14kiQq1NyMmT83h7IB
	eazX2pffxK88+1H/rXGFMTNCvrpgRQkZq2meC2OIuEBm3MbuQjvIRadaatUn+FQca0obD0f5sOF
	7vssZg+GF2tDX3YBdSQWyuAVMQO16D58W4ZiGSQe3KGuwVy+uFUbmelTyGiXCTNyHWXDPCpMHlI
	OyMZBpl9zgozXiaPdoBAjcupgH1L07yUywi8ppBivwCXJWXgq0TqspBRjdbmFcQZBBTgtk9Yprh
	E0garMqaHt+oZR27ZyvxlyuXM5wS3gUwKgX9XAeXlnkWoTUr3MGlx2fpYr1+aXadUQK9McPh/NL
	5YVzp2jYETv7kcitimtx1+/O5wa5Wqn87DSe1t+QinMsskLYj9GmRMhp6g8/B56win7cmNjNcG4
	Cy7nymUsoYY76n57POvqf6NecT63Nk8UZWUx9kUtZ2HFP3qZX71NbVrHn0RYwJHdzGp5l4Sie8F
	AHSICBSrtByixvqSdfKn55IvGahEQYMD/7jQuV1qJHeFEywCQkR0A7VnNnj0rxVrdvy1B+qmH+1
	wen+76Wrb/7jDiuVsjLAC33WWmGExtBxILugRBtBFvZ8PnENqYetT8+b99KERndQ
X-Received: by 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6bcc2142432mr4099455a12.30.1796592878270;
        Sun, 06 Dec 2026 13:34:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:37 -0800 (PST)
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
Subject: [PATCH wireless-next v3 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sun,  6 Dec 2026 22:34:28 +0100
Message-ID: <20261206213433.2093409-4-julius@bairaktaris.de>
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ba16096fea3a6 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0

