Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398854;
	b=qc5pbqbmJaMms3dxKrWfElroNs8m0Ij5IlRWHIlQq+uwqQwJz7FTLpseERrBqAjiW8lq
	 GSDUnqzMtzGRmCHgvV9SWThJIf/6AkH1Oi07V95XqJ9YfCMqH8vVijQwpFVK0siHqbi1f
	 Bzhglf6M08VSLwjrCjaAtJHr7BxUevwwQVtkgCczLQLWo+9dIIOmG4wT4TlwM1FtN2PqN
	 cL6R7sBseSPt4Dt5qQz9fcn8cCmkpJKagaqe2xojCityP7wBdNnps+4rJTujfP0ohGITI
	 M+0CdQvlca1k1Z/bvDUEsVZWSryXSo/idnt0IBWJYjHlJogXkz542g5ncMui7bSGZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
	b=B9VHL6SU9gzpKZSUw3fDxlEXyvylhriOH8nnNWT6ur/DocnyL/9UPsj0UWni9M/78S00
	 nq1KZSmR8Fzi1Ex8zsilLf6TtMOTztt9FmkKbQFYCfk5Rf8kL06lCN6h8Jh1LGKjy2PFB
	 7BOm2Vdx9BkbWI8bYJN55J8tDhDXvawp7XNA6G+/EIe5IWOyIJeJXXV56ZL3LmbOa7ACF
	 Xez7Q8Xk6szVA3qHn6wcrkC8rFW35aXQLO5oV6pBxQKjpwhTk8Qk++I0w4GiCgd1KQNdQ
	 OsieJ/zcXq2k9J9+Rzg/FtfPvamRQlzt5ctkE+nihL4aEvv2OUyhqB+cSNHFES67pMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPWUwS2p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pun6uDAq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BF5606A688
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BF5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPWUwS2p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pun6uDAq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKYa088294
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=LPWUwS2p96vmxok664NiAyhQrA3
	PTOJua6dtpW1DJiGwje8/0soezOaslFzMpge3TZB5vKYRl+jO5a3hlaN601T6aPM
	9Y8Bj6hpqWrmUAI1GpndyySvgM8PSaewD5STdEVRFqDrANGjyu1O+9W6P9Kl0E5X
	0cBjS7QTTQIYEoDZVi3ZBYL18PdBjdebtCERS471PbcXHR40mrE6hqi7SD8uVqkE
	1cvwcVPZ6Vlem7sCW3WMnO15TDX3OQ/MvKK0jtaD3T2kvmbnpGht7FMVQ78HUc48
	PFYEk1pwWGGhHpA0HebGDp2qUv8Zipa9e3h1b2QN7An24qojYoNo0UhW7pg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvhxf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:31 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso1671832a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398851; x=1798003651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=Pun6uDAqbbd7I8FzNYVGSablhBeuM7jU6VQz+Cni+/JrkdUAd4+CXvr9hu0PnyDKAo
         KHdn7S5NCPhrLr71hkNK/530e04pZFeXy9tub+bxEsBBXbLXASabuMHwNjrh/pIImegJ
         mrLHggRnwdXua5g2WR4izCWBxDaZquW98wYlcU00l/nlJDDek/PCIP0Xcdz0ahw/dwSl
         EgiwJdynUcz/+6fxbiJPKQskcU7qqPLY/7DQzGX10nuIZivMCDWytki7/MidRRrikAqj
         VID/qCPV3T1kZRpqeVlUi+O1Hk5ZWhz7jEXWhDOyGLrEsIQWD4txWeOl57Y+EbiSBCkW
         onJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398851; x=1798003651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=c8op3hjzyCja2nRaq9qLMD/WQHByhvYNwU6joFW/Dq0BEq1WC7U0UKh/SYUv96IjQ6
         ynrstA0jv8Kc53Mo8JHJKw9BLCCkb+AaQsby9727u6kHk0CKSs7tMulzr7WPAvwyZ5xO
         nSBpY7VYRYlaHZFFgxpZHitpeLGDFyxc47COrKbuSOrBJF5YxNL7ji201wuc7VGRBtQq
         VZWnA4sVhaR0jy9BN8fPiZ0sTxL6C6kg9lOyQo/sWz7XCOIEX05BBeNcuY/y5JeicPRq
         /LsvmCjl69tccS6uS0l1A1zvE4U4c9R6T++CWeW4m8ym0twTJmkwdOrS1eBzZ80E0vrj
         EpXA==
