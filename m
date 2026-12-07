Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612549;
	b=dQXCPoJ0C05w5ayMM08xLNHr25RaYPgQl4Y0ht2Uv9A40QxwA+M0UVDn5Gey5YZfARwi
	 Kfe0EvYt2unrlHFXLNCPwLeLo2g/M7J7ZkOu9BNl+xtlYCajkgZBKM+thwBWniCW+Gnmv
	 amgBb3TeG/JIiTiaAqD5WVkhXYEontUkQA+OguTrWynJ1J52W2IZCwnIR4HPs0YrLAUTT
	 zyZ614mf7r1Ao9DculMtw03jSSwBpdKb89nhssLrYE8/H5D8YyxLa1Jn9/Ok/RedXtFsZ
	 U41C8lrn2snkz+26X/hx3PQaGczTl638RVAfxsLSf9uyTdqHfC7477bw1yBCqbmRhOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=;
	b=GFNMYDbY9qu6gOFK/Cv6k2V1Vz58JzYXFIcD2gRC5CaxK28ITB1Hrfr/kWGE/BFk1U4p
	 UheWoYM+peZ7gypKbifMFEg2aZXUeVugiITbSoF0IfL3ktaBOsdDXjI9XmEz7D8y89reR
	 X6YueMfURMyszs03ekBapaHXNAvo4o6ZTLcWhREBOymGBfSzuldQ5eVwaV46NQ5j08hXO
	 9Hacjb1rBWee72Hh7JeNxvSzRwziXcDZVBH9aFPOVWQ7KFrWZ7atf9FoWHysYDsYpMN1m
	 XD941F2Ju3lhaDfSPBElNnh69OBfOGluzp/5UBO2kniEDca5WxRItJzdwi71r+61Dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y+ROVU2A;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5497606A336
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 03:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5497606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y+ROVU2A
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55429585ecso166998566b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 19:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612547; x=1797217347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=;
        b=Y+ROVU2Al0OOeS73ApDxFkQoaLpmIOed7wRf9aSqx9khFbtinzKCfCKmCa00osDHIw
         P1UrZyzOwIfooY3N0BUUBLspkCzeXzU2HKW4BpqLRPtEJhwKaz1+p52s+EKOPvHorAOs
         EMNDN1B1zGHoaacGn5T0/ScWyC3/OHIFLxkTT+BOgq0Bm6NgHctcIdsHTlY8cab8Wgy9
         zlzyD9FOfZN7aSAnTp+RnThy0SgiyFunAqx9eETkA5mx/S7iWYWwG2E5Xe3vZo9ZXLCS
         OGXEPrnfkz1tRo/3iEHfT4omv2RlJRuGv0siue8MjXR0N3I6ICqLAwHL1Uiy/zUHALMV
         seRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612547; x=1797217347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2qYTLBDXFbS1DITJ2JChcAAXSnDBKbePDFr9JONV/k=;
        b=qVH2kEf6zWMmVJz66DDhD/Z5eCyXhkkWVsQOPM+6oNIeAW2f4ylQo6UzanVgC8/okV
         d4Y3966jl9ODhJ0wMghNGEZefPd2VriAfZ4fAFjpRqFfCQY0S6GcHc1l/xg1G4x0jpbR
         Ky4xtwDfSzcI87eWdkGW+IwOAqSc/Gdz5DhqzzFeCuXIhCtflEjJkDxjJpMa5X36U8O5
         qBFHUq91ROGyYNYRbOgBaPzr3c+5qp6oWyoiBYP0BGBE7HewjDgbLYDAEvTNshDbbe78
         QqjEAVt+hYbqgVxUossdcGmAxNjwn38zkibDnCDhbX6pM3spyPQG3rsJe56qu1oBYlXn
         wguA==
X-Gm-Message-State: APuU4Z+LqMGK2EgXA6UQmKBiSIt5Hj5mp3XEicRKo67sIpHSVVv3EFTt
	Rh8jJm4MM6b+ZZxuDcepGFBxJLtUPdTUUPpZfC+xGLHkgHwLzL0qnJnV2dzBGgqDUA==
