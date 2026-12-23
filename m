Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007876;
	b=KT/dZ8zVYWnw0DfY70XefY62+fTAkASH+CVPLE2n7Eb94qgNclH2eRacbCHIjFocMyXW
	 VVwVb1IzMpj38qzC89y32chpWqtzG1jRNnhdHJYfDgUStcT/kUSMReqAvx86Hgkp8hAub
	 xB8FBLIMQxcp7y+8jjVW46eL9cANFr/YVnuLfylGIA+taQlvPGhe8tz83dWnPNi6cN7LP
	 RWrFyL214R/78SQrgsP6+hSGz7PjB8MOlobp14qqkG0CaVMkNpSc/FgAsFyQB0kJqMC1c
	 CR04VW7gXfy6t2yG2Yb5/Op8ZUBJzImmq1qsvQNPitv2uRpCO00LKTG+ABDwtTwXvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=;
	b=NYbLZSp/At/y5GAQBFLAA/W+PRTBcabutddkN3eAykLepl3HxgW6HKNMqaSpgFXkaljI
	 rlWKEKlP0ZJNP2KPwGOvENst78+Am+atnF1DJVku8vwmih0xx498GEwK/i4jxaojZ79ie
	 n0tdXlpt9Fj0nHd7riKWrbpy2ueGrZ5Q4QlW7wwu36/qHv6TYzRSsPX2XECpceV7efqyP
	 jx74JRD5uC5M4tD9hEzv3/Q0tUzESnNJp8mKSJ4btsdBC8HRm96nJxFrHRJPg3LrBnmsL
	 rsU641d/9xTbnfLf3/8pFzo2QHGJ7iu85WkMn2Tg/aelstJvcyVOYvO45Y3CtswSryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q+73Z8IV;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D5D606A6A0
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D5D606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q+73Z8IV
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so2063691a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007875; x=1798612675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=;
        b=q+73Z8IV7AD3DlTOyFPZWUZ9VWEWDOSJhYbLYvFfvIAhMRahZAn54dmh7W9gX8fFPq
         yRqPA3qO6w6PmSpZdouLuI3sqXLFGBZ32d6Hs0MY9uBExldlRS8f8X4HVV6EtEIRiJSv
         jsAGk/olbp1CuyrfJvAdo6CNj59dLvyIsg8iCfLr+KtNBDPg8pB+eiohtW178+vgVU70
         7/sEHVsR5xhN9nl0Uv9qB+k6j8ZS5eLhRsGsv03ss+50YHrJ+JSuHQM6SYlHP+Y84J8O
         TUFbsa+NJlppRXK6Nv1vCO5bSJwNt5bkYdj6Un5t2rbZtjf6mQXOZiNKL/Exi+/Y9t+U
         da0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007875; x=1798612675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=;
        b=satdePMpQQR8hwkO+OfPR8AgIWhwg9TdFDkR3OrS9w5I7PLA8ITj39T1S80w3hNbAH
         QAHNCfuLxaRXVvWUvAvEKT0zUOlI7ZfYztrgOSXaupr8K7l74F/fubbWd8gEIvBZkTsV
         LcSybb5GejGyweWV6gC0Z8msDclwDw9vcwGsS0Mdy2ZPimJcLRZS+9U6siCVcw2oeU+A
         E4KBMgtiJNdnGcGhzidNXonCkTfU9EdrBE5GQh5RQ3SI63GS3134uvlzjyRC8aclpCuW
         kSbVZg6pNfmzFyc4Q6Fg6uvSGmAQ9gLUvU10tM2cTkZziS91G8+/w65fFsBkLDj/c+B4
         5+iQ==
X-Gm-Message-State: AB4q+uHyvN/d2bxd40fDs0R2Kcavxg2HD6ikpepL4fr0CDeZaiglDAYY
	Ms4aLA73StBMdICrhmXhW9hRsnIRoXqIXnyzLDgs2DrHDIrmpQ2WIeJ76KAS0hiLHIw1pjOFasD
	CcGBBy0P5