X-Gm-Message-State: AB4q+uGbQGeIFkhBJtyzdqfXMcAwdSa9Hz5iM/z5ZrQEe9XIByRqnqkL
	WijqKpsltFGjYXJIGTVtcqNTaxnSzUjj505HqV2PyPzbbHFUZiwsalaxmAfjoWIKUrHIyJP3N+Y
	go0iKXNpwUYGTiMW1unELDyCxSKTNYW2GgUzh3H6dgyHw29sX1qlu4t9pCh3vcD+th/uh9g==
X-Gm-Gg: AZFdTZdteqexCFJl4F2voJvEINfqUS9DGLus58VBLvPaLndJdehH7MtksCCw3K6Hn+O
	POQpvBpEdSInRKNrFh+orgZMZEYUkuphxcFhTVErptjHy7E2L5XN4HPMICwojmEwHUYoTfgOTqc
	k2vyjQAIGsKKi7fuTMt/WfwAGFC/eUEq7odQ9NihEcBnA15zgxxCRAGSMz9TgK7/IIUpBpYwm91
	V6SpPE2kVKBBPDucv98tw2QZNIlGAd6BeWMhL3tj8cXDDQqMavnfCkFrPRiyqFS4gYMuBjk583s
	kp+TmXzG1nGW532vEbw2ZOD65tS+79K1K9CcApJEtVSZIWXNjkRsPK8AAIaB+GeTYUL//sgkvR7
	uHTlCQJCBfUE256Q6S7C78tkVVpWeOAvhRVn0t/UYtSPRtMCe09lAYKGOxyRg5cLVCvnQwBGhyO
	+uySgADvSoEflLvhg2H4Fgl1nvKSmyf9B68DCNyFRUspY2Ltg=
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126848637.35.1797398850348;
        Tue, 15 Dec 2026 21:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126830637.35.1797398849778;
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 16 Dec 2026 13:27:14 +0800
Message-Id: <20261216052718.796129-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX5W2PBxeVJ1pK
 HqRSZd/LCDE0S5JL1ML3lE6I/+F3Hsh+iEB/+C37o/XiG/RNrv5f3Rky4ndg/FxesvlAeCvGTtr
 dZmiXnwp/sqRBFJudBvXZWpiC0U27rY=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b222143 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: Er6njpTcyBuW6TOBsGH9dAeQYWtNE-vV
X-Proofpoint-GUID: Er6njpTcyBuW6TOBsGH9dAeQYWtNE-vV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX8QdypIGnYisj
 GvU281TFnzQ07yARri5mQYsp0z0ttDCbRqWWTOlAdkEiHb07ruvlAZKqyTUMO/LrbzBmkEUuYH4
 QIlSeZ4dB7Gfw1E0lk3D6WCi63wa7LSEnENk76fy9oKx9iPtW+dHOJss/TeV2lZ6OMGFpX2WQXg
 LmZOMrFRDuapa5QNCam95myMyTo4SKq1QoGtKqzgZARy8dinUpJohvIQhijVVuk4245r+nOJS5J
 ipGuPtV46ByOBKAg0zTu8LccBKdgnqZvCFwDnNn9zNTZzdE26Najq9nGYS1Vur5oIwp9PeqhMV4
 XWbTBKaOqhnqX1Bo3PRznIUnlrmBM86rjVtaM+YlZ7lnM+9mIm5MI1VOhkMfzv/pu/Cq+3hxgCW
 By8e2F8MJIkO8y0akVMyWXx5Lez8X06r1mmkFoO0NiIwVj49+5XD1+06qJwg0kpVtVtRjuGevaz
 4qktIyu3wObo6t74q8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021

Factor the descriptor frequency parsing out of ath11k_dp_rx_h_ppdu()
into ath11k_dp_rx_parse_pkt_freq() to separate band and frequency
interpretation from PPDU status handling.

Name the 2.4 GHz and 5 GHz channel bounds and use them consistently in
data and management RX band resolution.

