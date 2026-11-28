Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909243;
	b=tnc4hr28XpHtf7TBCMk2hv1wALP3d8J9I7ocI8URUNVWhHW9WZS6gwaQ7X7aF8J/drHG
	 e5gpixUNzG+Z/RMD0pKIVuZAmKsIz3HtbvpomYC7fbrzec2FO7uE7jL+yVycEo0LRFAgw
	 /IF8g4HtKdQ9D9FrWZ+bcXyhFjzWxQkrstDN/kUyqFlKpF8dCYh8r0RZT6BhBQ3jKmibS
	 1fYp7741GScPR2cyDvNxE243I+1sUvB+ZndDgBWSfM5v6TdWtSzBeETBGeW5i/Bwu5/Z9
	 WQ0esm2p46lXcCp4JCFAICy46JoFm7D/uF7NlDpJa3liDCf+NdnrLQ9jt9eRPzied+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
	b=WfmaexpoyDVSw9N2jzBF86Dzm4tQBoXaGqJ9kHdmdnHYD6OEzhrSaj1UZnfVU0zG6LIh
	 fGA4dvHb4NaqmupPD9wNvk5McqQ786gWTBUXEZ87K4rnxgLYXbkOgT0fVKJnrA9GFMCV3
	 VJPkQ5PUKizg9BYLwwexw6bKrDBLftWTMPX8GzND4y4E7zNEPCPdCUNc0ab9Jbq3V4uVi
	 3p8gwRmZ0JxoeRHSLFwUveW+m7gMhf4wnuljPqIiKDjKWRViDjmPmYp1AMY3QwnLY/Bpn
	 3hM2lBGmkTmnsqKM2ronhuqPQlZDCKBdEYBUkb3jCzF1EKeKGeosNrN7+sO2Y5yrC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JFvtKya1;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A55606A6A3
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A55606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JFvtKya1
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1253078766b.2
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909242; x=1796514042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=JFvtKya1rEF8Sg192+dqVdatdIZi2iaV4pPq5MQkZHsME17swJAWCt8FpHf3570s1V
         B8je8fopjoCjI8WGVTOhtID/61lHW7JxIqtNDKwXrEd/h8rYGYtn3go8BUHRnKOqYjfP
         MbJvqEyILYJim1IRFPEgJ88KO+zF0I/k6DJ09+S/E3Bp+9Px/mA0/ftonXUhq3rbbNTC
         kjJ9is/fBTT6oEd2Xxcz9pbFLwgOqT7iAMAG5Gh5t8VDmraJaHcVqhPiIv0zQEOOl8YP
         qJsxopAz3c3pjOYFcj9izTVIclU5RlPYQNt3FQZRMHM5qmQdvwrM+wuGQkg9ga/zAtw9
         atcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909242; x=1796514042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=AlJH1taLmIjRFynUPU6HuZSIlh2qivI0lbQ/MPigtv3ixgq2QBluCIMw350/3EifRq
         TiXea8ZbWhVrpI8WnPJ5B561B/hWHPeqEweoWtUolSmgc7tD3JjvPTx+mbDYkIv+XpGs
         ZmiAjAVKbMkbGk6kj3cnkZgOrIJK9H2hEEmXx1WvV2N/Cb0isf5uuEw/JcB69l6q8Ce2
         EUlRFEVj3GPHib2Hbvrgvo1NXjIfR9JM7kmFCQueC0H16dEkU8wAjQyaKdHevSS2SuxZ
         nJDYJKZ7N6kb57p7mFdscoZuGs8SwTJb3OPZ5wQcxg7CyjhYOLy6beXa1X7N3KQwwqUE
         07Yw==
X-Gm-Message-State: APuU4Z/ukxrcue08vi4+fxk+jhf6WW6lhQ5KM1ryO00QDcAL6oCq4H3b
	zMYW6iuGQexETzpPePU4XVUj6Oq88saDEVboN6sxXtbGdPu/hnbBrWKW6bF8ka+jNQ==