X-Gm-Gg: AZFdTZe+u/tmUZXgoPA6BjGpJ387b9Mc5/CStPg5HzuhF1Lta+FwIYGvEhbCvQP00vd
	mRiWVdfc6eMloSsVMbx4QnCacj97sdh1N1g6yKCy+aowpjOzx/N7Vu8MF7LkI9YjdXEv3mjTfH2
	AWXRSBI3D6XWAGSiONB676HiOdt7lB9ChRGnMl/M6aCRYwq3XMXku1FV5ZyV8LAN/VaefxAaX8x
	VYLbK1KF4+ZXJmCESRRrhq03H07LYhPRu/5ydj8P283Fj8fPwz/hO7q570hEVP4LpsITIDQArnK
	y71H207Y4sVW8FOisdzfrM68BwK5A8d0Hb0T/RSIjjOogfWf8PiRtOKLa1PLkAaoftlOMRedWHs
	PmQmh/W/8KeZVgMG6i4+BoakP73TItw9VHgtAPnbijJZmkFNTh7eoQ4FOOjGuk0sQfA6SLXAwCf
	1y5aPla35HsMcxpm7nKF7mYcwcS5n2IltItqR8pOkljv/PNncc6Kfre5/N/tjuGkKm+p6iv+8jP
	xydkZUR3T/vBgYS4ykyFezhZkueLe/fX95klMAWASSTDGRkDtRUhB96CJ3IUnILHrhqGfN0Crys
	Zy630rqMLDGMMQyeZ1w2egSbNUgKKkpnt7UQNE1fY7fYaN7ALGXIK0Wg+83j5MFCyGO6A6/Sdmc
	OzVp3MTZ7HSRvxx804dSkl+dmks+B1uKUrmkjl0p/h0gHi1jD8QYoTc87DHSH8/DejXI5tZ/HrD
	07qY5qJKcvHtyeWzUTqZWtguNmJPP2LdfNoyM1o4sQ8S9vNv+g26OlVwfmhrNDyyTKhkfwJ8RJm
	+37RuQF478MIVCmYKqkRwO/u/9E1+yo4Z6LdAySTgsEFujt7q4MfVZXAusbU1CtzojLfe4ijQPZ
	uSppY12insYV4L+ZkEj5u9Vu2KXQNC8Olw==
X-Received: by 2002:a05:6402:1e90:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6d2fcc603f8mr2882061a12.1.1798007874590;
        Tue, 22 Dec 2026 22:37:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 5/5] wifi: ath12k: give mac80211 802.11 frames of a station without decap offload
Date: Wed, 23 Dec 2026 07:37:39 +0100
Message-ID: <6f6fe86c5c174e294d58f923125633d7b82bb8ce.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

With frame_mode=2 ath12k hands the received data frames to mac80211 as
802.3 frames. mac80211 takes those only from a station that can use its
fast RX path, which excludes TKIP, and drops the others. No data frame of
a TKIP station arrives, and a frame with a wrong MIC is not reported
either.

mac80211 tells the driver with sta_set_decap_offload() which stations may
use the offload. Implement it, and give the frames of the others, and
those with a wrong MIC, their 802.11 header back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h     |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c    | 25 +++++++++++++++++++++-
 drivers/net/wireless/ath/ath12k/mac.c      | 12 +++++++++++
 drivers/net/wireless/ath/ath12k/mac.h      |  3 +++
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  1 +
 5 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..84a14537c8a0a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -545,6 +545,7 @@ struct ath12k_sta {
 	enum ieee80211_sta_state state;
 
 	bool enable_4addr;
+	bool decap_offload;
 
 	bool is_authorized;
 };
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..636d7806c466a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1143,6 +1143,22 @@ static void ath12k_dp_rx_h_undecap_eth(struct ath12k_pdev_dp *dp_pdev,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
+/* Only the descriptor of the first MSDU of an MPDU holds the 802.11 header */
+static bool ath12k_dp_rx_h_needs_80211(struct sk_buff *msdu,
+				       struct hal_rx_desc_data *rx_info,
+				       struct ath12k_dp_peer *peer)
+{
+	struct ieee80211_sta *sta = ath12k_dp_peer_get_sta(peer);
+
+	if (!ATH12K_SKB_RXCB(msdu)->is_first_msdu)
+		return false;
+
+	if (rx_info->rx_status->flag & RX_FLAG_MMIC_ERROR)
+		return true;
+
+	return sta && !READ_ONCE(ath12k_sta_to_ahsta(sta)->decap_offload);
+}
+
 void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
 			    enum hal_encrypt_type enctype,
 			    bool decrypted,
@@ -1178,6 +1194,12 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 			break;
 		}
 
