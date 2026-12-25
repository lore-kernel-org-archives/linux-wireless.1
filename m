Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186936;
	b=yhMwYYO/B6g633mQjAeqmSg5IzE1WcM+szadhGrL8vYi8p0S1k/GJjPAS1QVxqETnBg8
	 HuNYwPe0mMlz5KgzLm1juLmp0c3rHF2f45wcxzsotFMmldt7CDPyOmqr4diD69Kq10aXr
	 tjX8cq/lc65/v1KWIlKwnQSWf8f+QrhkkcpPgF4DfmP5UfCpjQnn40lSauDR5+O6BrDA1
	 hwTKgIKKU8IrYagWOBEm+Q3ZXw1qywCVrvigilszcfOe1dlIYJZFw5FQVHXWSABGDRZUV
	 yJLZAKy3GlZg1rTw3HPk3OKvzSVeaZPjJgN53YJNAKya5OV54LTHcynwkggbahyM8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
	b=FoaKyvXeA2E5K1Cw4NO4fPVLahgXLRS9lFj7VaNRqW6KUDXPYsSZLjsa3cK5ruXTDJIC
	 KSTUv5l5fTpfaoJJVP1sX1YabKnw8b629yHDMPFszYIcjMTefT8rf7UtmLRGkwZse/pnQ
	 vx7z+dYoZluo1OzAbgqB9P0AtBMpIm4IaGh+2v3+gj7ipPXLCHjAtNbPk4rHuLPA1s9nc
	 u/g2mwh9JNBWn2Ww2KEJWcX2cIcqsAyHxB4/6pwnM9jWlEcinMJ3XzuQ0M3rRIywFJphy
	 YfLEWWa9y27Zci0rYFWnjSSRwSGvwAEs58eWLVWWIwR+HgZDAGvVSiT7jqSk6ouCGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgRDoduq;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2659B606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 08:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2659B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgRDoduq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f71d900664so30676175ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 00:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186934; x=1798791734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
        b=mgRDoduqXBy6VSRf+p+oaXr/5aLszHXDU1QO3v1uNoLpDiiEfcryph4oQD78jihCUV
         c4o2dulJ/0+1p9d/+AsSZmhnPehwGtMoazRKcHVHYpwrlhIkWDQAa3q5gIOKRe2tMCYP
         awJJyfBtiGAphPprVNlcu6AKyA6iXuX/25P00neEI69z0NVoj9y8NFNyGNrMFeVVtYm5
         yF2b9NGG3hGXyjksya0B6N6bSHKSxgLwTMbP4RqeR2X7pjtAMY/95e4gUgUHspbAGOfa
         zhNQGqxdpwfXE/fumJv1qJ+OnQYg63A5hZyTivSNOz5I40cKl2N4NkUXrQLBR3kLGC2B
         PZ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186934; x=1798791734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
        b=coa+cyMkk4xFS7kFTfSgqXDeDy9pVVPh3E29NEDHRSJ6Mt6lOxePBrgGiD2qX7J2nB
         rzUOumDcySlbUsHeTwi3PZomFtAbMwA2DzB7vZ0BoGIEBqpDOc2BjfiJ9rRk0UNPpY3u
         Tum9b6lth3yLaR6nSmTXpJJM+WEKHBEqmJNAWW5653xT/U3ilWy7aLgn+W2Zq45gssdO
         I5/K+IIt8G/ZHdkBTVR/PVaizL/ObOdr/JP2aBhloGqh9xhO87Jrmend7ieTFZPTEyy3
         KlWfLURr41FPkFGfU4koDU//b4/UuwPbmWMy65kELsaRg0bu9o3w2pCi9ns1wdd7xZfM
         r86w==
X-Gm-Message-State: AB4q+uGSA5053JsdJ4YqgHyRUh/wsliSRm3wY9BIZKObJnUE+kawZT8n
	ZEpVQG6vLQPVDOzhWQVSULpgSwmHH1Z8txkpN/0uqEpn83ScL4k3EsM=
