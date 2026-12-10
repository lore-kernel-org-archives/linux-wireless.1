Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919142;
	b=JwxCbuvWYLkplYeXh9iTYUxZPszsZMFStguVMIntfF6RZomLC/Buoi2kyRaaBZF7KonB
	 Tf0ZSdrq3xg4ypCV0gpvhKI+1tJq7RhQ4NWEbBFyoIOdrh9xfGswo1dguqdihzPCofxwU
	 fYbD/9frqRkYGolQBzViic3M9MlVEbSZmB2a+0y4VfM3buT65d9lH+Cam63D6cZUhtrC/
	 lHzYqYjEYAzvWSf3bz2FdeqVKN3xYrMwCMS8713g+LDjwqE8d51GZqfqxiZSWjAN6wrsE
	 JU6czsvSHtEqGxPKD427WTJfCRt6F9qXLhbuFqVG0sH7S3EGpgNjB1O9ey+0fOqcoEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xIABIO3Y6wLA2hfwu8pKpdtZtU1IGpzmjGCS/L3dz5M=;
	b=SIYQZbt3MjUwNICiqjRb7FEVRSS2meQb1cppsiURgi+oYQcDhcFyV/8eLai4cSt9Inwj
	 2NIjnC3BCZWUUO4mV6QGafjyvCWR8rhTmHgBcrNPxUSlvuHIgSqKevNfxRoNGTJnz5bo2
	 rsFuFfY4fkLMrvwtqYRAoaIVatLEV5mLNlwi3ESIoe1/thaCPB6TB0slNtFiQ7I8FCTgM
	 dTSwrL/ILWD0fzHWJQYotvA6vjB5a5+JyermXsutXViMgicclkGQXEkhD05ukxTi3Fz4/
	 ITVBRotvohTMr5OaBTODEkN6Y5Dg96flQL+qD+p6wtt4Dwg1HXlaRY9A43nSA5BrFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfevTYv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEAD606A325
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfevTYv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so8450795e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919140; x=1797523940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIABIO3Y6wLA2hfwu8pKpdtZtU1IGpzmjGCS/L3dz5M=;
        b=NEfevTYvNuh7LSSl7bZHJnhAOZ5t+hGIQxUPmo/Jd19KxtwB6mk5+YXDA8OT1sZK/G
         430GlxXViy8EsPGzxYfyUL2qG6HhcMCdKrfrofMXK2QruDSWU6gkSV21W93tx2eZuqPi
         9f9XGXeaavBtHwWJTgoiEPMTk9R3vwb+2izvrQBA4yR9QBmR5CVh/68unPocoJL0wn8m
         YkjLq1MBfYUGOH+NZkGxfmsrSoVkV4NNK4/f5VSWfMvJ6UYQi6Chsqh6KN5JU1OoK+bY
         /YhNwRodjC2fPU9fZr9/EYnakHh6WlFY+wcaBs6Ai8IHjy5puvartUYGi5+wR67vyTcV
         Pqrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919140; x=1797523940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIABIO3Y6wLA2hfwu8pKpdtZtU1IGpzmjGCS/L3dz5M=;
        b=Y/QqaI6C+eYYG5p6CSx07JHdu2qA9/ah1L3s60VffATamUjeyAWvUHJPgS5r21iYkf
         LlBhNek4N+d+VjuWyrTktRUFwpaXpNFXvMKgyYWS+x+tpwQqMAj334x9vs/0OAtmLDZE
         DUgQZJ/d51J3sn/0lyqOBZ3svDBOXsqMcSYwDe3/h3YBH0wbezIu6wVN8+2rwN5okj0F
         19CRnG28WVfhL67iQVwgdKElyq9tmBi26Q6zZPI5g4e7mOeiK54NEgbA3E2qBA1DTsPf
         giQNjoT9QPOB0pOFVyGgTAwxxwTrhqrkqxe1riIOicnPdIdE2lCtksvEkE4/uuu8E7b2
         ejzA==
X-Forwarded-Encrypted: i=1; AL+hErH0tnid3w4kN9Og131kY6pP9rT61n+jFSScPLBW3D7ySJhQyk/gJlu47WoSsx2/Lw3/LAoHWCVn3TMj+zlDbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AdUdnE/TYj4hVMwF13YGjgaCTJav/iIFjZ9YITOw7mjC94Fkx
	XM3X/TwD+6mm770Ul+6LBOHhbE0h+Lk4uptiMTqDqZA+3gyk4hFwHD3n5+NCQV96
