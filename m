Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032405;
	b=pM09FOrL0ST/6W+G9OJwG0dxZ0FGx8MDvqGX1z+/PcpOnFEiFXnKTQEAxjkB6HUTrVyh
	 5rbgDa5HVyWrnuEyb7fJBPy24IRP1rQoqn//f8sciNbbqOYOpadB6iLl5EHAfE7/UQRBI
	 6XZJi5WTi/TFls86lhO/ocNd3KTYAK+41uW3O3uN8EhVAXzXpJ5vEAaLE10C7X9cupYsG
	 hkcojYnAP8byRx+5H4UDbvumXiGzqWlqoehhZGdIO2LcuJ/+CD+/vvwMpSnk8bri8ZBEv
	 eEgVomo+2XYV791nutH6sUjK9p9opWxbDLJLsba1cQtQjn6/JsKRyJINeVI0HsLbUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
	b=BvwY+hXbfzkC6Hpdpparg3fSsMNjb3PhRG/NKEiXSkt+yJA5L1im8OtLsrVBnGw1iPO7
	 +gqHDBn/4X6EAOWLzG76tMmnLadjWM7PQ2GVE6hSGnZ0FMJvwZB6brFpUCwdmqqIexY8F
	 4/PZDjL8luS3dsA+paVfMH/sFCqTWPf7IF5qIZF9AuOwf/xxYqMb4xx2sUneKQAQqxCNp
	 pJy4GHdN/AU2M0Ia7SQMElCAAz5HY6QUMhDZahwEYrJtNOiK++J2gNDAGqyTPQR/vSjKb
	 6hZjFQ+CVrLLTOg5pgpvvPFsEL7V4+Ozc6Ghr33blLoSOcDANRoJ6zthpgQQbchlPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Tjt+NpiV;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD8460A2617
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD8460A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Tjt+NpiV
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59fa9b695aso135361866b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032403; x=1798637203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=Tjt+NpiVLgLLIZWGQiLfKuWOiDfPpx35mSPDUrGUensa1g/EzfSck+x9Ei44lOYmOn
         N4c4SH0RVpWsUzvqaX9NiMc9M3stYSkEEIm1Lvp8xvJJmY64M0I1jWEuL/NQMf+hBv6Y
         rB9Bz/ROrlcusnlegBx1o6kArDYaYBvsPTnj74Ks6lw/gcbeydOGQW3fRXlrnwSn6aEc
         vua4d1dozVwbJbSBAz3eK+urIdnuw/8aSh+lBYL8cgRPqzn9ObIZEcc+ytO/Ss0fKpSJ
         BbkyTEddkanCyJ/MsDtk3qbVNxFOysiVM76EVTx6mjBoGgSqT37Fwy7olvI1E4fnZ+t/
         gFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032403; x=1798637203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=pMFqLDagEMfBVbfCXWTuvH0GYvDsDDE/OmV3PehMYocKUs7qwhkXiwTD68ulI9kSdY
         /dtsxSFK8f586Wj9Zq5ZsfHk2qj8UdAjZ4rX24hY6ZCBhzZ2AxyvX7vvUR52FTLydoXN
         Y1wHEhLKkrYau2Aodb/uiDFylpAZjo6Aw0vzuAK3BNk5g3bqveE9akYdHWNznWdnUnNe
         5kiBLVkjDSHaUte96vVH92Pkgp0gZCCQtw2z+udq5ehI3dhuh733Z66/1Yy+rIdGVbD7
         DYizwlAARTsi16ebePRf9KqQl331z7TCGjwoF5EeRgatAXR9MtKlV5ZnfTWeKh4QLuo1
         sajQ==
X-Gm-Message-State: AB4q+uFOHPJeMagUsQyWgCyiZOAywIkFE4lYruLWXwbX+y0KWhw8zciD
	Qqw/OU7QI8rhZl5pAjsrcPZue3weeRQCz6mSthYnsC++d969jzBR/ep0+oAxuSbGmA==
