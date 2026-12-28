Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463740;
	b=uBOAyQa3FeoPTHazm1fmYdSFbffWFNhjtwcLtFHGjTesiCgl04QJm+yknG4uucFSR7k0
	 SyF0KrPWfO8PVUTrdQ4BJ9lNtOe00RYTZqRnr5TGQfJKxU8hgX0QcAwqPHjWwFcti/Ghc
	 5IAo73/4fsy46ZYisyyRCm2KIVf4J7ZoPfioISYsjWhg8DlDcXbDYft5m3YNqJvulDpVt
	 M1y5Pw5EnaLt36ct/FzQL3ehWtfrQ7UQDX8egn1UyFtsB5r0QttoAcbEFwVrXZHLjZmMm
	 7Oq7IP7fzMLPWbKsnNqVVPf8inAV4hx1/Md22h2QhEwlhowJsehNlx6lvnN9X85MyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
	b=YUC2ZpZwuHMjnga1JyXUTjQ2wCrHLld1/5GGhdqDuvTWuMSQhMAzfwLxJ2tguQ3VOowQ
	 vHzcxcqzyvN5XsXZWZKu9k41RHBC4ecUfGDoz7D9iYNWR5R/Hv6kLFC3XyOxKSKZ7ISAv
	 To5WZh3gfgq+QSadyJSxr1O54QMXJ2TVXbnRdspIkFHZcGdPaRFdvya7Z0/kkIWnb10qi
	 WtleUuzNBvUz5qOLUB2eA7aFjM/E+rpMJOawkQqb1jD6rHNSmqyaHYAuo42S7EFBJ69zH
	 lO8wZnDqVbKaSg0n5Rl5fq8OoF6J+q2mnxX2q61ji0y7NcQPObylEYleUocZlYClU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WQLA9I8l;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A26606A6BB
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A26606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WQLA9I8l
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so821975066b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=WQLA9I8l/tjUZTh+a9OsTv48WdGSiIIRd4hlxxx4WgpO2mdL7ScYvTK+gobBc7iJEO
         ovteq4RqdfUdIiHDOYMQyTwHDr42l6uYuQun5J45PrU7CNbUZLNiZyd/hStuZDSlnWNi
         oorJGrV+BwPRcqveWOFhrRYgXx0t9soMtGE5+pe1OpLcOfElKV+6utCUL0sJWnAoHHYd
         CqRwlLuXwgQgRLyn7zbLEKsYguSKY1bgncc1tO4pG8M2TESlnrFvDAgwXz18frCrdw/I
         IrBEqXxjHH/EAXuAH3cokOpDOUyDI+n2zwqDiNYUG8m7fRJ4MSbZ3t3Tm1J1GJGtLFZD
         McgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=U44ffFcW8dtmpwYgQfKLffd//B9xm4uAK6AH9FPCw78EO3DrXQF79VM0+7Br1ucQtO
         4PWAb20I8L+kMjny39rCS7y/OatpEUxPrbJwQoALuvuQK9pkInlT5iSBq2Pib9IZcVYs
         jCwupc0hQOUAkjLDMkk2fCF/y6svvslyXwb4Z3+zDj1mkK8G9Eve14Arw2zxsd/KLLV5
         z5NW2II1mpiHxGRn62ru7EK2Zs5bTsvAKHwMVi+Pk9ThilfuQBaAD0OBflhTvhRXmE6p
         O+Mj/pzDQkT5T8oYH7k9LbfR7xl5+uwl5QTI2VkTXIJubI1KzkQIXxpQv459vzmJFnbz
         DJgw==
X-Gm-Message-State: AB4q+uGC6zpzEIobULwJYAgc6AL6zlt048dki3BxZOVygshASLqU71C4
	3dzsSrC17umgSXgMRMiuAu/rc+nP2ksEAp+OhA8JiumNDv+ZqWUlXobqrmz4sJevbQ==