X-Gm-Gg: AZFdTZdqZTY5DOk8aQK7FYDWV/bw4ImDCpZ6meoHyEwwzDgtPorYgbsqmS4r1Ajm5II
	JtQDZusZcIWkqgwaGJ61YM9Ss248CAJYKCs+H4Cf+Ov7xMnzdckE7muNnbDMtxWe+2jaqkEOk7Q
	dnPVEDVgIMyP6jWTc7HqL1qIskEmBwDTBWoxk2B25v47rKwF611hcYhOuDGULuJW/PDSo5XuUuv
	wHWrf8Qwo8hmF1VdnWU20HUQ26wCbQsFS9NCVMCQxvyDYmQq5W3isaWVmcxUHoSwTb5QzEI0IbH
	RP7milPa08jh5vNBUP7SGshd5hVL9zRZ+AcJTdMqMFkhlYFzN+AgSu5H+4D75aO0MbFHdkLVut9
	ZkoMdsWIAeKvcfS1lOq+oAtZyNPamVDUR4ifuyC/gCnfGTYYJ6l65QRymRNJVRRDEzLGiHC0tFn
	UjKvPAH3beOOftBjFJ4aYJVMewnUtaoj65AyZSAWM1P1nAamBkLbccdHLhCEYfjxx6acdn+P0fn
	Yfy0bSC75t6zmUz0QQNrrAWHq5HzGvOJ64ZncIm5AZOnSze7DN4iH/fknN1hwOhKmbptbVNeiAa
	4OxelaOwhgxMUsIaqpv3wSSPguE23r1sLhPRAe3gR4/Cinqfxn3LJWz7NXEvu/8wBsN08t9pYAo
	=
X-Received: by 2002:a17:903:230f:b0:2f7:1d93:623a with SMTP id d9443c01a7336-2f7723824c7mr92547715ad.52.1798186934245;
        Fri, 25 Dec 2026 00:22:14 -0800 (PST)
Received: from main-desktop ([49.216.225.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm103693725ad.17.2026.12.25.00.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:22:13 -0800 (PST)
From: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jhong-Ken Chen <kenny.kuo.fs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on slow-path frames
Date: Fri, 25 Dec 2026 16:21:44 +0800
Message-ID: <20261225082144.553604-1-kenny.kuo.fs@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ieee80211_amsdu_aggregate() appends to the last queued frame of a flow
and assumes that the header of that frame has the length given by
fast_tx->hdr_len. This isn't true if the frame was queued by the slow
path: fast_tx->hdr_len includes the space for the IV, but on the slow
path the IV is only inserted by the encrypt handler after dequeue.

Both kinds of frames can meet in one flow queue when a station leaves
powersave. fast_tx is cleared while it sleeps, so its frames are queued
by the slow path, and further data can arrive on the fast path after it
wakes up, but before the driver has emptied the queue.

ieee80211_amsdu_prepare_head() then puts the first subframe header 8
bytes too far (with CCMP), behind the LLC/SNAP header. The receiver
takes the SNAP header for the DA, and the last two bytes of the real DA
for the subframe length.

This was seen with rtw88 (RTL8822BE) in AP mode. A Pixel 6a acknowledges
such frames and drops them, so their data is lost. A Pixel 10 that gets a
large one (2296 bytes; 1504 bytes did no harm) stops receiving anything,
including beacons, although it still acknowledges frames. It typically
loses its connection about 50 seconds later.

Only aggregate onto frames that were queued by the fast path.

The cause was found and the patch and this description were written with
Claude Opus 5.6, from a capture of the transmitted frames taken during a
stall.

Fixes: bb42f2d13ffc ("mac80211: Move reorder-sensitive TX handlers to after TXQ dequeue")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
---
Tested on 7.3.10 with an RTL8822BE AP (CCMP) and a Pixel 10, with bursts
of small UDP packets forwarded to the phone as it wakes up, 25 seconds
per run, and a monitor interface on the AP:

  before: 28 malformed A-MSDUs in one run, the phone stopped receiving
  after:  none in three runs (about 17800 good A-MSDUs), and none in one
          run with a Pixel 6a (about 8500 good A-MSDUs)

Injecting a single A-MSDU with the same wrong layout also stops the Pixel
10, while a correct one of the same size doesn't. The patch was not run on
wireless.git itself, but the changed function is the same there. I can
send the reproducer on request.

 net/mac80211/tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 77d0325..200540f 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -3607,6 +3607,13 @@ static bool ieee80211_amsdu_aggregate(struct ieee80211_sub_if_data *sdata,
 	if (!head || skb_is_gso(head))
 		goto out;
 
+	/* A frame queued by the slow path (e.g. while the station slept) has
+	 * no room for the IV yet, so fast_tx->hdr_len doesn't fit it.
+	 */
+	if (!(IEEE80211_SKB_CB(head)->control.flags &
+	      IEEE80211_TX_CTRL_FAST_XMIT))
+		goto out;
+
 	orig_truesize = head->truesize;
 	orig_len = head->len;
 

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
