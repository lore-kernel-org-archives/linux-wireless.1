Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994872;
	b=aVGiXv45sPYNSD8TioUkle2XW7g0sESgIQcEbkXEVqBLT+UaPKy9sXbiKYREwG2d2h36
	 X0r9Bfb6i+3HcesBOxo8szF/4nB+6KOjfbmPvoYmmtIoTCe6/U9HkM6OVA+ziAFEykabg
	 rOIWPQR3VIZ+i7W5WcEfPYCYDzENKEtdzkSvYqocUSi4xB28RhXVSlUGMwTXyDuXM0pBh
	 naemEhMP+GdqzAtZ5sCHdUnKw/sNB95cOYPCRbnBeq665YrrzsF6IIzC1NxblwGMmnJk+
	 3tvlzGVWKpOLNj2QvljFEaHZRQXMFo9azoM3/B74lqDgnnayeJY6lJmCA0Xq9/5VXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
	b=HSy5UaHmTrBC3jL1r7pytTHQKC+1M4kd3krXrxQpEBfxIAyIrgwM+O4fWrGC6exs4bEk
	 xQ8xY6WSg8dyJaZloLNm31SU+jRr79ZN35AoeeqOBi3SbYwthBuOtji3YH1BuIEucA9oQ
	 bzMEudliN74z7y6qZqair3LIa67epNRAKPToVGrHfZa+LEJB+eiNBFj6c9vlGQT6Trn0Q
	 KdlshXCVNm92sk7PpVTlrrvkE9RSvD1cWxU060SZsHx4n7i0/xt/oxAOb1MrTLf0g2E6y
	 /EP+WEu1KW1AjSaxRCEvcAYHXfrJZ31vNbDX9FXKMPo5o5g/cDIvn7rIqlD6U3P6AhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f8uKTrvJ;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE01606A68E
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE01606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f8uKTrvJ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598f0c533fso211454366b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994870; x=1798599670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=f8uKTrvJGj+8/PGZk8/z96cfQwgLz8QwlbQvuVgkrWYDZorR5mC8S8tS82xfHmg08y
         6TzJbgtaY43gepogKJQQeCY74xp9Bm6s0nSn1c9dUt0IPdtR5VQgJXDXr9Cue6oc7POJ
         2SpQX1kz7disHwJ/yxrHaCZPieWscPUxU4B2iqfwxCfgPbhfiU3qlEpHXW9hgPxSj3TO
         SOIKN87jx9TgX2nftZbswW8UaEJ45Nl0Ura+QijWVZjGZnObRuA4V92THM0jxmosNwPY
         jUiydjk9+wKKBHNUqtHKEt8mXmBW8D4RLWBF7DGbC0I/GzWZhpXRXU+vVupLrrABPb76
         mg9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994870; x=1798599670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=gP1ZKGk6MlCHWg1kkS5W5OgEe9AQM2poagDKijxTucs2TIor2sBKQqza31MM4KiYM4
         lJeyMJ6l4rdP0G1qH8asgZmrF4hr3x/ATCvWZ7HMqhR3zyK0SEAmV2vlkc04C0GfKXM3
         r2DIxUecsZ4D0TzODoREB6NQqkaHVwTqVrlrLI+vMPYNOtw6AnbGNz2aCuRPuS91J9Xx
         UxCWWf2w21r1FVeCHoW4vEy9qXoOmw04YH0PHGH90ON2tPhNu8NJDE7+LE3wnKv4WBOJ
         rZrXgfanYZhyhwVIekJGoK4cbCF2VdV4/VHDCB+rQfRkE/mJztNDRHFbAR8JVI/lK5ae
         gOjA==
X-Gm-Message-State: AB4q+uG8LiIemDsJeRPBuKVBbc/6ijR1j9xuiQDexcV4WYEZWfih0Sdi
	uvk4vt/QUjDnCgb2FnRFvHpnzMGWWe6lhqwkhqkwSDCaApjKt44FumBnNlDPkVW5ag==
