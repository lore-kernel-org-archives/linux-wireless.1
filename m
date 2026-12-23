Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994885;
	b=Ltbt6VBW+EPggUaShPqHF5b8yuVaKqQSoVT1rIN/bCkE4tJMH/obeCIiRsns3vsap2na
	 n5Hp54CRvYN2HOVYCjHK8kOMnmtJpqJGxsTADteYlADtw898mHSfnM1oV+0Cpu4hQX4/6
	 cuGX2rn+7QDF0S9O8zR1XvmSfJATS2sjTxT2MEob5r1xIQYhQrLEaA8qJl3gRdMB0g/fT
	 AT3LOpcaITAqann4hSoQWhKDbOB6ikFhO1P44d1FiZzayDrSApDwL915ou8/Rc6NU1QOE
	 4Jk5m1cPwWqIY6MCVVmY+y7besz0jEcm8WslaMt6oQOGgHWsGhczOxFL73ef24acMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
	b=FgVenRu/swVKyD9X2VrTsQeggEDQnHqgpmnVWZ9mkzwLpI/gH3W+TJnVpLTiz6j1h91M
	 xocQLcuNxkIS/qneRTQF2L3pk2XMKYEHeOsgyu0NTCmVLy5bgAUt5tyA6BVpkNf6dvzOL
	 7Zx+As2Cykl3+TkLwMMRbH7M6NLOCMLwavJkh2aXzIXltPuzVnqS3k+pwmZOhJM369mrd
	 9hyjWEbUDfAw6PLN+PUQoSuveZ1ZSkqEm9Uzz3ip7O4qTmFux8L0oREsspqmBYkRJAgnt
	 sQqyrZKo5uVZV1DySwoj/Isl1vnRvbalXhPWHOubildpq0BLlRyjT7LtBhVpGVFR1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UQ1fzz+z;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9560A5BCF
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B9560A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UQ1fzz+z
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e785b41fso224076166b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994883; x=1798599683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=UQ1fzz+zw37alMGd3EWbo6yt77m9NatnJHlVBiQdw/TfHK12ccE2GiX8YC8WDUhYOg
         xr4fN7UMDIrVCEVC+Z32kMLHYtVXz8dmQZh9aBDQ/j5pEcBqRDn32rN41vEO9qP+Cgkh
         +2TOTngsKtXNwrwSAWgHkJ7E+km4bvIaoEorfCmD6LrlLTpWPXYB+TG4CAowBh1/R0mk
         H+Q4+mlnVusXXZNp6P+iX0Hvw58OS4HyB0As3TU5DUqjLge39XE6XuGfSHe4CFLkDcR7
         dEJXH2L15yLKeeyme6iP+iF+77ZeMKE+XroFu20XRZ53CLA8ndi2N89JWy8NyAH3kNVN
         jO1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994883; x=1798599683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=VEEXnkHDjrmkazza7yZOcw+JKDXqOquuGmMTowfgw16MAxGT33x7o5NnL5ZCz+cQa8
         wejiYRVrOB7j8mwKnYAN9SbOYDv8+tgs3atdSV1zV8Qo49S5PEruC051WKb9gFNQo1vB
         YfTR4cojMq2oH/CQgtUCvBjLP9rU0LeRhqNZuo8Z2psx3zz3xHsy6A4U4gCoxI6sQSS5
         Ua30oqOWwfxgQgbbRZV72zyJLhC+1phoXlLu4d21+5G/ojzenYEbFoCvo5JoTOz4oF9G
         iizYOWW/IdBDjCNg0284Oltk83qw5WnlU6uUOfB7MCRpkou7i6BWSR/4YtEq2NrfSSrS
         75lQ==
X-Gm-Message-State: AB4q+uGGJHskk6keLAjK2pAaVxDLpvYEL5fJ5//CYvUQbDxtlj24JQnM
	ajtnfZvjtSXDSEFMeYdNZj10GuWafCsuY8zbMam5hBrMn0cj9XKhDGTnbjIbXMqr4g==
X-Gm-Gg: AZFdTZeIUuBWQXKtEJuJJlrc/xOobPIsVQmPVRS9uOIRWLgwa8+JGHIMbG0gcX/Wcw8
	idnAe9v/AWe+mbs1VSOeJCgSwKrRrJVKNPx9UnRgebfEoHvLD4hvrHZLbeHovTbq06AK+eGJIht
	sADPFz1SbbJ/KgzgD69g0jJYcGxT54xQbZ3vzb2TBG0Vj9lVM5jc5q1CrcWWnTqV5b+SYDtOS6n
	kE56EdUiy/HUY1J6NLinPNpp8W/AMIFsjsSCktYfrSf9a83HYsAlpHcK9ojI3X1pJCLKdGyG+r9
	Xt5eRH3Er23Oos0Vdkgz/TFk83pXf83ZVsmM5ymsS9Atne9Chu/1f3Y1KRjzyN5VIUmwislLcoY
	IVr5UXGULOTorrRO4SuqIdJf/bglUtXnCDxJ+6IjnJuTddfuk78ZNDT0EhrLYL9LJVP2PuO0gHb
	sAGjrW5FY3URyxQA1zYCGbEramRgAP01Axfzq3otCEn7KYR2Z43udqggiF6P1CcH56ojEp8i+iO
	PywYvIEGf7QCz95vGaW+YyhbpjT1Xrc/TtrxWat2k86VDx0JiHpXMKSqO4SJzyOA5DkXyvC0U3+
	Oi8tOqPsiXkW+KNFq2OD3FHTF/9r/lHvLWACxeaiup5kFHBE/qhfdEpxjAU7nLV4STSJzPkB3Wl
	jq/+FzFInUaVav/hVXMTLYMn/mfPbqE9XHvmo8SQ0/sX6N8gv2JfJROFrx8Eihjq7z/rI3/kV+d
	BazeHN/lYD1Oh7A1dH+Pu6qWombAcbeULb1sFJJzNMIHBPblP+klL0U8I/h+v0mj6yDNhqVDWsP
	MtERPcLaB819pFxiLe/4Q7oYd5xmHVxwSzXZPl2YElC7Kojiwr6jgF+KxlYKoP+aaG31wC7Q4yR
	VnpcBzJ3kgl3NEupYGnX+EBIgt6AtLNoEPg=
X-Received: by 2002:a17:907:da8:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c59ea92bb1emr273626866b.49.1797994883362;
        Tue, 22 Dec 2026 19:01:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: copy the peer address for the RX debug message
Date: Wed, 23 Dec 2026 04:00:48 +0100
Message-ID: <74cb7204f32799e7882277767653f71c57bc1a5a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_rx_deliver_msdu() prints peer->addr after it has dropped
base_lock. A peer unmap event frees the peer under that lock, and the debug
message then reads freed memory.

Copy the address while the lock is held, in builds that can print it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 0dd7fa0d11cf4..c0f83ca786492 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2571,6 +2571,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2589,15 +2591,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0

