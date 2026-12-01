Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117676;
	b=j8A+6tiUmE10q/Ui8Fg6m/btmlhMdVINkLIAk/1gyknIZvXCcO1tHcul2FWTyCtnh2Y4
	 l72TbBAaQrU1Nnh62ALOw4Ta7ZjB/UzEBWu+41ZS6zDbVALA+xZJVaLmRrhj8fZLUTZu9
	 CQYGYHuGetnmgLr/2+6JEshFm0nN63zWgQEXw5zsaqTkAIZm9AfYCgpFWU+SJBYfFzZzj
	 jWjJwzGEuJYSyLFbpdYjFAvav7pas1D9U8iqD2hDXZUK7huZ4jWKJMMxOa6ejowsaBBz7
	 2mcrW+1u20NBtRJBMAEgm8OiYcOZfokz+xGtG5rX93tfimhXVfhykRhbiAqx1gFkRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QEvl6GVk1FwpGLVEB5IjDzWqwEBHDC4croDylcAK7X4=;
	b=ikSsSZ070QtUqqoclyhvTLvgnpXKFDYSVjK3PbvpaFcGiB8KBkhp5C/lNri3yJqU0fWD
	 lg8zFGv6MmlwT6T2T3BV62/lRDJvTZOX7zFTT4iFMS1+6SPDyNi/nDJZoGVXhyUOjqgLC
	 Iwmy1zeXBzs5N+kBTYocjPdjQf9VpxQE8uFtqa1Ulp/FaL9hqoC0vPKRhuS01Zw1s6wHL
	 NgU8t9exzN9sgzIvsv2BBf06w/wBO+FVbZqm+fohR8rmouQS42lIoid4LAnYVhRcbtYEo
	 GlUUHU9hpqIjTbD34ZnOepuML8JJ3yqu/cm4H3O0BHKthUNtL90Afs+ZLuGORhqxjuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O14JmvrG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB11606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O14JmvrG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so69817615e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117674; x=1796722474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEvl6GVk1FwpGLVEB5IjDzWqwEBHDC4croDylcAK7X4=;
        b=O14JmvrGiCzEYYWB+wAJ2m/BQoEmqIPoOjrkbC/gjpJyRnAdWKg0tINWb6ndeJlkui
         8QAnzHGhWxNeR781dZVsyDDer9mA7rHe1bpTYJhtRDkEk6Fefut4dXYPjYIfa4lnyPEf
         5X3yovymnAJL+Vj7UH3cHWabKaUoPEoj5VUnl1jbtJ3Y5dMPs84SqhM0nRQPan+CIqha
         21okQRMHCSnjZZTzGMETrRfO51XTA0XQ7+7MbNTuPuUaCNRjwc8nyqTzIoqB4lVyCzHq
         zz/V4eB7wWICCE8UwchbUoAOjqXrzZey0ym3lyIiAJZRMRUNpWmdF7sOu7eMN1OtK8oN
         i1pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117674; x=1796722474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEvl6GVk1FwpGLVEB5IjDzWqwEBHDC4croDylcAK7X4=;
        b=RmMrAJrbRF+7RnS/EE+R74iGLfHqSFLfGdUXHAUj8UxODt/CwrMtf4b0HOy/6uYtMA
         1SeARiBH8sTuVT5vhv+2TB4Vu1HXiHwpr0H2GAOeyC2HRPkP0FxWL+V6Ei5X4rGgup9l
         sus8teq+G0mBokhZQjsqPM4AVJp0Es470jLf19Mvodvol2pNrwdvl92rqOv4kmEx00K9
         Hy24sMxnIbnJovBL2fZsOqavxDmRqfFdLGx1empfJQU6y+0oOthVBWQHtLdDGNpIHEMT
         8OtAyNZohcMQOyV1uTUHrhwQwW9q7guvsrSteK66rdrylCCCBF6SuEOo3NBRKpoPWFBU
         ch1w==
X-Forwarded-Encrypted: i=1; AL+hErEHvtN5ktWzgW6BTYQD7hrPvymE+N22oaCKmrw6DYxdeBrl7+hQMJuGXwBp2Fr7Qp5jrLq2ATFtRlF+SAVrWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XtMfGmoYNA1ZkdeED3IFmWcs7uBb11jCH1lgiINit6oFT+lFm
	ZF2g2BbMpg6CfyfwWokqrC9MCbImQLkqSpS0t/N19T8y5S4ywFgBXRg5
