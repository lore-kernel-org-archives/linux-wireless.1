Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575469;
	b=DnbxEVM+m6S2zFDUl+dAxTBwFQTWMKkcAds7dpptNmMEDCxBV8gRmWRuIVM86qsUZN0L
	 2d22szStLrQTeiqHK/+FdotsKR95qMel1zdK9q1GcRpieqsLfME1rLAlBlHKJpaQ5CkCi
	 y7HhKSyWcFXX5n5knwLsnaovo6HrvXxdLF+vcEdAa260gIzwpj4rheOoNCRjmn4mJBTTu
	 5a+oo24R25DaS9A0bklJzm+d7td6/42b7+BswcKbINUPT/JV8WIQ0fb6J4T287PRpFTB+
	 dIHAp6kUwxJGrNozss12XB2A9dxPQA1Et3XBqKUOJGts68QCDBz44ZOUa4u3ob1Q85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
	b=hD8Rr+/dWbUtfPemsOjEDXTfG1VPB57CKyAfGWOkaqmc6DdCM4kIfqL8W93+ftgO52F3
	 B1Zv70aGUTD33kn+wFSF8JpJ6xBRcqkto04LH8qzqhDDgD9/9lROWP5pW5QiF432gE/6V
	 zGzXSv91EwE7+gcoYD0j2rN+FN6qD2bH/4XQfI7DD1GpawQm87f+LkcvYU8ndU912HdBN
	 cE3lcXiRQ7gtylTeSJKN6mGHPWxZ9zLC7SWo98KgN4c9KlDIcE9s7bk/5cJU5e1Hmonbj
	 F4CjmFgIelRodp3OzbIl3Qykx9QhVx87fdhOcV7Gv1jFGqOcgadzYs4AXl/jM5psd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qV3awYRJ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ADC606A696
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ADC606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qV3awYRJ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c527383d51eso254057966b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575467; x=1797180267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=qV3awYRJziY4uw0SQq4s9Iup5mExORAHnpFjSMufgiqh1Hl5ZwKLXF1ujpcKSu0DSp
         gkMFF436UwsllE06zNT3sp0UDxdarTQLVXzfKzwvitZ3xJd6T/5lQ8AJ2VEC/ArzgzWQ
         eb3swzTL76CnjmocxkDlBGsCSoONH9oFRxifT1X7TfbVV6qQnXFHS1x1IIz6aKlvKkcs
         mi3+ArNO+P0LHa0rmvYZDYnZXInBYlVDtCR2syqv06nNa8zZo0EUQrzfDgUCm3BBDP1y
         WudNwS3MWf6rX0JP0k8JF2lrZ0ghIrsQFcNzqp9sEYGNmmxOUb/tbjuW7mAte3VJ8Uqm
         WiTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575467; x=1797180267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=gWyYLoPLHQ7iJxh93kZXyvJhnc0oVhen0Ek+mNiM+mQU0I2DNOIJnTfin/7PPV63PR
         NHaExpCcVaojGND9caULGHEQyjktAKLNxYrcztKCiiy4p5X8dEQfS7TZnuE26N0+biAH
         17qu/bHUYzUHTWNuL4CF9jStaY6EXeVLB1KzB+wQHImYxE/pyOw+9L/5zcIbfl98FVVa
         jwWpBgfKXClEud8D4iSLpvVkAf/AN4IRYPb7N8Q7MAjWnQ6f5DKKglZDj4caVlE2V73Z
         gY3P6HLSf5sNcGoc4su71VHGGfU+p5QpLjMGGerp0A5veL4h6Gg8IIDpspd7Ep1tUFFf
         WPKw==
X-Gm-Message-State: APuU4Z8Cr2kpX6fBhGBkuUluVqUr/EFu2+7/+djlnxv2dKWpHqhbwZuw
	IcUmfGeNZPAi7oWbPsCTMebzwMsREorS1c4/7J1zhNtwslza7o0doFLOAmKHzYl3Cw==
