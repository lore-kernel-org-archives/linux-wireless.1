Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647891;
	b=TVUImwaO951cEgnirIOBEcyW0Yid/n+nInVDZhF2fcJgRQWqw0O4Z+MLvY0ZRd8NewYJ
	 ZSSPr4zDDNg41AIjN3GOsAOW9BazuXWcF0ajjVuGDy+9WYblU3iWumQLiH2cMryHEt5i3
	 YjEtuRu37xsYph2qIsqMh7wwO2SyWQ5DavBv9JYha5L0bDR07tncumY78UzP1xdse5Tqa
	 EQ804nZJwuadzWmEFaRlgFxC6FjvNft13UeWt+7MpKkOexpXAaywfZXbcKrW7GZWfPVGB
	 DXCrBrOvkVx9QE9F+dRp68U3DC4rfK6vpFfU6Sb8t/Apt6/P+Mka5qFsLgDuFxd7aUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
	b=JvkP8nwurbm2TTLkx2nw0I5RxwUXbKFKorrdmHkNfFqBT+5latUnL2TFkcFutZVXyq3t
	 +g00hrvg9qEFL5Gp0m2WRF8zndBv4gfxnFM8Wqnoe6WRyb5AqnYmMpkeE+mmbYurUiB8B
	 70dinrfNcygttduMMyi2EnbblPyJJklwobMFaL5GNYilILUDZ+bP31jjojTPzWDRSpoFB
	 H5ktzs6luUh5pVczABI6af3rR3BtARLyK7kokmFG4rS0/wRAJF1mR8PrshyuU/LeHe6Pg
	 Rg+PIyNX2iSqhbHD1FGiNs2aTtgg8w/cyi9QosMUe3YLixIgqcsufXXNUhYmH3dJwvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BwST/2X3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4837A606A322
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 12:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4837A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwST/2X3
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso29218661cf.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 04:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647890; cv=none;
        d=google.com; s=arc-20260327;
        b=rBwwVX6aBkqwCBPJyQuz3DmGPmNO9tfiuDNhUAhMJn97yVOLyhQgIp/M8UUCxk+MBP
         +IiVcDhppW1kCJuc4+LeVPknBaIuFq88e091gqKZUGhor+A9cL5qVg4PYUS1Ge8y7mLd
         ViVxsMUw+X1EE36s21BkX36N/sagvK2bTeRe46/jd25Y0WOmX0fsxAy5LPL/lQF03qsp
         kUnnxWAnaQqJ0bcmswGFYJDd3tY1rk5yCJ400vOuxiniy+3KQv4lgIQfDJy0o0n8uQbT
         8Tpma4f7ve7y2us9dfAHBi3K2GAAnT8temy82fLkM6aFj4BvUX9FFYkEX0Py4Dd/wcy3
         ObGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        fh=zquCFsx8CLHlk0dLh360LuFsDjsiWh354zmwYhRgEIw=;
        b=gdoOvggpP7yy9wamWt2LXlWe9IHsuL5Rb+KUskUERsBk8Qvz5WoYp3TIuqF0Gxr5Mh
         mxncpvJ6tShKipt47SV1AE+Fv6jyRnUB/npVDEK2jN/VqCa6cyBXnb8/AbSZK4q5FV/I
         3nVJlRcvoQuAwXuAdTzXh4zYmnlqWi0QFN5K48r8qOjqsmyvTYc80eiAOoWnRu67Y2Xe
         3J84wdtoeaFH+19UdL0stvcNn8dBY0m+J4yEtGKnCUQwe5fbuKx3ft0CXns6Ufmehcrz
         htXIL+z09rR54fKm0kdecmC4sWmOKXzgj15Z41U2Zua/3nqI4sjZuTqKukD/C7VqvJlj
         t4xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647890; x=1797252690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        b=BwST/2X3M+Ymp4SBYVDy1MJ9iDACBUiGmxqA2tgZ7wtOEuEi73meP6+Bc1xCqhQVmQ
         myVprYdpiM3TY3xEPn77xdvi3fYXo/KSbWjxnLX0e7jCfTJEUuwAUX9WlwUPnjwN3Z7Y
         aliJQra6erR0TFhqu1Z9sNIIU7W98iUIyuY4AOrbG5uBCxDC4zLwhowxj7Nw8K+RvcFy
         FNXG7pT5g2hWeWdJsUVujuno/rA/tqi2emLXSA8fChgG9ahyblluQSljfAE2iA+XKiuN
         OdXhRxFOTZDFYoed2Itohfo8pvjbEA3Gx5ndRYNbLnl1iGYtrrSDSN3amWU9z61Hkoj4
         gaHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647890; x=1797252690;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        b=WBisfNgDuG382uh8eihXmmj+e2M+dUZeTFLcSjcqz/MsKvFffEdxxpQDOWYN5Q63RU
         c8c5j6UW5mm1CXD33I0nYrDRJkxv/d2nGyQ1zNHhdkyJbQkY9z7QDJYALWKnPN0EFlRI
         5Om0gMeW3ym4MQKZ+ie1JNL0nhKyDprqISbM3nFaZco+SXMQLcXujRV9tuHvJXnl9+vs
         nUr05Wfr2T7YUE8GMz7x70fCO/9Ng+aOd2LYC7hk8JRwcDNGjPtMYapbGfjlaadXt68+
         4FRGal4uC6awszLdjVR8jgk29BUVzNZV9iKYJ2E59rRNJa990ZSH9IQ50iphCrQx1epa
         3EfA==
