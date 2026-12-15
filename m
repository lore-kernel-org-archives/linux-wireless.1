Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368044;
	b=V7tQDUndXxe469SuoJ0t0PT/upTKNJVeGjGxa8BnA+61DZi6joUVcKx2Sa0/MyZ/drlW
	 BR8e0Fz+05rpIja1FdrfXH3XWOd2m0J79e4gjxiqj9SYnKNYeY7YkRElWhQ7na6DUi5Xu
	 h9eroZwV7bR+j3yFi6FQEUNZ/zdobDTO6nRcFLzUExP14Mz++DBjQDz4oxca5AN5PhGmL
	 Ih4Jp+KmSrREdrHVhoWqoxQ+W20gZQppUXC145igFqP+k4lr3yD6kviBqptjCjo8CcXII
	 WZk9Pftcw6Ps7/8+2KmrA4z3yv+Z0DLjqQ1fkzGApAdVBoOEKftytdtIfiOPmbNghYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368044;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lxz8vHRTM4wZIAfT04rCZrDcavDT+j5gBc8Lnv2NuYg=;
	b=eWDsJ8KwZVqkJjnNJgXqneyVpWxzq0yWBYTtbodAvYyRNZUm+NvGBg/etq5WmldU4kqR
	 1mm0yfqqQEyzojCkiXwPw4n3VJbyFJ0bN3naHd827k9NYWGs2ezA5itPjl1psyNWnyoZh
	 O8cxLEXXm3qjuoeOZ5nfPTrqLvbeJcJ1rUbD+Xz1qsRglnHJAb5ABoawwVB9At4AXK9RF
	 5sxcBs04ETwpQdCrxZ8iTmT5j5vnNYFyyTntfC92fVm4ICQcaia1Y5Z1OgwMrEv+Q6l57
	 8qXfAyH88jBYcoMlDHGInvqocgdoeDB4tQoBVcfEfX9mwS6xmLcal/SXof3U/ZKxf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=pGmZeD+k;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=snsPJmTA;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6791460A6F73
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6791460A6F73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=pGmZeD+k;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=snsPJmTA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368043;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=pGmZeD+kSX/Udc63UBbQBy/9RkFxZqUxiQUQsqhj+g4ZPuTcjNgptTEeGcVZwbqf
	0nQhGmjhYuiY5wdCWiX73DGfO/8cUC2AdiseVk6ktjZnqFdLAWY+T+S5dA/CBzHdyn1
	LAhXr+RvkTlNYXPC/klLnnnLlxHfCM/2GolSXwzx42ljeAESDbLb2biS7ZGwGaINj6B
	GPPI3+Es/plyjVvKWkKlvoZyxDWPQ4+F49ajdN4/EQPvJIk5yRvH1AB7DzLOPxaYQGP
	U40Sgyo7GemVx5DPXiGIDXhu5JQcWIUaCtRuRZckCRJOY/4TMuoWsERzKJonsOShCqr
	afyVM41OZw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368043;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=snsPJmTAXbFzQsKh/cfV0VQOm+Tr6LZswN3IMwxWhM4u3TDKpKZpd45JMPzFn5hF
	myrMRZ/+1m9zC2XOnIaVYiN0Lrn4zehS5/Jj1YOPHKua1Ee4C+shRnbWTugu+aNimBc
	Lslnmp54/Plpx46FNun+ASMKZeSi5nE/Hw6ThcXE=
Message-ID: <010001a27b7bd601-75c8fad4-8106-41d2-8edd-11de24473669-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 03/11] wifi: rtw88: preserve upper REG_RRSR
 bits in rtw_phy_rrsr_update
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:54:03 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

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

