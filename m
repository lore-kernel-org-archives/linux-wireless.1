Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994874;
	b=N5oRBbEc+7BOvAxp5yhNeBlUbDcK7BI5QV8fRJhnRA+0KIGLiwtTxv3sF+28NJ2ZP44c
	 iW8d/2qvDxh5EhisQ+mVROnSbRBmGCvtI2708N7iZTo2vuYtJoPiHXCu63j0BxohDEgwD
	 URGkFZuMb17C/teVCW1mwKSMV1DLO+6KNQ1bC8djj9x4/B1LLkJorPKNhZhiPdXBq8gr8
	 6A37rJ5RGVe+K9k43S4rQoybuyzh3ALpRVVHE6mR3MfPDHAkaly8BX4kl9wH9squndrQ9
	 wrvcwgcgbFLCRfGuMnJldFBPPonKoLiuwmHHSJlimuoH3XijVjWbgcy9hiXa7iACQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=;
	b=yusn+1EaQzsOWEteXRgbPh0H6u+9i7Hpnkhvxm9EWlHLp7/PcPvyB8wu8sHf4vhP51lH
	 vWgguR3UTcI1WBcHJmlqFsBn3mS5Y19+hxmplJWAS2MLrj5boKOsXiXbeZd/AZjLv0fjh
	 5gQ3nscQpCZ+6bFMWu63r8OCUEjWnlSqpydKt4xat93cH1U8GWQukpWS3K9GkmojSA/6/
	 vXSOSSmdfzPxIt1MSL4hoV4HQAkmE4lcreSJhtlPTRzVmMeFpByOmiRh1jfv/hlDD6QqB
	 pMfj/gHfrFgXWqYSfslUWF6/kP6jSJQ5JsKLChEBj92kRNWPMiGOJw16A2EzEem37OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=S0MPLw1+;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B1A60A3806
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B1A60A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=S0MPLw1+
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56ac34384bso245055766b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994873; x=1798599673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=;
        b=S0MPLw1+RORmSuRhiJPCx61GP64bZCn2jtuFsjdx4ZU4j8q3UivUiBkVj8I/pz0LW6
         kQC4B8mK97EWyydjRl3b86RhLcFYFOuQvqUhvg7/eWy/0ZSek3FS+gfiPjJq+hwNnACq
         bfpaPmRXIkY4RO+ILA5i8yJW1hU75f6QWqf9gzEHzITJdd5KrQrC7N4jZodl2TSFESrO
         EgsMn+EGgxOrcO5jw6wfwwauSWXgoGNwQrhY2p2nehSvY/hGpS5csXzYtSR7HIKhaVdj
         zi8Vk8wl5QN1zHzM0fcUtOlCTZm1Ixb49EQv2bqLZhE88h0Ru+iEiNyQLR4L1LG1i2rP
         8MlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994873; x=1798599673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=;
        b=KHV56Rpaw+eo88PydPpT8zk/a8Etikx1APPJdLMPNxwn8BOmXRB8tgCDgepcnlR1jM
         OV3rsbYeKuzeGN03XzXoMbZeH3USqgWCF3wJDPUfGRvN8CjcAf61sQ4GOj1Qf7Fcg49a
         zW4Xb+IVBpyHpQvNbo/9BbULzubX+bCL3VzsPrU1qq8kg3GeSrsWcSu2b53UVQAWhhGU
         KqFwRiekbkZjJRj15m2P6l3WXi0wvoJXhrAnkVGVeoYyHjh4us/SM2e7ym5VKYcdbEvp
         NuiVWyWHoUAgMRpXZ3VD2Ja0JSJnI0VnBPP1DbDk/kMQxvmwePXXX/V7Y+5r+ap3o5UA
         C0Cw==
X-Gm-Message-State: AB4q+uGy4QTMc5oGJF/l6f4H4f/sJfXN8ZgMJGbZaxnZwjtC7QAx6ZtH
	LK055+AQ7EoZrr13/5wqvd2cfdGNrFvo4TCv5p78cMFWJnx1bDcMnko3u+Wxc0B+jg==