X-Gm-Gg: AZFdTZfHH81zQ6GaNu/774I7Gdv6loHRE/aes/dGlyR4qFpM9Bv4IJKoT/oXnW1Q1bO
	JMdzcVJWn1Q3NGOa71g7BacubKSTFfYWJZMhic1TF1iwZ15RBt+X/nk7E+bYCqQripRRzUle7Fi
	GFAiiR8g7nCB5v35e/C20ytfpe1FZ4jfCGQk+CQ+91feJwTpzbJa+ER/axvzak29ac0NF8MkIUU
	tKq4BVJGZ0UyqT4EcMFd6Blwpr6+c0GzdI9DNsV+YyFwtcBaa3YrQznlXmblyi46le5jeYbD5Vl
	/nG9JOG+ftyn/zBAl+nNEkCs0CHmfkdniBVHhXe+E3mTUHW4hYIrMPA+U+U/xJAhiBB8hpX0MBe
	8hB9bRNsaj39ztkOfMI2aX3RPT6dVaBczzbNiqmNDTx0hKdfsKXMoX4KXCzH0JuKPalHsyG8Wml
	CL9c4rxHcgqb8z45Z8QPR19QVnhMVbcpmY9jkcfHR+Nd0z6qaPdu04U4UXg6T7k/VzsnaTNo0w1
	5MePsLhB3dqsgIQcviNKukCINcQGKt83i4U4d112PBmpdaAXeWGq3OSmLpdq1lWKcU0dEb1B7II
	kzCJB5WiWUZAyZOfE0fK9mvt86msWLz61LdypXVOF+ImyuouKD68xT3D+X1OuVSAN8MUHALK5FJ
	gD7sUwZN8aV9W+8jgrFZCEy5sB+8/YndxH3hLNybHCDg0xK4kinLv8xt1fYpeYIp9j+6CxHz4pD
	vCR2iwOTLBG919dYMjEdRxMFZhqjnwzcrPMsMUKDTtPcReQf8/8MVDnvEZpf91sSZ/km32D5NMp
	qa6rWnN1AGXXVdbtuKBncT5mNGEa7UrAlx6d7E3jg5yiF65Usfc1OYl76RHSGVJDNtAAgRBbFC6
	u/ZJVpuFkbnnvYmt6i3t3uQkJUBEbinT
X-Received: by 2002:a17:907:3ea8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c5545b4f31amr229893266b.48.1796612547494;
        Sun, 06 Dec 2026 19:02:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 6/9] wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
Date: Mon,  7 Dec 2026 04:02:10 +0100
Message-ID: <20261207030213.849855-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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

Tell mac80211 that the frames its netdevs send with Ethernet encap may
be TCP batches with fragments (NETIF_F_SG, TSO and TSO6, up to 16
segments), on a device whose TCL takes them (IPQ8074). mac80211 segments
them in software on every other path. As ath11k enables airtime queue
limits, mac80211 also segments a batch whose airtime estimate is more
than it can charge to one frame, or whose station has no known rate
yet. A batch that is dropped returns its airtime charge to its station
through ath11k_dp_tx_drop(), as the other dropped encap frames do.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change. mac80211 v3 accepts only TCP segmentation offloads in
encap_netdev_features; this sets SG, TSO and TSO6.

v2: commit message: mac80211 v2 sets the encap features on every netdev
and takes them away from frames sent without encap, so the message no
longer names netdev types; it segments a batch for AQL because airtime
queue limits v7 enables AQL in ath11k, and a dropped batch returns its
charge through ath11k_dp_tx_drop().

 drivers/net/wireless/ath/ath11k/dp_tx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 2c73c794ae1b9..9f11c41ab3898 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -15,6 +15,12 @@
 #include "peer.h"
 #include "mac.h"
 
+/* Whether the netdevs of this device offer TSO and scatter-gather */
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab)
+{
+	return ab->hw_params.tx_tso;
+}
+
 static enum hal_tcl_encap_type
 ath11k_dp_tx_get_encap_type(struct ath11k_vif *arvif, struct sk_buff *skb)
 {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 53b5df344ef3e..def2fc77031ac 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring, int n);
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab);
 int ath11k_dp_tx_gso(struct ath11k *ar, struct ath11k_vif *arvif,
 		     struct ieee80211_sta *sta, struct sk_buff *skb,
 		     int held_ring);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a2fd2d1fea6f1..b6077f0e39a62 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10731,6 +10731,18 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_ETHERNET) {
 		ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
 		ieee80211_hw_set(ar->hw, SUPPORTS_RX_DECAP_OFFLOAD);
+
+		/*
+		 * The TCL takes a TCP batch whole, with its payload in
+		 * fragments, when the frame goes out with Ethernet encap.
+		 */
+		if (ath11k_dp_tx_tso_wanted(ab)) {
+			ar->hw->encap_netdev_features = NETIF_F_SG |
+							NETIF_F_TSO |
+							NETIF_F_TSO6;
+			ar->hw->encap_gso_max_segs =
+				ATH11K_DP_TX_TSO_MAX_SEGS;
+		}
 	}
 
 	if (cap->nss_ratio_enabled)
-- 
2.53.0

