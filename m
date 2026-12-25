Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=Ek3/iADZYqsQQZ06HqLB49T7rv9tSmzYLTB2D4lmdbrcBZCH1gJ3gCRWGsaXqJe2OnXt
	 8MdEwYuLdd6FXwCRQJVYm0jSlGWkiwtaRnAh/ISr+MWDpLHoEzjmhzc0Y/z6sh7NJ5g8K
	 tsNEadCqXVQ9D1uX0A8mxnFAtMdIOOfN5prQH7LnldeFLyf6/tO6Jf+WNzsYN5CqE6/gC
	 qdeUrfR+15OwdnQl/cz3am6jN/78niVYUP1IR+5u9Dlwps3MD0OANzuGyQ3RLY+z/4uBz
	 mvXjfdnCBOxZvQI4q89sNEdtGmIo9gPEoFVEPINy4scaxeamNnSdolyEYBpmrKGf/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
	b=3g+VyCkJ+dNPVHOzRAx38nQisn4abwA5Gk3K1qXX8mTN8ahDkzLiW0GlYEGrNocZzFoN
	 M2CLfil4RhnrXVGoIyjKay4pv+dTqfeT5CpYQWR/0jcGJUdRAadQyU0BY3r1R1QMPyIsg
	 e80g+lXKZQ+jK2j2b38/OUKOV/AIiH2s8Tx96pqg8iVm73Yfue1XcTdmlde/HWqO7Qbto
	 5wUCGiQIj8ehNW9AtBdG3x2ArH0tlfz0k01XKItmrdPpVf91RwopQvmizMeAiWcuxynMv
	 dAykSRtcR/ouACI5Q6cK1f9A+6LbtHmOdyo6Gw5MPpNIQ72DtL7npWcmrZF5kmZXa8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwlKvdFu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8570F606A324
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8570F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwlKvdFu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14dee8137so954403f8f.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209496; x=1798814296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
        b=MwlKvdFu1lzFmJrWOSTJLcTMgwm1UStKwcCAxJWpSFy+pPJXENVK7elgklHNI96ggv
         wZS+/tauozmARznIng34/aj0JxNTHxT3pFfhL20OVpWwBF0IjkUppW18h8pFUHCqwlyZ
         H49EVAE/to1X9Vr9QgPClr+MmhjYZHlTCCrixuCkrNkzL4Xy9fV8xxKCF7CnYvy/dZSV
         s3KY6h/B1UOJTk9e3qEygZZpZk72RWwDJUVO7FH05wWj9/rSfBmfQkXcA7OPUNCC2zis
         URsLn02gZLDK1hDz7nNWeYueY8zIHaCMFl823ekTSzeKlSDl116jPVZj0bqddth0iBon
         wo2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209496; x=1798814296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C73Q+mkG6pjM6gifjvqkHNfsuOY3vRKBSdaUIuRlswc=;
        b=VkntVzSiRu/cY0fXOKGfqRmvBUW/skODO3h9A3xza1xAMFGatd4tDUMbb6Vvk6NB4D
         idtCgwwho8ufxj/gKiKT9932Ra6UjIyxGwe++Br2VRhp/HQXkaPnd8nxvqRo0lKZVSHM
         f08TCuhFwXJBBryPwW/oIq6dUOgC0KWCCb8h99bjEXMR8MTfYL5IDbYFuUdLW6STjRTB
         GpVHXJtnVREMGBTi2FKW6x/5jw8/NqYBg5wq3jtZFPkE6U/75yfBDfEcjyItLLx4MfsH
         +QPdncTKwIvZCrdyFXVvsA4cahy0aZV/dcwevNmPbKRGprX54mrtFcp17V53jtu14lGw
         Ka4w==
X-Gm-Message-State: AB4q+uFw8vnhZ46WoVKkTewVpuJ94NCcZsnftC5Bh1KhgcSvZC18S2d3
	ulN1lPrLstTDONWtrzcUpaiCaXmBAq2Sglp25ooQnRvk+zWymepEotnF
