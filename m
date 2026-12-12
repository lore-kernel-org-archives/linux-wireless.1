Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097301;
	b=omNjiy0AeQWkxKHVRZkFyfH8YHd5W9QayL6Wm2giAXuGm8nyuU6Aqy9Pk/jvzhone84o
	 hoMmFr45pJHbsXDSyu2LhEwih6FKJypIOeErvYcbiV54k0oINlq+0bL/8MDvszqj0aMWh
	 +XuibYks4qt0NXUIeYRkKTb558HtmoiTpF2tESHrFEOY0qhxPPoN1fbFxZDuth1rBktmf
	 +XXMZ18iFulkml243jUk+YjkC1rQweRfuur2jpHm+SSokSretIxfgA+FTyZ1dLqON3pMi
	 +42ngnb3eckn2OQ+PfPXa433qORhTCAFXBBfqvMzxZ9YCh3zFyZ067q8SrQFdIu1tvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IxfSQYmgdgc6qyrzjjMtcUszX+Aq95eIyfu8vHFrVjM=;
	b=Ny6RexjxhGx4Tfo43QJIEIAcIhrJcl5D2xogiLFxNdAdCCNvtRVG6P63uaj0UouVDU99
	 kGeNL+KwW4iDVPD8TH0hfIIcFZLXTLIShDibVUkpvSNwbqCccbWpFz6s40dKxEHBmXHUf
	 Vatu1Z3kwgkOF7SsaGrCttDR71mPel2xc6M6mQyjfWQIMaS4RjG+MzEl8JGTAsPZPxJZG
	 u/SIu1n//+pLhv+AiTnJM+3lDiub87u2d8GMU37l0cXwK5SVnTou4o2mc77uhIz0spI9P
	 SlvuQu0eg3shMTAsxZP+ZRmLHikoTBT27QrYIVK1uJBa0RSkZxj0sJgwV9a1m0wPr9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGxbYqeS;
	arc=none smtp.remote-ip=74.125.227.8