X-Gm-Message-State: APuU4Z9Vay0WjSXcSQ38AfpE8mAfSoJ833oG0OGLc4V6u33ZOdKqrju6
	7uwGfFdGjoyq6G74KblX+cPQZ7PionRDc/gSXczem89zxAtb5dc9RgbsbpMJI8xGwrIAW3kd4uq
	gVr+P1y0gcTpxmmlcPstW0M8bqkW6bqM=
X-Gm-Gg: AZFdTZcAU7A3xIwxqg23wXSCMqHnTB7Py9/E3UqBLQP3exW7XegGZKI8xLOiICfDNww
	GNDm7dcvGeCLM4cvwc008xAV15Nu4CcyfA+Zg6EniSFFINKLAMnRcCJmfvAjekOnU9bw4zMk92v
	A+TNusg0fvXrZjbyb04ICMV5ci7iTMA4/himsCC8XpBWVGf5Hld+823v07uA/AoPwKjSQ1wpGeD
	KtO7k+lhhmt47sKAOlFvrrJzzMQhLLCxNYiMCzDl8Y0OLwX5ARAlTKuQz4cISOjDSjTbt1IoKL8
	vxqIAdY1uzI4Ksju4s9MhTSOnrWhFBuzyhERGO6dsHvh+5TEb8JaZ2SjvJLs4tXuAJVLlyt6tqS
	w5JnGoqST4ZxshisUhtOIUmIV0AsSS7gbKjTgVTt6vzxTyfY6vDFxiTuNLh86i3Kmb2Vb
X-Received: by 2002:a05:622a:14cb:b0:55c:6974:3ff8 with SMTP id
 d75a77b69052e-55e389782f2mr149056891cf.36.1796647890118; Mon, 07 Dec 2026
 04:51:30 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alex Guo <alexguo1023@gmail.com>
Date: Mon, 7 Dec 2026 20:51:17 +0800
X-Gm-Features: Aa3M54pVZ3FY7NfoZW3A_7Tk2zC46T6J7YaUHRvivIEOOkGMSOd5-IS4-KexF2s
Message-ID: <CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com>
Subject: [PATCH] wifi: rtw89: coex: map DB_MCC to 25G_MCC when bound to 2.4GHz
To: pkshih@realtek.com, ku920601@realtek.com
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_run_coex() translates the Wi-Fi link mode (btc_wl_link_mode_v1) into
the old v0 link mode that selects the coex action. When the BT RF band
binding is 2.4GHz only, the switch handles STA, AP, GO, GC, SCC and
SB_MCC, but not BTC_WLINK_DB_MCC, which falls through to
BTC_WLINK_V0_OTHER.

The binding can be 2.4GHz only while Wi-Fi does dual-band MCC, e.g. STA
on 5GHz plus P2P on 2.4GHz with BT active on 2.4GHz. In that case
_action_wl_other() is run instead of _action_wl_25g_mcc(), so the wrong
antenna phase and TDMA policy are used for the dual-band MCC link.

Map BTC_WLINK_DB_MCC to BTC_WLINK_V0_25G_MCC, as the no-binding branch
of the same function and _sync_wl_link_mode_v0() already do.

Fixes: af7f59e8e876 ("wifi: rtw89: coex: Add Wi-Fi role info version 10")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"):
same shape, a translation of an extended constant family missed the
new members and they fell into the "unknown" fallback.
- In-driver reference: 4d9f08115092 ("wifi: rtw89: coex: Change Wi-Fi
link_mode_v0 translating timing") added the no-binding branch that maps
DB_MCC to V0_25G_MCC.

drivers/net/wireless/realtek/rtw89/coex.c | 3 +++
1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c
b/drivers/net/wireless/realtek/rtw89/coex.c
index 61e8b601ca34..f41476686199 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -9277,6 +9277,9 @@ void _run_coex(struct rtw89_dev *rtwdev, enum
btc_reason_and_action reason)
case BTC_WLINK_SB_MCC:
mode_v0 = BTC_WLINK_V0_2G_MCC;
break;
+ case BTC_WLINK_DB_MCC:
+ mode_v0 = BTC_WLINK_V0_25G_MCC;
+ break;
default:
mode_v0 = BTC_WLINK_V0_OTHER;
break;
-- 
2.43.0
