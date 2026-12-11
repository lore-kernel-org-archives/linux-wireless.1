Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951314;
	b=bWf7n7mmvBjvtQ1Ogsa4009ZOgAPd3sgdvMozN6SzIrte0HEIXK6/faNEwBi8iCi7zOJ
	 pgp524nSeNtDLRXIiJATe0AwWjE2GiTTbCHT8SUvPiAgyXjCdIU7VRpPr2JsC2xKqoXpd
	 QbFHSL88Eu5hlasnGvKNOT+IN+HCIqef4qqq2j9NwwYBE1pl3TAiXdmpdPsfMUdB9Z3Yc
	 CZh9ka1wcnlum1lOzPu8/S6wj3X6PEkOTviFYc+Pa8fpTuSCDTKH8JmQDuS4+7n87X8C5
	 EeGEWUq6gJJhc2QXp4IB+dzi+OG4m6urVOa/pcdS75kDxEbcu6wok/aU9tk2gffLUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
	b=Mr1ZGC0ThhX6sUbJZUtoFxQAiTkqF2fJrR/T2VLpOzE2WGC6JkU5LLzeLgyc8Hl01lIo
	 q2gGBFRga43EpeRcZNN6kI4iPhnM4xfucVW5dXkbd8rO1YZdFezulhwQx1BQaP+CwXDgD
	 24kyUo1rX6vXjFy20n/EvtjrrXTo2W1KdR8k3YEKiYYC1MaXEOShAz73MCIOc2P+Rtv7F
	 84O2mBCjk6cj15DHUSmE0wBfrvIAfKEgx3MSG/uIWtXcbP4OrG8n+NIIqDGr3L2BPLup8
	 CeuM/kFhplEuOYAoBhEPPXgoj7WooHmt7kmBsEB7omh1gT7Z9p0ftaPj+NnxJ3Qbnsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1X3yFRt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B19F606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B19F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1X3yFRt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38190551625so507284eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951314; x=1797556114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
        b=T1X3yFRt4cu17LDPOHU9TRnsgblwq1QDB0EGLvK0WiYRPwIH41Ieo74cYoYG3Z/l6S
         erUiSY9Sm5EwuHBa3jbj9BRmFBx3WcQ96JWPUxSDZp7YwKxr9qdGhrHdl0Pl/T+NX2Vg
         DGHYxbn+XGbM5ws5cYxPPtj3lEoBMvbdic8cgyUHJsvPQhnBeZB29yHuNyQ5NogZ5eod
         CA53J38F9PG4YkfMe85wX98ouVHNZnYJ7D70KDdOEpc8KSoPO5Syq2BrQQFO44Ps1VG6
         fq0K3rS4e7Fs4ZQIBfq+ZKflRMksWyrimLizHK+z7CMSY3bZSMEk+MURCsXCNcmUF5kt
         ZFrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951314; x=1797556114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8l6ytQtz4ph6kYG/07YtfSP+R4saJGLAWB7aVC35GcM=;
        b=DaBPFdDCjZCsGVYRQ9GVta7UNgpBSA1zP4K4rfngu/PfSkT8N8omgtdHCWpue0T2vY
         ZhiRBBvS6a4UCTaglq0JHPUycBfpDSxjtuWQNxG+NMc6v6bsSRK7EY6D//6hSp08C+6s
         IVG1NCEo1BkBEawCEutz+wMCBg3CaKktEdR73iSNeKxQGPxmE9KLSScxEc8BOjHzscEU
         OdUupA/k7pMbTesBAZB0luBnRusi0ex5e2ZgJDAYl043eqvGUId/6zfN+nXG2aWSughU
         dVPE5HLCT+05YSkNp8wJTzOlx51eZI7u+ZTABhNDzWXfWHBuX5jpb5SSXYgG6SpXq9y2
         Ucaw==
X-Gm-Message-State: AB4q+uGZ8aIem5ZYz+i8jg3kFJKEyzRzvPM9OQ6iqGAclLOoewH3ovK4
	ZIrS9GjODW/JMWkjxdkwO3MIXbXnV9qUNovkcHfpzFMWxQJUQsGG1NLm
X-Gm-Gg: AZFdTZfbPsowq4a2st5e65LWkL7kM6fYRSC6p4d4iqNN8jS082T+fOTXhHS4KvAE7mA
	W0C07OWBl5y+ZOmzXbabwQRADDLFYWOnjWdpNPlzr0zlLw6yWq90kOFxmdxulq3MKZl26NT8NnB
	/HSu1TaWtLLazVFyJyM/IJGpiVipEz377sRvYa4h7dfgFhAulHGKuu8h53vVgZyOG5zY3Q/w/Gw
	ru5pVal1qYyA8RNHM1A8Pc8fJfqD3IJphNbAB/NNAJyfTGm2HWnnSJvA6Bo/rOIgvJ1g1uzAt94
	lq1WhjhW13VkrXLMoEGQ5tT4k7U7Rnf0Fpt566pG0Gn6p7GWcx2IVAV/6L/dFI82w1W1W9WjoGk
	iXsfDeWerSs/KnTCGC3u/9CoT1gWud8B+RSBlGXRYP6B8ab9rbqG9tepL2yII0VzZR6hEh+yBY1
	Xre4fwNV51+bw6EM4J1iIiMM25m4YsdEaBpsOgSfHbKIfqPOxkfgED/0tC5EhrK3/9m3KwjQZyS
	HIlqNCTYdrJ721lfuKDMdKE5Aiv6ggPjeP0elqWybFknkzK9ce6rrB7hP4ZjcVgU6fPycmy/CyN
	rK/Cez1ioKtISOO8X5solg7eFRClhlCtq4ku
X-Received: by 2002:a05:693c:290e:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389e3652e27mr784551eec.18.1796951313596;
        Thu, 10 Dec 2026 17:08:33 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm193312c88.5.2026.12.10.17.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:08:33 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: restrict AP_VLAN forward-path lookup to owned stations
Date: Thu, 10 Dec 2026 17:08:28 -0800
Message-ID: <20261211010828.2873876-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In ieee80211_netdev_fill_forward_path(), the NL80211_IFTYPE_AP case
already uses sta_info_get() to require exact sdata ownership, whereas
the non-4addr NL80211_IFTYPE_AP_VLAN fallback calls sta_info_get_bss().
That allows an AP_VLAN netdev to resolve a station that belongs to the
parent AP or to another AP_VLAN in the same BSS and install an offloaded
forward path through the wrong virtual interface.

Use sta_info_get() in the NL80211_IFTYPE_AP_VLAN fallback while
preserving the explicit four-address sdata->u.vlan.sta path, matching
the data-TX isolation fix in commit 7f93ca31f7fd ("wifi: mac80211:
prevent AP VLAN tx from other interfaces").

Fixes: d787a3e38f01 ("mac80211: add support for .ndo_fill_forward_path")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 net/mac80211/iface.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 63a371c79..1e0ba8f63 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1045,7 +1045,7 @@ static int ieee80211_netdev_fill_forward_path(struct net_device_path_ctx *ctx,
 			goto out;
 		if (is_multicast_ether_addr(ctx->daddr))
 			goto out;
-		sta = sta_info_get_bss(sdata, ctx->daddr);
+		sta = sta_info_get(sdata, ctx->daddr);
 		break;
 	case NL80211_IFTYPE_AP:
 		if (is_multicast_ether_addr(ctx->daddr))
-- 
2.43.0