X-Gm-Gg: AZFdTZcPnyfEM9FIFypu7W7ouYks085AXVnfHReCCb9mAVoiqqw6bO7Zk6k4IM7JAoz
	VErOG2UvAL4jeilrfQhW8kqZm82kghEFsQ9uefqjk6X2+cQrpn8pSo4Gl4j1Q3BpzZmk6xaENtz
	C3nGCwwQP893A68I+LaBE/sXcX5HSI2ec63g6dH/a56lRcAqcc4TKYlUaTy5gCRPjVgxuDQbOJE
	aMDH3F6jLFP7Dvzr4XSPh7KR7qjM38VpGkrl4iJwlDt2Bux0SK9deMksDhThyReYsfr2k9QgK6K
	IIi9xhNa3dU1TEMrX3YBOqGahhBejImENDact0Xrf9g0Gq5dIusbKIBWW6IW5ElbFUY/0h0Rwa6
	8Rk+lBn5PZc5CtXl9E0q9N6UoPRSkpe7B1tdz9FHgM8efYQ2O7/Ekm5u8sTMzd4Bh6IvgmJ2XpY
	n4/IA+VRa1jLcRABYqCORR6e68DuRv5OaHT3nL9+Dpdsq8yM0LIgTdHM1IZl1NUf5/wxRMQySXl
	oRCRpXJIPKKFPQCF6DlxMAXZPeL8f/pEt8UDlo3Hxj7DyDZy6CZ7X4IFzWK4UWDx1TPrcLsvkHf
	690V7k75lqAPpbTt68jzDpOuosJ5gfmx+QkCWeU7pdq8KNEJqBdaZ2u2xEChDZWC3CA1Hmjz8ZN
	pAYsDXF2vMeKglvqJ32LgwATJfUOogQPazJ3uyXddPXsYcSSt2elxIdlZShbpxc1OCO0PA+mIpD
	J9uiAjH6i0P0Au4fMDgBw8s5jG4T2isctg95PSp1A7XQbK8TwkTSn+AfhF2THYralLRt+VKdS7y
	mxnwVGQm+QRurUNjIlZdBtynocBDiJ9oS7gR1mX6/PzfuGCu5Iwn6e6xXsjKpzxfpXRtcwD5jmH
	IZMLKNBMARNjSnxoW72AqzwD6fumzEbfag==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr252370366b.21.1797994870539;
        Tue, 22 Dec 2026 19:01:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:09 -0800 (PST)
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
Subject: [PATCH ath-next v5 08/15] wifi: ath11k: decide for each REO exception entry whether it is dropped
Date: Wed, 23 Dec 2026 04:00:42 +0100
Message-ID: <990f47b80aabe72f0c367701606ce1e5e4fd6575.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_process_rx_err() sets drop for an entry that is not a single
fragment, and returns its link descriptor to the WBM idle list. It
clears drop only when it is called, so every later entry of the same
reap is dropped too.

When such a later entry is a single fragment, its link descriptor is
not returned before the loop, and ath11k_dp_process_rx_err_buf() only
frees the buffer when drop is set. The fragment is lost, and the link
descriptor never gets back to the idle list.

Set drop for each entry.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index acda84752218f..77576cbfeadfb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3931,7 +3931,7 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 	dma_addr_t paddr;
 	u32 *desc;
 	bool is_frag;
-	u8 drop = 0;
+	bool drop;
 
 	tot_n_bufs_reaped = 0;
 	quota = budget;
@@ -3977,8 +3977,8 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 		/* Process only rx fragments with one msdu per link desc below, and drop
 		 * msdu's indicated due to error reasons.
 		 */
-		if (!is_frag || num_msdus > 1) {
-			drop = 1;
+		drop = !is_frag || num_msdus > 1;
+		if (drop) {
 			/* Return the link desc back to wbm idle list */
 			ath11k_dp_rx_link_desc_return(ab, desc,
 						      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-- 
2.53.0

