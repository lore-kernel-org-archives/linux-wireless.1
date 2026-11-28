Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909247;
	b=OT3D3hOG6kX1B9TbcMGNYb3iO5UkQm1aUkvOzWK3HH17P29H9/EnVt4+kU15ywXLaEC5
	 42eilUxqJe0GYtnX5LKYDn2va3fKR0mnezHgqqyrxF1evE/Tecr02kvczdI1qrlWheXAP
	 hpJT7ABzkUbPOFxS/by9+P5bHLDdPrCVMthJJrP0z9nSqg66JYFrcA3iHXAq6wPAjKpS2
	 p3alL9s2jNtLSIdJtdzz1rvg6AeWFbZtsU7xqzXkPyz0gEdjgsSscJ469WlQ9jmNRjQXe
	 z/RM4UsBr0VGwmkUG0HsalJi+uRpgrUCmJZF2/9oIn2gekUscePMEwtFgXy+hOO3vCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
	b=w66F+R3IhOS48iwXTgkK/mezVBCJEJ0Yj/jEzihiLWoresn53XOyJPI17xcx0RuFg1eJ
	 tddnixPlXc2wqgfK9TIrRjsy7E0uZULovxdOy8xeB1XTVw78Vpa7csHxItZ40nvRYpGeb
	 8bqgN7gKz4KTKEKWq1r4h8p3JJUuHaieS3vUoB0kGGQWOkT+Oy3PLNtTdjRDKiswEy6Lz
	 E24zP9Yd7mzy67brFmag886gobPmBXNmaP6p9u0Dhn2NVApCoDGZiKw+KeBGCnwL47e8Y
	 2GLQipWpfMAdcV6dkvmo58S5e5IDTau172uiyXVz0KYtcl6wmyzemTO7dxNNKD66/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XD+HtNnr;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C987606A687
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C987606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XD+HtNnr
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso625415366b.2
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909246; x=1796514046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=XD+HtNnryzqDLea65HTG2nUNJwE+ruJcWJM1B33k2bGd10iT2mx22kMLfdly+RYuaB
         1uSRnZ5ggIIlJDoWja9ldbYlIH0wZvSupXccysjHOPx+MqwdE1yis2wHEguYL+60l1oD
         pF1f3JI2PWaDi5LsGCCWHEQMghS0ysgHkyhJ5URYW+hpN6LR1v6uEy2gpvLVIQlY3xY5
         PhRrhTVMjbMLgRiLYRAPZZs7jsjldMTp1HxoK33bzW/A9L9aUQ8e+9PhNvlQKouNwvBQ
         ekpLF9uftBDpBh++yf+h0jwJK6pIql2qX5cvQlfdUrlom2MtwwXYN0ZYATQiV6ZPf9se
         MO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909246; x=1796514046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=ozyuN8DWRAdL5z3AoANQ4DSmtnBvRCKKRaHWVRwDXzn4YCIj99dgLKU3gpKWUCY952
         GNgM3vjeZgnD4jDG+Owa9AGK6mvNM0adfI1ozvr65G1YCONypZ9tkucvIV+gjeqdNc5T
         2B7x3cOn9IE/ZFPqD8OyBInDImsAzOB81QMnL39A9wL5T/WB87vY29w1ktbe3dxeZc6J
         C6Eu9lIIgt9LeCt06V6Yxbt6Ip8E7CW5fzreKQD1YK5nlXVxKNhzp/K6vuK7lNmnqzwz
         3Gilsy8mCk+ijU5oIP4/1LJYW/rXU+HVwZbKByKg4cATqQBHzbBrWeZC9fwcIJU1wBe8
         +Y+g==
X-Gm-Message-State: APuU4Z/SHaO0c8Vk0M7yeqEWyIyn8SRTGM64tPtrG7PukONPuvgRlJwL
	qvggqJSCzCYQtm5m4aFvCGRORrGR9tZyjGkpSMU2+oAMdi+nTCWcp7r6HiROSPy0NQ==