X-Gm-Gg: AZFdTZe7gQr2LMtNWmUnphCDFLjPG4zCiTJwVcO/FOvr6KmZdqKrrZr/iG410bmoihP
	MPW+USZoUU3o5SjOyrqLxZop8pFRlO/ju/vUY8VNH1SexMC1V2r47o7PgD+6C6fuREerVhyKupb
	wK5Oh8kwt43HqD09aRHEe+6TDrZoVP7X89mZfPAKUpVmpvMGjdfyEuBJcGtf80F0dNVBz+y3f81
	A9nU2bQ+vaPrq4sL958GoXnhPjA+Uh8BpwnZwTtDyYqnKWd6dxGVr4P+fXZ3wLwv0aTre6MLjNl
	hAEZ/w+/Xjgb6B09AV1XC0ox37lWtGCsB+sxBWpPoYvQDWYpAzLuBKWZT7UzGft63g76li6lh2u
	qbyJinwroMyCeL2ZkzGlFGi/ilhNEYlEP3mkCOiZRDERqOPKy9un2VNAfmfn1ChSwsdPyFawct7
	7HRQ54rd7H3nvkAM4UV8x5E3/3GQL+b6A5iM4eWDZb6smisD475i1vOWDHRe22Clfl8I1dtdOXG
	SsEG0QGd302u1m/JMDjydmkFy849vZkoiG8e/fOnB+PjahGXxkz2EfqU5agJgK4aft0bYJjUCXQ
	oKzdiHK33l8JQ4jYug5MonT8f9cAeUKq05otDiNeU+RICgofliRjPl5Gf1KKd+6qwZr2Vp3lhYG
	nkJ3ou0V/OIWLuf/JbVz+qy1S+vf+xgE0mndntRX+AeGOhJQt8QgHDgs6kuMdItR6NFz2pR50kF
	ATh1BalLzJN5+I83QlT2OZl0ic4Ocm8r+/t4/em0phEwmeKGtyz3J/ioCqS3AokG2YwFv1FHpoK
	s11PQA29yTfMPrStx/3aFVNz2xQqspBo8ZHeVuNp76baUsPdVSRIMzqkLJx/NMZwfvQ2QA8oDo6
	KYwQktdB8IpyWmn5MsHFvyP1IyC8btYsUXj+/+wHocnHWey598QDbZw+xAb+feg=
X-Received: by 2002:a17:907:180a:b0:c51:f6:216a with SMTP id a640c23a62f3a-c59ea81c3camr1134425466b.37.1798463737611;
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 04/12] wifi: ath12k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:24 +0100
Message-ID: <583ffac84287569a251475d4e737bb217ad7a3fb.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

User space can limit the TX power towards a station ("iw dev <dev> station
set <mac> txpwr limit <dBm>"). mac80211 passes the limit on once, when it
is set, and ath12k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 67 +++++++++++++++------------
 1 file changed, 37 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 1186379ee09a8..e74f8437e36a7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4056,6 +4056,33 @@ static int ath12k_mac_peer_assoc(struct ath12k *ar,
 	return 0;
 }
 
+static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *arvif,
+				    struct ath12k_link_sta *arsta,
+				    const struct ieee80211_sta_txpwr *limit)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	if (limit->type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = limit->power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -4152,6 +4179,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -6806,6 +6837,10 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 		return ret;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, arsta->addr,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -8161,13 +8196,10 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 				struct ieee80211_sta *sta)
 {
 	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
-	struct ath12k *ar;
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
 	struct ath12k_link_vif *arvif;
 	struct ath12k_link_sta *arsta;
 	u8 link_id;
-	int ret;
-	s16 txpwr;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -8177,33 +8209,8 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 	arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
 	arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
 
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr) {
-			ret = -EINVAL;
-			goto out;
-		}
-	}
-
-	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL) {
-		ret = -EINVAL;
-		goto out;
-	}
-
-	ar = arvif->ar;
-
-	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
-	return ret;
+	return ath12k_mac_set_sta_txpwr(arvif->ar, arvif, arsta,
+					&sta->deflink.txpwr);
 }
 EXPORT_SYMBOL(ath12k_mac_op_sta_set_txpwr);
 
-- 
2.53.0

