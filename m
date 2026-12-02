Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205534;
	b=mZOhUBBNRfx8lfb+v+U7x/o5eI5BlUN9PWD0eGzVnKubDg61YrQp8rLPV9gCm5iTzAT1
	 bVKxLKERsFhevDRLBJ6r0zXvJBEDNYCM0TIVevpogKjwBl8N8U/lVVzOIIZriviWQxfTf
	 97PXghsf2O7l+57AaNoytFb5cCL9fTq9bRtVEItsZYjSg1wFoNygNAh8uhdT5e6fqewLD
	 fzEOtOwwT6SUw0IM28+FwzQJb3UdEwcPtU4ZFvG7HPcSRO5gzQnwqHJCBBhey/QJPzIi+
	 BK8AzlUnAx42wQ2riXp4ryYNmr2xIQGwwa0aCUJxdEAb8F+UB6BXQ8dU6TaS709fxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6cONSi45g9BIb4/ihf69AOp5tAuPm1SkJB+/sJgp4g=;
	b=zVJGgH0Vpb8opCQTMTXDrJMdiObmYTOBo5ZiK0b+domq6Zq29BS65PToRHn0JetCgV3d
	 osKNL7Bv/TZAxCtoR1eynjSkhMSJIhnMCT20laFOBEDr7ihY+P8ZjY+yatfQnr11emouX
	 k+ayyK/ebYtfdFbU8/N9sL4kRPf/FmuXQ1FJlP4e9FX9xgjjUsfdQjUfJvacQEp8/021C
	 G+x8u5TkvhxIGgh4Lz+4b7lsL3xRHjZEaSw4kqYcesg9Hcir3tspUfQhIWMqkylFY0eeS
	 DysTm7LiqzYah2MNdcRNTpQbdZJbsI2lzODo28VBtLUH+o73o8LjTjxVcrhu/mHKd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qys+hu8g;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5139C606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5139C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qys+hu8g
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so19809058c88.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205533; x=1796810333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6cONSi45g9BIb4/ihf69AOp5tAuPm1SkJB+/sJgp4g=;
        b=qys+hu8gqmyCJ6hcmq1ZfSc0PRLbV/GrZI0OXUtBuaQ2K2L9o1yea2FPrO9SsMXxiX
         bPYPY50Iffezss+NODEcHevn+x8dpQUkBVzF7J/lbTAFkvSLbhgJQJ64lIWUSv76bFEW
         xbF0k9oLj/9snIJ0KsZQo/4G6g9nJ2nFANZ0GhDSsLBrpYx62g4iEY92I5ZO1pjb/ay0
         LYwPVYwN4fkElFrX/h1kIl/JorrrRsDo1+17T8QR8S9vU3gQ588Xw9WMjxNi4mOcSMrH
         D7jTdgtfCcZ/oXkv9RoHY+2LuKdQYuhe7S6j82QmKTGuiLGNiDwelV700lmbB3Qv3xyQ
         rfaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205533; x=1796810333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6cONSi45g9BIb4/ihf69AOp5tAuPm1SkJB+/sJgp4g=;
        b=VEAlJjjHfUa+KqksrlOgvbm4A3Wj0sUWs0EzksLSqB6hNK5xUxdmUX9as/BtOzxxSR
         GKD4lHNYuL7Cg4vG1zkuJvscsztRQVeM1r81oidKvSTxuz3Wf7dYw3BoxR5sa90ZspuA
         b5Tg8dtnsicET7+9olQBK+bZSFCbAdc9VP3TcW/LxDxt/7VKiNdGFA+5+jMhNd03QFr1
         avmpHSJemuA6zeyRknY+8Pn2VgqRQ5+fNXOldpFIbbqgt6EjWC0sXz+Chnzp2ELEb+4l
         Z3rvdZGuaQmwI666ast11QfvsxsQBpW6+EJZFLvffOjrYsQEI8rLU12QYlbWpBJhmtH8
         K42A==
X-Gm-Message-State: APuU4Z9D2pQ9QHffYCGPnDFEOhxYeoSv//ChMomePYvaDcNAtPpz1TlB
	/FpdEuEOHEAG1Zblvr0jZarKI3QbdSjwbHpX4djxcqH2hUukVejpgA+PiwrSo9mMYYw=
