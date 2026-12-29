Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570981;
	b=v2+E+jQDtghWE2PgkZeUk5a220j7GwhEk9DB2ecEQ7Cc0Y9xIMiAc8IR0O+fPGmNO1s6
	 rXa8PhjWCbC5ZwSIywXZTXVWSrtGPJjVBireMjB7hPrREmgTQI+GnyK4ovrCdMIyOwtn8
	 UmeqaLiOOS0OvOTv1qJvf8G396NUYuWRUPlv1K0OfJs28lBrmGYpiuFfU7Vh8LHcNYydp
	 fQlWXqh1OxFRG9G3cd44Mho6vpkbDyYH2HUA9sCL0mkfVv6Hn08ei2nPp1+VF4x1LJRND
	 oOIhr+bgtgXJ1han5Pu2W01rgSDRNNSXwQt4MLf8ozMZFdd+6uEVX/pYX0rf6d02kVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UU5/V4/eLmV1PqbOgjrmmz5N8hJ5csANgAeUDMvv9Ns=;
	b=AEoubufoi6+FlKaIZhBHCWXjQkP/O5L/Si4bO19qN+fsf9l9ZFqV0/0PhqeONVRvFW2k
	 9Wajig4KTVSoeBtsxgizZiACeqPF9Yhh2x5bGWvH5hQIlbJ8xcG69EUl96EgfKHUnY5HO
	 PVFtT8qSkbvk42xwqtIsf32LnJwPbGa1cyv4HOFHgqFnGxeueMAVq9quYCKvjQsVmObQd
	 hmqdW4ulTQIkVtt2jgE1XFm7eZ0QKavs/GJIp5UT8WTB2+I6fBzJqRaASTpqMkHc+IYEn
	 p2N9OkyxXV1bQ2Qzofe7dwPQaeyYpGsD6VZXIkdwJEpEVAabq3ESg3gOhJh2O2YrAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snHqTAxy;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808DD606A682
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808DD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snHqTAxy
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so52701915e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570980; x=1799175780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UU5/V4/eLmV1PqbOgjrmmz5N8hJ5csANgAeUDMvv9Ns=;
        b=snHqTAxy4Tid6JxGUF1NeBgmccdtC+dd0bB6VZjv7yIg60qkjcW4HiBXjDMsgt3UtM
         pRp8VqTWuREUYRlIIE9NFy++VE8wyY+xuXxdStXX+mLgJNMAGyiBIKq2jxl6gTNxka6w
         EDXy6m/GP9rDsFP3PUg4Rp8hCSzRbBJy8eGFecOwO70pIhiVsRwJ4AvHD6kPQ9F28fGi
         raULBi2lwjlC52kk4jz1TTe45qLsUZiS42CNLzFLkatDqXKtuc08uyheDLMf0JZYobZD
         R4U6mO0IdonMmbt5a0sQia/HQuNEdxUKo7CGnHKlrkGUX+LdMDrODCTtRGYhCY5aFyFg
         TAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570980; x=1799175780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UU5/V4/eLmV1PqbOgjrmmz5N8hJ5csANgAeUDMvv9Ns=;
        b=CO6UjqoKYR64BSjGSYz6P1hd4u40npQzOOTTllLUiwXzRvPvm/5zx2RtPDEKeupik0
         g3ZNeef1c1JG6sX/3ZwFCRGC+7tuGhn++VrM8xFpiP2gI3k4lxaKcymx9OcAj9kLYIq5
         3utJfeWRQNJP1JTm/00ycgNFUrRbukr78iEiigVTpFmwHl3GufeTpNzVnVdJ42mgtfIE
         E5otJ+lqZ2JxtR+WL4NEYMTjRFhm7PHaNrZd8YNqhF2vIujnRtSsXCjtVstH4siU3iTO
         XQw/m3g3Y/jTEGN+HhltQt4xPWDylu4xZmyY/Ib9IYHr1V7fUWqIsV9V8VM+garO/V34
         FT1g==
X-Forwarded-Encrypted: i=1; AL+hErFtr8HcnWgYn6z2jsJLikyvD5SD1zmwwvMnbnx7dlbfbb2fJt2O4YXxTCaCNa3Mjo8l+sGfnN7z+i5AWc+ibQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uETvt04eytwlqIpmewuZPSThqXoycbclxdRS2O/PJYacQ+oes1C
	eOd/24OFEFSsJ6V3I2AZKxNpaToYp2iyukCXYT8UR0xjmiZhaT4hJgdz
X-Gm-Gg: AZFdTZd7llj2tDvmfV17K5c5g73WqOJ46rNgApRrjq2w2NfC2N05jZZJvSQkcoNYnq/
	DM1RXfRdB8rBhcxsgCVnWkpAyoHhngE7m0Iz4nBmXrMb053nWyo884DnlFlbAenz1I0f8eS6ulI
	s/KB4YbzLM9+Lp9+lBZ+9oDxxHMlRHphzmG9FouMsgOXE4F+Ytekmw3PqsySFsWFuNrc8SsaPx8
	TdmRPn9wMr0QzLYHGsj/q0zxVpe3Fa0PzzapYxPalhIUn+kaTKZJgiYZ9cnXbgkbZr8GNXbmoFS
	LOHMKmIGfrliyGaxatiW5j4dX2Y3u3wR2dN3yMs8BhlulKHHV66jbYvsP7+XsPPOjyY/vBVqrGC
	2JgVIwqac29DxsJkERAPUHG2wYyDnZFjib36DeUDYTI2dj9UfaMtsTO0AxCqGaeTByGP+VipDOx
	NCZUPFq+xfdmwZtEx31nptE8rhYcLHU6gP/Pfl5yfzwuql6Jsbu39QZJ0OqGoCLHE95ISK4gAUM
	8Airv7rcszvyAsyfRBTP1QnJj7jbXWXToy6V5y0kfh8l3ppJ4MPbQqhRDF+yWtRqbKXt6hAyv5J
	NloeOdPmAmngcDEAaRvgEMyMzPzBmMj3sFqMKYgvdgZavn2dU8mE9+WD
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr366523745e9.32.1798570979800;
        Tue, 29 Dec 2026 11:02:59 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:59 -0800 (PST)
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
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 09/10] wifi: rtl8xxxu: fix the maximum number of stations in AP mode
Date: Tue, 29 Dec 2026 20:02:49 +0100
Message-ID: <20261229190250.3651374-10-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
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

max_ap_assoc_sta is max_macid_num - 1, but mac id 1 is reserved as well
since the driver supports a second interface, so the stations start at
mac id 2. The last station an AP accepts would need mac id
max_macid_num, which the chip does not have.

Set max_ap_assoc_sta to max_macid_num - 2.

Fixes: 5ce0d7e8aee0 ("wifi: rtl8xxxu: add macids for STA mode")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v7: new (Bitterblue, Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 56acbf03e03f..0a866f978cd1 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -8120,7 +8120,7 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 	hw->wiphy->max_scan_ssids = 1;
 	hw->wiphy->max_scan_ie_len = IEEE80211_MAX_DATA_LEN;
 	if (priv->fops->max_macid_num)
-		hw->wiphy->max_ap_assoc_sta = priv->fops->max_macid_num - 1;
+		hw->wiphy->max_ap_assoc_sta = priv->fops->max_macid_num - 2;
 	hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION);
 	if (priv->fops->supports_ap)
 		hw->wiphy->interface_modes |= BIT(NL80211_IFTYPE_AP);
-- 
2.56.0

