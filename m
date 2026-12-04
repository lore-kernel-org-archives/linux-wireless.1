Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421795;
	b=xnJPs2zUEDKlJrOyrdm2ChVpnZ1QiVTYTJkyiEcMTYh+aX0WLbkj+dPqz7XqT8ZB7AD5
	 MDSL08SowFq61SdbjQ6xfFb5s+jbwsoqSzUuU5OOwPXjGK1fCMXX1Nfguud+nkBIm0wpD
	 COFSJ/bD1nbVjQeyI/iEtUQeFXvZxP12BVV5qe+6V7lgWoi7Jry6MsqJyq3gXN97soiTe
	 wpxooySIIWQ7U8pjEnwZa+BTy58UrWa4eTqSP7hYXwSMEa1WBiVzSOHKdMv4lVmGEfCz2
	 OJA+ewqB9IqCQek20ViRS7IZi+d2UCLqUDS71vAYtozSiQB7amVZvXbGBJpN7qw/H+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=qwdoblgMSZ43ya1yGcwru80+Y03k9bPYT+Nvg9S6c8E=;
	b=n9MZ/3VspWtO1LvU1x0sZqeb6bK6uS2Qs3ngD0NagZjc7mGKqsABnqzPDsLKtoDon+aP
	 VYqCbYRi0qhxbhXyZ8y/MPmYMXmL0vm19haYRIjS+1XQDILS3ExrTfk5f3If4lyM4+v7h
	 Fq4ZdPoTDijvom9DIjkZk+EkbltpaL9u1NkRCHsj79F6EUZjhnvquQeLqhYEdCNjmq4I9
	 U5CX5eo7hpFK38qoVYbKhtUv03ujXm2RzS7uN5vrBAMC4sSFVZ0+kThSNeUvJaT2Wnla6
	 vBZEBziAMMMjNG38/PiRQ/l86RBXY8AzsN4y466l7WKW3L0KhDNJ5nVkVrjAGJnbmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4YQ8MbT;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E08606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 22:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4YQ8MbT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so8753185e9.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 14:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796421794; x=1797026594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qwdoblgMSZ43ya1yGcwru80+Y03k9bPYT+Nvg9S6c8E=;
        b=f4YQ8MbTJoIYhDK8k3IhpNm5LjHEepqmgDj2EtOOOcHoJBc5zJrRsd0lsw6iwu5QWp
         3tnE+DLD+m+6nDgBur3An/ztdmppZhceJFtbI1pQq8o/IpVZD8N8Yo1XCWwcQNNwIIwL
         nm4BDUyZc3d9LCHOPiOLNBRde1Xh4sCI0obJiNy5+Frt6djYt4HJgfS7ht5AJFC0p3/B
         M8UoY2w2dnA/SrdYoJHU+i5vVPS1c2mBPd72ycSw27JyH6RhUpAS9yQa1P4g81vmp0bf
         zpWeo6xHZv0s9CTricyQq3A05c1UWAOntw2fHOm0660X1YRqNFNuRbmio/TnETlWk3nT
         LCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421794; x=1797026594;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwdoblgMSZ43ya1yGcwru80+Y03k9bPYT+Nvg9S6c8E=;
        b=KSvivpOTCW4nb2gxmfwjWferG02IQm4JvGGqbzOnMyNUFbwrp/VDKB8Gy2IJmRmQcx
         BRRIFxRkWhqj18dtguoV+Tiel4wfUgi0Iv1jENJedZRG1xpWIDBGLyAKdp+LOIW7d4GG
         z18BOCZ8VujuTpLw3SmQwp3zeVCVLyY40acAmVtb2RSC0wkerW59NkMv4BwY2s3op/B0
         iSJj7WJ0B7qTEyuon39zPrvSfG5N0gB98Wpq8YCR8aQbE2GHzqdzBIblmnRaHl0Sv0Wm
         IGOYs2zK/j9Z4saNoeoq5YHLtJFwBM7/RV2JLq/ySK4z7TsRmiZ/BVF4D+5FuHpnOJWQ
         N6JA==
