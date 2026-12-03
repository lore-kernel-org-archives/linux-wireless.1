Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287550;
	b=hQXy5iRAI8vNRvSzkmLkcm4027SuhZymVPhb6nyyv2j6jJOK1qx7ssU6UVehCgW0i4D1
	 bq4+BiUInU8D2ZdvXUD9bUiGfVE4wYCFGRA10y0VlXQrE4uzxlKNZL3HP275eNoleWVOs
	 zBTWOZMbHFrZcByNvRkb62Py2+uPj8I6HK9SRwf5kpkq0/BYJStqI1/JljEob1LoRXRp2
	 /JVBiE1z7Qg6wwBkEqK1lFJX4lWwOZu7pL61F2NPAMMUtUsjy+uJXxHOPab+E6Ma5UjQa
	 HKAjEsT4hTWTps9lgW4YBQfvatY8pmGQXqnynvUHiBZbVLnUKjhJ654HqGXntd07zvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xg3QQVHK6UM6dQBRRd+QWlj/1Zy6aDg+f0ShvJtliRA=;
	b=VhP6uuv5kRM2+R6J/Pe5B4oirf5T8znYUbYAWa6/idIkxi3PLkH3rVS5JvyrQu96mVEa
	 ay87MjWFILOCxGrWGD/glSdXExCyjkt8WjxzYX4hUD8Da6I/xbeuu4obAPT5wuFOsqLpv
	 fqSH7X4KRN73xR520Lp2iLupkiATuHnLPzGS9zPFy2JCULpbpF9TvAG38mW6hV7npwGaV
	 q9c7O32QYWpzIz5JhRd+NZypwdHsJBa9buEVxLjlakzViOeHztDSw1g+C8sfx+yt9M9eE
	 Dwpf6uu0tvdWAIPOVWBz8zePpqiA77u38Un6c3v9l+FKKlqj7gcuDM/WeLD+gX34i6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPaaQDZ+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEAA606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 08:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPaaQDZ+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso233878eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 00:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287549; x=1796892349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xg3QQVHK6UM6dQBRRd+QWlj/1Zy6aDg+f0ShvJtliRA=;
        b=xPaaQDZ+XcTNpnCpl6mNOKPu0Pz84Ph9yRhzy7vTeAdDaIGVDKwMv86AUwDMNNgAn0
         phUwoPBHTUXCHBqWaSKISgVq7eism/L3dkPxDP9BoE1b+Zvrx9KfrxsRXeehx28CrsDA
         wTcxFeTz9KwZf5ncMhlCZ3fjaKlhfW4mkRmOR3J57ZfHiV9bZTzLwYU/QyRvu33LXtzf
         nqcjZLSNaXVv4weDx9g2zXLF5S4kJe0zh4SgbELKN/pcaG7BKZFvNJjhCTuTVhasHsgd
         BHglGtyjtLIJeOK3pLHZZoVtT2tnA0VDGAVpV4WjonFL7TFMwigI6KU22wOJIkf2TPfj
         Kt2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287549; x=1796892349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg3QQVHK6UM6dQBRRd+QWlj/1Zy6aDg+f0ShvJtliRA=;
        b=MAD5ajrVT2t8FHHOjNqHo2Xs5ujXsJ7YQugdyyJ2wTRP381xtjApHqcVdzftKqTWIA
         katBEwuh+TQmbFd6ZRKw5o2j0GlGSPqqu2Ob0MpnaQUmWEyiwjHdFWnJnLaB4tXreyo1
         uNWhFoy4Uk5Zp+geZsC3DHZDbGbnke0l2Bgi1HfRKTQ6lPZoA0Dk7MLn6qyoYZMkR1PK
         cNdRnPAzZWLK0miQxtkeGGWo5RODt8Yol++4GGaPM2dY6RBsOUgZsTIUihVrDynNerX/
         zROfgybdDXI/Qu3OENSbWAb1THybnuL5j3ouHkhlT4zLkWmuUVD7o6OAyCcNP2gTM/PQ
         GxiA==
