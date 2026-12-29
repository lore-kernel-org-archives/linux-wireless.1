Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570974;
	b=y/JaeC82irMh4Zp7m7hrlbilY53DcHGw3OdOLf2bkA5iUebPZ8Hc5QdlP9nkot5NtI6a
	 PLnfzQRTCk5EqmabGFRDAs5jK8wg5jlDUcqSC1ZsOO+OVLCrJkxZmaJC47qANwIAfGlcD
	 4vW3CyJkoBNAucCDwjZZKXMTdJ/ozkqbtfB73eudJTXcq+grSxTMj7NPS3tolimzUE0yP
	 AwGr9XVhQ5r+JaDF/M4iDzDP3x50n4g3JuPI31xZF+swgO+xe0W6Fdg5z9Y7fr5OvKTLA
	 344DRU3RxWrswRmsfITZPf7La762VbXDRoIKZRUzjjtSs33Psz1lkCfKwaca30zHh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jeK6J/ut/tdujD8a+vOnBzV7lt8J3u5xSkAT9odiE4Y=;
	b=KgUY540ksqkBX/5a2DUSL3PV8rZ+DCrY3+q4dhB4vUVB6KAMOOn895mtVORz1Y6bm+5P
	 l4eaPJrwqlnz6TidMRyzfVlAmRvap2ndsG3VnMAOzI3kHgYpd+roLUuPEq5n4ea0Hgi/9
	 jYMy3zynyhy+CLSm1E69ax4S33VRrfiWsNL6i2YaXIoi8v0K9KQ6MDLr/KhfgEqUIOzPQ
	 S6pDS74oLfwu3XWkk9gFrXZAsx7iJPqukaBTngYBYTfYPAQOxZf/9t9a37DAaRUqfOIFH
	 dr8o/RvVomM1Vc0y0DZJcO+fZAN2OkwrP3yoFm119LAR7H58qhtflmaVbUXkSq1V4nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJrGSgq8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CAA606A684
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CAA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJrGSgq8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso62978945e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570973; x=1799175773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeK6J/ut/tdujD8a+vOnBzV7lt8J3u5xSkAT9odiE4Y=;
        b=OJrGSgq86+knNmtTaNwfqesw/pDiMkWP/vcWlQzwf+xTNj375R1EgxEcctto7NlTx/
         GJWIV7GYp15sWnBsfYIbkjuGwdUNpNk5S+8HfZnBOpQFXnNCAHtDDtIFvu/VV6gxhneQ
         t5abhDmo2DUZULxemFF8LVGUzZ0X23GAC9q3yALZCVCyC6rXp48VULuVfw0t67BhWuOT
         oIfUigsaSPFsL3NevyV8azPfdzKKr4qeEicUThu3v4Q348NCV8bQ8UC1Tm/5qXrrjyZ9
         jiQ7Z30y6n7rXDXDRHjrjQ95SV4YM7XfjbFMFUYGHFNBVLVugiVwHhfIxKnPAQwulyJW
         04Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570973; x=1799175773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeK6J/ut/tdujD8a+vOnBzV7lt8J3u5xSkAT9odiE4Y=;
        b=CC9hYCw15gDcC2gJOkyZLGUE8rjGT3P17tG5TQ6c9k5SbkKswjlbdQW/bbI5C5Vo3K
         ZLlBj2XjKPXihUAay5ylU4SqR3G9vvri1z0PEvL4h+buHa6aPDSDvNtNk/aV2FXJ20V4
         AvX3Cnp1Ydo8ow+RppJcBxdN9CklYTsMw6JCRQWX8XkxGrHPjCpKnLwwb2byVr0AEWIE
         uLpj/Pg9+XpjR1ouqN1WZN1ULRwP0LCJYy1EDCc9KIDZqxslOUILz0kLBehrKV5BnOOv
         3fddShlLR4z9yweYPKmorUAiLUqn3MGjOXFsWgPp1DHmkuQURZ2fITXqYTq1t8zwrvEK
         QOqg==
X-Forwarded-Encrypted: i=1; AL+hErHFd/oBn9fYiafiQp7nmKfYg7Ba8b5wFMFZBbkhnug1BQPJdlGkY48Yw1nvjimyVcLW8HKs9OA363/45XuGbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDbS3byn30Q6d8ueVmHm53EekOfZ5q6ve5FVGZPcAie3eTAqEE
	pdpGZwKJJ7E5SeeAsFd6WDVxhL4QMe8Cq9H/0BoqoPbjaLNLflpnyBVu
