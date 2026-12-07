Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677310;
	b=rIyWt4ql8u8DRdi6Qzo1dvmoh/6SgL+2d12+ndQ/OJsy70KNzur1fWxNH0At9SjLdn4e
	 UFtw/HBgbNZQ0o0XH58sXbhYI7Mm9T8l4SY3+pDTAEd0yDnL7H/y9sW3IJPVXMJCdIdq0
	 If8jdfUzj74PPfQ/DVx2210XsPjAj5imV1H0W4adeyXjnEj+sO0uODCkkStAhpDwGIylO
	 ptiFn62FOfkJI3lwWdYYlQ7QOB7/oIFHNEUrfnb2zvE/81c7TfouUNTaEy85Ud9ZIsj+f
	 ErDpHLMnkAuYZfzkLky/CNIdDFSUwWdJ4Eyw3GJR4yXewQE3O4rVAZY48c8lr+a87kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:Content-Language:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UKdJ33hhwa4nREu03Lu9tC5D145RyIv7nhp1iHlaaYw=;
	b=Pu1anQ2VffHbmRigxC0/Wq8mzAWK/ZWOCCWwFGmNEn2JvTeMsBZkJZvBP+aGan1lbIAu
	 a5mN0EhEOqRaWeUVbm0Okzrk8JGmA3Uv5lXhmH1L7wpPivkOghJdF/5REqpesSPXKtGRS
	 xavZrMmypvUFPepbHsVr+1xd8C+SxtXZpb8owQZZrz0o+g3joxTxcFWdygKutvGD3IrC1
	 AtmZoZEk0iKAUWJpxzHht9VrBEmtSJIytw/+1rrybbfPi3mBLudvhQ5DdcFt1lTVKsgIH
	 x36XZ1Hjv41oSWp4FO0Km30uG/MUANvq6aucQokpsorA/hxMJkKZBWY9x+lWZwBexLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hryir7DJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5F8606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hryir7DJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2602905f8f.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677308; x=1797282108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:content-language
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UKdJ33hhwa4nREu03Lu9tC5D145RyIv7nhp1iHlaaYw=;
        b=hryir7DJuhTYMjLfRSxsZsJCRyVEhZeybacFEm7qBdU/Z0JHK1/LoxsUbTy0wMT5ZK
         Wd9FRaCLGRh1MRN/iibGXIZ7Dq8dnYERmPOVvd6VE0G+/xVJZmaRFADczcYpZghbttjl
         PSr2CpHxHj5pd/BqqxrG9KwlFt8tKrnH1ZMPHQ3IyurdMHEnBusbiRNS26HoTW11fILl
         RsEwXtB+Re6JdejXQKawr/+BOxNLulWmq0qbglx/aog3ZjhqeDiGe1Tt64/kF6YUPq12
         scRjyA1qZirhYA7nrgJhthm3h207uVyAHqvrGf+neLXqtvojG1fZa+TmJYT0ypZs0xdH
         wbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677308; x=1797282108;
        h=content-transfer-encoding:content-type:cc:to:content-language
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKdJ33hhwa4nREu03Lu9tC5D145RyIv7nhp1iHlaaYw=;
        b=HbON/bbCYAoDpNF2PjWUg4QmRCEHQ4zEgoHaD2aeEddojtPhpCZF+ukyr+/lklCb+f
         f08lHMQCQO/q8IIyfFJcDX4dqc76KL6MhvRzVIxVI1m0/hs0Lp+IWNjGnakIEsrEDcsW
         9Ae/2bDe0aXbzap+vILvo5QpmQVGQ5u/dbrl5gJAtHqthTbT5gp+AsQNhXFt9DhidkV8
         l4fXc2aq0H6jjbIcY5fT303O0SII4KX6RktVbcCtqlbmSi1wbmI0mN6aKInY7kOVdpvq
         mLuXx9TIQtNDjfa1AFTW6DNS4TyM6QwkUQ27V8oEp4Qzy1eZKyXl+yJChdYnMdpJSCoc
         KzLA==
