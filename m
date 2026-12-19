Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698406;
	b=0jDQHhyva86D9XO3ohJpSk8uOnyvrQ+VoK8CXEBZDG/zNnxhyAp+dXhyZLghmoGaxG2s
	 aRFTDhWLjsoYFYg/c+H52T9/8xaJMMWFPUSBOT8sWDTcg1KThvxL/qUCa36LYUsBkxR8f
	 NZDV6Z87dAWcGMz4dWr3CTP27DL2/5Gls1YdaFSn44RoFpSKOowAGUDG/hOvD2duviVlR
	 7ChlxoWPeJwCmT0WZJDp5kZ9vgP5UcJuKXxiRALOtOj9HYAkM2wJNmn3616vUF5iy8/wS
	 JWUfJIp++79PHxcIBUR1Shi0RAhv8NRLgdJU+/EwnggKN6+oTj9+0uDk9/HYWwRA1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oawXND7ocKdhM+4JZ6heR2VEXDcr/aF6iNiHawcLn80=;
	b=qr8NMQSxeKZ+TuhljT7PgJH2cLCjtGlRTAPYECJjwQcJwSHzxvzsNg0RKRiaEIyx/TMy
	 PnBYhGV6Sfriy+DMw64YK2qlwgbQ0kKt9S+rSse8WF1Ti0Yeb9d71SW+EbJ0kMePsSXpX
	 2dR9iLQRvERNFcfgzm+xtwBhERSXfm84StM+ccexG0iDACSlN2M/IfMZiO/JzAP756l/P
	 9OtLlMop1/NXaZrFk5X9dvoXHaOedAb2OSXW9aS1UtUDmH1B1o5IuXVaU5P/qEwbgdR2J
	 dh26nWMC3X6HNZLNOXEhDS5KDRVYIzYSUoAmUBljLzmQADT0XGgvC34VyRqmQrCJHRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjAzIYC;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E51606A683
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E51606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTjAzIYC
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f402a5e13bso17068015ad.0
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 08:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698406; x=1798303206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oawXND7ocKdhM+4JZ6heR2VEXDcr/aF6iNiHawcLn80=;
        b=NTjAzIYCTnHJtGR8Oo+vdpD+n6U1bj/yBzn7hmVGwRgzFj2VUh9I6mC/HpARi+UalQ
         qjosPHWBYxKy5FwP1/2HPB6P/fwApy1LRtiVnuZIKl6xi1QcJ3j9Y/665tbDN3+pr+A8
         8hj+YS+a7SRtCbM0aSFaiPFrHcVRAvXWGn6Xu86Cv2by9n8k2E/p6Er5L+Zo49/3CnZm
         KSI8cTGKbXYaQuAfy2ONW3r52LaJ4j3pc2W4s8z2VjoEiglPw2l/17qrsVLGWu5NEgPk
         SgnkQK+vKMyDO2Xh0NDJhklJ0J/e3HoPzQxjJOJ8T4Cc9B6tW0O4OAzBWyT32dKBTGFj
         Zsrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698406; x=1798303206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oawXND7ocKdhM+4JZ6heR2VEXDcr/aF6iNiHawcLn80=;
        b=RNsLutIZWExcmbcjTIV/+JKiF+tkslkCJxpwWf5RBiqCfYEFbvx8S+MnC9V9KDLh0k
         8+NJa8iYxJGAci4TZCTtCIQzuF9i0ef1zNb/PkpE9ALFmwztYaGPacoyb+X64yhf0K0+
         UGbYbcfbvw2ff8NsqOqggnZlVqd98XP+qapNMV1VHzJRm+SuNM7MS7dWuWXBN4nVt6Nw
         a65uwsytphcCZsG070BQSUlGA4xEAU2exdqfDqRL08QCqV/GpydPfVU0ZRwSoPhjXc9g
         xfJrlFaWLqibd7UjL7myTJ+YSMKJpRHJE3MP6guKj6EEawS/QT6qfBrQ+lgyMO0NAR1h
         Lp/g==
X-Gm-Message-State: AB4q+uF/ri02Vi8sddVr6Ao72pTBP/btGXLhYIxOMU43zIB3EpifqE1U
	XAIaPJ8XOXIQK3EEq7k/Rw+Kdz3pFyzYjk4D8tevLHuwnVZyXt+xJyZwM8AoLLAA