X-Gm-Message-State: APuU4Z9QHuC2HzSYbbGyGSgUnZDZOMCrV52bnaVSqUZ1nor4kpA9i61N
	z5/Hj2Fd56w7UyPabnKiOKdbgFBW1nIBPLUFrn2/QKkeN2jCLY64vk3asCA1AQ==
X-Gm-Gg: AZFdTZfP26dcfPbdq13i/Lp1uxbBLCOg5j5R1coSgTlHOe9Nbz9jJxVicHZNnKcQVm7
	9z6wO0clNksRi3Lz7AVfMAdDndi8iBWwY1Zyy7zlNrODIcxOT3zqaIRm1d7R+Bg7vNVKc6Dpmka
	BNxZ42q6o4BNE1Ye7V9G25yzjeajYhql7kuy6aZw1kBNfNTOCCAb4bJfUvFWFQkG9Zzke1OZBFk
	m3I+C70cpmmOYrZ8G0u4LE+0Tw+YbPmAKmDW6oihj3jk3QkjV0cY1VbcEJp5gU0+jQkNLl3rs8E
	vo0qpR0vwFrfspz4R3gyVNzAzZt/d+pqJRNXtReAU6vZ9V99JOGPYO433uABPkAWe8/MXgHw6tV
	ufF+tEzH9MAaTscNRCzpxzqfJxExDI0t2JtuuHmLOVENnBjloPbadBQRfuOiDxkgoChB+uekIbM
	9SR4QSSNHLgRITzw4SwjPKjb115dHlxyJ+xPdUX/Q4Qv//oKUoY9xlWC3rARVAUfWqnIRsDSKY7
	oBmckK2WL1BOo9H0GEisG4aQ1oV5U2iQ2gj0r+V65vd4Cgew775Qi7lgpe0bENJsjNIi2BE7hW3
	BnlAQbIjyxD0XzZQg3v4JYam6OEFrY4odMK/
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr64876655e9.2.1796421793668;
        Fri, 04 Dec 2026 14:03:13 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm199194805e9.14.2026.12.04.14.03.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:03:13 -0800 (PST)
Message-ID: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
Date: Sat, 5 Dec 2026 00:03:11 +0200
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
Subject: [PATCH rtw-next] wifi: rtw88: Iterate stas non-atomically in
 rtw_wow_fw_media_status()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

rtw_wow_fw_media_status() calls ieee80211_iterate_stations_atomic() with
an iterator which accesses hardware registers. This doesn't work
("Voluntary context switch within RCU read-side critical section!") for
USB and SDIO because register accesses can sleep.

Use the non-atomic rtw_iterate_stas() wrapper instead. It needs
rtwdev->mutex to be held, which rtw_ops_suspend() and rtw_ops_resume()
both do.

It must have been forgotten from 78d5bf925f30 ("wifi: rtw88: iterate
over vif/sta list non-atomically") because no one tested Wowlan with
USB devices.

Fixes: 78d5bf925f30 ("wifi: rtw88: iterate over vif/sta list non-atomically")
Cc: stable@vger.kernel.org
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/wow.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 16ddee577efe..9de9144e7e04 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -468,7 +468,7 @@ static void rtw_wow_fw_media_status(struct rtw_dev *rtwdev, bool connect)
 	data.rtwdev = rtwdev;
 	data.connect = connect;
 
-	rtw_iterate_stas_atomic(rtwdev, rtw_wow_fw_media_status_iter, &data);
+	rtw_iterate_stas(rtwdev, rtw_wow_fw_media_status_iter, &data);
 }
 
 static int rtw_wow_config_wow_fw_rsvd_page(struct rtw_dev *rtwdev)
-- 
2.56.1

