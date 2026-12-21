Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860162;
	b=DaBnwNllVidJ3HaVveFuZUid1N97vJFmbF6jEGkIjL8L6CkhQQExq1uTydMBXHDmwwcb
	 LmryLyGv4r1R6MkWSj+iYlMYdaChy8wJfRzKRyw4CSM92Ikz4ESGFlThz8MdhDV/oJTe8
	 iU9tfY/xj7kM/lwEc2lykK5fTUMEqeKpGulsM7j3jp3ayygEltSc6xQ+XLBzUfNZDDIo1
	 8gyhhfnH7qfFLB/UZv1a2Yk3urXFG4K92Fe0WC4xukTlY2Wr924xxBao9pEZOVqIH8/0y
	 Ambr3YNeJsibbK8ZorWH6pEAYefcKLaKsKJ7qdP1796YVLGs3jFLsRhCDupY2O/f5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860162;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lxz8vHRTM4wZIAfT04rCZrDcavDT+j5gBc8Lnv2NuYg=;
	b=Q0Qlh/jMCd6E3bLh3dtXvth6cDtq2L2/8w4EHbP7/fwJG69pMq6eYwssvz8W4V4csVXm
	 fT8tAuZl0wyv9ew++E2jYOsGPZPexgbrcGpu3LxMLjSIJMZgJmcJUFj5XZFwIOScFn0gx
	 GikDt4BIv16AxVc4REUwSsWVshs1dgEq55VttY8P70V7ELs0jQ7Sat17gtwDRgzNp4vuj
	 Y7We9haOPW5S7wxHSt1zicqp32b4bmcJhyU80g0tmx5ZAro8M6a4EDYtIELth/FqtVXrt
	 /DJ9H5f/bfH96E1ADnopn/UGZp2zKSb0CuABSHJpNCqTIlq6qiCjqwNMwKon3qEIdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=wn3Hsv7U;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YOt81xmc;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC2D606A681
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC2D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=wn3Hsv7U;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YOt81xmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860162;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=wn3Hsv7UqN3rGnXxQOPEzhG2sb5ROGONaKerdldE26WjUJiiH8ZSa/SUOB1VPjhJ
	Se0N/ZmeSt9WpavkeIanPuAKMzMh4tATJ2jNj9PT7FrZVkaKP6J8T+hcjUaasqhfaPu
	S1Vwqh8/lqIc6v4l+WqENBz24C+UR8F4M55ilJOneuZMI2vhgO83AJ3Jfb49XE6PWV0
	zk/iaIflEePpIzcPT+d8u9wM9f7XmLWJ3lKE8DwDRZtHmX6I2rSVsoGvCAhy+jyGww1
	Uw3wD38poo+DfyL7m1YO/v7eK+IR/Ot68JrT+Vrk9QvIO4NM/DuEETkroC3oQS08wJo
	8/rleMPdEw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860162;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=YOt81xmcR3EqsPvZMgeyeQ1xWn24uAOTX4oXcvTLRKvvAwE7CPmWnKH3yP4uWdIa
	SzEGvQoW5FjtPJghYyYTodgLYsu77ETlEb5cl0LhMtxJ6S1XTy9JylUmlYQKpl4HD8l
	pdVtabfpq5+k3G4JSHeB0PwFTB5hx586NSqpncA8=
Message-ID: <010001a298d0f9fa-ab87a1db-e5a4-4a2f-aac2-527d33814bd4-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 03/13] wifi: rtw88: preserve upper REG_RRSR
 bits in rtw_phy_rrsr_update
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:36:02 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.21-24.110.104.197

rtw_phy_rrsr_update() currently writes all 32 bits of REG_RRSR during
the watchdog update, clobbering byte 2 (0x0442, BITS_RRSR_RSC) used for
40 MHz primary channel offset configuration.

Restrict the update to =
RRSR_RATE_ORDER_MAX (bits [19:0]) so the upper
configuration bits are =
preserved.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/phy.c | 3 ++-
 1 file changed, 2 =
insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw=
88/phy.c b/drivers/net/wireless/realtek/rtw88/phy.c
index b01601d7070c..65ae342b24dd 100644
--- a/drivers/net/wireless/realtek/=
rtw88/phy.c
+++ b/drivers/net/wireless/realtek/rtw88/phy.c
@@ -661,7 +661,8 @@ static void rtw_phy_rrsr_update(struct rtw_dev *rtwdev)
=20
 	dm_info->rrsr_mask_min =3D RRSR_RATE_ORDER_MAX;
 	rtw_iterate_stas(rtwdev, rtw_phy_rrsr_mask_min_iter, rtwdev);
-	rtw_write32(rtwdev, REG_RRSR, dm_info->rrsr_val_init & =
dm_info->rrsr_mask_min);
+	rtw_write32_mask(rtwdev, REG_RRSR, =
RRSR_RATE_ORDER_MAX,
+			 dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
 }
=20
 static void rtw_phy_dpk_track(struct rtw_dev *rtwdev)
--=20
2.56.1