Received: from mail-vs2-f8.google.com (mail-vs2-f8.google.com [74.125.227.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18115606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 17:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18115606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGxbYqeS
Received: by mail-vs2-f8.google.com with SMTP id ada2fe7eead31-773783640d4so350129137.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 09:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097300; x=1797702100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxfSQYmgdgc6qyrzjjMtcUszX+Aq95eIyfu8vHFrVjM=;
        b=oGxbYqeSn5HBQRd8TrtUJao+rA6mNwsUyqfvzHu2Vc9BVn9Z2hSXnT/SznMTffpEXt
         jBfY/P3nThdfmK9mYHtBm7YLO6vKH1gdjsY+yVFaD5kXPiMSx/rAAwzjapovPcx2nAmK
         YPv453r4YzXzEouDkJXdcxZENOwjfmTz9jPNSmhVnytOv1ynldAg5ddG76+KX3WuMa56
         +22BtRHAHvAXCtILEEzvelfXelDmhZ+ku7QsYgMriUbJ5jJpZckDky7P457/X/y7VlF9
         hK7NMGxd+eEwFGyWC5UYie8Bn/O9kUq6gd0AHVvVsrbvIy9suG8sob/K6X7oe6FDOz0B
         0Tlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097300; x=1797702100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxfSQYmgdgc6qyrzjjMtcUszX+Aq95eIyfu8vHFrVjM=;
        b=qVikY1/sTtNEYesyNTgHS+iKm0owowcGd2GZVm/tEqwnswMwk5z4nxQOojzQch6/kx
         8tFvsE3820AIvpBGt+kLPAlUOOpbMgAvWQ1HdjzimzvRPEFzTSng0Uv/wVPeXvQ11y2w
         iSADYl3ow07ama8gqs7zg1AqfMbV691KZEr5/GG5/CnnOq5Dewud35EKHbLYVizb0nQn
         CHZNu4XUTYMMBxVXlx6Q2jId4KCKDwQuajISZdDqLKQBgtAsri3ymE2tU5OsHEXfDM9l
         5N0WdQCnskhokTyKyemhbZfWdzQEe/Wm338GE5xoowA7PeNy0erhYFcwFo6aSP5XQ9m5
         6oig==
X-Gm-Message-State: AB4q+uH3WH8s8TqlfCpaA/z+CkQd7iXxzfEVJhi9b+8SgNs0urvxpo8P
	N1D7ZfCPT0IZtwA1htHKKwS/XZx/5keA1YtlOs+12sD3/4e+/bVjj3Xe+yKaLLrDDaYRqIJw
X-Gm-Gg: AZFdTZdyeWRqHqhf+fe/8kqpDlzrEXmtw+06kipIA3zZEQp677rOvmzFIUMMQuvaOA4
	4LjOn5lxsQEsNucL1fGYam4nXM/LAZWV5gfIKuxY64IMJEfzKdLdyl9bc7n1+TmObyEo8BMEdP0
	A9/y4qaxbqI7Z0ClZz8Gb4wCd2V2Mj1bkG7vKdBCcGFekZhJ4SdzYWh8LmAnQqQ61OM1VR27JjV
	/cnSnIvtC/H1wCt8+SV3Rp4OdYYLw4+L0uMA9GKeNtH509UdOl/3B+iz19OAc+TQ4S6dSoiOJFR
	dhvREAr4RL2vP6TTXLUg4XqI70Apmc7+0WTac8rz4et9BK6kQJMBhuhK90LBwReK0SymzyvuRQ8
	nJ7nYD8spgPZETWMNPVvtTkAmTdQImJwpC4ouX4cGxMj7OomB+HonRp3XQ3Xr/ybkJ5/LY3u9pJ
	xpEMPqlAEAfLmD/K57pU867+PvoRsaNVas30MFOOqfgd3OkcXSrNgWgTy2j0W7LL60VM+xqd/OM
	TWvczmUTzzZGeHTNXYpVdLrsCpy3woKm++IxEtLjBPI8C3eNRjxtizJQFg7uJX4l01hVJEfGDfu
	lby7zAid8YPyXxeZMaMY8r9lmkuuaAN2ctwrBlYguQ3jruwFW43Fe2OuYi/1S6MMXRg5l3yHMlx
	CMcBB95qy5w==
X-Received: by 2002:a05:6102:3f07:b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7db88f37f06mr1889465137.6.1797097299918;
        Sat, 12 Dec 2026 09:41:39 -0800 (PST)
Received: from arch-live ([190.255.250.130])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db917ab65csm321413137.0.2026.12.12.09.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:41:39 -0800 (PST)
From: Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
Subject: [PATCH] wifi: mac80211: check reserved_chanctx before unreserving on CSA abort
Date: Sat, 12 Dec 2026 17:41:24 +0000
Message-ID: <20261212174124.16135-1-914fabian2023914@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In ieee80211_sta_abort_chanswitch(), ieee80211_link_unreserve_chanctx() operates on link->reserved_chanctx, not link->conf->chanctx_conf. Check link->reserved_chanctx directly before attempting to unreserve it.

Additionally, in ieee80211_sta_process_chanswitch(), if channel context reservation fails on an active link that has no reserved_chanctx (e.g. because the reservation was already committed and switch_work or csa_connection_drop_work is pending), return early instead of aborting the channel switch prematurely.

Signed-off-by: Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
---
 net/mac80211/mlme.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 1657346e0..f9a55c028 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -3100,7 +3100,7 @@ ieee80211_sta_abort_chanswitch(struct ieee80211_link_data *link)
 	if (!local->ops->abort_channel_switch)
 		return;
 
-	if (rcu_access_pointer(link->conf->chanctx_conf))
+	if (link->reserved_chanctx)
 		ieee80211_link_unreserve_chanctx(link);
 
 	ieee80211_vif_unblock_queues_csa(sdata);
@@ -3305,6 +3305,15 @@ ieee80211_sta_process_chanswitch(struct ieee80211_link_data *link,
 				 * so we'll get to the check below.
 				 */
 			} else if (res) {
+				/*
+				 * On an active link without a reserved_chanctx,
+				 * either the reservation was already committed
+				 * (waiting for switch_work to set waiting_bcn)
+				 * or csa_connection_drop_work is pending.
+				 */
+				if (rcu_access_pointer(link->conf->chanctx_conf) &&
+				    !link->reserved_chanctx)
+					return;
 				ieee80211_sta_abort_chanswitch(link);
 				return;
 			} else {
-- 
2.56.1

