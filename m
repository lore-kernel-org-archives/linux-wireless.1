Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134573;
	b=d1TcyMzOI0EMxAZgOI0yuiNo3OSMouKnfRV6bITjCgZL+ph9duHIYXJ694htexgN2Gdt
	 AY+sKFwdGgLZZtktAArKRJk7MrZHOl4VUhNSn26JUkSB5pMz90v/JHYL2GwqqxAt1suuk
	 bBGNzNSF7n66XDYTA36tQH75LQdHD6QO+1o+zv8rPGHhbQDweIk0XqvOQMu/p/BPKBMl0
	 FfZoTO01tI/mgjG81jyO2EwQpwkyRLGZqJMuj4C2It9xcjonjTe5KYrkcCKhpZHtP0Zlh
	 dUKngniIkjPP4SeQW+Z+ep5DDjWGTL69BKxaLz/H3JW28mu76LZifWm5HoC7c361SMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134573;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=dJmRVmuW1usmvB+Hm1K0fuqkmJCOj0zHOaBbf4VaAZU=;
	b=zhQiH2IBMGlroJM7r/XXytlBtd/lBRxa6s3E21jOAYdF7VCTQ5gvRdpJJeshbp+zxoxd
	 fZy1V/eYwvcwxMxn28jRKrVwwwuQA0YI0M63jEH5iE58E4CdeV/anT2eU2XMu0sSw1kll
	 0Rcnp6Jpzf1s5x0TL81zY0ygSyX5mvPJH+8HpkEOkbKuscf/JgJnCGsICgqHfAWaakBvK
	 vBBUf/SSEEHey9/cHpy+YXT9UEgwProaeznBHAs3RJ/NOd4wEXeFjKJugeUDl7Ovz5KkE
	 3hrfZ+WWM6qaimCiDN7N6LnEk0vi4KdwAaiSF4arVR9I4ejefu3HA+ItbapewsuG3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="a90UV/30";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D05606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 04:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=a90UV/30
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD42nx861935654, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797134569; bh=dJmRVmuW1usmvB+Hm1K0fuqkmJCOj0zHOaBbf4VaAZU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=a90UV/30EuPooam7TlGCFF8dFlsoJpvBdiEzRGCrlVxZs81g/OQB6rzH8P8Aig/Z2
	 V96ExqFzub4cbze+NE4vQdv07NH+jUHf8vIvWajSqsEAYjCEppn6rtJUi40/UeFYoy
	 8mXHv5Jwe6FybDFJ4w05YZGK4OqBQeXNNE5/O/5B8r6RlFlJachp1J6SIFekdpEIj4
	 Mkn3OGGWbEXgcLm1q6wDwZ/VhgxElNIQpwqwJrLdGTnMLFO2TWO4qb0oTIc8DHIt1P
	 mxxCIjxrmus6/+DSXmilWqDbcemnoe9Bb63RHA8L2Y6JhmYelrLduD7UWvPth2XJPh
	 hpx8kww7V25tg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD42nx861935654
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 12:02:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 12:02:45 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 12:02:45 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS04.realtek.com.tw
 (10.21.1.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Sun, 13 Dec 2026 12:02:45 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
Subject: [PATCH rtw-next] wifi: rtw89: 8922au: add 0bda:892a for RTL8922AU
Date: Sun, 13 Dec 2026 12:01:43 +0800
Message-ID: <20261213040143.24704-1-pkshih@realtek.com>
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
Content-Type: text/plain

The USB 3.2 (RTL8922AU-CG) and USB 2.0 (RTL8922AU-VS) part numbers share
this PID, so this single entry covers both.

Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/rtw8922au.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922au.c b/drivers/net/wireless/realtek/rtw89/rtw8922au.c
index 4a2bc1b2037f..1988c672b44d 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922au.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922au.c
@@ -58,6 +58,8 @@ static const struct usb_device_id rtw_8922au_id_table[] = {
 	  .driver_info = (kernel_ulong_t)&rtw89_8922au_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0bda, 0x8912, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8922au_info },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0bda, 0x892a, 0xff, 0xff, 0xff),
+	  .driver_info = (kernel_ulong_t)&rtw89_8922au_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0db0, 0xda0e, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8922au_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x2001, 0x332b, 0xff, 0xff, 0xff),

base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
-- 
2.53.0

