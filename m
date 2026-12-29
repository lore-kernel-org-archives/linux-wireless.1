Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551700;
	b=nMC2s908OKvRfVuFxOsBJIMIt3BfxJgCgiFZwYwKg5ZeGTPI6kS7thgnGqx7orRhI2g9
	 4+itpRdfuLRA3u/XktAGCqzwumBo5c5jZL9DtYFeW5NtsuXbyWw5Y2n/DeJYV3fMTLEN9
	 EcKZrqm8rPG/DQEgnvJUtT9HVriOKrSGNmtSPZ3zUddZZsOBSXDm2syd086wTad7ucUWt
	 DFSbXhMqvklyWiUXhjvZsHMSgZ7GwZxEuV5klElsEFjjWDXUrRD4+8dgqqMUxUAOXmK66
	 iMm3p0zmrT20ZMEC3817i5Rhdsx0FzcBGUyDYcH0mEU+WfeLba63EptSabjD+6nEK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U+cxZ0nWikm6ImHPZTwo9gT/oF6RI/aL5X0cSZbl+Fw=;
	b=SOheSodZSPDJWzoTV3ypObaWX6gA6Q1A15UyCIz5dm/70lOMtuTShSlQ6E+mi81dxD1q
	 Sq2b0qPUJ0cx9PyytAjDmS6EPTQUlhKVLWKMjkTmRYiG+UKsPmlhr6FGIKDYgMuyzc3zw
	 E4PWLpdJoLnLLlQndng+e+KRIRXspm9wS9DElBjDg6XEkef9OmLyeD8eMSPSbbevNxzzy
	 7/UOSsnCVirdspiWcJut1Qsfg+Vm/M39dR44CeFQXFHduJk9x+LbKTvMWMyZVYgzKfTRZ
	 7sVLDUcAQzUDJlP7+YtZ9tEJ7Xe8DbNOd90Q+M0bnHGi3FYvY+qwpL5x4zG8aJhhUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cl/C+9Rq";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1027E606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1027E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl/C+9Rq
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7309e15a4so51151625ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551699; x=1799156499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+cxZ0nWikm6ImHPZTwo9gT/oF6RI/aL5X0cSZbl+Fw=;
        b=cl/C+9Rqfjtx5j5ONO2Moa7HY1fKr2ybqGc332lXlCWrgruwsHTN646QaTe2eN8Qj7
         Gtcg5MHhfkz33RpAwtjm7ubrF6B8PhMs95ftx8gDFlvvRkFwWEdD56avXoJN4tLLTIPf
         P3++3gajwfI5jY9+JOoquDAIZH+t1Tr1y+43lxPdY3Ux8H3Dbd3n+OKxD8XHTsFP3qx0
         eL8f6Pd62mPyI2w5SliuE4/42GOV39a4Wg1jl3mJrt2cOPBIDQvk+zoQmGevB6J9FTZe
         Hw5xI8vpN7gDga5E22rAqkRzqyni+uabZPKFsz7IdnF81ExB3o52mFXcZpapMr/fZaUQ
         6MUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551699; x=1799156499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+cxZ0nWikm6ImHPZTwo9gT/oF6RI/aL5X0cSZbl+Fw=;
        b=jFoKdcBMTlbEY5wMuLIzE/PO2bm46gSybWCOg0sX1aXk7Q9UWxn/SzV3m9xcLOy93/
         E3NXOSuxsW4lA1v6YPK/OyQZIHtsuLq7+raVSirRwLgs/A5usrP96VnVtfIL9kA73f4i
         Qh4AKph3eqhpSSgH/q8BUYeoJkSDGxhE9cGK6ZXHZFbU1F1x/f1EAoKRoiYcm2BIm7ml
         kV36BxZyZrcbz7zJkygSTBvfEEkGRHZn65xFTITX5HiDW8sCB1l5VANoh5K8ZxrHcWMG
         B+6/Cbte2WkhiubEzANJgdkF7MENWhO2lXg8tpJozMo5dJigXEJ/UC4dShJq4W/v6tW3
         BRlA==
X-Gm-Message-State: AB4q+uH9bFOTh8UPcB9hNPeNP0vlPWEkLQ7gtF0Hh5JSy1IbuekxuKbB
	sWhtzw6wne15ej+ezikl6YXKYiE+xpa+8xT8guw+YukvcQ+8qAS5gO20Mx7KqxQg
X-Gm-Gg: AZFdTZdJ/kqx4ezKVS26bsQtxd1y+8t7AWGSUDyAVlnXPI0zodbd67TidqP9WMl8MSt
	Lgs01L9X9cTz8kcYX4HHs9Wnt5avSzAB6JbqT3XW3cCw26BgL5iuVdzA4FLNh8aT4odZwjYRBBd
	qPXuYXnJyDQ4yTWCqhPWwJfN7Fneo/RppaXeF3Cdn/CmrKjKEeT7vvQlkl6zozTBvYFBf/UrEa8
	9w9i8lg9JegeyYogpy+lzw28PkObNwHNiOT/2V+DZNV9KwEd2CWWXDREKC5vlAXJevxrs0RGV3I
	TjyRd99b8stwb2khl5d2T+tVwOLVq38t3ohjFStwvwQBc9RiTDV+HCb8uGJP5Yeo25qcacny6uE
	RKywg5sAW/VzOhvL0psDta2pKg9WKlXv0ZGS6fGpmTFn8EWZxxJRX7FViMgCOHruHwkrPzoAO6v
	aK49x/5+pcFf9+LvTbZBN4dq1r2tTh31Vj+n7SOA+UdpwuBZzeCBDk935T/Laq40WPcwHUdvBWy
	IwOElbRfqfIPtSHT0N8hnUr7IFhp/ws3Jr8ZR/xbGGoDkloe12RKxKCNPT1R7O4mM6PEXyobWR+
	PX3/5vol8fso2ujIFRTCkq8IcV9A91tGLwCsn2n8EGBes4hvCydrZOgrUXqmSQVj1xnzd/2hYlt
	RnLJzVGuHU+MYopiZgIeokKaaOWZftImqBRVPO2J7jp9IoBgsHUv7S1WKojVAewEtQoAm9Lr7W7
	EyhI1XqEujwZs=
