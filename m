Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575476;
	b=L+HLGwqf/kYZZHOsgruo+JDAeLGou4Ew3ic3RvH3uZy9KEw++a5GvXK387LerqLp/wCo
	 rGATlTxMfNqZuy4Pa7/44xtrlwA+p7wSOkaAAr/XpzhcwErXOrLZVjrHvr4uyh8sStrcw
	 /qfyr2I1IVcPGKKqQlwkjEEzEB9AGNiAFOCfj47PF5MdRoVvdzkvAIRaaLriAiQapxlDy
	 N0TNu45t038BLRHwuNGU+NW5U9dL9iveHrK3Dm8JA1cV5gE3zgbaI1tWKl0MxlKLyu3hr
	 HRA4RjlM1m6q4UH6T+Ns4CxQ6YqqOd2mhC44ZHSVYYhRseLHEeayo4+EXWOnxDVDNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=;
	b=LwnV+TGE/zjtZb/skdYYsFFRnBey4Sk30BQBxXXSc2l0ZaVo6eUIjX2VS0Wn/fQINKC/
	 CZdYuf6GC0Q+gKpSELH1l48gOeooEY2G7c3LD/c0383hyW21cELkGk5zRoihkpdREzDQo
	 DyVDvn8ggg4WP/fJW9vqiOwMygi3BEVpvBlEUdV2upYfzmEBzvo+ULkEX8PGgmCgM69Mk
	 cCAa5Wd09GJ2Qw/dY1AcM05ff+SEGTudVc6mgTaHpd0ZOcAv8ve6oynHB9eiinM2r+ZA5
	 VwGgmO/daBaPsZeGti85IUzvBGXWhIttInLgucBOUmejm4OQK+NaTZbwE9qfjv0ZF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YO4JOnqp;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5972C60A382D
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5972C60A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YO4JOnqp
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2823953a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575475; x=1797180275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=;
        b=YO4JOnqp+sjeKG6JJMPaitWVqlGYAKgmoLpeICNZ+052oXdb3X2C6wo36CH+LbpRUd
         Rvl3XViVEJG/ChuxYtWfZ8jBFqMhYfSgm+q4MPCBz40VA3NyUog6dHl3l2fKgzPG4qOf
         VRrYdHJvsq+1jfscoC+O6nztZC4gKaiaufkx4p2RhxpM48kdqP3rvAp2jPWZ+MZEXxjL
         EjnTe1vYcDtY7bPIHWylrKYSyO6AK8ForZNGNI4LXBym2EWlZ8lrF9EOeKoao204wxcQ
         2TxPfKDO+ws24KlNfhfRZt0l4kKTrQX8h5Uz5bmFjlMXUHmbWxAWulQ/JjaN5zwcMyLG
         dYuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575475; x=1797180275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fl15b6fFC+E9OfEx5TIsbjXEjiyqqdFiRs//Kv8KGXM=;
        b=Eo8mIEHadIFeGYXbzg8AKy0xqqo14H9OJDTRivWxYnonm+xqXddJZw51Iaxq261mn9
         /WjXioiHg/meE8BqaL5qsp0Pmj2EFWputA2wH0AzoLLUpRBbclOCEgTGjTeELErea/4z
         rpgBjjOxNQTRQx/eSj6H6P+yL1ueZY5fedv8/Z7LOEcQAUtP0YJcWPtwRw8l3lmReznG
         Nw5DRv3SJIA77xdB/JI39Oh0Jq71LjkEs9yAShxdUJDBMAX2aVzMsipgKxh4BNVxo8Ek
         zwpXIqSkSTKNhY1+WE9xpAyDDzlkQUlUkEZyimy9AI33GCdZmBB20EyuFVav/8wehY7Y
         xUtA==
X-Gm-Message-State: AB4q+uEpwojfZnL1RrSE5Rgj7xA54dwVfQo5c92KP97o4/tg2+6FphJf
	BaxBD9vhGjAS4eqSV7a4w2LHNIMnEotJz7xcj6pEgi/Ul0BfSeauQIWwUiP/D8MEyA==
X-Gm-Gg: AZFdTZdUiipJOpZkvxdH9O6op4VgHyX9p9sITN+g3JigjZWDxWupxv+62fVVUm9imOF
	n+R+z2TDlm/rQf68JgtuJNT5NcdS4RJDGHwxG+neiK608uhBup7zCc7XhXMYLA2Q77G7MNRK1Ly
	Zf6joQJApW9J1ed911tPTaI0JsAnfarCfiEVZou4kVcQzXPXitDytNEzhK2QIJJT9NLXft5/XwS
	1rtvrpqicPjq9G+hF3T/sbhXS1iUkgDQLM3kjfshkgsWk2MIgZUHTFcf++6q290Jf5KpQlXIsmB
	T+E/TndehS61/Llt6LDNjkIYiR6GTODHPtc9i9Z4BJE5klyUzvMtawOwbA9k3BP+4q/FKznLyua
	im79W1JbXWmPgaOXz3m/Ikfi5bOITKuiletdc7PkxkehTuL3ac+Wq6PnNwkxlg2t2aFfm57OVOO
	LVQDWgFE/qA9c4EK5faW5khbXVbUNRuEMUnrV8KOszrpjaL2ypVZWpMJgG7TZG7gN/vRFNI60DH
	4jAT1xdovxCvccS8UBSTOaF9KqVTOCsz8u6iZzii2Ug855684B1Sc89XyneGq/CYCm5n3g5ukDi
	H9L+7qgKXcMrxj91v6KZxI2oCHmFRkH5kJFukpbRoYwF+p2cqbf9YhKixB7Q069WYprDD81F/qB
	1GFkQ8BquJl93D7oMgrKyOtiAMmpDIiRF2tB+q6Q28N75qc3gvKZytg5x0AwR9QS33CfLIT/456
	97FWtvqtwvHUQFzxhsB3QNHjdkbKGgK4J4M974SqT7UdqKZOPownUyK7liI3zTlg/Gb+lURPSkt
	bwWDstNQlzwaO/drY1w7rfkelck543X/ddgDbq5vMzzY+mdYzYzTiIWKcAte43l2ixoEJI3UFzv
	BJD7cRE/XDRkJHwUCaRNeT3/FtBm7LKcFnyXlOjYpY6rt5/ReG6pKezwxmUeR0yR
