Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679782;
	b=uUpG3tQG8ZFAFmv/Di0TLm3Xfrl8xL3UetskJtobsuGG8ElNuNktdosGTdZ9hBI3FZdd
	 C8Ij8DdTFSnqC7uB7s4CrPXoO6T3QqCY2oCxStheDITwmoEL9pTaVV88XNWsNASCbMbZ+
	 bsLSnlubrngXLpn4SG+MuAjaivhzjpqbjN6pCPGsoqzHwYV3i5odTP/xICgRxQTT0A3Kl
	 /eSNpK8BFlkRy3ifAHCvqJL2o8lR7xmr9sZTl86j4sO1QJjuPL4I8yQta7kEB9ydPHRau
	 MvmPkTAWpUOcnPGFkEgKyytNelxYdxz+H1r8cHhib+ARsVVe9K3sfeC6cQbNsBRgk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=mXV/iKNdLw9LnJVbXplsPHW2f7gQc0rOme51/aX5vWs=;
	b=E1l5jczyn4U9wM/cJqe/UoECB/bmmNPmKp2qnpzKKeqZeGmQSGAu7qrOOgOxdUNekqzI
	 mUThj5SbDamQDtGM13eqGnvcRZgZbFSmQvIdySnlT4FPqzwjv+3Y/STr8jvfvHlzeQ2nn
	 D6rZK0WX7KgbXTuXNlyt7Gi4Fy66RC51T7rkRPULNpcLPIBaxUR56tysknIzzZl9LGHQb
	 2uxZbTiWk9YPdiIGu2GU5kpaR+d9rMn9b3ulXi5VBvBIn2Vd6R+8moZEoMNuG6t62a0Ng
	 jPCXZFFentEJj26fCHWy+7WJXurufEu2Vvkal+8hfiSTSHxhZDsXWIzOYugk4nu7nXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Apqhm21a;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C81C606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C81C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Apqhm21a
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2313245f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679780; x=1797284580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mXV/iKNdLw9LnJVbXplsPHW2f7gQc0rOme51/aX5vWs=;
        b=Apqhm21aAQ2gw4zGhxf8l7YLcm+8/FT8hb3ZMESt3w3KzZHiO5djBGVC2nEjzcnPl0
         +YI03bfZzGSwccHLuIoQ3e2ZcgUHpG8FRoAT91XUIFJy22sO/1O06lLtEtnX6+9FSjXU
         teLFxqikABPzsYwYmkdldv5a/WgAHeonG0GUla7BoGs2z+C7b4iY3ae26ECQr8NFcwUj
         fi4CTkFz2qpvn8aOO9+y9QMQ2O6XFk5CI2WzRT0Gfu5V5uTrO18vE62MoGoQJpmirdIk
         1sDH67+fBWov1IjvOL8g866GeWQSkGOyyCEWjSHYqG8LEX8jJGO5xDwtmf1F3LeI9z5A
         FI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679780; x=1797284580;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mXV/iKNdLw9LnJVbXplsPHW2f7gQc0rOme51/aX5vWs=;
        b=pkh+U97Fe952n790MLwda7FGxdpL4sV//Y5aOxcfQqw71a1/L685/XlyeA+qxH7AQD
         z7U334HR4UaweWX+spRBZ/pugNGU9CAfhUpyfm0BUZ079UOqJbyP49424OEKXrc6Ifzn
         O+pkv6C8EUsZ56yyyyJygbkiYh+DnGwOKVdjqpr/vEKUbwbg22QRMK8+It6OShchyovE
         lse9qspgKW5KoDvMWJ0FMZNz8cHiqlv3QKlH5G3AJsVsY0DQhE36Kvwxg05Tg/0lrvCS
         nKasV/KbrI0gnoWS9I/UBD2uur1j/54x0/0vEt8ttQ9EgKfgw4JEkXEwW7LJ5g7/NOGJ
         a0Sg==
X-Gm-Message-State: AB4q+uFJU2dJhjcMk9S5RpAyOKPkh58cOBHw0htq5NTXgYRhKX+ChKXc
	SMVhj+r5jbYFA2/mwZflDgF+eBt1n69oqUYMu9bcriRQ+ekq2K1GXnDzP6Y07w==
X-Gm-Gg: AZFdTZebyKbP6SVrNdgEk245CQkN15l1/iG2zVrqlVAcUeURn2jz8NiTBxmmzbbDa8x
	pXyUuN//QJdUrn6qqpnpnGPJEdzQduD0p3YXYR0fqNZJ4muWrcgcBevA3q6V629T7ftn2xPFIJl
	vBy4/1zSnRluqqHOUgD/qqjUaEQlkOnLK3QDPyHwhlaasQvgOCoAyC5k7+o4tXWqpOBk9Odop4o
	MCD0qh2hBWwIz1324AJCjohf7cHQxSoR98f0NbETyp/mkdgy3FKFwqJwN5D+ek/JMzbFUjTqDUg
	ITgg7W/b2MYov7E49WOxQ+T8u30QbO86wX5xCo8AFYDwOLPNKtoClwOMvUaRmHjr/gU6NweU2ZH
	FgyzN2SUe4M+0awKzIBdyfETNdr2QPW0Rassg6nDcyfaUA/NZRlvWuOJYOkGixPzw+j6U7e2RaE
	9cBi8mxGV5PnpgbS4LxZ/Lj1ziz6hF20BpUfhJVJkQRV267b8zHUXQUDkdN049cLA29f8YIbXQd
	fmHDxZUsf3D0WC3QIJTVcVTKMcs8AeY1GMHBXjHqSAkWCGJsHz4eznn6rE5TjopNrVkmxWNdL5E
	frRPv02Uqkp2QgF9T6zBRk47oTsbGZcg10Lm4A==