X-Gm-Gg: AZFdTZcXtbCfdl6peaUEoBiyar/JuZlQrg7zZOza49jHjnbdUbA38WlXV/8mSVnc1F2
	MX6KyRl+uG12SrH6snrVmlMHbbSeb+bEvVGlC+kBo7i+enOIL9apO6q93eicEJr4DpSp2I+dl2K
	yTLpowd6hblyoY76EKtTKfQaZgwN4ttBf7WY33CodvDbKHBmV/uA+yQ+7f/4s59aJa3pBaD0k5F
	NgM5iFFGoOiDT5DhiWo4SOICrgRND269LwOMe0H9hU3CvsEvPQXbZFUBwiIwfHUlrmGJQPx+RHQ
	WBvhgXCuwXu2Bv/lXkAxU37weSk8bFCoSqWoQo0+HAY1xATtWYGaZBw+NJpdBkmHm7jWlgUvFV0
	h4SroOUqYk3IZ8wUWRqLDVB4tW6cplGNaCdLA14/mvdwsmhyfBZkoVuttERCafL2+vurqRBlUZy
	EHbtqdzrkK0M2HfFAPQbn9ERT2HGAydSEXazGLdCR5xQ6I4tgF0M2cdD4PbiSgxxEH8cWDqVZf4
	yYfQvdrDvyK1M7jITAXKJC9yPHZ74oshZFueSn3tsBcCwZLSV4V9cEy8QJsZYxwT9ywcjbSSZcf
	ZEmz3Xagc7rjjm1Jj/uqu47AoGxqCU4GV+/VNXe1pm0C6i5+VdrggTlCTR9lNWVag+KuyVfX5M/
	pOEwt0JC9Pg+YmMkcH+QT3CX8QGGPE8buHA2b15Pg1f8DR25WcZE/vBvKwoL/A5BYfXxh6cNk/z
	r4s8eEMt1CvGl7qbJs4wqrF7CYQgiWtkGk7IxXn0kubarBiJ56S0ZzBpEFIKVNQPnk/AAmtPmHt
	RNXxweHe8KLOi3jV+MH0Qvjry9gDibnTGjDKm11diHSP+BzYpPxpzVu1ygKoFkedtios9GytKxw
	7GYqhaKT9q/jEHXiijPQAzwvYB3qMTCKdQ==
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr366363766b.38.1798032402990;
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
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
Subject: [PATCH ath-next v2 06/14] wifi: ath11k: do not read a peer after dropping its lock
Date: Wed, 23 Dec 2026 14:26:25 +0100
Message-ID: <598f53df9d2acdd9b6a2d52fdb0ea06fb57cce4f.1798032364.git.julius@bairaktaris.de>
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

ath11k_peer_unmap_event() frees a peer under base_lock, without a grace
period. The events for a peer kickout and for a change of its power save
state drop that lock before they print the vdev id of the peer in the
warning about a vdev without a radio. They read freed memory when an
unmap on another CPU comes in between.

Print the copy of the vdev id taken under the lock in the first, and
warn before the unlock in the second.

Fixes: 4c375743c5fe ("ath11k: avoid unnecessary BH disable lock in STA kickout event")
Fixes: 710a95f95586 ("wifi: ath11k: Add support to get power save duration for each client")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..2ef1714c45973 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7546,9 +7546,9 @@ static void ath11k_wmi_event_peer_sta_ps_state_chg(struct ath11k_base *ab,
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, peer->vdev_id);
 
 	if (!ar) {
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_warn(ab, "invalid vdev id in peer sta ps state change ev %d",
 			    peer->vdev_id);
+		spin_unlock_bh(&ab->base_lock);
 
 		goto exit;
 	}
@@ -7906,7 +7906,7 @@ static void ath11k_peer_sta_kickout_event(struct ath11k_base *ab, struct sk_buff
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, vdev_id);
 	if (!ar) {
 		ath11k_warn(ab, "invalid vdev id in peer sta kickout ev %d",
-			    peer->vdev_id);
+			    vdev_id);
 		goto exit;
 	}
 
-- 
2.53.0

