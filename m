Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668591;
	b=uUEq7hgQCcDeBggp9TLLj4yBLgdbO/Ql/Z7j8hB5ghAR6Q+JGSz9bJsneO0RR7SPnk0C
	 jfP+jz6aJDtPcOhxFHUWtXi01I9tD57qgHuyW1IqQILQG3LhbWbQualnUPsSJwDoXTxEg
	 BKUMizScEr6cp/izEzzT1QeIbxLyQMmq9ErE+oPPXPTYbZ9ur5NlAEhHyNkvgp+MEvJrU
	 iH//1OM0VWMwoiXFSwhY//2EmsFjER2CdBu1eoEDo6BdpYNYDDOYLDx0Zj+U1Y5M0Rnbv
	 BSEN5iaAfQ9EtcsDLXfyjt69ZTQ+a4oR6isSiUTthjMWhvrZ661oGOnSPihfg9j4w/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=C2ku5GFbL9cMLIpSXPWAru82mj6LHyyZqg3AucSZvpM=;
	b=k2sYXmUgLXfSIEWFqOPkWvlMA8lUQzM/Kxe4bjw2pMYZGJArJjZdrAiPZ1BrPBYe7mT+
	 +vGrlaQo0ik7wqr5Y1GMxTivxrGOXzGfDkN1AVZqbpgBDCwJPEGmJ0/eNAo7hmI/2MPKJ
	 t1F8L/A4u9Ru6rFHuAeyDu2Ss+S7KCxm3bKPnXS8+Mj8TrWqAyN2tgpoZZjPgZzfYtB2I
	 f7J7CRBCCQRxFFEORf5Ls2HNpqqzz86Ljz2sUz3HGPh9K2k3NC7/d2Rf0OQQfKKNKb5jn
	 Jaymli6cC0GIUFFrhJDwxTZtrDaZqMdv0OFQ3OVxbIfCV/Ct9AAXyRGH3tMwVxiBj0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyII+vnB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DAF606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyII+vnB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2687618f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668590; x=1799273390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2ku5GFbL9cMLIpSXPWAru82mj6LHyyZqg3AucSZvpM=;
        b=HyII+vnB2BJSdFzAS9RzMlVybV5eNDMowOwASPLMUWf8dSIOWFaBIB+vy5mHHItkh3
         3kVo2OnaB3AqoePi4eU0jjkBW1wzigeOBl23ht1VKx18hQCc1rO2lEL/uFHpjuZIpWoh
         JYclEETkbyr3tjBKR0myglXDw3jFab4ACOSHEfgcOAKlBrB1ZFdgtjdU06aKkG7svK1s
         ok2q6ApXym3wUIgPlVxQqDFuKQ/8ExX6XoCzH10gQlL2Mb4ZWkaguiMpxaf1lEhq0sQb
         BWk1l4DdZBhUBKNmEmhodVc7bnC9qgByZuMn4IuHAFbeVh8VoANNhRpMMemx4P6PJDbv
         K3TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668590; x=1799273390;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2ku5GFbL9cMLIpSXPWAru82mj6LHyyZqg3AucSZvpM=;
        b=vaEsjvS7oi1XwLCOfAebUU5MQfvYdRSNhdnc09jUGnLruUqdTa6HIR21Dwyv9Ww4fp
         NBq4a1oqR2uk26lfGWoMBXCilLtlxJfpJxBnyb9ajQ3AgHBy+zMIkI2RH9eT+/+RvFsb
         V1r6iEY+DWUSnRIo7VcrSg7ORYK9c1csBX7ZiXw0E+T0qOWEv/d2VzHY1TaquS7FwE5V
         Pguv4r0NSegkvRfQTIuWXXW+KYcGc09Vk6cLzNbs4E9mte/yBUYyx9WtWIFac848XHkS
         9Iq8kB+Y2oZ6Qn6AKEPae/L91WgNawWnGxKFz3oEtFLW4LedU0zoExBD1HlTU11V8HM1
         ZnyQ==
X-Gm-Message-State: AB4q+uHA+wa/pXhtJplKjQvqEJhVsF6QM9gzmUwr3LhOImfSGTnln9HM
	u2YhEBixOIRADkhq8UPh8XNtA2rGmdW1yhOqf9vYwiwSTz0vm+CLjIjonSEDuA==
X-Gm-Gg: AZFdTZf+GmclR8zo1VsLWAZJ7bQx3UAaD8Aw3RZCDZ9G1KVDXTaOGrnAguU58h2KhiI
	9tDpHzeJtrpIVVeGRz5O2BqcxBMxDiNiUIGAGf6uDFfGDdt4daLQ3s4N1AnfCucmvaBKke7acrI
	QfzXvdpNNY5iAAp4SkaaBTbPdVdEeIm/khO4gPVz1fR8NLvrq1b4pg4E7mydPAo2/DA81jk0x4c
	Gdpys0S5wfGMEXYZCc4M0bBPc0LEVreSvZ2IxQC431Eq+K9LiJ0gDjPd2G/TDL5ZWNBIQuywmUZ
	W4sXh+O8Dg7Xd8cTM59jryYp9NrEZvl6Jp2e56Pxajan9Ke1f8PTMSMOaPA6HHN1I6xdF1rSbzi
	yaAeSLzbGfZrHhN3FKGyzsm+0rPqAM4SJMvMBpN3NrMShe6jw6BMTc/ipg4GOqSyhDqN6ftFey6
	KrfvurqSdaKpGvrQjp/esxF3UiRuPJp9Z07qwAAEN9twM37wOjE9mf+NZBpo8vIxbxVbfuT8hJT
	SAKAqt7s8jTyCLuYzxfmVAzqtUFxhTVPiEz6REYzSBK6lQqQ8yE7+MgZp5TdNLhVSv0XOQzIxbf
	eHPDPxI+S/T5bI/VJeca0THfaYzqzPPTq1HYd2Bu+UYjGgB2D3YR0h6Tmg==
X-Received: by 2002:a05:6000:2584:b0:4f0:e9f:901b with SMTP id ffacd0b85a97d-4f00e9f9094mr42448248f8f.55.1798668589858;
        Wed, 30 Dec 2026 14:09:49 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm48504952f8f.39.2026.12.30.14.09.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 14:09:49 -0800 (PST)
Message-ID: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
Date: Thu, 31 Dec 2026 00:09:46 +0200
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
Content-Language: en-US
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next 1/2] wifi: rtw89: 8852cu: Add ID 2357:0151 for
 Mercury UX30H
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Add the USB ID of the Mercury UX30H.

Link: https://github.com/morrownr/rtw89/pull/136
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/rtw8852cu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852cu.c b/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
index 2e46b05b05ee..bc9b66012e2b 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852cu.c
@@ -118,6 +118,8 @@ static const struct usb_device_id rtw_8852cu_id_table[] = {
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0db0, 0x991d, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x2357, 0x0151, 0xff, 0xff, 0xff),
+	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x28de, 0x2432, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&rtw89_8852cu_valve_info },
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x2c7c, 0x8206, 0xff, 0xff, 0xff),
-- 
2.56.1

