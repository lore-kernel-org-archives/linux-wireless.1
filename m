Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994868;
	b=Q5Gc48f6apWbbIHMoTDU+nZ4qxRd+JTfKASEb4+QKH85+5W4eLX4TNzxdh1ZJ1boE1L0
	 CwBRrvPht2N+DtRvxpyK52V3ycMzt6s13fdCYbx+avG+Cq4AtM4uU6Qx09aakRX7G15/s
	 6mJHxfCdmk8RLa9fMoDLd1bLwvwfBUG8hlc1tQe9U5zA9uxTEN00lsVScZsrfCaiKJ7VU
	 etRpop5fcZmOtsEvagMnBm/b7+vdxGIemUFCw335XcWbe6i0fFGZY4pRuPs0DYK0/ljX1
	 +kfNh3/SIN26XGuIKQanCl09BSvcj+PPbl2qlkkCmW9wFk4u9ZdGbhJxhZ3fHh83zuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
	b=RWHZm5wsE4l+fh37Ody9V7mbgELnpphfM4Um34JWo05WhYTfTERLF5uXLQaAt0x+7rMZ
	 ycfcIjb3NQ1XJPXhyytYOVUtxamfJx5dCoEfp6dVDq0qWqEeFUtxB3uwuidqzH5HLzpzo
	 8EE2368zKtl6ZhXUi4BcI7Ra4GgTsg6sdi0KpOVE5jmg8XjVvM90+UzzbIYInZNj40OcT
	 SmTKBlaPHa7uGshsGidfbJsz3NBaFacnMLUvH09Z6RS8VbHGV5Lu24BvokUtyv9M3N9MT
	 stXgUny8BLfqrx1658J4JrYeOxMlLNoRv/wCx+ZTuLdCbWML7dYehvdUev4iHX3WTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="wC/btr/T";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132CC606A33D
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132CC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wC/btr/T
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59a3761303so230323566b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994866; x=1798599666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=wC/btr/T291Eei4vI9eZQAs0M95Oc3mdhSpqcg3PeJ7qU8hPevzob/btPOwfxtURVz
         pZ1cnFx9tqPEzMivxjq9OqJ3UcJ/Qr746dGo43ftK6ihFxeEmq0xOOak7lnfZOCfMOcX
         sUNKexvPofulc5dMTbrI2ME3CdGbU49aYjgZ7FG9Wzg99SRlb7Boj5h31jrbkxnj+mVM
         ejsH8jRxyuI4NWDVlJUz5zv9Lsl7Si7elDQcwLHsOrTUzMfQG4O4TiDLF2M1tY8S6syR
         3917udti69WW9WhUZv7czytIKWuU49eqYn4ox4sGsV0dgckEjZyVDVygm6Exc5oZJH8p
         +2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994866; x=1798599666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=BTh/+d6gGO1gVCQM1J34zxBlNuJoCYLkycQis1HcGRvuVAfXGeEV2Ja6qI1sD5NY0a
         JKJaV206AdQkxLfHW8XYrTWjjMFMBdmnwGSYBL7chFqdazQsrqJdna5qzSdGxu7vWDht
         f1T2syywEktk1AUyPTGyI0F+JCCyDqgkqrX7GkS6pu0uVAldW1AafsRNiJ+4Go8Ka5B6
         wtUrrRLZL+Ze1od0Z5zlub7bDnTHOAZMoj/1BL9Yw29gR7fqCx52dLLkCg7yoeIhPqjT
         bSt2C5jIK3Cu9slVcHVdwspAZ1U2Xql8W4dyPru9gqPIOCrfXVaCil+bteioKaevtZGo
         KA6g==
X-Gm-Message-State: AB4q+uFRNS3jVqaNPmn648mWt4u7F9jqpfnCgqSAlZi3xk1Gm88fnnJS
	uFZQr1RfUz86usAW8C7UvjXCTZzBrXLY6zlR8PA8WA0WPtJJ9vTuPq/xauqftbOhtg==
X-Gm-Gg: AZFdTZfo5YcNt9wJ19vBJbuZdEcYQOR5JHaxBwIepsIF/9trcmSE8WyzAOnCUTZsLP1
	EFnzuRa5R1nDslGdOkYS3Y1oNVP3UkRvcwx6jHVDSh2DM/5iRCayA2zGEX3ATSKwPC8tDzGmFn4
	wVWK7R1Z+/1ue1VrtJQC5pPVkDKw1cfv1ENqVim5HANovnJZuersw3xwhxbWGz2KJ8B/mjqk9bC
	grwwsomV3HnriMfm4php0qADaMsPbkqJrwdbonBwAbR/QpafOPpEAedL0JKv1du/67eTScFyFhd
	ozvLl/j98sWa1YMfyjJ2YLrbiJ9jzRJmp8i7bk3OdAAJtgWQV1pI44oqcrWJAYrDj1YWNyFCdEh
	NA9Ur9MizTCttyfjq9b+PkrS/rybDEblLe1DQkDBGkFrSOg8zjwaCYuAIK28wUOlOa9byfAdilj
	uevnLYkXLVZXCOoPLY1XDHB7vzzbHbCVvBrYgd24eD6+ewXO56TP7Tw6ho89biV0ncGAG0y+YpS
	SIBAYjAe7TafXH35z0iaw+rVvmSeW750Oq3LdgIt+/ZXq6VRqCceAAgYAKe5Uds+b0593wonlKf
	HnITPWtx6bj7fwVz69pVz5RORBB+DoKrIQXiWTGEHY8DtEKeT5qs+RPPKnCURjhMqnygvrFNz0i
	TcuM8kv0qhXXlHyFkbbvBBbDvVrUiPRL4kTymgLU/XzPRwYvKnmjcMT2KzJRDQwJB30wKxS5C6b
	FUYif4Nat4lAGZZ3hMVqZs+laxtVGlVJrFsSpme7aifHf3aXiaSKncvXQ7r3P+q+1Nm5GoKL1MP
	XE1E2Dvl7JpmX8+ChH3p8iGX2gQqm1xbE7fb1MqOKgcoy5jV8h5i9mdt629/KETk4noEckjdRHU
	396onuzeD0WYPj8dslB/OM/eagIFwgB7Mg==
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c59ea80529emr310947966b.21.1797994866381;
        Tue, 22 Dec 2026 19:01:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:05 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:40 +0100
Message-ID: <ffefb370c82a217a2ca3f128b3acb88cc2d4c68a.1797994596.git.julius@bairaktaris.de>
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

ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the receive status that all
MSDUs of a REO reap share, and nothing clears it. Every MSDU after the
first 802.3 one reaches mac80211 with the flag, also one that carries an
802.11 header, such as an EAPOL or a decrypted group-addressed frame.
mac80211 then reads the 802.11 header as an Ethernet header, and the frame
is lost.

Clear the flag for each MSDU.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a7d27f28caa85..c9b4ca62190e6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -410,7 +410,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