X-Gm-Gg: AZFdTZfgbaEpnjfYafzacbKaYN6NfKZE6lvGRwkDR1bkUdsEhESbIFuK/fp6Xt8N4iU
	Meoulqyoijp+7ZagKnHuwXmX95QgoBhoBGi7GCtjPT+3COefbqYfzCexTGbKE684NqRez4/BGN2
	V6NNJI3IJvc6eNXXUKbFyAb9SmTpgroU7pzXY5lE839Yi1/toLzECZKk+CblG9GByUKdkY48hje
	e/xIRbBp0x3WPtMXhm9k35welV4V1waFuJrew17PIU52kujSjYnjz7eZi/CyRYInRA+bnNkPCDy
	jS/T27JPw7uFe5nNBORFLnmoOvM8boIDlL0xNHagV5AuyrXDupNrrzkuQFeHBZy2+XI+uZwQiRZ
	+x/K9yRrXiG7s2wD7BZFZYSBjFFsFFU4Q2EKM9XUgdK9K3Ke7+5MdzieROI9arZR/szWEdvIIAV
	zMSSUJkyoU2pBqi0iiQjj6VhOBjWbcylgzNZaii1DIeKCpUsdrrFAoGhmI1VZ3FVNeLO6o4p16s
	MzakvNq4CmFl/sV73HMYx8XkLldAGWCOeDKuNoEGbBOI8E8tDTJAOPR8Ebn/TiTOpy21r6cnGpm
	e8ripwnMqH21F3f6RTC9gNgvxc8cSeGKGcpRcJrLyMdc0GCEkwa2lJZxY99PmxUv6v8UJ9WWw2O
	EG2QjeyMxPwujpUtSzijAiE9H0ov61yAejOzMFPDuN16xFkPMs/Mzi99WHh0twMOVJDQVXl1/27
	8Tl27ZXt8KIXvaoUJP4+WZztNuR2mQ96Qsn6aetGXXs9HAvievkwDpj6wdakjtcCuIh7tnGXHl2
	9dl
X-Received: by 2002:a05:6000:2381:b0:4ef:9d48:1176 with SMTP id ffacd0b85a97d-4effb7b54dcmr19361088f8f.1.1798209495953;
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 2/4] wifi: rtw88: Handle C2H_ADAPTIVITY in rtw_fw_c2h_cmd_handle()
Date: Fri, 25 Dec 2026 15:38:11 +0100
Message-ID: <20261225143813.23176-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

commit 13221be72034d1c34630ab124c43438aefe7e656 upstream.

The firmware message C2H_ADAPTIVITY is currently handled in
rtw_fw_c2h_cmd_rx_irqsafe(), which runs in the RX workqueue, but it's
not "irqsafe" with USB because it sleeps (reads hardware registers).
This becomes a problem after the next patch, which will create the RX
workqueue with the flag WQ_BH.

To avoid sleeping when it's not allowed, handle C2H_ADAPTIVITY in
rtw_fw_c2h_cmd_handle(), which runs in the c2h workqueue.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/96e52b03-be8d-4050-ae71-bfdb478ff42f@gmail.com
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index fd3bcb4..50eea85 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -326,6 +326,9 @@ void rtw_fw_c2h_cmd_handle(struct rtw_dev *rtwdev, struct sk_buff *skb)
 	case C2H_RA_RPT:
 		rtw_fw_ra_report_handle(rtwdev, c2h->payload, len);
 		break;
+	case C2H_ADAPTIVITY:
+		rtw_fw_adaptivity_result(rtwdev, c2h->payload, len);
+		break;
 	default:
 		rtw_dbg(rtwdev, RTW_DBG_FW, "C2H 0x%x isn't handled\n", c2h->id);
 		break;
@@ -361,10 +364,6 @@ void rtw_fw_c2h_cmd_rx_irqsafe(struct rtw_dev *rtwdev, u32 pkt_offset,
 		rtw_fw_scan_result(rtwdev, c2h->payload, len);
 		dev_kfree_skb_any(skb);
 		break;
-	case C2H_ADAPTIVITY:
-		rtw_fw_adaptivity_result(rtwdev, c2h->payload, len);
-		dev_kfree_skb_any(skb);
-		break;
 	default:
 		/* pass offset for further operation */
 		*((u32 *)skb->cb) = pkt_offset;
-- 
2.54.0 (Apple Git-157)