X-Gm-Gg: AZFdTZfxIPbZQeBRP6B25qFVmhxiqTGeWrffjEUpUtvhUirG7G8yqFejKp4NJsVJDnT
	z2irgPWzlA3W3CoRuUGHQYGG5Axj2Z1zq7RSUmbHQGY18+5Wv0BzGifuN5r9UI+Pc71i7gQaiL7
	Dn2EbcdjEPay1NJQSsEVTPZT0ea3ZpFU73Awwy03DCnuNkZv2oe+nr3rgaRZcXGkHWFyjSUWp1P
	tC5S7glZanFPip2GDi76Py3yKQl098PeLgVbY7NTAZ0zCnLGJOPiU99QUPT1ZKIhXrUDnvEHALY
	yM6A5VjF46bdWHnWiO4NLMwXDhgTWMv/f+szychnSKSDvxwggR2kHWh8YmLgBkGnll63LKLlNH2
	TWDyAZj64bm26710jRsSEMx19KI0NbgJJS3+OpCfJkAejuoRTFlNQEgm8XG9HaGusM9NlR+3e7y
	sGYOwTZJbJu9UN5pJhFWC/0cib7RyaBgoBqrbRnHGMVoFeOc5A7g/WfNxFm6C72v1O+cSbq4VyL
	hcFJXs9Hm8UGUl0Yx/mZ5Jh8ywScTiAJFEVN5lwfQS6iH7fIXHvzOfiEQYjrtPRlOG/AAGKfRmg
	x6zwexGqKpHtS8wUcmhSB9x2AGOY3K8iWxk=
X-Received: by 2002:a05:600c:c172:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc1bc5713bmr42190195e9.11.1796919140314;
        Thu, 10 Dec 2026 08:12:20 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:19 -0800 (PST)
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
Subject: [PATCH rtw-next v5 4/9] wifi: rtl8xxxu: update max report mac id on station add / remove for 8188e chips
Date: Thu, 10 Dec 2026 17:12:09 +0100
Message-ID: <20261210161214.3325378-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

The 8188e only includes the mac ids below the value in
REG_TX_REPORT_CTRL + 1 in its type 2 TX report, which is used for the
software rate control. rtl8xxxu_init_device() sets it to 2, which only
covers the mac ids used in station mode.

In AP mode, every connected station gets its own mac id. Set the
register to the highest acquired mac id + 1 whenever a station is added
or removed, so the TX report contains the entries of all connected
stations.

Signed-off-by: Georg Müller <georgmueller@gmx.net>
[mehmet: rtl8xxxu_update_max_ra_report() and no mac id range check, as
 ra_info is per station now (Ping-Ke)]
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: rtl8xxxu_update_max_ra_report() called from sta_add and
    sta_remove, no mac id range check (Ping-Ke)

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 900c0cd22fe9..74b8a81598fd 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -3902,6 +3902,17 @@ static void rtl8xxxu_release_macid(struct rtl8xxxu_priv *priv, u8 macid)
 	clear_bit(macid, priv->mac_id_map);
 }
 
+static void rtl8xxxu_update_max_ra_report(struct rtl8xxxu_priv *priv)
+{
+	u8 macid;
+
+	if (priv->rtl_chip != RTL8188E)
+		return;
+
+	macid = find_last_bit(priv->mac_id_map, RTL8XXXU_MAX_MAC_ID_NUM);
+	rtl8xxxu_write8(priv, REG_TX_REPORT_CTRL + 1, macid + 1);
+}
+
 static inline u8 rtl8xxxu_get_macid(struct rtl8xxxu_priv *priv,
 				    struct ieee80211_sta *sta)
 {
@@ -7760,6 +7771,7 @@ static int rtl8xxxu_sta_add(struct ieee80211_hw *hw,
 			return -ENOSPC;
 		}
 
+		rtl8xxxu_update_max_ra_report(priv);
 		rtl8xxxu_refresh_rate_mask(priv, 0, sta, true);
 		priv->fops->report_connect(priv, sta_info->macid, H2C_MACID_ROLE_STA, true);
 	} else {
@@ -7787,8 +7799,10 @@ static int rtl8xxxu_sta_remove(struct ieee80211_hw *hw,
 	struct rtl8xxxu_priv *priv = hw->priv;
 
 	mutex_lock(&priv->sta_mutex);
-	if (vif->type == NL80211_IFTYPE_AP)
+	if (vif->type == NL80211_IFTYPE_AP) {
 		rtl8xxxu_release_macid(priv, sta_info->macid);
+		rtl8xxxu_update_max_ra_report(priv);
+	}
 	mutex_unlock(&priv->sta_mutex);
 
 	return 0;
-- 
2.56.0

