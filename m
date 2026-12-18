Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594782;
	b=efMsabhyh3BJQ85VnAS9YPVpLa8ZkZ07hu//qvCzJ9Yox9hc6wFkYgbqoetZu04rpyIl
	 b55rdWAyQQVdEqQvAp0EaBRlw+l2GuB7mDVIkLqb6wOyt3Obd98+AwAPA/w09SG9pNroq
	 zmYOtrtH2MEe4PdURUxw449RX5Ve1O+1NxItfW9ehHF3Qr6TeKoCgSot6tQlexUfPC90G
	 2PKkOUV6LFnb4mQC+A6QAG/YuhPCaHp7i2S0IiFyDYTWD2KsWDnx4NdZRiU4yvsKaEMWI
	 3F0Iy4rrs/224OOh1N3xBPSgnlaLtLjd4LqhIVMNbYL+xG6beAlmUAc3kf7AmXfEu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
	b=GP0IPaOc1bOFqksanHdACw+DCOKA5kSPYF3wN4HsvvIA7WOrjJZzu8Oabi5367X2pcau
	 vme111kjd3CEOuDeYqNPYnucwLMddErbyLyPFKrK86kj2btgi9ROYiy+NhpfoLj7i84li
	 LakR7JwjNhWexTC48MVpbhjrunFf83hBVyA5DDzUqho3dCf8VioMxKrosNi2h2P2VZzEJ
	 Ty+gG7ptCx3l8WYAyDGHPZtP4JJ5wwqLATeBxWDKp5WVV14YQWtq8cb/e07vwOLUMwRtZ
	 9XJe9kh9x2OemnItLp5RqFyWofn2LFjxjOPGPaKU86zPABfRtIKprMgUBWocUrWxMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dF1AZm64;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BF6606A680
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BF6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dF1AZm64
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567aacc198so314333166b.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594781; x=1798199581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=dF1AZm64s36C/ttjIHzTwt1VezqANFAp4uCcHXAT2HzdegZyl6cwOuDqhNxA/zha4p
         lg9xM18Ep7TCLJYv/120E1n/DyrHcJk6PsyqQ+zAIqpNrLdz1ELJG0w3mW1ThUBQSz2h
         LjwFpZGI5/nJPKq7Bqiufcavv3jec/s6q4ehK5q4kAze8qm4RYPe+zLlfdioUKxDnBhL
         ZTOpihNhADT0dbXv2DsBzQjYPtQh8nm6vwd7ZkCJ08uxhycg+rHcdq49bTy+fUh5RTaa
         sNjvYPi5wDEhIDK6gYL+PzhLSawYrbqU6GXYtlRd2Gi0s+6nFX1Mlm1EbgEwk0i5DZw9
         HqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594781; x=1798199581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=mjddC6Gp3iQnk/86spdN19r1Hg0rmbIkNtZy4zpcmSwNj/bmqeBRilKoKPhxxvtvS9
         nH9HisB03IS4D6bzR/H5PZLnj/TgAVR4vm4Jy4XO52wUVNKJ7TIdHwzy0GLs/GCcMJdm
         3DPSJyuNbLMfYTs4zzppRvH+eiAKKECN7JkudiFqjq0yXheDcebG77B29qPMBH1Og/t+
         ICWr+Wsm0Khv7w2S3R6KJZPe7oltJ09vmy1VXF+tNJpBm8jC8w7dBvUz4gItt01gwlrh
         hvOg1eMvi7P7VR7wro9Vm11nulyF29Ylw1ZGVJY4Vy9CSkiwZAgbOCWEddc7fbt9z2Lm
         3Ajw==
X-Gm-Message-State: AB4q+uG75MHw8nfXXDzI6lN+/8S1oX/tx4g3jiWELhz/oKjuVI+WqXyY
	JgQO/NxdzU+vpTqA3ra7rmUuLzMOkwB2+bdNFklU2X/jWKr0vQHF6enHM1n/BHQSOg==
X-Gm-Gg: AZFdTZcCNO4fEcMzyTvmZRK7MidfbQEnAFpT1LRB/rkLW/Q+UWKzqs2rta1WVAfWkoD
	dsTNPanv2UgXwjm5E+eCSTEAlbqtWYv76Ing8wgXUNKi7sWyA3Vc9YeK17wBydafklR2JJk69VH
	J1w42I1PApIJl5dSVZuXyzDNDSdntvkav8hHFnuoQeEy1qqa0juKI4Sj4fZj3SSkFvNSWqPa7QV
	d8vVTySmw5J1YBw+r631/NtbILYz6nDurT2ZlplR41Dn8gxtKjE82oy1HY2wA/iJj8LaMd8UqbQ
	4EWNqsdWkHPOMeU5/QMiAlUktgdf366pAZa8d1ML93yaSqx0mrex++eWtM7ByUyKEmOFb9+g4zq
	ftbbKG+i60g8MkhALIdoAJ9uB9V+9bLYxmlWpsOvh7OyKDQnlRhOnQNM9Z9HYbj5EVHbnVqtNTQ
	1xgvQYi0ln2YCQLsu+rbIPo3/eJ+bE1UKFlAq0vA5K48EX9CIZI2o667xqtPvyNOXGjBiQOk6ZG
	5FOJF28jo1M4+9/H75Kwt1kV4vZcyjX78/E8ecSItDfrC4qZxEV8CKK8Q7RLdLFGQFOa8HVjdcY
	qDYObP56BXxliu8LmTAWIrDFSU1PrWORofdZKdr1Nv++W4HzrwsdH/AG55PeAME3DXWAmOdqDug
	zWJ+ITZTEnNE9jtAkr6ij+HSmJAL4oe3NIQ+5t2tVdauAmiJHUbkd0/cAWeYYldaYLyzFuTyMBO
	V7HErc3XLBdtEPta4i+WzEAk2/N21tHsL5juOXt5I1hirKkeB+mTm2JSgxO5bOGy/8r7FiuoAaf
	GUZ6VYdipJ8UuhbHDEtlqzuEqTL7vyPiDOSZEeg5idXbji+IlC/owMUcILJ/OE+wvLKrxMOyE4I
	4L61CMnvtXpUXAp8t9bsvLaFT9HHnPr6g7I=
X-Received: by 2002:a17:907:3d4a:b0:c52:4214:1de with SMTP id a640c23a62f3a-c56a3785b6dmr360614766b.45.1797594780996;
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 8/8] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:51 +0100
Message-ID: <20261218115251.1475297-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

ath12k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and does nothing else. The completion handler has
already returned the TX descriptor to the free list, so nothing frees
the frame later: it stays DMA mapped, is never freed, and keeps its
count in num_tx_pending, so a flush waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
DROP, TTL, REINJ, INSPECT and VDEVID_MISMATCH. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro) frees the
descriptor for every status other than the ones it handles, and treats
MEC_NOTIFY alone as a notification that does not release the buffer.
Free the buffer as for those statuses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index d1c9ddcc0d1c1..ed5f9cd0977a2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -618,6 +618,7 @@ ath12k_dp_tx_process_htt_tx_complete(struct ath12k_dp *dp, void *desc,
 		break;
 	default:
 		ath12k_warn(dp->ab, "Unknown htt tx status %d\n", htt_status);
+		ath12k_dp_tx_free_txbuf(dp, tx_ring, desc_params);
 		break;
 	}
 }
-- 
2.53.0