+		if (ath12k_dp_rx_h_needs_80211(msdu, rx_info, peer)) {
+			ath12k_dp_rx_h_undecap_eth(dp_pdev, msdu, enctype, rx_info,
+						   decap_type);
+			break;
+		}
+
 		/* PN for mcast packets will be validated in mac80211;
 		 * remove eth header and add 802.11 header.
 		 */
@@ -1194,7 +1216,8 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 		 * Note that ethernet decap format indicates that the decapped
 		 * packet is either Ethernet 2 (DIX)  or 802.3 (uses SNAP/LLC).
 		 */
-		if (ATH12K_SKB_RXCB(msdu)->is_mcbc && decrypted) {
+		if ((ATH12K_SKB_RXCB(msdu)->is_mcbc && decrypted) ||
+		    ath12k_dp_rx_h_needs_80211(msdu, rx_info, peer)) {
 			ath12k_dp_rx_h_undecap_eth(dp_pdev, msdu, enctype, rx_info,
 						   decap_type);
 			break;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d6e0bf90b344a 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7951,6 +7951,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	unsigned long valid_links;
 	u16 selected_links = 0;
 	u8 link_id = 0, i;
+	bool decap_offload;
 	struct ath12k *ar;
 	/*
 	 * Since ath12k driver does not support cross generation Wi-Fi devices
@@ -7977,7 +7978,10 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* Not repeated when mac80211 adds the station after a recovery */
+		decap_offload = ahsta->decap_offload;
 		memset(ahsta, 0, sizeof(*ahsta));
+		ahsta->decap_offload = decap_offload;
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8231,6 +8235,14 @@ void ath12k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_sta_set_4addr);
 
+void ath12k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+					 struct ieee80211_vif *vif,
+					 struct ieee80211_sta *sta, bool enabled)
+{
+	WRITE_ONCE(ath12k_sta_to_ahsta(sta)->decap_offload, enabled);
+}
+EXPORT_SYMBOL(ath12k_mac_op_sta_set_decap_offload);
+
 void ath12k_mac_op_link_sta_rc_update(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif,
 				      struct ieee80211_link_sta *link_sta,
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a39..fa76dde0c6c55 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -257,6 +257,9 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 void ath12k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 				 struct ieee80211_vif *vif,
 				 struct ieee80211_sta *sta, bool enabled);
+void ath12k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+					 struct ieee80211_vif *vif,
+					 struct ieee80211_sta *sta, bool enabled);
 void ath12k_mac_op_link_sta_rc_update(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif,
 				      struct ieee80211_link_sta *link_sta,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 05cdb8e88827f..9601674c78078 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1370,6 +1370,7 @@ static const struct ieee80211_ops ath12k_ops_wifi7 = {
 	.sta_set_txpwr			= ath12k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath12k_mac_op_link_sta_rc_update,
 	.sta_set_4addr                  = ath12k_mac_op_sta_set_4addr,
+	.sta_set_decap_offload		= ath12k_mac_op_sta_set_decap_offload,
 	.conf_tx                        = ath12k_mac_op_conf_tx,
 	.set_antenna			= ath12k_mac_op_set_antenna,
 	.get_antenna			= ath12k_mac_op_get_antenna,
-- 
2.53.0

