Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032403;
	b=h875roZyp6K3BX8F7fWsGZme8n1CN5zJuaCDGzF3xhvw8310jwjqUZdE9cs7vuHD35yK
	 lKGaHxWP4aPCujXrnBcHEkTikxknP/Cy8CVg/di7++3g2YlBAqDNHd1toonsNXJtSdPTH
	 Q4sl+DnvR97k5CIndkm2uHGcJGcIXF33cy9ghZklcqRgV6cq3tmKirQaqRm6W7Mk81jfd
	 XltagdPUXTX0BE932FQesS13Xsx7WZZaeG+Z+da1il4jEFKE+tthSCKbNtloMccD8HDOe
	 kp0B4V1H3jA1iHyZ1ZdZhRIoedasmoTVmjs3cQKNXFo2ClY31wyHNAZ7/KRHUaTaQ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
	b=DZjH7J4CCeM4xlR0YYFJ13vFHZBc+/UG5i82s81sXWjlAIIeWT6CSn7j7/uSl4ZhYRJ4
	 Rdb9CbQZUrxJ2EEEl/NkCc4kgKV4nTBm0oGpOX9um2ZNyVTPhLcqbgnKXC4hyFP+zkXWq
	 7n0fYsBh3Y+9OxSliZtWizMgb84ZfBMhaE9SFTeOfYidgw3gJNPtKvcKeqfjyuPLXdwJt
	 FriOpBvag94X3QwbIWnVUYa7P/1kCto8+Fo+joBt5d5x8eAjSMmnZ1SBBdeC5oSgYUla3
	 LgGubUojHY9P/kRW+Z/Q1VZW2fKgEGKMOtFCMuJuFXtC2VKdcHt3edAlZ0VyEWFE+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WNWJ1CH2;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1016F606A33F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1016F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WNWJ1CH2
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so284496766b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032401; x=1798637201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=WNWJ1CH2TtUdyroLtLMF9tTNFNW8NTvV4YdEfVPU3MPfXjFmzoB7JIS7EehXOwVBud
         IjoDJJsPPQkcM/UQvxPgyHIw5DsnVjOErQ4h9+dZboJoaGe/Mj1LMQuVOvW8x/zrQ7ZM
         7haDqIqp/d8bH5GX4eZjqDPjqzKEnbQ6HDgIR01SaoiJUHz+rgKDkA0YZz5na7iJeVkI
         rHj7Dax+yJiSnG/APPbSOXqcHzyDgjZkpCtq68pjAFPH5Q7ws3OwhXtsTZWx7Gfmcify
         QEuoZ9cJOexisQ2qPzwM879MS+TYoEBuZMjsddhP39PzO08EzKgDQyAg2lOV+oMHov6l
         Z8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032401; x=1798637201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=AMXdVcfmj+hUoh8SfPnqSGJ/fG+TndTP5O7PVc+uOOzihUM6MJTpHXrwBu/57X401i
         6164RWidpgPdXn568pYzYYjgN+CKJ23nNgDFUZQjxEsTqtawxqFOgedPlsy/Qd1aptZi
         izPKrFj4zl4N9qKxwatnlbtfAqdvuWKOtZTGHDRbLmYCeSWeW8Nr7aqAsExwaxdMuE6j
         CPixaGMoTsRsAVHfqCfjbhaMXNj8EN6TmZ2RCpzpUsqf5DQo8DIX9yaqUJbLngFaKNvB
         v06bsf2lKqqrre6NWSdacvS/sBZrsTXkG67D66TBNmqqF/euh/HgVb+MYMZiOtOg4PVJ
         YWSA==
X-Gm-Message-State: AB4q+uGGPPq4BHYj+Agnho6NheuwCDMcgff9fANgQ1McIATiiYLX7sEH
	VtttWSS30macZyzxqhDZDtaB3tA0UxXXbedVBL4rnvZcsJwm7pEcnkT2qbUcaFItIA==
X-Gm-Gg: AZFdTZcvb578tHLidW5hxvFiFvUR5PzXk9FVby7695wE9erC7IqFK0dpfRc58FFiItC
	6ETJ1lHeUozGcbXr+ATsonfG9sVRFjYK5JkUIZuzNUDL1LswD+/jNAmMXOYihpsDSLOJ/PQ2bjo
	H13CsGc9VUTrUatTSi+H1WkWcq/HPQdUpJv9z9lAq/rzlb2PUSP77TCpAEEb1FKNirdiM/8FiD6
	KY6dwpndRbPH9Jxz97p26oT6ZIG+ZGRrX1xwBhC7ENsJUoAGRHur1+zZD/jb8pG1W3lSjyIODSd
	uOQ35rPZkkVkZSxIt9AdKTOOcs/aTNURk0BoI3CfrePE61x/2+7TXN6XRAJTTcFXfNlEPeoR/r5
	oHWZxSAnysvIHxWyYo+nzUxE4blTnNtCTobzdDj9yBVa8WtP1oXCDJmjvxa82a5PZOx/m6OaTfl
	mZDiKSPTMWmuv29LHX1IuIwoIU0AvF7s4KRci18TVrdH1xLgeIhA9zi1+UeY4vVzKarSfdWEQXY
	nwOp/Z/DPvNe9uFhBfID35c9a3a0k2esLL6Ws5rnyyiK0HsquM79lSiDV4B6kS9gsXrZczWY+zB
	aAbLFE6bqzfydbtWBBZcGIjOq7q33GsNWP2NR0JqRo9jTp+AZ2z2026slmaP3hBt9rArT95SIzX
	z8aF1bOLX/fJ0QkOR3EwSvUSueKqUQ4d2BI0UMY07na5uBcvXZK5wSU4Jp3TYGy5hZTEmKO5HKq
	QaUOgimnOTwcMWZj5M2G7KJj9cF45qsLq3jpsKSMFtF/LxDlkznZfvGxMWR2f2ofROVUc2sSnKG
	MjlPeMkMv1LRPfLUjQJdp+ESbk/sOm54l92dawNBm+g5C83rOIUEyym61uckEJ7vmnoYtO4S7tq
	BGNiTXARoo0myqz6NZ0JPI1HWmt3vU6Enw==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id a640c23a62f3a-c59ea5e33d9mr352464366b.5.1798032401313;
        Wed, 23 Dec 2026 05:26:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 05/14] wifi: ath11k: read the station of an HTT TX completion under base_lock
Date: Wed, 23 Dec 2026 14:26:24 +0100
Message-ID: <0b9de5356548857ce1d8104c3e8418c885473351.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx_htt_tx_complete_buf() looks up the peer of the frame under
base_lock and reads peer->sta after it dropped the lock. The peer is
freed under that lock: a peer unmap event on another CPU in between
frees it, and the completion reads the station from freed memory.

Read it before the unlock, as ath11k_dp_tx_complete_msdu() does.

Fixes: 6257c702264c ("wifi: ath11k: fix tx status reporting in encap offload mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e54e2cc199fd2..82cad7c7c514d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -374,9 +374,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
+	status.sta = peer->sta;
 	spin_unlock_bh(&ab->base_lock);
 
-	status.sta = peer->sta;
 	status.info = info;
 	status.skb = msdu;
 
-- 
2.53.0