X-Gm-Message-State: APuU4Z/A1LDBTJN9bzN8BHaGano9ZK2TmTrZAvqYdeJbjDujfmSy14wo
	BiopuyT0pjU6KxiYvtySxRUHB1cEkjDmcopwVvXQ6Mbs+/FRrxYDkHo5ryxCGA==
X-Gm-Gg: AZFdTZfefsCQMfrJTGOu/CFMUdLLvwhMEaPzTf7sEQcHljwlJzW+uEmH84i90XaNj/r
	9/b49RIDXhLXmcBRVfh0nyFS9Og+93gggPd58UV2dTZQ5xMx3s8mIntyC3E6CIvnEzMi+xfFVGK
	iNvWs+5z6WS8Tx5Y5CaOEqkBinJheHn6fs3HQTKkqva+/PROyMIu5w/yobsoP9xMcRUiTl/nv3v
	SoL1GRNT/BNuIfGIs0JnSRpqjM46yAWia+UgfAbovIPe+kOoR85tRJL7OPXniAdVCkI5QlOCIrf
	iZJQUtK06zol+TY2og+lXGvsz5aZfmijUo1uqGm8DjFAwVcYXCoukn16MW/qjrI78vrAZIUMMwc
	Pqd0P6deETV8/Bv0yRsufrWKHQwH6ilWP2zHNFrWVpZg+pATn8uyIfjNBrTrCSg+xDsLnMgR6VZ
	Ub4VpH5lCx+6yDfTzPKIlISh+24KU1SdK7EYpwuN7p1DwRQRuWxHbu8Nsfxu8NtZuhYe3MbkOJ2
	tHdmjhkgSsm9Hv4klUrffre4uLPn+wAV9rr5S5MCa61tuq2ucphsNuieioN76vkcK4fZXk+VIRk
	OTtd9/UWV5U/yyGocqqk4bp5S3zR1ESvELDikdN7luWM39Ub8ZFB/g==
X-Received: by 2002:a05:7301:6093:b0:387:4726:abb3 with SMTP id 5a478bee46e88-3874726b09amr756057eec.29.1796287548534;
        Thu, 03 Dec 2026 00:45:48 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm139349513eec.26.2026.12.03.00.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:45:48 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: don't pass monitor-only frames to the RX handlers
Date: Thu,  3 Dec 2026 16:45:44 +0800
Message-Id: <20261203084544.1180238-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

should_drop_frame() marks frames that only monitor interfaces should
see. With two or more monitors on the channel, ieee80211_rx_monitor()
gives them a copy and returns the original skb to the RX handlers.
It also returns the original skb when monitors exist but none is on the
frame's channel.

Frames with a bad FCS or with RX_FLAG_ONLY_MONITOR then get normal RX
processing. mt76, for example, sets RX_FLAG_ONLY_MONITOR on frames that
fail its PN or MIC check. These frames also carry RX_FLAG_DECRYPTED and
RX_FLAG_IV_STRIPPED, so the RX handlers accept them as decrypted.

Free the original skb in these cases, as is done without a monitor.

Noticed during an LLM-assisted code review. Reproduced in a userspace
harness. Not tested on hardware.

Fixes: 127f60bfa98f ("mac80211: rewrite monitor mode delivery logic")
Fixes: f92e0cf19ae0 ("wifi: mac80211: filter on monitor interfaces based on configured channel")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 net/mac80211/rx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd17691..650024af4cb6 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -959,6 +959,11 @@ ieee80211_rx_monitor(struct ieee80211_local *local, struct sk_buff *origskb,
 	if (!origskb)
 		return NULL;
 
+	if (only_monitor) {
+		dev_kfree_skb(origskb);
+		return NULL;
+	}
+
 	return ieee80211_clean_skb(origskb, present_fcs_len, rtap_space);
 }
 
-- 
2.34.1

