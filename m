Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820544;
	b=mFPrkFlGcoi9KOkjLmIUD8vn2BSfHwEdXA0ljLm43/UO4VE5Mo0kG8DoGMYUSuuxAJNc
	 C8/f9/xQUJsNMdcW2UHDEYdJ0CwNt9YhVp0CyyrmZV+PXK7O2P0sG+YF4DH8rWUG4h4Q+
	 jcOROol8KKvEpp+slyNhU02nIOdzGkFIY6mUz8QlaFrJtgpyTL0m3f8Jx7WfiSRFNnrDk
	 3XxOKHG2aQX2fuX4D27U3WbX8Y9fnjmehswmk5GU46KH7zlJsAQIRW4UXmHnknqDUZqjP
	 z4eIx2vkvmY/zFlfHLx9TCTjX6V9E7ZF8po3YowyWZz/IxqPwQg/lrK5v96Cx+JEU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820544;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=H+SOzgc6mK4VUSCTntjyUb8My6C5XRrToKTrSzp8Gro=;
	b=e8+OxiVHNRtD+L3pyjm+FrZpfdNH9cDCPEdAE4plkHsDXxHbqEBpHTqXTbI/FOQd994l
	 n+i6Sz1uWUualr/HTh8WmRL0CP1YSVe5N/6SBeUPfEAoB+jzYugPfpJ63TgqINbunOgLm
	 2um/UgLGiJwb7cg3w6auUljoIkuC3L+zm3GSfC9iKFKvHshEaTWnlXRJZ5IPKmH3sxJY3
	 OsfBuVCJsLo0kIMgRzi3121Ht1hBSvODZpNQaB9fzbn7rAl/uKOuDmyxQBtzoV+KmgXnn
	 8Oe835cFij1ymwZxJI+IGL2ZFPEvs7mSgwFwBnT4xUNR5eQvPciK0zDAaOsxR8ZfTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=CcFYJDNA;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VHw7QFe3;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9823A606A6AC
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9823A606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=CcFYJDNA;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VHw7QFe3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820537;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=qLU1KEToiDD3mW9+JHhw9T1bSDUnhrFyIrYeijP8ZuU=;
	b=CcFYJDNAQTFrLHOq/bF07VtcTaW+SRzSnxR89udMzMwUIqaomETmy5k0/lHLz+kx
	uzbmCvip6PJQKm1dogT0m+HMFtP0KtlHPWU01q1xOc59elIXnrgESvQXHlCLRNmoRyG
	aC4Z2m/LsHV2HRDL8uBSACE3/fs4YEFgNyU+PqXLVQZMmn9W6Lu7zdNzbtpnAndpXrM
	qFvHjR5gRARfuenfy272rcRIEzTklp6C8Q8J2cCAsj1JUqWUdyHrfxux+Om8lNrreUC
	ElNp2YmkTUFk72hSEMpWtdxuer1hDyRtZMsK58LO17hJwTYZQrxzr5w2vxlrK1NiiW5
	iIBrwskFkg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820537;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=qLU1KEToiDD3mW9+JHhw9T1bSDUnhrFyIrYeijP8ZuU=;
	b=VHw7QFe3RfkFVxYXCSzFiM6sb6HpvwMDPVHwUF1hHrTR3UL/D01FSsJuo1uYZvq8
	R5V3+nqZpySIQZ8JDX4R+2UqLEajJN/pGft7dsuhU7gykCxD0TGxaPzeZLqqvnQbk5c
	lWoyo2WlBz2cnJ+dxwaQybt+1sbrJLek7qAXgsDs=
Message-ID: <010001a25ad99085-f02efb9c-ee9c-478f-9d25-1cb31949fafe-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 03/10] wifi: rtw88: preserve upper REG_RRSR
 bits in rtw_phy_rrsr_update
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:48:57 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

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
index b01601d7..65ae342b 100644
--- a/drivers/net/wireless/realtek/rtw88/ph=
y.c
+++ b/drivers/net/wireless/realtek/rtw88/phy.c
@@ -661,7 +661,8 @@ =
static void rtw_phy_rrsr_update(struct rtw_dev *rtwdev)
=20
 	dm_info->rrsr_mask_min =3D RRSR_RATE_ORDER_MAX;
 	rtw_iterate_stas(rtwdev=
, rtw_phy_rrsr_mask_min_iter, rtwdev);
-	rtw_write32(rtwdev, REG_RRSR, =
dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
+	rtw_write32_mask(rtwdev=
, REG_RRSR, RRSR_RATE_ORDER_MAX,
+			 dm_info->rrsr_val_init & =
dm_info->rrsr_mask_min);
 }
=20
 static void rtw_phy_dpk_track(struct =
rtw_dev *rtwdev)
--=20
2.56.1