X-Gm-Gg: AZFdTZef0hVxO2bIW6t8UyRAObuv1Uh5cGCOuHjJozxKY0Y1TvP7Wss4jnf96EO9Drl
	uONXK0aRcCZSrEi1CK71GeP5CxkOCSUKDBp/fXhbFNWvBfiCgpGY78RvsYQi1Is34P2qVXCVSuY
	kWAwPQCMsG/ddFhxvKswS3b36VrQM/598NVhOZLlw0GoDKN/14s65oyoQDfNP4LhRL4x0YYjUy9
	95IkEo6aCm+5VYOvKSq69nSMv2fd88HKhwGNPoUuOnZsSRWJ5hvg1rXiQuYGAj0IpSEEQ10LnZj
	hTqi4blx751ITPZLVjMfLj3KMG9w0hak/JtsXmevopUcSWEMEs34CSE+d4yy2PoO9zLsJonmrAf
	rbCxH6AYYzDphtMpXDb+Gx4m90taG/W0igbK2/gWQsGy3TWmoYVNYnNMU6OwdX9diajmzvaKyJg
	lg3ZrfQhCjUZfoliz3X0dLWw+WZxOELsj2HaXdwWnh4LBJ+CbuDtlEAUdaOoCkCg6xloL8yOe+e
	MWtGottztPA57n1lB+1D9f6iGOpm9pHFFPvv38Up0kJtgpetzps2iHjfupOTcn/9SfjStPIxMtQ
	K6v6SGLQpCUEyvKklFhrm1cPkrqO8Vz0338BzZhEkRIVjFq7gpPgA4vTDPRejtdfCq+DMFpE/5e
	kSWnWTTOLwYJ6wg40ZTNKSsqzFMwdFPxqCpLqo2fq3Cb16Trp
X-Received: by 2002:a05:7300:ce8f:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38570b336f4mr35679414eec.23.1796205533400;
        Wed, 02 Dec 2026 01:58:53 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:58:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 1/7] wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
Date: Wed,  2 Dec 2026 17:58:24 +0800
Message-ID: <20261202095833.1645785-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202095833.1645785-1-hjf3108@gmail.com>
References: <20261202095833.1645785-1-hjf3108@gmail.com>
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

8812a and 8814a support HT STBC, enable it. Previously, only
VHT TX STBC was advertised, this patch enables STBC for HT too.

8822c will lose reporting TX STBC capability if efuse reports
only 1 path, but this is correct, since in that case it doesn't
actually support STBC.

Tested on RTL8812AU with an HT only AP, HT STBC packets were
captured in monitor mode.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/main.c     | 2 +-
 drivers/net/wireless/realtek/rtw88/rtw8812a.c | 1 +
 drivers/net/wireless/realtek/rtw88/rtw8814a.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 19b5c6f55d..adac9b3236 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1591,7 +1591,7 @@ static void rtw_init_ht_cap(struct rtw_dev *rtwdev,
 
 	if (rtw_chip_has_rx_ldpc(rtwdev))
 		ht_cap->cap |= IEEE80211_HT_CAP_LDPC_CODING;
-	if (rtw_chip_has_tx_stbc(rtwdev))
+	if (rtw_chip_has_tx_stbc(rtwdev) && rtwdev->hal.rf_path_num > 1)
 		ht_cap->cap |= IEEE80211_HT_CAP_TX_STBC;
 
 	if (efuse->hw_cap.bw & BIT(RTW_CHANNEL_WIDTH_40))
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index 781b66ccde..55f1d3d324 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -1077,6 +1077,7 @@ const struct rtw_chip_info rtw8812a_hw_spec = {
 	.rfe_defs = rtw8812a_rfe_defs,
 	.rfe_defs_size = ARRAY_SIZE(rtw8812a_rfe_defs),
 	.rx_ldpc = false,
+	.tx_stbc = true,
 	.amsdu_in_ampdu = true,
 	.hw_feature_report = false,
 	.c2h_ra_report_size = 4,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814a.c b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
index b6916d3dc6..e35c57c9d1 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
@@ -2200,6 +2200,7 @@ const struct rtw_chip_info rtw8814a_hw_spec = {
 	.txgi_factor = 1,
 	.is_pwr_by_rate_dec = true,
 	.rx_ldpc = true,
+	.tx_stbc = true,
 	.max_power_index = 0x3f,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_2,
 	.amsdu_in_ampdu = false, /* RX speed is better without AMSDU */
-- 
2.53.0