X-Gm-Gg: AZFdTZeZxKwNg6Rtj8WvRoncYIkjxwx+MLoo4HFT1YyNPJgn8DjElUmSacXRsUkf1Wx
	Ep9Bd2Y+tOvfEVGwaG9W3TFGW6b5093cRcQ2J2s25eu3Crgok4l5+5r218+6nT2o+9mJTHYOAWN
	rXolmU4E+D3j8PiMrP75aX81ITJEcMVAB6Zb+KP9OeBBr5+pYFnQPOa/kCgntRhtb3krZ4/5TCC
	UkpDFM9Zd8muo2qlN1jFawgnW9/yMzL/Sp0FdfWEP1D45+obVZLkT4vh2WLwhL8T8boC6LPGFSD
	Qt2Z3K05UG6tzkQFnX2SPbOahlbRzsgKYvhHDhmjeOvugzRO1s057zAU2MtadOWfoYUVywKzyDj
	Ma/YyQT7N/WcaYKSS2yeSLcYvk4e7yc14iMo8GZPVcbj7cAJaydSJwM+E862rI0trpApipiK6TY
	uPLaJprbyp/QIzg2MOkUecIhSNDGHgrq9ucGjUyXOmcxOI9qeJrav03DpqSDeOIbQ5aWrE/ASY9
	OYcXSobrSp22xRtKNsZ0lTF4F1oV/2W5Mte7buBys/rcKMjpxVUnC7rwJikV5WxJKG+SUXIsm5B
	pPX1qyic60YglA2099KhsP6p3U9UrA+nVSXcU4I0Ftg+sugvRHWlm7r3UtHOrvZyQGQMwqiKljx
	qLPAVBCkWCbq9Lak6Te38fcYDAP0ncig34eKY2G1sOzHQIlwywwL5qEIgBweDZqTzB5JnOZRTCn
	ZS2JWZRiKzjU13CWIAIzHCtHtGjCIaAucXre4DrrFtl06R4JRCNohV2RRYiiYuHCFFYXU2S0cgI
	w/WZ8BGlq7Yi1kltTmwtcsQweUP8gvJwIfeJGRAWiwAayPKwadjso5RuNn8A8QWUm2LvMcPLHhP
	xgQ/mnWdfIBGmA==
X-Received: by 2002:a17:907:5020:b0:c2a:b1cc:158d with SMTP id a640c23a62f3a-c513a89f470mr1514743866b.32.1795909245714;
        Sat, 28 Nov 2026 15:40:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 05/10] wifi: ath11k: report tx airtime and enable airtime fairness
Date: Sun, 29 Nov 2026 00:40:34 +0100
Message-ID: <20261128234039.2255455-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

mac80211 charges the airtime deficit only through
ieee80211_sta_register_airtime(), which ath11k never calls, so with
NL80211_EXT_FEATURE_AIRTIME_FAIRNESS alone every station stays in
credit. Register fes_duration_us from the PPDU stats, which ath11k
already adds to arsta->tx_duration, and set the bit. The TID comes from
the ack/BA status TLV, sent only for a PPDU that drew a response, then
from the completion or rate TLV, then BE. fes_duration_us is the
duration of the whole PPDU, from the common TLV that all its users
share, so each user of a downlink OFDMA or MU-MIMO PPDU is charged the
duration divided by num_users, in arsta->tx_duration as well. mac80211
takes only local->active_txq_lock[ac] inside the call, which runs under
ar->data_lock and ab->base_lock.

'iw station set <mac> airtime_weight' fails with -EOPNOTSUPP before this
patch and succeeds after it.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: charge each user of a downlink OFDMA or MU-MIMO PPDU the PPDU
duration divided by num_users; reported by Christopher Griffin

 drivers/net/wireless/ath/ath11k/dp_rx.c | 23 ++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 ++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..777c56e416aed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1382,6 +1382,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	u16 rate = 0, succ_pkts = 0;
 	u32 tx_duration = 0;
 	u8 tid = HTT_PPDU_STATS_NON_QOS_TID;
+	u8 airtime_tid;
 	bool is_ampdu = false;
 
 	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_RATE)))
@@ -1400,8 +1401,12 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 				usr_stats->ack_ba.info);
 	}
 
+	/* fes_duration_us is in the common TLV, one value for the whole PPDU
+	 * that every user's stats repeat; a user holds its share of it.
+	 */
 	if (common->fes_duration_us)
-		tx_duration = common->fes_duration_us;
+		tx_duration = common->fes_duration_us /
+			      max_t(u8, common->num_users, 1);
 
 	user_rate = &usr_stats->rate;
 	flags = HTT_USR_RATE_PREAMBLE(user_rate->rate_flags);
@@ -1490,6 +1495,22 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 
 	arsta->txrate.bw = ath11k_mac_bw_to_mac80211_bw(bw);
 	arsta->tx_duration += tx_duration;
+
+	/* The ack/BA status TLV names the TID only for a PPDU that drew a
+	 * response; fall back to the completion and rate TLVs, then to BE.
+	 */
+	airtime_tid = tid;
+	if (airtime_tid >= IEEE80211_NUM_TIDS &&
+	    usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON))
+		airtime_tid = usr_stats->cmpltn_cmn.tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = user_rate->tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = 0;
+
+	if (tx_duration)
+		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
+
 	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index bf39005fb0ae4..244e2a5b27b1d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10656,6 +10656,8 @@ static int __ath11k_mac_register(struct ath11k *ar)
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
+	wiphy_ext_feature_set(ar->hw->wiphy,
+			      NL80211_EXT_FEATURE_AIRTIME_FAIRNESS);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0