X-Received: by 2002:a17:902:c943:b0:2f1:7ce0:9f41 with SMTP id d9443c01a7336-2f772374c69mr184043045ad.35.1798551699332;
        Tue, 29 Dec 2026 05:41:39 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm150787195ad.24.2026.12.29.05.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:39 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH rtw-next 3/5] wifi: rtl8xxxu: Report the TX rate in the TX status
Date: Tue, 29 Dec 2026 21:41:08 +0800
Message-ID: <20261229134116.810383-4-hjf3108@gmail.com>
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

The TX status has no rate, so mac80211 doesn't know the last TX rate of
the station.

The data frames to the AP are sent at the rate picked by the rate
adaptation. Report it in the TX status of these frames when they
are acked.

Tested on RTL8188FU and RTL8192CU.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 50 ++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 9691e2525a5a..b248c615470f 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -5197,6 +5197,45 @@ static bool rtl8xxxu_tx_report_release(struct rtl8xxxu_priv *priv,
 	return claimed;
 }
 
+static void rtl8xxxu_tx_status_rate(struct rtl8xxxu_priv *priv,
+				    struct sk_buff *skb, u8 count)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	struct ieee80211_tx_info *tx_info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_tx_rate *rate = &tx_info->status.rates[0];
+	struct rtl8xxxu_ra_report *rarpt = &priv->ra_report;
+	u8 desc_rate = rarpt->desc_rate;
+
+	if (tx_info->flags & IEEE80211_TX_CTL_INJECTED ||
+	    !ieee80211_is_data(hdr->frame_control) ||
+	    !ieee80211_has_tods(hdr->frame_control) ||
+	    ieee80211_has_fromds(hdr->frame_control) ||
+	    !rarpt->bit_rate)
+		return;
+
+	rate->flags = 0;
+	if (desc_rate >= DESC_RATE_MCS0) {
+		rate->idx = desc_rate - DESC_RATE_MCS0;
+		rate->flags |= IEEE80211_TX_RC_MCS;
+		if (rarpt->txrate.flags & RATE_INFO_FLAGS_SHORT_GI)
+			rate->flags |= IEEE80211_TX_RC_SHORT_GI;
+		if (rarpt->txrate.bw == RATE_INFO_BW_40)
+			rate->flags |= IEEE80211_TX_RC_40_MHZ_WIDTH;
+	} else {
+		/* rtl8xxxu_rates is in DESC_RATE order */
+		rate->idx = desc_rate;
+	}
+	rate->count = count;
+	tx_info->status.rates[1].idx = -1;
+
+	/* mac80211 ignores the rate of A-MPDU frames without these */
+	if (tx_info->flags & IEEE80211_TX_CTL_AMPDU) {
+		tx_info->flags |= IEEE80211_TX_STAT_AMPDU;
+		tx_info->status.ampdu_len = 1;
+		tx_info->status.ampdu_ack_len = 1;
+	}
+}
+
 static void rtl8xxxu_tx_report_poll_work(struct work_struct *work)
 {
 	struct rtl8xxxu_priv *priv = container_of(work, struct rtl8xxxu_priv,
@@ -5243,8 +5282,11 @@ static void rtl8xxxu_tx_report_poll_work(struct work_struct *work)
 		tx_info->status.rates[0].idx = -1;
 	tx_info->status.rates[0].count = min((retry & CCX_RETRY_CNT_MASK) + 1,
 					     IEEE80211_MAX_TX_RETRY);
-	if (status & CCX_PKT_OK)
+	if (status & CCX_PKT_OK) {
 		tx_info->flags |= IEEE80211_TX_STAT_ACK;
+		rtl8xxxu_tx_status_rate(priv, skb,
+					tx_info->status.rates[0].count);
+	}
 
 	ieee80211_tx_status_irqsafe(priv->hw, skb);
 }
@@ -5279,10 +5321,12 @@ static void rtl8xxxu_tx_complete(struct urb *urb)
 	tx_info->status.rates[0].count = 0;
 
 	if (!urb->status) {
-		if (tx_info->flags & IEEE80211_TX_CTL_NO_ACK)
+		if (tx_info->flags & IEEE80211_TX_CTL_NO_ACK) {
 			tx_info->flags |= IEEE80211_TX_STAT_NOACK_TRANSMITTED;
-		else
+		} else {
 			tx_info->flags |= IEEE80211_TX_STAT_ACK;
+			rtl8xxxu_tx_status_rate(priv, skb, 1);
+		}
 	}
 
 	ieee80211_tx_status_irqsafe(hw, skb);
-- 
2.98.0

