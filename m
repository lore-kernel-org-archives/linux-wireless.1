Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762587;
	b=dmejL/5lKn8EpKNGRtvSl2P/XompfctT3PVRneTwmsK/xuHd2qnK6wQ9i1fOYm6c2Hsf
	 OkWgD74YUL0YYqaJ4k/YuxQcT7aLBpNk4ECey8Fp3+xnu4QpzZKUlhBHzYvH4amA6Zjxy
	 T6zwT2Z/JDhIaf3bztRKTnn49zosfDSZn6bpQwEPjPSTcNwCnQJFPxScs+a4NZ8Gy+kml
	 94to/ZRvKXUvSnh5SfmhtF04GRz6NeTzCMmP/xvfvCGaDDVfsWZXvMyZs1LjotNmOMPBQ
	 Su9i/KFEOg1FRMCdnoz+NBNyZHzNlJE8ria3oSb/bgSQ+u/jZBJwdyqf+dyiQ7UYvFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762587;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Lxz8vHRTM4wZIAfT04rCZrDcavDT+j5gBc8Lnv2NuYg=;
	b=Zee9IlTrxToFHl8+m987jRG/HUOgz5Svys6pGGwcU3AedVLFq0oFnyoFGgNPPQD8Znpl
	 4efy7MZOA5iSLwKU0qaX8nOwcnfYLs9Qc3aSbJrOoeiC5j2cr/QIuNHCaabZ5jiawg/wI
	 +3EB+SKTMkyolntQrIUIZku1Dihk6MqYwFjuVHKzCJEUjR/PulrhTFtLh21T0dvzc3v28
	 7XNp5pwatJCGxrhAGbeebZOrWtUwNyCYBH+Z5l9w0vBJ08xYukC7k0O+PqTx+MWBngmPU
	 VlR42/G+zGi/9z4v6zHM8w6cIJa0kqL+nQrDOsn7ZiMTBZJFMucTnH1ofqHY9dlNZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=QbDrihqV;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CYmF3zEB;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DCA606A6AC
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DCA606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=QbDrihqV;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CYmF3zEB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762586;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=QbDrihqVlIYi8GIkY8RNk3h6BrQ9R/z36Sy17bB57Dh39Z2Y1ubraH5Af/1sZLSE
	+ffptWxtHzl6JUJSZC3iCkCEECQkRB6FuyaGnp+NBU3X9n3R8Uje4mOWRk5LFeEgFt6
	GkcfoG+O3Gd9HGv5q8chw8/guoIPZOXGVng/v0+S88QjPfe2kP7YRYkpeAX6adrPJpZ
	bLuBFqVYF/Idgph7WBwDZNSuno9LKRHDjQKDZViiHEqMeo+xgtTr//xHCzKV5zIJxvO
	RK+LYoluKkjAw2TLKZn0CkCE5zLxrI0oUKh3XaGwTuDkspDT8vAyr/eR5cwOioC2Z5v
	jIBbY5XXNg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762586;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TRUZg2tbRzDFft+fvYObmfpTxMoTWxh0aA3QN5V2OLs=;
	b=CYmF3zEBQOtRzbv7cMigljXHcVxLktWM/9lJ9P6CBxaIB2kOkRFi5dCIS+IhMcf1
	m2EnRMIjzHdPkxK2GA1JcmcgXhy/T/uDP5iW5S8OYaRyf4xbIpZX42CFt3p8PQHs5SA
	f/6ICDmlmq03xbMIZXEPxb3W+DntYGqsOu70AEW8=
Message-ID: <010001a293001546-e918a3c3-4e7a-486a-aa4f-9327eea78cd2-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 03/11] wifi: rtw88: preserve upper REG_RRSR
 bits in rtw_phy_rrsr_update
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:45 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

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

