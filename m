Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548614;
	b=sJw1LuYrm7B9Efax47pz2Fa1NhAEy3DgRvONhtTYb9d4SYJTYyUl6+2qp9ayg3zE5PZv
	 7dlmfLli87Qspv5s6bQM9dl3MLu3J06/FrOJO40lq6xwmpxyaoAxHDNo+a3yDLNJFIDBb
	 70pAn5Apbwgy4HQWp3s2xh2ZYYi5RPuj5YVpf1jNIaYIWXztkgdcG1Y/e7PQq4mal0JiV
	 AHadRr0rFTaJMlCjqwzq3zVdECpEiTYJxi8UERUDa6a9ykPfS7Wvfp4xZQijfsgQQK5Hh
	 mbZA8nxYJ9GWW65uP+1EKxXKJZ+MHpYzdoAKEshwFD3FzefGk440141Mfn7v4IblVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o87ODsm/8XjviVS2yYj8oVfkwDF1RnS8ffI27GQmOJE=;
	b=JhDiuXs19pQvRiuTykZXddyoXuJuRa/Y+DIhAjPoHEU0iPac85tEW4cpvf4G0/8IX6hu
	 WxhhEbsWdLEgxdrV+gRkWPtuueiiMojx4aXzUA9oMPCWG+R6gDKBFold9gb6VH/l8Vfk6
	 RNs0594YaI5VOpEszIQS3LIGPL9TFRU2Ki/T8CHgAtfQ5iwV/te33xRZd85Z705cvehFu
	 2y+37/IPqqWHv78e7h2Spnx1LnaN4NoYhEpqv3nerHvWqNnR8G1ybX8zp3EX0niz4xVLe
	 HgIlDI3dE1XZezn8fgjErIVU3SbIBClYZS7EhiMOlgOruyI5CFlPaw26Uy8sGVRxIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOKbnbh3;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F101606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F101606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOKbnbh3
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f76bb5e893so51944765ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548613; x=1799153413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o87ODsm/8XjviVS2yYj8oVfkwDF1RnS8ffI27GQmOJE=;
        b=GOKbnbh3K3xfMKT1CmZ48n0FQv88lkSWGHruGdyStxxZdrDLyKS9YQhGh+Bubg+9X/
         6xQm6qPBBCp/jSlvfC/i2V47+Xd6TVYK+McLFLRVQFWhoqTxVYkyepBuYGR8IMmQFQVY
         gTKV9W4cQ8PYKLuJnwM+Jxhq7loQrIA1KyUoygYfmEN+5yOY0OnjrIk/xkSzpqdDAjBN
         ikGMOaS+X2EMJDXa9yPpssz10cuMDNuyThzx+SYXUB/Vi49OOjY+tgT95Hu7imvIIpBq
         AiW6v8vqH2wk7E+OfMwFz1LnX2Jj+BtxpvD76CBEpWZLlLzdOWTGgPct4bApDUhdYrJm
         lDAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548613; x=1799153413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o87ODsm/8XjviVS2yYj8oVfkwDF1RnS8ffI27GQmOJE=;
        b=Z6I4Up4Mjaxofx7jCwUw1Bk+D9yxe1aJZRoisBpGhBv6Uq64r2Y+5Y3zdJR37jQdXt
         p5sRyXqM4YQb6VCbe36q0lVXfyH/cKRbh868lVFVpaP8lyXCf/0Xxc8YJNQj2DoKWm/M
         o47QOxjAZd1d1CwOtC3Vs8PsKhhs6or/ZwpY/dsKBfnGi3V+5Pcfb/pTTLui4xZLg0RL
         C5qoyzfiPfc1vd79w8LRFThekfp+T26f4f6sUWVr6eyqrh0xYrIYtX56jP83DCwjM4z0
         ItcEn/I5/r73Gc0k9hXS9FGdL0+5iSXfd9DGJ3SS1PaGK/aPpl/nb14s4QdsXdyc7DmJ
         sV3Q==
X-Gm-Message-State: AB4q+uEsPs8wWTRhgr9XSZWPh2aV+HNQeyIu76v6xR5Buf944BfC7b9D
	rHFkq3G2LPKGJW43qJaVm7678xNCamoNtKMO6qiF72OcYnpTZunfXIgX
X-Gm-Gg: AZFdTZd0aOSpAwd/A/UVDEreibPwWbLp9FeZx5LrtP98dkZPVoM1L2m1CxNHrHnexFh
	vT9LSdi7U1roaavbNLgxhA1YSQQrHbBMGWVJsBczTe+rnRIgc6+95w02pJu9X2CPwUVZTO1KhzB
	N21Y7nTnwIy3xnsRKuUzhC+EbbhlffcEbitkjuoMxhVBPCFRxo21ZjNNNK3E1ZfcaPSmq5wrzjT
	laBJ3ai5QoWGalJB2DX2jZHLaKc7l5jPbzGm//oQckfpK47bF2RloaFmokrBgqbLBmpDttJQakY
	s0oBQ9CfBEu2XmCN9ULmBfgvj9KxrTxS5cjWiLeQaONKpEE0d0jA/lJIaYxMfTRddHVPzA0fBL0
	ucHR04dvhyjWyN91fTVjXgA5IBxLRJtlABT/cSJ1JsaqUbktt88DTSiukl7Stqnw8A7WrEZ+EbY
	6LCpVS/hXOb0EYg6lae3D7ioRkCqwkyLL7Ipi/6aMwqFR9FzYdCLkW3wjjdMUXWqwaHwDt8O8ft
	3h+fOn/uVbb83B1JpJzVCDTtk6h6zAZfqLtbGVal89PrhHDp/7fmxuAgw4ds+hyk9JROrQk39dX
	ZBUcJ0RNuAfRkhqakJuLTpafnsAQGis4EBMfYEwkEiy9ThHv9gQTsf7W2pVyRdauQTjfbz8Ue+l
	/O0YkMUIneCRCmwNyMn4NaCRrU6rd+7QHXrVJiGoBMr1RJ04e0rtgdvY84v06Pgj1sA==