X-Received: by 2002:a05:6402:e8d:b0:6ba:92c3:ff04 with SMTP id 4fb4d7f45d1cf-6bcc192d7a9mr4076903a12.26.1796575474549;
        Sun, 06 Dec 2026 08:44:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:34 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 13/14] wifi: ath11k: drop a raw MPDU that comes in several MSDUs
Date: Sun,  6 Dec 2026 17:44:11 +0100
Message-ID: <20261206164412.2654357-14-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

With raw decap (frame_mode=0, or crypto_mode=1 for software crypto),
ath11k_dp_rx_h_undecap_raw() expects the whole MPDU in one MSDU. For an
MSDU that is not both the first and the last of its MPDU it warns once
and returns, but ath11k_dp_rx_h_mpdu() goes on as if the MSDU had been
handled, and ath11k_dp_rx_process_msdu() hands it to mac80211 with its
FCS and crypto trailer still attached; an MSDU after the first has no
802.11 header at all.

Let ath11k_dp_rx_h_undecap() report the failure, and drop the frame in
its three callers: ath11k_dp_rx_h_mpdu() returns the error, which its
callers already drop on, and the two TKIP MIC failure paths free it.

The driver has no code path that makes the hardware split a raw MPDU
into several MSDUs; this keeps one that does from reaching mac80211
malformed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 +++++++++++++++----------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a593b52cf8643..4f2fd68ca4771 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2113,26 +2113,26 @@ static void ath11k_dp_rx_h_undecap_nwifi(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
 
-	if (!rxcb->is_first_msdu ||
-	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
-		WARN_ON_ONCE(1);
-		return;
-	}
+	/* A raw MPDU is expected in one MSDU; there is no 802.11 header or
+	 * FCS to strip in a part of one.
+	 */
+	if (WARN_ON_ONCE(!(rxcb->is_first_msdu && rxcb->is_last_msdu)))
+		return -EINVAL;
 
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
@@ -2170,6 +2170,8 @@ static void ath11k_dp_rx_h_undecap_raw(struct ath11k *ar, struct sk_buff *msdu,
 			(void *)msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void *ath11k_dp_rx_h_find_rfc1042(struct ath11k *ar,
@@ -2247,11 +2249,11 @@ static void ath11k_dp_rx_h_undecap_eth(struct ath11k *ar,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
-				   struct hal_rx_desc *rx_desc,
-				   enum hal_encrypt_type enctype,
-				   struct ieee80211_rx_status *status,
-				   bool decrypted)
+static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
+				  struct hal_rx_desc *rx_desc,
+				  enum hal_encrypt_type enctype,
+				  struct ieee80211_rx_status *status,
+				  bool decrypted)
 {
 	u8 *first_hdr;
 	u8 decap;
@@ -2266,9 +2268,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 					     enctype, status);
 		break;
 	case DP_RX_DECAP_TYPE_RAW:
-		ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
-					   decrypted);
-		break;
+		return ath11k_dp_rx_h_undecap_raw(ar, msdu, enctype, status,
+						  decrypted);
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -2291,6 +2292,8 @@ static void ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 		/* TODO: Handle undecap for these formats */
 		break;
 	}
+
+	return 0;
 }
 
 static struct ath11k_peer *
@@ -2362,6 +2365,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	struct ath11k_peer *peer;
 	struct rx_attention *rx_attention;
 	u32 err_bitmap;
+	int ret;
 
 	/* PN for multicast packets will be checked in mac80211 */
 	rxcb = ATH11K_SKB_RXCB(msdu);
@@ -2422,8 +2426,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       enctype, rx_status, is_decrypted);
+	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				     enctype, rx_status, is_decrypted);
+	if (ret)
+		return ret;
 
 	if (!is_decrypted || fill_crypto_hdr)
 		return 0;
@@ -3438,8 +3444,11 @@ static int ath11k_dp_rx_h_verify_tkip_mic(struct ath11k *ar, struct ath11k_peer
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rxs);
-	ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, rxs, true)) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
 	ieee80211_rx(ar->hw, msdu);
 	return -EINVAL;
 }
@@ -4216,8 +4225,9 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
-	ath11k_dp_rx_h_undecap(ar, msdu, desc,
-			       HAL_ENCRYPT_TYPE_TKIP_MIC, status, false);
+	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
+				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
+		return true;
 
 	return false;
 }
-- 
2.53.0

