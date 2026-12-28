Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463738;
	b=fv6Nk1dGzmzuEG8WsixpnZmaeSEsaLQ1006DCIXxyrZeskOc28Xq0O89ryVwIhTdZwI0
	 n6j0tDwdbr9Vwj3V/jJfO0ox3KBtYv4I51JfQqnX4xeElLbzqbytrII1ZaaHpgjuH8OQg
	 NeDfTLTWR9emKytt58IZSMcrgbk/P2RsSr1v6Fx8a2N0h67F+pvNN4Q/N9xPWWkR46gMM
	 pQ6jlcxSZXk6O63CaifsBemZA6Pr2THlZQuqVUTkzMP7gW4CWHu4lm8k4NT87wCksFk8G
	 yaI5uy3QJshUuoqmx8Jve1V+eexwTuFMI9jsGbHMUNFFEX92GQuNidxA/ESuiiupaHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
	b=37QZ+5hnwkPq+YyEP775W1bZTfYKiKuRAVRyLyHAV9bv+un4yRs15yyXFSMYOf5mM7fN
	 o6wIgSswGjbHLC6o2jKhu82ABqxFI9wWzHvqljAYsXocv1jYX4uGlAsYsCQk3hXab3osq
	 cRFCVotYDJMfIoOBb93tUs69o/YX2dMPFE3K3Q0JGQOdfM+h/vAFFXsS2voK+/6jUS8T7
	 5O8Emqal0cPd3AcuFU88bWpXByYwQMuZzFZNwGbr5eXb7tTwO3JvhF+L10m8aU22OqUsB
	 bWggo4CFxDcMRhOZAHfdZTEf77d+7q4lxXomfLcGmM4IepsSiJuq8lGF3wFu/7t9DsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lX2bm7gy;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6632B606A69A
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6632B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lX2bm7gy
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c646b924so717423166b.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463737; x=1799068537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=lX2bm7gyAnIitjkt+BRXvW7EvGI/CIZGISrydJOAgM6wlgCTOi1JkbFeiRa1Enrbmf
         0+a6R2Q/vr+0wQjcmOvziVVhF67wS/sI6Tr1sTMD1NozegJqdCaGYcXNY4wJPHPXl49D
         P9VBGeqoooE0tBILEYhq826RcAWY2Wt9UbdNNVbkpYZO9slS7j/3IsUjsi9VzYFvVRo7
         W+PDFQcCeBOqoWC1GgVDIRBru8Cjaj90E4aSbXPSJ4uuflw6riDSLRDo3P8JJqGLqoQ7
         Wg8QtbqqEVa6kc3Lg7S4QoBet+Z9XNX53ysW9bN+OLj55jnIS5mXV1GGr0qxS+J6qjM1
         Sagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463737; x=1799068537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=LaVvS7X2aZl4jb4O3AZ7Cdkw1mbRbfqoavlAk4H6mjo44h5EUXJRlXAsSPhzEMt/7c
         VtwkVIfj2GzjKzWiniU28FrfCUiUZEOCEtH7XR7/ZsQdO8OWmT12gDbeUxghk2+eIGic
         bMut/dcoYaSZaEkihT4eq95bAFYqjQLkyT1sE2pP3NgFuOIRK27n9oKq4suzmdSEgq9C
         lmiN34Jakj/fbltk+AUobQqx6ETqAtVEB2J+SOL5H7D93osbFAc8lL+0w9kIYc3mKbJK
         RUoxKjJ6AAlStTcE3gm5CKqy91fBweHQKMif6+7Msrjd4b02AABCRVCRI0S/QXuxwrgW
         pe/Q==
X-Gm-Message-State: AB4q+uHsrk2q+RGMy69kkLm3QMB43Een8R6t7c2YFgI4x3dj3Q/lUfAk
	w1boRTHXkoM5fDiVPiWD01TapU30kkR7peHWRYCurEd0Bavij7RHFgKfXDu18diM5Q==