X-Gm-Gg: AZFdTZcVkOH4YMhWZxTCUlEFW2lLGWD1T39YqSV0gZM5JGhmsSeesPS6lYsajOIhg3m
	1CZCnaqPOI0h9kYmmOb1Aup09HEYVWrzSzZTVA0XLzCgpNa5qq8sLs6Xnhdvr9V6gGTEUihqHZD
	Xe/fHhzTUYXTtWNkNfMHHdnHB4jeJAAjpVq0EF0sPawe809UijB4jC0Hxd196l7r8XVtyXG2oYJ
	0zZLStzeoS9MFbTUxxgfBg0TpgOY+PxMXfJurZGoXgNLSsdrZ9FG4p8M07/aBlTiXciS38BysEv
	vRfoO9tfsdhsfV/U0vKtY+RhLtaqbcpzLYGuMMNt7TAYSz6pfhAW6MDC63caQjBjVMV4Af6O9JB
	PmvA8FlLeO3xUpnO+7FBBaz+HgtfpCc9PNIUkGV+cEZ1Q8OjyIM//BA8pCgiIJk3CfNUEh6CCPt
	4ePLujOUxH9QLzhxHAbj6+ocN4USUVz/AAnbQhqA8CBVNqpHFNEDAlcJ9Zvh5SuhdqTP5onRWNi
	DetYf7Zf4aJLY0b4Le0JqFQiZY4VffYaS8si9T2PibHg6IAquEBKV84A4y7l8XvOXkoe5bRug+s
	+MzWgE2UO2k7TI+FhUp8gXOjwte16HaXmGjGLlCupzjeq71ip3V+FX4eNVbiTgkkpn9Bq6FYn8F
	SaA==
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bdcf8cf2e5mr391741685e9.23.1798570972575;
        Tue, 29 Dec 2026 11:02:52 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:52 -0800 (PST)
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
Subject: [PATCH rtw-next v7 01/10] wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to priv
Date: Tue, 29 Dec 2026 20:02:41 +0100
Message-ID: <20261229190250.3651374-2-mehmet.fide@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Georg Müller <georgmueller@gmx.net>

dynamic_tx_rpt_timing_counter is not per mac_id, but used across all
mac_ids.

This is the same as it is handled in other upstream drivers [1][2] which
support AP mode.

This is a preparation for having one ra_info per mac_id. It does not
change anything for station mode.

[1] https://github.com/lwfinger/rtl8188eu/blob/master/hal/Hal8188ERateAdaptive.c#L248
[2] https://github.com/lwfinger/rtl8188eu/blob/v5.2.2.4/hal8188erateadaptive.c#L285

Signed-off-by: Georg Müller <georgmueller@gmx.net>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v7: no change
    
    v6: no change
    
    v5: no change

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c    | 8 ++++----
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index fea5aec9ced9..d6f50e72d2ce 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1550,14 +1550,14 @@ static void rtl8188e_rate_decision(struct rtl8xxxu_ra_info *ra)
 	}
 
 	if (ra->decision_rate == ra->pre_rate)
-		ra->dynamic_tx_rpt_timing_counter++;
+		priv->dynamic_tx_rpt_timing_counter++;
 	else
-		ra->dynamic_tx_rpt_timing_counter = 0;
+		priv->dynamic_tx_rpt_timing_counter = 0;
 
-	if (ra->dynamic_tx_rpt_timing_counter >= 4) {
+	if (priv->dynamic_tx_rpt_timing_counter >= 4) {
 		/* Rate didn't change 4 times, extend RPT timing */
 		rtl8188e_set_tx_rpt_timing(ra, INCREASE_TIMING);
-		ra->dynamic_tx_rpt_timing_counter = 0;
+		priv->dynamic_tx_rpt_timing_counter = 0;
 	}
 
 	ra->pre_rate = ra->decision_rate;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 293cd5dfee84..5e228e505636 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1757,7 +1757,6 @@ struct rtl8xxxu_ra_info {
 	u16 drop;
 	u16 rpt_time;
 	u16 pre_min_rpt_time;
-	u8 dynamic_tx_rpt_timing_counter;
 	u8 ra_waiting_counter;
 	u8 ra_pending_counter;
 	u8 ra_drop_after_down;
@@ -1926,7 +1925,8 @@ struct rtl8xxxu_priv {
 	struct rtl8xxxu_btcoex bt_coex;
 	struct rtl8xxxu_ra_report ra_report;
 	struct rtl8xxxu_cfo_tracking cfo_tracking;
-	struct rtl8xxxu_ra_info ra_info;
+	struct rtl8xxxu_ra_info ra_info; /* 8188e specific */
+	u8 dynamic_tx_rpt_timing_counter; /* 8188e specific */
 
 	bool led_registered;
 	char led_name[32];
-- 
2.56.0