X-Gm-Gg: AZFdTZcpySZ3KXM4Cfv2EIIhRpX1MvGIP6MQii/LDFN3G/0nRIiIzyiBPUw4buTr3iI
	MSrvQ3BWSzr3pxpIsogr5mBJOhtfVP2tset+a0tP50dHc2YzfeHQs8w+Y56pXuhQF9O3+KSzmAI
	gB/4RiutfSx8r5qFjq0bc5o3Ti0YNqxlT1lLFBd8vKw9DyhQolsSLwNxyEpyofcWj3TuLaxrMiV
	2PmpOHFuyvdM2CBZQke5atOJmL0Zk2dThuKVM8MAQNR2Z79vjyPejXj3QxK7W5fV7lDG/tzCj4O
	G56fxHSvHd7g3gZaQ431clmT8iRggUcuadz47MK/ERg54V0yvgOVJNd4yJ3kbacQtuGTw27frnc
	12X9oNKIo29xmYorPVSCc/+zgrk4ih1RzUfvQZzKNIu6DSsCo6Bc/8u1+DvfbKCc5D3oO4N3EDh
	WoUhRidAvqe2ZMLj4fRPdgF/GFzgrYlPXgV8FiQhzRgYYLrbCciG0ENBrxxveIUr3+b2CtAoqEY
	M7H0hmsSSyv0AXpytZJbqN+9w9uBgF3d8h73UGOnCz51kvDELaYw/eO2EMQluVig/0KTj0zne7c
	xyYbO5dXiPG18jwfeQePNUBW+Kqr1SaN8o/PGEuGEPxQ6c8NuswwHrxw82DyGQU8XB9rwbtEd8O
	i9xulZz6WZeU+/guyXCU0UHhWp7ciQ9eDXbLxtk2UFTkA5jMD1k636CcT7oDK6k6S8MMvMeGZu6
	vJ2mP67ztkCR/hRRa5q0PeeWfHaieZzNPRU5qBdwuRpgIb6dkBQSXRwr0lVfhMMxVewEBnm6ea3
	2UNWkDyS8a9pw8qjhzNnvfL+TaQORnMAA/RkDLXNujrjEmscaPwz+ZLI7kj4Pfb4ZzxPyF9XM3b
	mGXEgiSRdGKfMZO0qfXhjCVhb3fE4Obp87P3ddIss1I=
X-Received: by 2002:a17:907:d91:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c554a9eae1amr127992266b.2.1796575467031;
        Sun, 06 Dec 2026 08:44:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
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
Subject: [PATCH ath-next v4 09/14] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Sun,  6 Dec 2026 17:44:07 +0100
Message-ID: <20261206164412.2654357-10-julius@bairaktaris.de>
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

ath11k_dp_rx_msdu_coalesce() copies the buffers of an MSDU that spans
several into the first one. Its loop takes the next buffer off the list
before it tests the remaining length:

	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {

When a buffer with the continuation bit set brings rem_len to 0, the
next pass takes one more buffer and ends the loop without copying or
freeing it. The buffers of the MSDU after that one stay on the list,
and ath11k_dp_rx_process_received_packets() takes each of them for the
start of an MSDU of its own.

Test the length before taking a buffer, and when the loop ends on a
buffer that still has the continuation bit set, free the buffers up to
the last one of the MSDU and drop the MSDU, as the pskb_expand_head()
failure path already does.

The early return for an MSDU length that fits in the first buffer
leaves the buffers after it on the list in the same way. Free them
there too and drop the MSDU.

This takes a descriptor whose continuation bit disagrees with the MSDU
length; with consistent descriptors the last buffer of an MSDU has no
continuation bit and leaves the loop by its break.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 ++++++++++++++++---------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b7483c5d40adb..dd1197f849f98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,20 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
+	/* Free the buffers up to the last one of the MSDU */
+	while ((skb = __skb_dequeue(msdu_list)) != NULL) {
+		bool is_continuation = ATH11K_SKB_RXCB(skb)->is_continuation;
+
+		dev_kfree_skb_any(skb);
+		if (!is_continuation)
+			break;
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1766,7 +1780,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1791,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1814,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
 
 	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
+	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
 		rxcb = ATH11K_SKB_RXCB(skb);
 		is_continuation = rxcb->is_continuation;
 		if (is_continuation)
@@ -1839,6 +1844,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 			break;
 	}
 
+	/* The MSDU length ended before the buffer that ends the MSDU, or
+	 * the list before the MSDU length.
+	 */
+	if (unlikely(is_continuation)) {
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

