Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703691;
	b=Pq0Sl4mwzUfMm8liLMEx9kzul+tFAguW0gXhXL/7QfF+h8PA0WpTIjD89G9+XvOmdeNc
	 XtsQ25Qt9GfXlKfOEFEgP0Z+w/gOQrH3iPP3Gfg+xqr4e5Jq4cPDzOC4e5DCF5jByfz+u
	 u+A29iKd5ILwjgAwcuCnO+vdK2cOXBCcCZek3GATOBbMTh3Oivl4GZscfCj0jY/A9JjzM
	 Fx5nVbgttaCRE+1Qi/6DFCUFuP4OGunf1027quyuWPV3Bj2CcvcCE4phwjc12PQbK1+Fn
	 9KWFDUW5Z1+oVxsG5ydDkw0o0aBmr6XG0s6CF0Ae+DgbLD6jX56aAiXRWTwmvZQhwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
	b=drkiZl1fILcNLm2LUfHqS2RvNDNEuD/qu1a7b6ynfBQzAD3POZC1H9LHvMu4ZWXpv0ka
	 sXzWbUeUT67FbF4kP63SOyr6MQHdyWNp4DrQHOU87c4vVLPshVqXMBz/Qr72CoJ9Dk0tV
	 rIDZU1RfZf2fEyqBeCsoStu35dD8UPXrCXScrIWF28eEZp4lVGl6m1Qds7hnn7MGNLMYs
	 tLwD/Yy6tIKSJP6SYZi9xmtI4fPhNd0Y3k2YnG72EiCuHuSy8af0pa7LpUEwyYsccjSUt
	 wh4Spk9C3eBpP+jm2asAXgyScADHQZcqZf66dCtFhzswowzBfWMOh769bARIPwEpnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m54IUAFC;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7503B606A330
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 04:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7503B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m54IUAFC
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ccca948203aso1983208a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 20:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703690; x=1797308490; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
        b=m54IUAFC9Is9RImf1CuSd+DORv1kt5v8LxdRbE/rs/bxtWRD9VK2nRf3l0IDC1C8yb
         pP1JhRv78Wb3oKQ2eoa8MTj59JFdRApsTWbXS5Kjqf6i2XS2O35ApX8avnYj+p7enOxk
         DqcInbN5FQmQBWMr4s50W/JOe++Rny5hu3Q9Umlj/zuzkICeHkDZ8hy3f4vLwW8ADRoK
         8PdQgg1WcHVl19NxNwhYoaH9+FRBOfzW6DBUFSE2RRj8UkjMcNE9TnJay2/diovzjlcX
         qOPSSkzxM2AEzz4V+/sjSx9oH+pfsVPnrntkqDvaI8yr4B0NGOj9mRlF0ffP83RVoyGU
         H3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703690; x=1797308490;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
        b=RbZFwH0WXmg8BJWoCssINi4KFZOKKe24QWylNeBW1aRajTXOmpAKyxDzD4mWHOmYGO
         PHY/wAt8v6YRsZg1TxJ8sHYys9wVZolZbSYVWs5k4JF5nabVs3wBVx0sAXEXvpXpFn8R
         S+B6/9xLifmgjG97DoVPIpDTd94qwH51z4vAwJIbIqsru2Ewo33SgrMCLu68MK2E/x5w
         /W1iRW8oggg4Sl40Lb0n+vKnBW0sKwGX2SqPdiDQhXwiKhgX63LN00EWi6nYlV53rk98
         kPJJwPkPpH4ZxxMhSDwHMK5qWrfmmtxvk1Gy8dI7HyQaa9rwcS/DVAHT6cgCelErMqL/
         VtfA==
X-Forwarded-Encrypted: i=1; AL+hErHCfGPQs30fO8S4BNRamQNUgVIYgGBE/0geyaC2QqxMfFffx8O5bkU0K/UBQx/sV/MOqXac3HeS6opB4p70MQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyhC2QKPZHGFPxcB3foVSrgI+qwNcwkI3zYEUYB8aq9nZDVVAK
	Ch5xNPbP+tsB5F+8goDY6oAuQpAkG7l6Vi2WoHbcV/bCumjkTxU3oT59z5/AF2Km