X-Gm-Message-State: AB4q+uF2BI/33EATfW7KtGM2kMVfMc1V5t2h2TW9yX5tCp4Xo7mZyEDT
	XYgg2t20SbTtLBwsUF4XGzfYvaiyO+W5YRSI+XnDeYLkNlb8QfnV70FmVIg+ZQ==
X-Gm-Gg: AZFdTZeyVUq93qeEykgf3YGAD7sdK3zcsXx2D3RjapsniO1WDD0zfOtyUlfTYaBopjq
	VPVnQ+1MbRwe+Zz3ReQcPsuN8GPGesfV+I7/tSD9oThzWs3ZbOcqD8Vzmc+5jQ0uKyB/HunsRTD
	ybSyfWhRy84606RhB6S/mLIzhHFkO6VvczQNn5iAPiWpHK7ggMSj7rDeTDtkF73BXRZjgq2q8+V
	U6YKt+D+cqPVhHc1DrI+L4MQTqNW0Ay3ydFUdHLchT0+avbY2fq2XztUbuyWq8ul5Bi3jdFrjs/
	CVnJZzuofcBHbbiyps7Oo19EKfKsWcYPytg5dgbaaPHAR807Hh1zkYTwxHv7xAarlMoM6lIj37F
	tXN/tXFOhWa0GnbsrXjs1zuz8qGvN25zdp1V0oDUPOjZDueFE2SuuGaIgJPsMWMjOoIy/Q/Sn+/
	71Hcp1vXcxfPyCMB4pR9YK/hLfK9BSwIU+IAu3i9KIYgxhCPvW2bvgypMjhj3+ksrM1lF8zQVcE
	bXaLBwTOln6QyukECZggKioCRTJ6w0H9JEyttGxNd0JHwJ7P9u+0U1bxcDY+VqW+W6eChIP1xvz
	jNGpFQHVTkASd/hOTBlm+S9ZXsKHZzQ6J6LmzA==
X-Received: by 2002:a05:6000:27ce:b0:4a4:7dd0:2177 with SMTP id ffacd0b85a97d-4d1ec729957mr17529160f8f.49.1796677308266;
        Mon, 07 Dec 2026 13:01:48 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm29000628f8f.8.2026.12.07.13.01.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:01:47 -0800 (PST)
Message-ID: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Date: Mon, 7 Dec 2026 23:01:46 +0200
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
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next 0/5] wifi: rtw88: Support Wowlan with
 RTL8821A/RTL8812A
Content-Language: en-US
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

So these are mainly to support RTL8821AE and RTL8812AE with the same
features as rtlwifi:

https://lore.kernel.org/linux-wireless/4c0eae7568334475b3b9a57e50f5c912@realtek.com/

I would like the USB devices to support Wowlan as well, but they run
into a problem (not caused by these patches): the laptop freezes after
resuming from suspend to RAM. The screen is still black when that
happens, so I have no idea what is wrong. After a few seconds the
laptop's fan turns on and stays on. Maybe the kernel gets into an
infinite loop? I tried no_console_suspend but no useful kernel messages
appeared.

The freeze happens ~100% of the time with RTL8822CU, and close to never
with RTL8811AU.

Adding "msleep(500)" at the top of rtw_wow_resume() or enabling
RTW_DBG_FW avoids the freeze with RTL8822CU at least some of the time.

Bitterblue Smith (5):
  wifi: rtw88: Enable Wowlan only for PCIe devices
  wifi: rtw88: wow: Add firmware status check for 8051 chips
  wifi: rtw88: wow: Support pattern matching with 8051 chips
  wifi: rtw88: 8821a: Add Wowlan stub and related settings
  wifi: rtw88: 8812a: Add Wowlan stub and related settings

 drivers/net/wireless/realtek/rtw88/main.c     |   6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |   7 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  15 ++
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++
 drivers/net/wireless/realtek/rtw88/wow.c      | 175 +++++++++++++++++-
 5 files changed, 213 insertions(+), 5 deletions(-)

-- 
2.56.1