When descriptor metadata is unavailable, set the RX status frequency
directly from ar->rx_channel. The previous fallback converted the
channel number only outside the 6 GHz band and left its frequency at
zero for a 6 GHz fallback channel. Preserve an unknown frequency when
neither descriptor metadata nor a fallback channel is available.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: 9d6ae1f5cf73 ("ath11k: fix packet drops due to incorrect 6 GHz freq value in rx status")
Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 56 +++++++++++++++++--------
 drivers/net/wireless/ath/ath11k/wmi.c   |  6 ++-
 3 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..145b8905cfa9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -589,6 +589,9 @@ struct ath11k_sta {
 #define ATH11K_MIN_6G_FREQ 5925
 #define ATH11K_MAX_6G_FREQ 7115
 #define ATH11K_NUM_CHANS 102
+#define ATH11K_MIN_2G_CHAN 1
+#define ATH11K_MAX_2G_CHAN 14
+#define ATH11K_MIN_5G_CHAN 36
 #define ATH11K_MAX_5G_CHAN 177
 
 enum ath11k_state {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..707db7c73be2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1522,6 +1522,37 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
+static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
+					enum nl80211_band *band,
+					u32 *freq)
+{
+	u32 center_freq = rx_metadata >> 16;
+	u8 channel_num = rx_metadata;
+
+	if (center_freq >= ATH11K_MIN_6G_FREQ &&
+	    center_freq <= ATH11K_MAX_6G_FREQ) {
+		*band = NL80211_BAND_6GHZ;
+		*freq = center_freq;
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_2G_CHAN &&
+	    channel_num <= ATH11K_MAX_2G_CHAN) {
+		*band = NL80211_BAND_2GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_5G_CHAN &&
+	    channel_num <= ATH11K_MAX_5G_CHAN) {
+		*band = NL80211_BAND_5GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	return false;
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -2385,9 +2416,10 @@ static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 				struct ieee80211_rx_status *rx_status)
 {
-	u8 channel_num;
-	u32 center_freq, meta_data;
 	struct ieee80211_channel *channel;
+	enum nl80211_band band;
+	u32 meta_data;
+	u32 freq;
 
 	rx_status->freq = 0;
 	rx_status->rate_idx = 0;
@@ -2398,34 +2430,22 @@ static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 	rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 
 	meta_data = ath11k_dp_rx_h_msdu_start_freq(ar->ab, rx_desc);
-	channel_num = meta_data;
-	center_freq = meta_data >> 16;
 
-	if (center_freq >= ATH11K_MIN_6G_FREQ &&
-	    center_freq <= ATH11K_MAX_6G_FREQ) {
-		rx_status->band = NL80211_BAND_6GHZ;
-		rx_status->freq = center_freq;
-	} else if (channel_num >= 1 && channel_num <= 14) {
-		rx_status->band = NL80211_BAND_2GHZ;
-	} else if (channel_num >= 36 && channel_num <= 177) {
-		rx_status->band = NL80211_BAND_5GHZ;
+	if (ath11k_dp_rx_parse_pkt_freq(meta_data, &band, &freq)) {
+		rx_status->band = band;
+		rx_status->freq = freq;
 	} else {
 		spin_lock_bh(&ar->data_lock);
 		channel = ar->rx_channel;
 		if (channel) {
 			rx_status->band = channel->band;
-			channel_num =
-				ieee80211_frequency_to_channel(channel->center_freq);
+			rx_status->freq = channel->center_freq;
 		}
 		spin_unlock_bh(&ar->data_lock);
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "rx_desc: ",
 				rx_desc, sizeof(struct hal_rx_desc));
 	}
 
-	if (rx_status->band != NL80211_BAND_6GHZ)
-		rx_status->freq = ieee80211_channel_to_frequency(channel_num,
-								 rx_status->band);
-
 	ath11k_dp_rx_h_rate(ar, rx_desc, rx_status);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cb..38c91b92ad6b 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7672,9 +7672,11 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 	    rx_ev.chan_freq <= ATH11K_MAX_6G_FREQ) {
 		status->band = NL80211_BAND_6GHZ;
 		status->freq = rx_ev.chan_freq;
-	} else if (rx_ev.channel >= 1 && rx_ev.channel <= 14) {
+	} else if (rx_ev.channel >= ATH11K_MIN_2G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_2G_CHAN) {
 		status->band = NL80211_BAND_2GHZ;
-	} else if (rx_ev.channel >= 36 && rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
+	} else if (rx_ev.channel >= ATH11K_MIN_5G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
 		status->band = NL80211_BAND_5GHZ;
 	} else {
 		/* Shouldn't happen unless list of advertised channels to
-- 
2.25.1

