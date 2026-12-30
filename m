Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668647;
	b=44+Z0wN6ts7/mpVgeuWLxL/O91JiD9CLSSOsRk1WdDXzV4RjDcdn7bCIc0g5TrL7+Wyd
	 YfzV8DyUS6DAQKMMAw+/6hwlCvlvSpWu4atU8iFAtPMPmA8bblG3n4lWUtxY2mHiayXu3
	 qlzDtBb7qbvUkDav/IcC8MooIqXSYf+7vAUDdH9me/MAdoJWiwXta51awbDMbmc/UyF4I
	 gwe125b8pEmqPToMD2DdOElqC7C6LeMyNV6IC9yQRtTP9S9zAeUym+BL2HV6k3JvXvfEZ
	 Mr39hdFFTaoAAwrkmh/GHrat3X7CmcSbN4uHB6OTI4Hp1Enuwec9ZuZKnFNT0Cr6RoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xer6bPMiQzis63yQbqURWtFYKvgmZYxoU/xXrlvVUq8=;
	b=EQusqR+e/J0+JdbWrRPtcSfiwXrIrmnTz1s7b684mNJOcHlZHSA9VOXCFgIkuG7nDyaz
	 aZeY49KnpsbELBdfa0mea/jPw0HaWkHceuaahHqC+vgcwHke2YrjkzPKY3o85sFw+9rQQ
	 CJKJDfMjpx1cfj6rHN7OjWyLtI2hMPD4oFeqn3IMne9bEJs9BKaRyM/VIhXtPKsxjLA7K
	 Pkj/ojHNi0k3HCILCZ+zhzaTgkUCfYLwqI2tiXmM/8Unv2pAFLS/WlIs6DtgmwSwUd5gh
	 Raz2Z/dMrwhTJujPZsL5MK1Ypk7ita0PZfxekou0DMF9KM1hB4h/dFIy8LiHI0RVG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GH/Qbp3R";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EE1606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GH/Qbp3R
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so438235e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668646; x=1799273446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xer6bPMiQzis63yQbqURWtFYKvgmZYxoU/xXrlvVUq8=;
        b=GH/Qbp3RlCx15JM1zO6XRYelQFwO9cLV2MVKOyZEvwWhlQewhiZUMbK4dvInHynBGs
         DJ/4Ypll8dKWMFehhieZ2EmOdlclBhTf6+3q1K0YOKnaCcXqAI3feFabJfddiwHyUAfV
         xH9EnF0MlKdMamyT3BElY4e663VsunXh81NgITRlBi79ZbXnpHbsHEFjH3gClq/KYfTi
         ybm1/hdpy8eV1JtJme9kB3GyGNMRe27XglSa9V14usqIeF0i5o2wivY5dpI5jqffYuQp
         uDlX5pRb6lHJyGOjLwSg6wr/xgndSDKMqoFCoeFv4n0JVmne7J3PaQeVK9bNssPlimiB
         o40Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668646; x=1799273446;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xer6bPMiQzis63yQbqURWtFYKvgmZYxoU/xXrlvVUq8=;
        b=Whhf834IRANKYpd+4kH3crjGyjRr4nNiPiq3UEQmu2uJxKCpkqLfXbjjIPV2FBy4/d
         3/dTip13l8AMpa2401v4LeLAWJS6kqLl4iZSOlf45vTBgCuQjTeLpmrvFOZNmZ0DWAtR
         rOdPzDOoPFhISptpVZ/ZvByTXoHLFzawaS3SGZCaJv4lMwO/ImUM9avEmo+PjNXYXF93
         GBq7Tde1oDwXa3v202146twQkLnUA+6B6Z791M9HHX6L1f8poGYs+HDtTbSumVTJwBvu
         BUpxyA/stKsUluBopTDdxFCTIin9TFAWoX0SjyXHqPT97WagX+JF3l+rc49v+wu+N5xQ
         AA0g==
X-Gm-Message-State: AB4q+uFgsRBpL3PToSOv+UkFZ0Z+OVN5wBgw4SWcjB1Km1wdrF9AswIi
	PVGg0lveVpX3bfOisxaNVZJyo2vgKQ6bkuum7Z/sKhZw1Urpu9DU9Adu7LtiOA==
X-Gm-Gg: AZFdTZfn2S/w+GlmrUE1K6XkRuUyDjbh2WD5ClmOm/PxvvSiPJKDz4ft+uRlr8OwoOR
	AvhQ/BXbHcyQVgn52L+T58C8da2TdIJMgeHG2OE2kd18z2d7J+XY8zNn4l2Qtcj0pFWBxV6Jpg7
	o7Kbk1cy5H8ChrzblZ6lFGLw88t71OT/drsudHJfhXGNwzxqzYPFAL33IOqBneYIpaDE5/M3NA8
	jwMa781aChsAguLVhNxvi8NYyCNmUQnhXubbOGCcjwXpW6chxOOKMmLKf9vx8vfPhji4zZtGYE1
	nmUTcwRCjuRaCXaN3HQDdHVXEdnzT/vr3v3jkxNElGvbwbKSomD4QaMqG06BfQ2TjNuzHesX4VV
	QBtVpsWbMf/okHCP5xTGIYrVrX5g+Pz30IxmFl3hbWdTgu6sfiITed78hkQzTmwPBY7r9FcPvV8
	hXES6C7a1U6XU0jR1iXSffek86lCKrmNSWLibTRhvXZB66opT5YirZlU6kV4XQWEIprx5WpjRar
	oO2MA+LKLx8y2E1skfTsww/g3MLJ2dku8IzclUaKIV6fCa6tA3NVkV3kf2TKkIbhlU3LyKMtRVD
	4sPPn9s+rRTX/pj+3Q0IR3ByDJ3QwMaNJf3vsCe4FYo96v5+PsKQH9EBsOo=
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr440667975e9.22.1798668645614;
        Wed, 30 Dec 2026 14:10:45 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm218673225e9.14.2026.12.30.14.10.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 14:10:45 -0800 (PST)
Message-ID: <225b27b9-6a88-4415-a37e-c7f687bda2c7@gmail.com>
Date: Thu, 31 Dec 2026 00:10:44 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH rtw-next 2/2] wifi: rtw89: 8852cu: Add ID 2357:0150 for
 TP-LINK TL-XDN9000
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
Content-Language: en-US
In-Reply-To: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Add the USB ID of the TP-LINK TL-XDN9000.

Link: https://github.com/morrownr/rtw89/pull/137
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/rtw8852cu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852cu.c b/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
index bc9b66012e2b..25d96b8f5a13 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
@@ -118,6 +118,8 @@ static const struct usb_device_id rtw_8852cu_id_table[] = {
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0db0, 0x991d, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x2357, 0x0150, 0xff, 0xff, 0xff),
+	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x2357, 0x0151, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x28de, 0x2432, 0xff, 0xff, 0xff),
-- 
2.56.1