X-Gm-Gg: AZFdTZe7OxtKWxpEzAf44jZAagrNATtZfRfSpsMAnTA3Y8gQW7dQvPMxoy7FlICVJR/
	By+d9B97WwgdMqSXZroezbMda/2oX1C+HpylT5x2s9ptsVVZe5pqhGE219F3wqWe9mRgHoKTufd
	8VZoa7v9mWxQFbQ42u92twiB3+JxjPg6zxGOsKl4Y6eBpDTYiyoHJWNjgBmHDxWnHYA0ZssrDsg
	P/8XZjaRcKkEh5SbkQTqthrUPMWnPCe7mKDqo4U2wLFXT6cx2X+SpuzGYrIx540wp3hOQKh/kQh
	ViHdS+9Y143TWSyhkvtnMkj0JeOyo4G/WUr1rN7DVhMe1JrFYUrrSQNbtBehuSSn2npBOyd4oqb
	U5dO3EFLcipWsRB5/siIeQZM24HaOLbkiMOPFsDSPzY2xOPzFh9rwfPPz4VneNShlsB8es5Bo9l
	wKXZfA0sfkxhJvjT0/foyTMSOcujmiyrzY+YZ/rPGgU68z33v4iEe5f/G7eHz4l2OraAfHIuM37
	DsDrvvjLTsNnhNIrl2W9SOX8Vs8KPDD5LtgNAxVfJYbWpyRfVp9yJp2mdVa+70NVz/UlYL8LHBJ
	pJ3chP1SuJ9V+0MZqOEkvkZIpeawwEUT74oo3CJI9AEOe8rbfQnGXBx9xl4TisW0ugutWoTslDE
	/7p/5RdUV1RpDJfzw7Gd21NAsDFwqiewj0c9fjZNYznMV/AhMyrgtvD6A9EVmW8JzEQI77uJPL7
	DIOtXrwE7mvGfzBFflz52VFh0m39NGYjSgKEe+XW9ZoEyfI1oVDDNTYeCk5rGvVjxhfy49sS+0j
	GBCCsfev8no6KPKFdcSkp0GNbdkMET+m3BfqJ2rfRgG80edtFTKaBzEQt7fRlopa8iBW6a3V+qq
	bI4eLcbJc1gbAA==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c513ac99405mr2485050466b.44.1795909241845;
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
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
Subject: [PATCH ath-next v7 03/10] wifi: ath11k: enable airtime queue limits
Date: Sun, 29 Nov 2026 00:40:32 +0100
Message-ID: <20261128234039.2255455-4-julius@bairaktaris.de>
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

Without NL80211_EXT_FEATURE_AQL, mac80211 applies no airtime queue limit,
and a saturated download moves every queued frame into the hardware TX
rings. Set the bit. mac80211 estimates each frame's airtime from the
rate ath11k reports through ieee80211_tx_status_ext(), and charges its
4 us floor while that rate is unset. Only the PPDU stats set it, so
single pdev chips, which take the rate from the tx completion instead,
would stay at the floor; set it there as well.

With the series and the AP pinned to VHT MCS 0, a TCP download to one
1x1 VHT80 station keeps 22 Mbit/s while the sender's mean RTT falls from
526-587 ms to 42-44 ms (three interleaved runs per arm, default limits).

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: report the tx completion rate on single pdev chips, which stayed at
the 4 us airtime floor

 drivers/net/wireless/ath/ath11k/dp_tx.c | 6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 25a91681a2192..d4c98a2459ff0 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -650,6 +650,12 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 			ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(ru_tones);
 	}
 
+	/* Single pdev chips have no other source for the rate reported to
+	 * mac80211, which estimates airtime from it.
+	 */
+	if (ab->hw_params.single_pdev_only)
+		arsta->last_txrate = arsta->txrate;
+
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index ec92c825f809c..bf39005fb0ae4 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10655,6 +10655,7 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	ar->hw->sta_data_size = sizeof(struct ath11k_sta);
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
+	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0