X-Gm-Gg: AZFdTZfcH9MSAUQnXlS+L0tASkxJoJEuhHoBOlGyUtlg5gqkX0lN5vKSoxuWPDkhKwA
	QG/m5rm86IvsOHexCwErmvi+fEmeZECZFY1GDed0j32+Pnal3sjQMGCOyNI83pBHbhoxlERXjFK
	eTvLCI40ryaQWIwGSue0wQXLdGdqWQnSd87e3ueJCMeFZsY+fG4xRPmMdGiO4rzLps5lxZ4wPF7
	6mLtqTuLGi2Hijhy09R4iuvBToNtN96tWIP6EdrXqGDiAzmHm/mTsnSFRFZcAHo8SrzaDBKsWBS
	HzteyZbeoFtN7pJhABUyBsdYsJbJ7+C/d8SDOX2yep+Snzf4wm8aI7jaj7I7hcs5d9LQ3ubn3BM
	+amjGr6i/isPvsICi2Uk7i+gvCvCAJ2Y6B0Wj57+gb9Z6wRPcHvo72dTFdpte60tVIs7/3cIIM0
	JD2NLPsGZhc5eldwDcKYVAMwF6BMPwpOB7QNEpwPvj03cSskNCQiOhEExnFlJayc+sF3f11gaP4
	qf0mzyryInI5VBRwgCQ69d5oLjNxaPxnL0kzr9QEmgr0uhv0LAzpvZnyp7u7N3miyyg5ZvcrtyS
	86wFYIMPj6m1620EmXp2JSliWQ6eCULSI5IqggtyrXTd+QEaZwNoopaPuxfDa2S4DXzQiF9lP2+
	ZZ9q1TlIpQmZ+VUVslmaOduZRzR9Qp5sTp/HdcmhKDuZMpnx2V0V0NcTKxo87LkUP0hLDH49pTB
	0FzT7LWjias2Q+59l5nKyJr1nuW/3mpeLA091XTA5kqE4mJdE44SCsOLMxMFLeF3Hs5t0Warmqx
	bxPrwt61QkN3RzyLfMwwnGQxR/umccb3ZUjAu/IE3wwDm1iP+eyjvC1creLygp3Uhb+j6CFstft
	krmjTND/yv5frVVJTxHEYY5E5/EYJgRM2A==
X-Received: by 2002:a17:907:94c1:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c59ea92f744mr274556266b.39.1797994872556;
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:11 -0800 (PST)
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
Subject: [PATCH ath-next v5 09/15] wifi: ath11k: return the link descriptor of a dropped RX fragment
Date: Wed, 23 Dec 2026 04:00:43 +0100
Message-ID: <18e027c0196aab8c2e89f4871288b4a5c6e088a4.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_process_rx_err() returns the link descriptor of an entry it
drops, and leaves that of a single fragment to
ath11k_dp_process_rx_err_buf(). That returns it only when
ath11k_dp_rx_frag_h_mpdu() fails. When the buffer id is unknown, the
radio is down or in CAC, or the MSDU length does not fit the buffer, it
drops the fragment and keeps the descriptor, which is then missing from
the WBM idle list until the rings are set up again.

Return the descriptor wherever a fragment is dropped. A fragment entry
whose link descriptor names no buffer does not get that far; drop it
like one that names several.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 32 ++++++++++++-------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 77576cbfeadfb..9040f0d5577a4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3860,6 +3860,9 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 		ath11k_warn(ar->ab, "rx err buf with invalid buf_id %d\n",
 			    buf_id);
 		spin_unlock_bh(&rx_ring->idr_lock);
+		if (!drop)
+			ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
+						      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 		return -EINVAL;
 	}
 
@@ -3877,15 +3880,11 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	}
 
 	rcu_read_lock();
-	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx])) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx]))
+		goto drop_frag;
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+		goto drop_frag;
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, rx_desc);
@@ -3896,17 +3895,18 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 				sizeof(struct ieee80211_hdr));
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "", rx_desc,
 				sizeof(struct hal_rx_desc));
-		dev_kfree_skb_any(msdu);
-		goto exit;
+		goto drop_frag;
 	}
 
 	skb_put(msdu, hal_rx_desc_sz + msdu_len);
 
-	if (ath11k_dp_rx_frag_h_mpdu(ar, msdu, ring_desc)) {
-		dev_kfree_skb_any(msdu);
-		ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
-					      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-	}
+	if (!ath11k_dp_rx_frag_h_mpdu(ar, msdu, ring_desc))
+		goto exit;
+
+drop_frag:
+	dev_kfree_skb_any(msdu);
+	ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
+				      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 exit:
 	rcu_read_unlock();
 	return 0;
@@ -3977,7 +3977,7 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 		/* Process only rx fragments with one msdu per link desc below, and drop
 		 * msdu's indicated due to error reasons.
 		 */
-		drop = !is_frag || num_msdus > 1;
+		drop = !is_frag || num_msdus != 1;
 		if (drop) {
 			/* Return the link desc back to wbm idle list */
 			ath11k_dp_rx_link_desc_return(ab, desc,
-- 
2.53.0

