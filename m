Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339353;
	b=PuJB9eWxzPlvznWhWl5+x5E4We0DoihmKLc6i1qvwKADZzydp0oltVOOgtDjMhKA+hza
	 IgIA1ddLHSXzR/XeNw7KMbr9AnEwP+Lpo0N6ATERQt13LEGEKW+hE/Tgkpz+7RPi2RC9w
	 u/ncia5W4V5X1c2pl00LFO0Fy/fqZXjEFe6f1TcT3TeW9S43G8pCkgVMiw6ynjkQd6LfG
	 p3Y+i56rZ26MV4ARJWMCDssRCs7zxhFE9eNmC23nlJ/hxBy/VaPgLvMOwn0ctHSL5h5zC
	 90keqX76bfMCwuEF9d4dqP7BQwbj8BckrpE8rq/ZqrQvhvRbLcUo/nvTiOiSCAbZXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z4a84XvSjGUCwJyEzEQNqOOR+0wqfq2BQF5PlcOtvrQ=;
	b=Xv+xBanMtEGTu3c/0X1IfKPGZiwdsPK8v8kPB5ijhB7YO00YRgz8Vl3UqUGVFX6B+cbo
	 wVvKI/58gtCt8eG9m5+JQQqre3j+rv79mXN6E8TYqFfABJ8NxK8fTpfmRNUiGIT0mIV+S
	 nbKN0JZpG9eNO9MKsmwBnUmPGNHJbo0W5OROpBE1nqiSpXf+WJ8zd0UOyDe3WneKqtAgr
	 SXFrMrEzKFmFYZ0++xwFjRDmFuJO3aKJ1fRdtGRfRNB9VgGnle8ggEs9bdcJMKhlZKlq3
	 OiiDwtgWG9xEPf0La8Yk0CAO3yJMC0+FTMRsOOWm5Gt09Q7prE0zj9ojDhimjomPKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsjEdPZ7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE955606A326
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE955606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsjEdPZ7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so5554505e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339351; x=1797944151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z4a84XvSjGUCwJyEzEQNqOOR+0wqfq2BQF5PlcOtvrQ=;
        b=YsjEdPZ7c/xDKWKZ98x7cS7dcDSiU4hnRCVnO0TTL6ut5e+RVXUjfX0f6yTEdsUDQK
         bBzcGJNjJoePh0hwsoutVnIAV1ua8whtvrPTa0W+FcxItf7bF1puRFixVk+Hb9YjxWo3
         xjPxeEp40IPIiMVtVoJPRu8Bbvg45OGF0bhSk1AvETEu9DG0V3tjuRwKxlPLyPwoHAyz
         eN1Vep9mxk3wCqsVVVVN0yETG+x1CfOjpSDUljM9tDeEZ54MmM+szE7bR+TfI1Ek777F
         9K70f+7ID6urlrXA1WZg52JzlIY6OVDq0jn1L2ZB6q69v3pCj+A/Eirz1jho2+y3frEL
         DHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339351; x=1797944151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4a84XvSjGUCwJyEzEQNqOOR+0wqfq2BQF5PlcOtvrQ=;
        b=Wmo0ja3avyjm/r9HXIfcX1tYcMnKEuasVwGF07Zu96sHV+IWtQCpdIp22XVVXoMEas
         AQ3Ny5lXmPEz52Zznmm+wfE7/ILj1/KQNOeJcl1IzxG32vluhGBHxiFrvPdSW/2NVn/M
         nWtQf5hVijIP4Cem2YlXCzQF2Y3ltEkYIua8+EDGc6EKGYwG4mzyQVkqbgsn16qyDl6a
         KbPHPOZTE/g1WBTzHkUGQsHzMjU9tUmFJz7BTKkP/fqZO56bsWkql/fEzVbHAS22UiKl
         mfEC634v/deTMt8imPvcg2HMfEOV+cSH+mDgzq4u35keOygjw4d1tJaVCSJZMQhH5r85
         Aa9w==
X-Forwarded-Encrypted: i=1; AL+hErH0JKi38Tgu9OjYXrySIzY1Ku/mhl9Z2JXEOSKL4sC5+4b2fLWtJgXb7VsQLB0EHbqpVb0mwfA5Xh+wrJmK/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhPFbhggX4DQGnrEghszcmtFJu0meCZ6Y9bCdIr8NUGxDgp03/
	iHSwOcnbsLtx3zJYC6aYgRyAA5prOK4gPg3/gChmXQQeTzh22Mx0xN5C
X-Gm-Gg: AZFdTZett4WbkOSv8N+sNb3zKDjNtW46cgxvAtcEqJkXkgo5u/pXA47RR4mtgmcZW9k
	pa8wSi/yUT7OoqKs1p0h8hc5CRbqC+HMVe+JkOzWTg9txoKXXbrZx2cWkhAtIt//JfkKVUF9BTq
	xZGRzD6gegW7aLHK1rM/vU8NnTbIYoODHcVpq/78K7k8hDjxE63oaoAwdoQnqegA5eUmfi0erj9
	MnorW8b3t5AVOMHZ1fz+nc88zN99iYkVUN4J/aJ6tNrmc1Rremz7pKUkZg3PUbhkJ/vn6IAKBlX
	kB0dlFUkByC266pITIXXysgtxme9pqKc8sq8lDtZKVVQJnJsuynppY9j9gw3+1gGtxfs7JENauV
	3juXepdBoJKnJzGwv3WkRE83FX65FDs8dXszQgj4Zo6TrFzvzHTFlPhYvIZwokFF+1t0VBcHMnm
	TK5341g7Ti32C28YiLYlqucmmNJj4ctvz2sukF1tXZmiyCy5pvp8o4mvOwyP9u1EUcEpnpnQSED
	vkDf+3lRNyEAFoga5cyNsB/QsPlcihjw9Eesk/F+MEV+sIH86nzVZO3ssQEJZSo5k4V5HjcXG20
	6aESseU/uk1q1fJ6qh+o6/0fYBqJDNloMkc=
X-Received: by 2002:a05:600c:83c7:b0:4bc:252a:19f7 with SMTP id 5b1f17b1804b1-4bc368cae19mr152372875e9.27.1797339350780;
        Tue, 15 Dec 2026 04:55:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:50 -0800 (PST)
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
Subject: [PATCH rtw-next v6 1/9] wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to priv
Date: Tue, 15 Dec 2026 13:55:40 +0100
Message-ID: <20261215125548.2635981-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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
---

Notes:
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