X-Gm-Gg: AZFdTZcpsb5MtcPNg6tnDBxwQPl/B0xNRUUkB424Awl8c8c832qZbag6wH0lj34ttUg
	Ypj/BOWIr9Qnz24kcku1ZChW+8FTI/7nUgXge9N9YyL0H/ZWgzCls46CbDEvorjvUxBWwK8BSvl
	Wi7bwQDdoiLXoGfVv2q9SLwz8vNPpe+AJWKXwEng9UPJwKCrVh3AG54We6Kk/t72CFp6iIwzIgH
	25w8IF4agaLiNJcHCMa7HpqxonhSlYvApLFmI2ywutdTSuCc4vdCleypq8Y+K6y2TjS9NgHDU5f
	c0D5/IjKJdLxoxY4yUA+C9sWT+CjKv6ShitzfjqjU70UrxMG0bsxyOSPU44Xq0ys3H8zIxaoQkw
	bXRl65bCv1VpaDJs15P/exe3fLm/2qRn8C54rbiqtL4JPRfca7BQzySItV9u2V1AgPjpmzKZG0W
	YyfrA6syEhytnjmuUgp4GF19ZIZ94IfzQv7U8skF8KyisVPb+QOVhtGYuyCRDyJkmao6WF72JhG
	iONv2fNoCElPWMWabsrAYyjEIUOXeup94garGIV8wjFfD5K1qMMH/lDc0seqmfj0liir/XwmJ53
	qdqxbn8PH3FG99BMONJg0PL/GWL6QnJj/AQ=
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr505105455e9.2.1796117674006;
        Tue, 01 Dec 2026 01:34:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm685926545e9.0.2026.12.01.01.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:34:33 -0800 (PST)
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
Subject: [PATCH rtw-next 2/2] wifi: rtl8xxxu: let the 8188e append the FCS to received frames
Date: Tue,  1 Dec 2026 10:34:30 +0100
Message-ID: <20261201093430.1771546-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201093430.1771546-1-mehmet.fide@gmail.com>
References: <20261201093430.1771546-1-mehmet.fide@gmail.com>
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

Without RCR_APPEND_FCS the 8188e reports some MPDUs of an A-MPDU
4 bytes short, while their retries have the right length. With CCMP
such a frame loses the last 4 bytes of its payload when mac80211
strips the MIC.

An RTL8188EU station of an MT7921AU AP with WPA2 got the ARP reply of
the AP 38 bytes long after 5 of 45 connections, and could not reach
the AP. As an AP, with the AP mode patches for it applied, the
RTL8188EU got the ARP requests of two MT7921AU stations short after
21 of 45 connections.

Let the 8188e append the FCS, as the vendor driver does, and remove it
from the length of each received frame. No ARP frame arrived short
then, in 45 connections as a station and 45 as an AP.

Fixes: 3dfb8e844fa3 ("wifi: rtl8xxxu: Support new chip RTL8188EU")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index e578b0aba0ac..afdcb80adfa0 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4180,6 +4180,8 @@ static int rtl8xxxu_init_device(struct ieee80211_hw *hw)
 	val32 = RCR_ACCEPT_PHYS_MATCH | RCR_ACCEPT_MCAST | RCR_ACCEPT_BCAST |
 		RCR_ACCEPT_MGMT_FRAME | RCR_HTC_LOC_CTRL |
 		RCR_APPEND_PHYSTAT | RCR_APPEND_ICV | RCR_APPEND_MIC;
+	if (priv->rtl_chip == RTL8188E)
+		val32 |= RCR_APPEND_FCS;
 	rtl8xxxu_write32(priv, REG_RCR, val32);
 	priv->regrcr = val32;
 
@@ -6577,6 +6579,8 @@ int rtl8xxxu_parse_rxdesc16(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 
 			skb_pull(skb, drvinfo_sz + desc_shift);
 
+			if (priv->regrcr & RCR_APPEND_FCS)
+				pkt_len -= FCS_LEN;
 			skb_trim(skb, pkt_len);
 
 			hdr = (struct ieee80211_hdr *)skb->data;
-- 
2.56.0