X-Received: by 2002:a05:6000:1786:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4d1ecfcc876mr24687270f8f.52.1796679780399;
        Mon, 07 Dec 2026 13:43:00 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm27184441f8f.18.2026.12.07.13.42.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:43:00 -0800 (PST)
Message-ID: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Date: Mon, 7 Dec 2026 23:42:58 +0200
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
Subject: [PATCH rtw-next v2 0/5] wifi: rtw88: pci: Support an older design,
 like RTL8821AE/RTL8812AE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This series extends rtw88_pci to support an older design, like
RTL8821AE, RTL8812AE, RTL8723BE, etc.

After this, another ~20 small patches can enable support for RTL8821AE
and RTL8812AE. Then rtl8821ae can be deleted from rtlwifi.

Why delete rtl8821ae?

 * RTL8821AE loses the connection on 2.4 GHz several times a day when
   using Bluetooth headphones. Most of the time it's not noticeable
   because it reconnects immediately, but sometimes (once so far) it
   stays disconnected because it can no longer find any networks. No
   clue what causes this.

 * The mouse cursor can stutter when running iperf3.

 * RTL8812AE has a strange problem with TX: iperf3 TX test shows
   drops to 0 Mbps every few seconds, which can last several seconds.
   This happens often.

 * Most of the code for these chips is already in rtw88.

rtw88 is not without problems, but in my experience it's more reliable
with these two chips. In the 6-8 months I used this code, I observed
this problem with rtw88:

 * The top speed is a bit lower: ~220 Mbps instead of ~300 Mbps. In the
   case of TX, the difference is due to the EDCA parameters. rtw88 uses
   the ones from mac80211 (rtw_conf_tx()), whereas rtlwifi uses its own
   "turbo" values when there are not too many non-BE packets
   (rtl8821ae_dm_check_edca_turbo()). Not sure why the RX speed is
   lower.

v2:
 - Fix the IMR_RDU issue described in v1:
   https://lore.kernel.org/linux-wireless/2033f1b1-fb12-4a04-aef4-923590e64463@gmail.com/T/#u
 - Use the existing methods to disable ASPM and CLKREQ.
 - More details in each patch.

I didn't forget about renaming things from "old" to "own bit". I will
do it when there are no other changes to make.

Bitterblue Smith (5):
  wifi: rtw88: Pass RX buffer to rtw_rx_query_rx_desc()
  wifi: rtw88: Pass TX descriptor to rtw_tx_fill_tx_desc()
  wifi: rtw88: pci: Introduce struct rtw_pci_gen
  wifi: rtw88: pci: Add functions to support older chips
  wifi: rtw88: pci: Handle more RX interrupts for RTL8821AE

 drivers/net/wireless/realtek/rtw88/Makefile   |   2 +-
 drivers/net/wireless/realtek/rtw88/fw.c       |   4 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   3 +-
 drivers/net/wireless/realtek/rtw88/pci.c      | 188 +++---
 drivers/net/wireless/realtek/rtw88/pci.h      |  43 +-
 drivers/net/wireless/realtek/rtw88/pci_old.c  | 568 ++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/pci_old.h  |  45 ++
 drivers/net/wireless/realtek/rtw88/reg.h      |   3 +
 drivers/net/wireless/realtek/rtw88/rtw8723b.c |   2 +-
 .../net/wireless/realtek/rtw88/rtw8723de.c    |   7 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.c |   2 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.h |   4 +-
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |   2 +-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c |   2 +-
 .../net/wireless/realtek/rtw88/rtw8814ae.c    |   7 +-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |   2 +-
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |   2 +-
 .../net/wireless/realtek/rtw88/rtw8821ce.c    |   9 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |   2 +-
 .../net/wireless/realtek/rtw88/rtw8822be.c    |   7 +-
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |   2 +-
 .../net/wireless/realtek/rtw88/rtw8822ce.c    |   9 +-
 drivers/net/wireless/realtek/rtw88/rx.c       |   6 +-
 drivers/net/wireless/realtek/rtw88/rx.h       |   6 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |   8 +-
 drivers/net/wireless/realtek/rtw88/tx.c       |   4 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |  15 +-
 drivers/net/wireless/realtek/rtw88/usb.c      |  21 +-
 28 files changed, 860 insertions(+), 115 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/pci_old.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/pci_old.h

-- 
2.56.1