X-Received: by 2002:a17:90b:2250:b0:3bb:8582:d31 with SMTP id 98e67ed59e1d1-3bbbb48d950mr18358430a91.42.1798548613260;
        Tue, 29 Dec 2026 04:50:13 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm54476201a91.0.2026.12.29.04.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:50:12 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next 1/4] wifi: rtw88: Report short GI, LDPC and STBC of the received frames
Date: Tue, 29 Dec 2026 20:49:15 +0800
Message-ID: <20261229124921.699650-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229124921.699650-1-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com>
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

The chips support reporting these details.

Add them to struct rtw_rx_pkt_stat and pass them to mac80211.

Some chips have LDPC and STBC only in the PHY status, which only the
first frame of an A-MPDU has. Remember them for the other frames, which
have the same TSF.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/main.c |  6 ++++++
 drivers/net/wireless/realtek/rtw88/main.h | 11 ++++++++++
 drivers/net/wireless/realtek/rtw88/rx.c   | 25 +++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..3a9e89d3572d 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2305,6 +2305,12 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 	ieee80211_hw_set(hw, TX_AMSDU);
 	ieee80211_hw_set(hw, SINGLE_SCAN_ON_ALL_BANDS);
 
+	if (rtwdev->chip->rx_enc_flags) {
+		hw->radiotap_mcs_details |= IEEE80211_RADIOTAP_MCS_HAVE_FEC |
+					    IEEE80211_RADIOTAP_MCS_HAVE_STBC;
+		hw->radiotap_vht_details |= IEEE80211_RADIOTAP_VHT_KNOWN_STBC;
+	}
+
 	hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION) |
 				     BIT(NL80211_IFTYPE_AP) |
 				     BIT(NL80211_IFTYPE_ADHOC);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..c8d089ade767 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -646,6 +646,9 @@ struct rtw_rx_pkt_stat {
 	bool decrypted;
 	bool is_c2h;
 	bool channel_invalid;
+	bool sgi;
+	bool ldpc;
+	bool stbc;
 
 	s32 signal_power;
 	u16 pkt_len;
@@ -1245,6 +1248,7 @@ struct rtw_chip_info {
 	bool hw_feature_report;
 	u8 c2h_ra_report_size;
 	bool old_datarate_fb_limit;
+	bool rx_enc_flags;
 
 	u8 default_1ss_tx_path;
 
@@ -2125,6 +2129,13 @@ struct rtw_dev {
 		u32 seq;
 	} h2c;
 
+	/* from the last phy status */
+	struct {
+		u32 tsf_low;
+		bool ldpc;
+		bool stbc;
+	} rx_enc;
+
 	/* lps power state & handler work */
 	struct rtw_lps_conf lps_conf;
 	bool ps_enabled;
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c840ac0..793e62a68c3c 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -218,6 +218,15 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	else if (pkt_stat->rate >= DESC_RATEMCS0)
 		rx_status->encoding = RX_ENC_HT;
 
+	if (pkt_stat->rate >= DESC_RATEMCS0) {
+		if (pkt_stat->sgi)
+			rx_status->enc_flags |= RX_ENC_FLAG_SHORT_GI;
+		if (pkt_stat->ldpc)
+			rx_status->enc_flags |= RX_ENC_FLAG_LDPC;
+		if (pkt_stat->stbc)
+			rx_status->enc_flags |= u8_encode_bits(1, RX_ENC_FLAG_STBC_MASK);
+	}
+
 	if (rx_status->band == NL80211_BAND_5GHZ &&
 	    pkt_stat->rate >= DESC_RATE6M &&
 	    pkt_stat->rate <= DESC_RATE54M) {
@@ -264,6 +273,20 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	}
 }
 
+static void rtw_rx_remember_enc(struct rtw_dev *rtwdev,
+				struct rtw_rx_pkt_stat *pkt_stat)
+{
+	/* only the first frame of an a-mpdu has the phy status */
+	if (pkt_stat->phy_status) {
+		rtwdev->rx_enc.tsf_low = pkt_stat->tsf_low;
+		rtwdev->rx_enc.ldpc = pkt_stat->ldpc;
+		rtwdev->rx_enc.stbc = pkt_stat->stbc;
+	} else if (pkt_stat->tsf_low == rtwdev->rx_enc.tsf_low) {
+		pkt_stat->ldpc = rtwdev->rx_enc.ldpc;
+		pkt_stat->stbc = rtwdev->rx_enc.stbc;
+	}
+}
+
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status)
@@ -328,6 +351,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	if (pkt_stat->phy_status)
 		rtwdev->chip->ops->query_phy_status(rtwdev, phy_status, pkt_stat);
 
+	rtw_rx_remember_enc(rtwdev, pkt_stat);
+
 	rtw_rx_fill_rx_status(rtwdev, pkt_stat, hdr, rx_status);
 
 	return 0;
-- 
2.98.0

