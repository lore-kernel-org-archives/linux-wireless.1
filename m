Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245168;
	b=F5qlB7/+hlNjW+Q26uyje3i67gpYGspZEUo2syOSWg/KjsmQUOR9BOPlwSdca4kEeXLW
	 dmdE6jkhBpgj4HSM7Hj5he2eFvQXXTN6TWudMNCC8yVGTFfr/+AtNv2Tapx9+EY6oOb58
	 xH+KRQ0otH2BuTBGXpLEI+Jp4GVZCiIYjZgYvZS1m0h0Q7ertFDm5hg6GbCOYgmGsUuzr
	 KqcktLuB9+DaAAsFEdgNkz41B+9iNuvPqSG4CoKya8OUuaoetwMMM8i2/6bfBz8mqVIpu
	 XSUxBRGnbdgS3YO9/8YPe+kpjD9+MZDeBN3ac5o96RLeHNommIP0ylWwpDCG8Yiv5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245168;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=H+SOzgc6mK4VUSCTntjyUb8My6C5XRrToKTrSzp8Gro=;
	b=BbaP5+VFFVAPgYYVxlsSzY9rux2i+qCz1eK/5hAl7jL9imGrsbguoZihRXSFuXrn2fW6
	 qKvnX/S/18eVJBcrPJUKUe5vOrbt65lRGsjC4k36fKvyFvj4nYUAzPgBvu++nvKNuNDg3
	 NJYIBHVhPVusr+uVep2wX5Wz2nUvmdoDqDnYSwVF+69EKFmdIR7KoEv8wqtD/MPJksBg3
	 PIftGjJ3LH0gAPFo5lJNPHgqcMhkZjrt5ZEXcKk3PXCbUXctpCKdmeRFN7/3KdCgg/T4t
	 16El11+ju990cKlG8OcEB1IrGIpFTSVfiZP+G3ZAxaOF8XyCyRSJbPFlVZyJgIzsC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ZMflYVc9;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CC5q8GO+;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E16C606A6B3
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E16C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ZMflYVc9;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CC5q8GO+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245167;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=qLU1KEToiDD3mW9+JHhw9T1bSDUnhrFyIrYeijP8ZuU=;
	b=ZMflYVc9zSfEUAGNH+4gQvTFMvqwW88u4A4TeZnVE5QnAyqv7dRjBkdjnL3vBlmC
	uEJK7cN0zdHaluSLR03FlUjXp/rpVsev7QVtj6qch+GQE+L2q/7LggwDDH/BzwqvVjN
	EXvOTc+zCb14wrHDACwUFajqntb6wUpOFeOEtler6u5mr4c8lRq/tws4HEsY0N3Wm3R
	uPkpFFbZ04LfmY0W28jvWKqSNbdbUdaYvUSLk/KfDyWeiH4H5wEzWOveCT6UrJ89ajT
	VUtjKeyM90wD2DChf1P4zhTA5kb41g+WMTM7d7K6uNJvLa0iCo4cTv8h31tahBAtWMb
	YKLAoNQxPw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245167;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=qLU1KEToiDD3mW9+JHhw9T1bSDUnhrFyIrYeijP8ZuU=;
	b=CC5q8GO+aeJXEs72lytjt5bukghkE4UsR2EdcoXzp2Zn+9mASuK2TABMUs77hStD
	U6CKkoUDPrbCnF+F0v3v/07XwWgNdA6puMx2AZOJmq6DIMhDLDZAsXq1PVMHHzGl5E8
	newk2Oh7B2tFa3+Mql9AcLLu2DPwR7OTg2aEJt0I=
Message-ID: <010001a27428e759-09775440-3e3d-4869-b4cb-3758967747da-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 03/11] wifi: rtw88: preserve upper REG_RRSR
 bits in rtw_phy_rrsr_update
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:07 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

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

