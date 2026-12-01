Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117674;
	b=FY59HQ0FoKkthdAEaWdseGp42OCD3V5+SJlzwGu3ABNyUZI40b1L6jwkLhT6+d3g2j/b
	 9r01GSevu1l8j/BpI+WhPmHWV/q8K49U0UBVlc/Um099f/TTO/o3DvXds5X4uXqSCLhlN
	 LKz3tczz5msOT+7fJfyaw+we0ZeqSvm7RoAo5m3bBgB7rSHTjGWlLq+KimmaJ92khjD9E
	 1YV/1FWKJKzaXjHIHq42hprMyZmbw1pDqSWeBSpUtATi8ca/hacQSMYLSFnbjGG+LX5XO
	 GYEKugOX90wasFSYOUdk5wCzHcatiYW2kf6Zl4rKepREaAJZOMqz9r72VdP1S07Km6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LBhdqJz9G/9HlQoNFsM77ed0vlwIj92J/NOfvkmBIUc=;
	b=qp891gxeTFnDJM3LDTGrQL+GwPiI+gu54VcD0k0P5EaPM24xLDJZHvapQtnJaSbURRCd
	 69EdMvrnveZ3ce1zln0+fczZ9suQMh17PQDW7bweFaGrz/Ce376ghg76YxEYqo7fm8/+0
	 CbuhszKOBz1oJejkYU0l5DaBIKR3yECLv1amjyl8e+2rnves7TJhyxMxwCRZIiDj0uVv/
	 EUfkvIHZJ1dZIwLblUeDmKM9+/UKF2kxHyZM15EsRfbrw3ePSR3Bf2/+/msmJiYBwbK7J
	 GkX9nMBWZql/sqnc8OFCXz5mQgRhWzq8z1AjhUhJh8iTDRk59bY0fCmgqUJ13omTzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUbfRmbY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0194A606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0194A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUbfRmbY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8769005e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117672; x=1796722472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBhdqJz9G/9HlQoNFsM77ed0vlwIj92J/NOfvkmBIUc=;
        b=LUbfRmbYEWbUcQ2m76M/PiGX6CXfHxRxkE55zIpg9QKjYgeB8JMk6n0WxckBgVLLOC
         XIVmsP03NZ6MAa///5/pFmQd0JIlqCWUgdc5pMlqv/eG5Lv/r2+8NjDg6jxWTXkqrKEU
         oRKvIg+zyQcJhxByZV8EUSEjeCuC7wP9DerWYT7wqvn4aAV1Q54QmGGsm7FcB5pQjSXM
         VyBuxdVA/sxuGVwKJWCvOXX2pBGLmmVZ+3C7pxmj5MfPpgTtBdgl3lvP/osTmGM3LVLl
         K4wQd+apr0ue9JQJ6kUd7p3R5aBK+B4BOmnw4qdRNhhbB1wDFgyW02uZSe5fDdrvmtC4
         AIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117672; x=1796722472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBhdqJz9G/9HlQoNFsM77ed0vlwIj92J/NOfvkmBIUc=;
        b=Domwx+XJvN+ns7NdayHj+pERB/C5LUXsnGJY/WmV0WXnAqw+EUlqavfldrdo4t4O5V
         hiqgqYcLK0yKxybl9kid3GvvO05b3ghSyuRdWP/nmZTwzicIlfNeB3U7yJAo6qtP2PjU
         F50Z6lJijKW1y8aXhkA388lsENO5Vpfs7oDqU68sEeJ3vqPmuss8XeCM1eQS/wIK0gfo
         drG7v0QAOalHGuh6sYazf0UsA9jr/A/mCg/Fj3pJEPoSAMDaSE/i4BUy9XCZa8mERLkm
         4J8fLa5fzjebX87hJfTVZJ1KSXbCip50Ne5bxo65nmvC/AdlXfoRKVekHeeQzRPhty+V
         4mFQ==
X-Forwarded-Encrypted: i=1; AL+hErHXCQbX7m1f8lBzGQK/Te7ke0v3XjKrpb0uFTGJCVvA9DNkUlmV0t6Sb0bmFQFKAD6TPmMNpZAicK1K2fNI5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WcNXb28u0jrm95izPqxCoFVDVMf9asEdxGl5sEi0QbD9JSnR7
	Dq3EnIY5RHAHQdvJdfOAjFWGh6JbO088I4+Au6drle1UtEYCj4RidzFP
X-Gm-Gg: AZFdTZd7cy6JPnyA4x9DejL/q9xIkOEahvUCOYZhSjPK3B1nef4bXtDpxGjOTuVVi2X
	UoXC39JDUafj7tc1Hl7F8tHnZarIV3Gu+6BAjXUa9QUrZy8ZO/Vu2Tn0VYuOelgly9nnaV6WwvZ
	+bk8M8ajWmg6bIHVtSJArd5CQATAjn0zaVEoedLN7twQjtm37ZTF0tB0jLJUeGnT6tlAeZGjaJ2
	RcL7veAZDmn7ap+bJ3BWPttB7cWmaMhZnw/YS77n/aJhpSzIIIPP1mLeLhCF/PQf/9Eg6cK5k84
	meqRXZsUS8JB98EElwpHO5Tyg9qsTQKVYkfLtk1tu9owgx+TA4dDtn6YtGMcc/dUg/zCdycvBMd
	MYAFlMVY9fctF8wpGicewzY4C/dOSYh2KlPEZzVhPu5t5esNDLcUfku/UV7rkUg1uo5bWQi5Cvc
	GF3yb8d31iheqoUJtIpmdHpxI8ztBukpeoCI2xqOUPovNdOoncr51KeClwI3Jq1YZzw61sdRekB
	JzqBT5Lz0XO+XpLgKC3grF5wswHbJEJYfiYkujayH3a5tt6cOn0QQCbmSAfSR2V+MJHHT2WdSR3
	1TvYfdwLkxtMTdU3lK+ngprUX91iNKW3Qei0rFbH57HlzxSnFg3V5fBM
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr675312085e9.4.1796117672266;
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm685926545e9.0.2026.12.01.01.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:34:31 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next 0/2] wifi: rtl8xxxu: A-MPDU sessions per station, 8188e FCS
Date: Tue,  1 Dec 2026 10:34:28 +0100
Message-ID: <20261201093430.1771546-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Two fixes found while testing the RTL8188EU as an access point. The AP
mode series for the 8188e will follow on top of them.

1 keeps the TX block ack sessions per station. They were per device,
so in AP mode, on every chip that has it, only the first station got
a block ack session, and the other stations got aggregated frames
without one.

2 lets the 8188e append the FCS to received frames. Without it the
8188e reports some MPDUs of an A-MPDU 4 bytes short, and with CCMP
they lose 4 bytes of payload. This happens in station mode too.

Tested with an RTL8188EU on a kernel with lockdep and kmemleak,
rtl8xxxu from rtw-next: as a WPA2 station of an MT7921AU and of an
RTL8822BU AP, and as an AP for nine stations with the AP mode series
on top. The numbers are in the commit messages. I have no other
rtl8xxxu chip, so patch 1 ran on the RTL8188EU only.

Both apply to 6.12.y and later. 6.6.y still has the old file names
and needs a separate backport.

Mehmet Fide (2):
  wifi: rtl8xxxu: keep the A-MPDU session state per station
  wifi: rtl8xxxu: let the 8188e append the FCS to received frames

 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 28 +++++++++----------
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  3 +-
 2 files changed, 15 insertions(+), 16 deletions(-)


base-commit: 28f426f4ef946ca4f8ed4f8fa7ff16cbe07007e2
-- 
2.56.0

