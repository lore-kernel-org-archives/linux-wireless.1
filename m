Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232323;
	b=onkZnNsAveWboT4XO9OL/9qYL4bD92VlGAJ3DK6KN8MxewRLA9rNUMZRl4rdkaj77wNL
	 rvTpiNcbbL9fQrHcXV8Owvc3W1tBIyJ+0OOovRKeRiAiBQNE85GbwdmxR6OVVI/afqqP9
	 7rc6RKizaYvZsoK+7U8rnrDKE4UIXsrYU3TrCNeVZTKz+mpovTkXKLqab4x16NjmNabnL
	 7tdshG6LBoHnCKr+iV2PvLcf8yZ2ejH7INiKM/px3Fq57dj2yMx6Uf9C5wFqfoIsItviG
	 mTnFdJ2bp8EZY9JVbwGU8laRTxZo+A39Rv+oZUsAasCqagnBQJYk6CaAqSFO20mkSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mfW4S/rqzkgQYNdNbFLb3/jVB9+NO+3kRgnPqTHnu10=;
	b=KuaEN3Ydg76Dkqj2PIH6Cc9H7NUHvYB79Q4cMtpBxCf7vdXZvvUu1Xn/ZENTO4b+5RZV
	 RV3WGdmARJiUSR6sKuS4ILm5pmMmspTfPbSRWUCM3CEOIGnAIk/kUzyDKmB2L94fiMMPo
	 TJ03ZKDiUK5shOdcBis2TrgLEbJkwWOna1GyXh70N6vuNiPVKu9VHfbLak1DBtaZ10YZW
	 bskV06nmK3USREoptYsRr0HRXLq0woa3EchUTlDMw25Lk+xKSlFIMGv6ai4hj6k4tNtYu
	 auk9rZ+xVGFqAyaU2MlTH7+GzYr75EhLVcUIVAn3sN34xRPQhMxmeiTqvTaLhL4iKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl2XUJAY;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7172A606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7172A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl2XUJAY
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0414c1062so80542115ad.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232323; x=1796837123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfW4S/rqzkgQYNdNbFLb3/jVB9+NO+3kRgnPqTHnu10=;
        b=Yl2XUJAYLBqnVtUigl/SNAeW3Ov5dO51Tc0Tp3M6RoiF+B/YTjcfsLduhAPXhN8EL8
         pdAAJJVw1rewLb1NGg0iJERMNbJEtnTtcv0pGfgcW7RhZD2U1w7DTnRGDytzu+jqV3Mm
         2p9UbaVOm2nEaCxCaiFfaR6tA6YKFlPGECgh8yu7IPG60r2XlCJmiDIz15oHZ5xE2wsv
         7KTzJMqvt2dDLBgFKQVF9CPrrmIGx3H2YSf3TRvXR0Jmn+NL6ypGAuykRDTHh/q3Hb1R
         KZ3Xd33/DnllGr1VX9xFMIianBCG2o5eUlxEKJligH0yo9Wl4NY12AEvY+sdhHyyZ+U1
         jbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232323; x=1796837123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfW4S/rqzkgQYNdNbFLb3/jVB9+NO+3kRgnPqTHnu10=;
        b=WfSOfIio9MgzX6CnboyCW/Pr8SjMbXptRM60thCsnGjWumGonzJpwirtehSN8F8iaJ
         izHnsvuz0omt8xR+2m8z23NU8sCHdVK8iEvmAkHSVbezLhbshwz2PqrodCyik+Rp6JVR
         m/LD1XZzA21YVjjFQQIFJplCcHm2QDsmiO/96Dftoa85Oopvn41M+yB9pHC+MvFbSNgu
         fpw7USlbbbOO2eQh2QHFrzu3bdKvQ3AuYquaz3JU7PI/Ldsoz1V1lb7CJv2lVecAZ9pn
         Kq21PxOTE12H1iGEedjDHWwedYRcugw6Xuyh3UuHpVtQH4WLNavvHuK6vlOwqsUScd2k
         vAow==
X-Gm-Message-State: APuU4Z8SGX6IMcOwSuCBs1wisf0qmAU2nSqDtKrCjOi4ImnK6OKTPS+1
	+EAOn8noHn9V3XuqQwvgOL6rrBA/nZ/543w3S4C/PgJ8ai6TuJDpemTMRCj95EjCl1M=
X-Gm-Gg: AZFdTZep+VsBfls89DNZKgGOG8ij+qzYukI53UBusrctIc63JlV8BCKs1L3qS7Vgg/B
	a0z0NF19ZWl+bzM3BxKuQZjf8iZrS5tjvGNoeV8t7u1qn2erpXGg0F7vzKABkEIHPC1df01ySqt
	AL/apqh4MUtL7rdcYeHRWfkzfhOxdDanzA8+1HN6FlH9uAIlzgJrSYbSVQ4eLRh3VR+gTKPBWTO
	kFQ2FC1wiDFL10C7AoPEFspfK0wuQHclxshYdqc/34l076xaDZjdk6SYIPgEXsAvsBWLEhWbR2s
	zmI7Gpmo33WroIMjCJovQukJ1bDpOy+WbD2olmPW/b+CMR0IoZmcNUP9Fv7RoSMIX+IEBv9z0tl
	98ohLlGuBLYgAu7X1OfVn5CMBp6aBXaFwDksIkXGZtYe/f1hlUMIWfO7Gr30PjPWDalllDj9Ji8
	UK8stakR7OtuQq7ejuduBCyatU9gdIkgVlh4jB7qd2nzkGqQsEzS9kne3LXRgKJ+IzuRXdtmXkr
	PcwMxEUPKV4Geq+/ENfAGyhagR3Ex7/EIr65LFm9AKY6NtGnEJdvVsaVMGjicDlvEeP6r9JgJbn
	2rhcXj6j1icQSxDcoOsgnTWu+Mmw9TnsmNNJKFJg8xs6IIzgMkUNEl+rtOzX3lb2N8Fm5+ibYCV
	2Ej+lLxirfSmdrrllGUHvKg==
X-Received: by 2002:a17:903:94b:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f03f1acb10mr407547185ad.66.1796232322451;
        Wed, 02 Dec 2026 09:25:22 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm153199695ad.45.2026.12.02.09.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:22 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v7 1/7] wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
Date: Thu,  3 Dec 2026 01:24:53 +0800
Message-ID: <20261202172503.1699801-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172503.1699801-1-hjf3108@gmail.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com>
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
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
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