X-Gm-Gg: AZFdTZd/2QwhS/1JIL0UzFcYh0VlnlWBqQihPHlDh+DSvzsMq5t8T/IHo2sRH4lLWD5
	C38PKaRK/H0FZMqgIUoKaUq07U2ycwhe2PWIgewnxW0tfRLZUtn6MPjetyLB8kCxRhLY8LgxQVZ
	ufvZOI57J0D8cfVHpr0XPpoTlG6ySpz3w9E34n6zV6Iuis0Nu5lzoZSReeQi38d+cPpm7tsOKpw
	xaJEQxlrWlBaatPvQ0elRZYMgh8VY+CGN7OxR3XxIfxaPAve7UbqgTzW0Plp23na+KRUHMxUYNg
	tUNW2YovkfuvqZTtEnBiESZFm9Gb8rzjiqa+ABaJ0oQCouSxLKmzVQvzQzNcX6KzftAdmpSZDVr
	tSOCb1rkPaAiURzcptPR3ePcDu3RyH7nf72kxKYQpFXIQkXSLSr3Idm7HqfKvdxHuzOwK+3d7RJ
	Hm0gIXBdze7vZQQSHUApbcQn7jvyvYr6ywA/S69c6S7akgHEdCU0cE3y8hJEQNMotjJGZTRcNvB
	l0rI4g4PKwl4PzG4v2WSSOazCcM3KNzSb1MZNvg4qfiPrJKuIIPVUdbCbu/AVCzf6ow0Z/n4IYS
	GONspAOIPOMYAfXtupZ6WjRNRe/2to232I+IZn/s
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b5e067eb26mr10582075a91.42.1796703689701;
        Mon, 07 Dec 2026 20:21:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm746608a91.0.2026.12.07.20.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:21:29 -0800 (PST)
Subject: [PATCH v2] wifi: rtw89: coex: map DB_MCC to 25G_MCC when BT is bound
 to 2.4GHz
From: Alex Guo <alexguo1023@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: DeanKu <ku920601@realtek.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 04:21:23 +0000
Message-ID: <179670368396.1336138.9806700343789773348@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list

_run_coex() translates the Wi-Fi link mode (btc_wl_link_mode_v1) into
the old v0 link mode that selects the coex action. The branch taken when
the BT RF band binding (dm.tdd_bind.rf_band) is BIT(RTW89_BAND_2G)
handles STA, AP, GO, GC, SCC and SB_MCC, but not BTC_WLINK_DB_MCC, which
falls through to BTC_WLINK_V0_OTHER.

The binding is decided by the bands BT is active on, so it can be
2.4GHz only while Wi-Fi does dual-band MCC:

- With two non-MLD roles on one HW band whose channels are on 2.4GHz and
  5GHz (RTW89_MR_CTX2_2GHZ_5GHZ), _update_wl_link_mode() sets
  link_mode[hw_band] to BTC_WLINK_DB_MCC.

- If BT only has 2.4GHz links, _set_bind_info() gets b5g_score == 0, so
  it sets rf_band to BIT(BTC_BT_B2G) and takes wl_link_mode from
  link_mode[RTW89_MAC_0], which is BTC_WLINK_DB_MCC.

Map BTC_WLINK_DB_MCC to BTC_WLINK_V0_25G_MCC, as the no-binding branch
of the same function and _sync_wl_link_mode_v0() already do.

Fixes: af7f59e8e876 ("wifi: rtw89: coex: Add Wi-Fi role info version 10")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Explain how a 2.4GHz-only BT binding meets BTC_WLINK_DB_MCC
      (Ping-Ke Shih).
    - Send with a proper mail tool; v1 had its whitespace damaged by my mail
      client.
    - v1: https://lore.kernel.org/r/CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com
    
    If BTC_WLINK_V0_OTHER is the intended policy for this combination,
    please drop the patch.

 drivers/net/wireless/realtek/rtw89/coex.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 61e8b601ca34..f41476686199 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -9277,6 +9277,9 @@ void _run_coex(struct rtw89_dev *rtwdev, enum btc_reason_and_action reason)
 		case BTC_WLINK_SB_MCC:
 			mode_v0 = BTC_WLINK_V0_2G_MCC;
 			break;
+		case BTC_WLINK_DB_MCC:
+			mode_v0 = BTC_WLINK_V0_25G_MCC;
+			break;
 		default:
 			mode_v0 = BTC_WLINK_V0_OTHER;
 			break;
-- 
2.43.0