X-Gm-Gg: AZFdTZevcEJb3AS4607ULnvo3Vy4/HpZWO048+Fv2Y7x0CgReTRBir3fE8kx4CRtWjb
	z86L4fgA7j5N5XalORGAE2f5cCCGQ59Y2yFYrv03OTwW7AINAAsZVJgv6UWKWauewqbNIuPCiIO
	xNz27drwiUZiWF61qwH5Eww1EiZySe9B9Zbiykm2evoXRJkPRJH0L5exsGjEHOlIKKg0CIzFVdQ
	d3CFVLHalfk3GU8T1yG/f5tkSKknae5S7jqjMVNiZOgBoI1+oCyoXImgrON7AzTLAM6Mh8BP5aK
	SY0Q+3jC5Lz6yGFoOae07O0uf6oxloeNOgV4TsKN3BepUxKofPTV63NG9eqnXFCakuBU+xXCrlb
	M0Iw2NqLKmw47hEgNtqJWYK04caYQsYV4Sl3lwJ5AVRqAW9T547dJWSpaNWaj7wba1aHpFkafRL
	+dLx3StezX/JyRaFdmdKEMsDyJvsEFGc7UTY7SP+cbkYjwxP/jZAWuuTO2vI4yA8Lu/9624u3WP
	sF5pJ1x52YAgfk+yWo1/9bOFzXGeoR/AUq1aSAo0uEJP6HQHTi8iPA1uirz78Ral982Enb/08QE
	QzPmGtcET8Pea4P6oAIKV4ZoQ2pcF5UMu68L02xyrbhVxd3krelv0YALaLxX2jOAQG6TyaYEa6U
	/FYmQgBekbtXaxdsvZ/zE1JwJP0v8wLUyvFsl5RBdzlKaQcvjaB7fVx3xmNsIf/BCVizHQ/OMYl
	fDL+ufG13iwSPdcWvtzZ5vgOOFP+pO1KPe5KITl++cOMh3dRgMWmVZiZpZQ3eNGSGzW3XYFxOSv
	JDR/9//IzTDt8B/3yA/VGCNi0nuS/iDJwW3nT8GGMlQ4e+oQzwDiYfMvme9oWc+yuxNcYTM5F8e
	FK6m+2IxRFoukcbNIiFXp0zFimuW+NwNfUCD/RlswYCJ8nWkObUbcfiI6ukKGoXS//e5fIgTiWQ
	LO7jhRBL0
X-Received: by 2002:a17:907:859c:b0:c56:9465:ea0d with SMTP id a640c23a62f3a-c59ea5fd6f6mr1101504466b.4.1798463736757;
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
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
Subject: [PATCH ath-next 03/12] wifi: ath11k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:23 +0100
Message-ID: <c24d5ac8418c977f32ea08de5c751b61ed827555.1798033252.git.julius@bairaktaris.de>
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
is set, and ath11k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: 64f1d7e94daa ("ath11k: add support for controlling tx power to a station")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 60 +++++++++++++++++----------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e2948463cd595..013647eb41cde 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3105,6 +3105,32 @@ static bool ath11k_mac_vif_recalc_sta_he_txbf(struct ath11k *ar,
 	return true;
 }
 
+static int ath11k_mac_set_sta_txpwr(struct ath11k *ar, struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = sta->deflink.txpwr.power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -3161,6 +3187,10 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (ap_sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, ap_sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &ap_sta->deflink.ht_cap,
 				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
@@ -4938,6 +4968,10 @@ static int ath11k_station_assoc(struct ath11k *ar,
 	if (reassoc)
 		return 0;
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, sta->addr,
 				     &sta->deflink.ht_cap,
 				     le16_to_cpu(sta->deflink.he_6ghz_capa.capa));
@@ -5279,32 +5313,12 @@ static int ath11k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret = 0;
-	s16 txpwr;
-
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr)
-			return -EINVAL;
-	}
-
-	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
-		return -EINVAL;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
+	ret = ath11k_mac_set_sta_txpwr(ar, arvif, sta);
 	mutex_unlock(&ar->conf_mutex);
+
 	return ret;
 }
 
-- 
2.53.0