X-Gm-Gg: AZFdTZd4vfZUeau2Wnf/Ad0RijrtIf+SYlsT1HcpMBnInA9WYf+cQB9lrzryNBX02uu
	PeuP74kkQSCo+fUoN7vWAo3tZIcaG0Rd2/PAGa0TebArIzx6JLwPRyP1Mriiz0W0TTsYLwJZLjE
	YQ+Ps8Vk+AgSAvX9BZzIURteerBmlNcp30GMQmR0d/AoNSPtbPqG3ucRVI61QhLYWu/kfvwn8tM
	DsUiAkebCe/Pz2kNqq9nxJC+Z80PklLuidvz6Uhh86auyUdZ6PLD4J4A1TVQwg2reX7uLpTMs1u
	rFr9gVsffMZWNjt1K4Cu5XAEYf65JqUywr6HDWm4MUm26E3O2MggkKw6F0qRl297OIkuW8tMAX8
	bE3oGJBZMhJZXg9tlAImVBZ+Hb6qJu+i0xO5zZoTnw+Lf/xzT3Gf2lpPXr7U7Rii2TQsOVi+uo7
	UNm3wV7vZosQyIO+i2FBiA/EZc95xZd8TcRJBtL1pFupi7KRGxt077BgJcuGMZyD4t2Hv1QOPb1
	nY0vcukEUoH7f5GPS5E9egYVkQI0reKT/nFStiNrBTBwv0zIcxfUQpPtiuh8h+kNADeQ2VbX278
	gt0Yl1dJbw7SqiCjIWXYna+aRsGG77ImpfUWLOfJ6AAosrqyO7gzHOlfDFtshdbqoLVe/CYgzAw
	=
X-Received: by 2002:a17:903:244a:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f58f617c46mr19633965ad.2.1797698405739;
        Sat, 19 Dec 2026 08:40:05 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm1723955ad.39.2026.12.19.08.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:05 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless 2/3] wifi: mac80211: skip rejected links in ML reconf response
Date: Sun, 20 Dec 2026 00:39:57 +0800
Message-ID: <5b308898a8fe16acf36b99d4bd7dfb8f04a9e992.1797697005.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697005.git.zong.carry@gmail.com>
References: <cover.1797697005.git.zong.carry@gmail.com>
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

In ieee80211_process_ml_reconf_resp(), the first loop clears rejected
links from sdata->u.mgd.reconf.added_links and the second loop only
allocates links that remain in reconf.added_links.  The third loop,
however, iterates over every link with add_links_data->link[link_id].bss
set without checking reconf.added_links.  When an AP accepts at least
one requested link and rejects another, the third loop visits the
rejected link, finds sdata->link[link_id] NULL, hits WARN_ON(!link),
and disconnects.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, mac80211_hwsim)
by requesting addition of links 1 and 2 via NL80211_CMD_ASSOC_MLO_RECONF
and replying with status=1 for link 1 and status=0 for link 2:

  WARNING: net/mac80211/mlme.c:11120 at ieee80211_process_ml_reconf_resp+0x15fc/0x1e50
  Call Trace:
   ieee80211_sta_rx_queued_frame+0x3c45/0x6a20
   ieee80211_iface_work+0x3a6/0x1080
   cfg80211_wiphy_work+0x30c/0x6c0

Check sdata->u.mgd.reconf.added_links in the third loop as well,
matching the second loop (cfg80211_mlo_reconf_add_done() already
handles releasing the BSS references of skipped links).

Compile-tested on wireless/main (7da4f133091d) with KASAN and -Werror;
the fix itself was not runtime-tested.

Fixes: 36e05b0b8390 ("wifi: mac80211: Support dynamic link addition and removal")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 2ad0173f1f0c..9ee623a07d28 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -11119,7 +11119,7 @@ ieee80211_process_ml_reconf_resp(struct ieee80211_sub_if_data *sdata,
 		struct link_sta_info *link_sta;
 		u64 changed = 0;
 
-		if (!cbss)
+		if (!cbss || !(sdata->u.mgd.reconf.added_links & BIT(link_id)))
 			continue;
 
 		link = sdata_dereference(sdata->link[link_id], sdata);
-- 
2.49.0

