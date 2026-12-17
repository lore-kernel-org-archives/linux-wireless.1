Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493844;
	b=Ya1lijmvxox8KyIN/el8cbLBNHgqMXRQlR/oBKTHWT+uu/Kz5w0Su4QmjpRWkDEX9tXu
	 IpGQlTdgrpt09rBLSfAxysahStupqDNQRrMsXXyOolM6CbXu/+gnKRT4FSgRbiYAXqoCD
	 oXBLgLdESuklwdDvwGO0N7xedlc97jl8HM0BFn7w6pZHQEua/09N+gXeUkdk5mHiGYR3i
	 27oFdlHAoNCZLNpMyoZEkI2UxKIeW23qEiZM+Z5iyMQI3KFDlnQ3343O05RKjUPIRJ+/s
	 NVU/ina74hUJwNLTKFnqA0dOGYOQ54qQcEGaLBCCzEyoVrsw853FENZmQn1fhin0BSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493844;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=xSs4w8ofMnRgyO8dwJTvcnHalVyTLVCGjE8BR0vlARk=;
	b=ILoFjUhvSULT25V7aOYK8HvCsqX7OYkA8GglB7omccODffFmW8MlpG/rUlGVwbuymbT5
	 Q4ppFwPJgkcu4cUhMaQV5yGSztSZfbf4pja+il8cOSocv2xEJ/tigkq49v74stnzpJnjK
	 Cw/DE5D1DdG36xvXGnC80oqmm6sm7q8yjJh0owu5dSAe/de3lkLf6WzgbVSERASe90TCq
	 R1wUpAFMPh/ZxL/uxn7AtUPxbrQeD5vjZGZSJCDSEDaNOBb4vaKQjTqrEzgQW251T67Kh
	 rNPL3ovW5M71LomP+aDD3xkuMNRSTzMHb90wXJ/87ICyJlaWp9PNx+omv4HGepLOMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=VanhNb5u;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4EE606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 07:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=VanhNb5u
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7145c0abc;
	Thu, 17 Dec 2026 15:50:34 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-wireless@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: [PATCH wireless] wifi: ath9k: Avoid sleeping ath_cancel_work() in offchannel timer
Date: Thu, 17 Dec 2026 16:50:13 +0900
Message-Id: <20261217075013.2042466-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa282fb41a403a1kunmd58e676e368cc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0oYVk1PQkpMSRgYTk5LS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VanhNb5uGRP1jTSMR1LCh6JjCyBnhylb3DyYSnviHZslN3KWQtgoYH8Bn5XxTbb/iodEWa23jigoH8NHUxyGAhdqUt4oXhp1dwHcY/RxNCAppwoJ2cENejqHMUuENCibW8NRooCZ9zADQvKUR946CnOo/IGBCACAY27H+SiyvYo=; c=relaxed/relaxed; s=default; d=seu.edu.cn; v=1;
	bh=xSs4w8ofMnRgyO8dwJTvcnHalVyTLVCGjE8BR0vlARk=;
	h=date:mime-version:subject:message-id:from;

When a remain-on-channel period expires, the offchannel timer calls
ath_offchannel_next() via ath_roc_complete(). If no further operation
is queued and sc->ps_idle is set, it calls ath_cancel_work(). The
synchronous cancellation can sleep, but the timer runs in softirq
context.

Set the offchannel state to idle before queuing the channel switch.
Defer cancellation to ath_offchannel_channel_change() so it runs in
process context after switching back to the operating channel.

A QEMU test of the offchannel scheduling pattern triggered an
atomic-sleep warning before the fix. All 15 runs with deferred
cancellation completed without warnings. The test did not exercise
radio hardware.

Our static analysis tool flagged this issue. An LLM assisted with this
patch.

Fixes: 47b6308b6433 ("ath9k: Move roc completion to the offchannel timer")
Reported-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/wireless/ath/ath9k/channel.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index cfb1c90eb..9bb5c8651 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -923,11 +923,9 @@ void ath_offchannel_next(struct ath_softc *sc)
 		sc->sched.wait_switch = false;
 		spin_unlock_bh(&sc->chan_lock);
 
+		sc->offchannel.state = ATH_OFFCHANNEL_IDLE;
 		ath_chanctx_switch(sc, ath_chanctx_get_oper_chan(sc, false),
 				   NULL);
-		sc->offchannel.state = ATH_OFFCHANNEL_IDLE;
-		if (sc->ps_idle)
-			ath_cancel_work(sc);
 	}
 }
 
@@ -1198,10 +1196,10 @@ static void ath_offchannel_channel_change(struct ath_softc *sc)
 		ath_scan_channel_start(sc);
 		break;
 	case ATH_OFFCHANNEL_IDLE:
-		if (!sc->offchannel.scan_req)
-			return;
-
-		ath_scan_complete(sc, false);
+		if (sc->offchannel.scan_req)
+			ath_scan_complete(sc, false);
+		else if (sc->ps_idle)
+			ath_cancel_work(sc);
 		break;
 	case ATH_OFFCHANNEL_ROC_START:
 		if (sc->cur_chan != &sc->offchannel.chan)
