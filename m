Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551694;
	b=qaNFzlV+2DgieAy/25xrNWtZnd3wDPXdcnU+P3fKW3jRFSxhDEJK0QOAuxVkZqcDCh9e
	 fJOKihgBdOadaSEmt0A1XqDhDFJgmveurWPiDC9mys2pmZpfDokmvf9jh79ojx0E5dOuD
	 IkFceylmcqSF6cKySq79AhpKqgZavITDQazk9yj9MRwSp7Rq8459uwc31JRExdSZYSlAt
	 k/KRk+FljCXVoUtyPT52rIZ/PJAIue208b2pyOwmpQIdA09HmBDUvdAvNTwbBFtAdM60D
	 +RXRkvky5ojpb1vtaKhxN0mISeilavooA5U7sE84yTUT7BdGWzw7rkcMFFNu1Ed/Xgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IQS/ErQ7xtIfiX2Av7JO2p3zDxnodDE3kA1FFpw2vuo=;
	b=xmNdLSpvIqLeRoK1wCv0y7JVsMbDp8KcBTTkp1GyUBmU0Me1RRy0/9UZSRi/PEZe3S1I
	 WcgR3xit2c00N5YDPA70IxKNxKqLwlUcrJdCq/W5eboyC0TrFHoiJntSdsXVF0LcywBRX
	 J+wSmmjE/ZFvGmQu0KbJaPwd4wzY4bYCSY2/Cx+tLkMu0bS/XwhZlUfyx4fjbBrxw76Ix
	 Qmu8mLjnkE2GlN2My0uumRGW5TgkI1cwDvIeV9CxkSNqWhJrS/4wZwJCelhtCHg0lBUf3
	 4fpo4VVyDYBnUpF6O68KTHJPwndCQbS8qq1BRXkqEudAWwIDy1KJL9NmODpcWocgflg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AkpjO3/u";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2558B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2558B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkpjO3/u
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f72cbf9d45so42956115ad.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551693; x=1799156493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQS/ErQ7xtIfiX2Av7JO2p3zDxnodDE3kA1FFpw2vuo=;
        b=AkpjO3/uqBnDFi+8XbrWzSyJqfSvWg/CHid3S5blfEAR69F3xn1QMYQObc2muoQbzn
         Rn1LIBgpkqjjP6k+4+sE4EDfZMgV3m2ef9I1nXhqfhEAVEGCGcG0dT8RXPNilyUNKp6z
         sxMgIlZtMT3fVzBr81BCvTVMTjO4A+JQkTJ4ki1RMaLS2LQi8BwCdj7jS77FxWoXT6mM
         838oU8ivBrLFN7zKX5fX5/m08Jm09Ll2TD679SK4IjKsF0b3YWQt6QJDqrOFIJKMpL6k
         R3Xpe9XQ75U7ADApjLOaQfIFloOoAPIzU1IeZkQF2VdqhIW5SDxMsiV3YcyH22nd8acZ
         ufFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551693; x=1799156493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQS/ErQ7xtIfiX2Av7JO2p3zDxnodDE3kA1FFpw2vuo=;
        b=DzL2aTcZs1ma1FWTyEFBJDrjP14Oi1I1S8GBKZEfFOaBv7I/AI2UUidVuXZrN8mt0r
         gLA2mDPv4Jkm5n2xpBmq38O1H+g+q3H5yv2c6I6ZNmi/06ailRTCuS8cLZa2uk4yCY4j
         rwn2piVgo+SKYRz/K2YVKlgdBsovTO+jYebpski3GBqf7yleCxfKKUWXjviD+cbjSzsi
         VjHklaVh2mKw+kJ8QpDh/Lg9EWr9GqMlCjZnf4bwfoqp+toH2GGiBvqSNY5cXLjYGt/P
         UKb5i+pvCrF+plJ9INdYnlbsnpI2Nz80v5NVW/TwQcnlQ7ehKCJAyjSW+IToXbA9xtYq
         e3iw==
X-Gm-Message-State: AB4q+uEuRW7rgu1TdaAOxDY5aQJjHTJKRtsj0ig1esz0O5N+m36Jn35y
	6Zy+6Y/Q8HRl0U7ZRqkuEnrJ49VnjHoAEjWIzoa4gt2ob9snI1fvAFMUsWVwHZud
X-Gm-Gg: AZFdTZczfzPK7CgY0tlD89ZqrrovSdHAtpKYOtRJt/zpx4h5r5EPLImrDotIIzoe63M
	T+gXkfIVbtOUPp2TvNJ2TbCpU5TuUvBjz+wjZN+YaKBxFl6QQa5t+lX5DNO/nWZRkdFN2UDHjbI
	f3ZKFuXXkaPjLxVH/HW6NSez1fD+aN4eSfUw+oDGwpGmtGlI4QOmC/VI8NXjITygd5CsTCKRhx6
	RoYFPxZB+a0oclwasXf5x3UU1eoScpbe06+DkdNBDwx5hkccjrPE0tE2jvihAIo8u1Qh3ymjwB5
	2eY1yyxXLdCKuvPqv3xjNzr2Ph3k1/HFWBozbVdVW86GMawwoir8QBNdE0xO+sjnbuTwABgJPWD
	mUDYFj4OvMjETxPVgMK6GlhJ0JPPqFwCkspqjPsvv76cFe8+isqzkei4UDFOGKhtUnAFazRXOpH
	wGplEv0lL0SpXv1l0ijXImGVlP/t+4oD1tA9WtKG1mKFMR7ndUsp0ooLNhg1MMIIakSAu9iQ/x7
	I5CXP0KewEs4eSPXPULhLoD5B4LQh00kvDkgJG+a9sCWJ+WDuiLC1DN+y71L5DEG6USgfTzdf5N
	NVDZy0eCFmPbVnKC0LYrsLGl+QTjvpXvPDQakvqJg9pfRPu1GeXc2J03QKQQ9psp3J+ZuH5++Nz
	gx2rJzE+G96IlEtUj6uGJU8rLTKR556AN2xu7I8mj22cGdZ2Tsj8qB/rx6gTvHf2iSw==
X-Received: by 2002:a17:903:388c:b0:2f7:3c82:7512 with SMTP id d9443c01a7336-2f77215dc41mr162357185ad.55.1798551693376;
        Tue, 29 Dec 2026 05:41:33 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:33 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH rtw-next 1/5] wifi: rtl8xxxu: Use the channel width for the TX rate at association
Date: Tue, 29 Dec 2026 21:41:06 +0800
Message-ID: <20261229134116.810383-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229134116.810383-1-hjf3108@gmail.com>
References: <20261229134116.810383-1-hjf3108@gmail.com>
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

The TX rate set at association has a 40 MHz width whenever the AP
supports 40 MHz, also on a 20 MHz channel. RTL8192CU and RTL8723AU never
update this rate, and RTL8188EU never updates its width, so they report
an inaccurate 40 MHz.

Use the channel width like in rtl8xxxu_refresh_rate_mask().

Tested on RTL8192CU. RTL8188EU is compile tested only.

Fixes: a8b5aef2cca1 ("wifi: rtl8xxxu: gen2: Enable 40 MHz channel width")
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28119de..f426b7e20a04 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4932,7 +4932,7 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 				sgi = 1;
 
 			highest_rate = fls(ramask) - 1;
-			if (sta->deflink.ht_cap.cap & IEEE80211_HT_CAP_SUP_WIDTH_20_40)
+			if (conf_is_ht40(&hw->conf))
 				bw = RATE_INFO_BW_40;
 			else
 				bw = RATE_INFO_BW_20;
-- 
2.98.0

