Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994879;
	b=uMHYG1senALLXGL85qTJQ7pazSTzJ+mPV2xmhJ1YtmXF1rvBI5M027wXqGx1uC7M9H+l
	 yP7SExr7jG/tUPoKDi3pFiL8xb4FuiNDkuqLIzMpYyIfJFLEQ7xbGLPkDJspVvisCmh2G
	 QOHDKu9qWR51I8O/pL99f93DtJDdQArE18KaVTaYILTvt3rvjh/npZ/dVzVpDypHv1j9w
	 TuFzK1qjIAdHNfw2P41MlgAt18PK22ziy/FuYCYIdqnOiJ1aUgcazW+8DJy1yypegNLib
	 /5kgpDjYY/ugXbiJpBYbwXWwWj2occx6lEAwmGIHySDx5GoUYcKl8Fcow1AZ+ke5qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
	b=NUp486L7ePACfCDvHSoV2c+CjhptE0d35mlc8HDphc3vhHS29CP8PzI2Yhqn2b6MxRdn
	 O+C3py9nQv92PcXtikT0Q+vROE6bG/+byjZXq4NX3rTMYAlVzYv0mH4HiKW9XgcijQ2do
	 VpUVzariy8+N0v/EurK6NsRjCM0OC7Od6Fej6VUW96sLyStxxjxzeIRnQCYQ9Oqc7DOP1
	 U+S/nYl8muqCupV4d6QevPMucwXTDAFvWoGx6MtT2fPis4Fhm/Zg5h1/YOg7Efg9T3aiM
	 MYyyJwc9qvymXwrvCgTLGnXrIkih+4EOuYHdup/ubmX32JtMY1YnF9QpOAPOCG38meQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XNkOcWeF;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C382960A260A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C382960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XNkOcWeF
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1591504a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994877; x=1798599677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=XNkOcWeF2SzmpJu1/dcUjhuW2vGCW3SHPmNXMliQbY+vVgKdEib8WOvOsJQ2JLfx0w
         5zUNZWal1oj51Xe1FYhftFg40ryxxsjpn6pX1nw4hGLaYWKm4kQ9uIre7sPQzduEAbGr
         XD++WI7CtUBp9lg4sIrGC+pfJugiIAiBoQzS9+upw8fd2FDj4WIgFT2i1ZI+GHNWmm54
         6Lz6fF6hpJdLB1UWXcJNuB0g6i08o1avPBP0GCHWpp7PDXtfRZudKXZG5RpSPo2lQ6MK
         zgJMHoBVz9vDbpo/orkJG45FwJJ0oN240+MfDDrgf2lLWpWTId857Yw63vOKzNYf+J0l
         tG1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994877; x=1798599677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=mL2CyNa7UkI13V1M2coH2IzQdg94tYdiF+YJ3Dj3xcP35AFALR+ocTVMgWJbuUH/Ry
         oldFrUGgfqHBndoU3tlluqErKzT5l7EunDn48ZOQEigbEGr51H7TW2d81CqNTD0nqjuh
         5Bx9UuMPDsXuxLlus3nv8bnZrukQiAOrLH8025gMCnhzOKLGfZKaBeE7GmdMuq8xj/td
         ZlAo1m0UxaSxu3chqmiGGMukV4r21pt387TINH/RihvT4py56pO9fLD2IlFWzu6ACoxP
         24HCvirbapBWwR7/1Dqb1WgD+KcRJeYqyLlJwHvm9MBYpEWvUfOggu9JRQsLLxG0opMH
         PMqQ==
X-Gm-Message-State: AB4q+uGxf4+Hse37kM+q+IMQiWGMKy6TY9S9+vz+hWzpl1a5bXosDlxl
	n3a+mhAzkBURmioEOr0vVAQIWuknCi2j1jS+FfTZKQrUeRfVcOEA8M7hnAWg1OzDfQ==
X-Gm-Gg: AZFdTZeJZ3XUCQrvdbHdhK0ahCt/scDRO1FoqTu3YR61A1+97Qcf3mRr/E3D0A7jiJ/
	W+Mrq6sdZCCM2J2N7z7XdMMdvMUqdHfQN7ClVrlKJrMl1RB82QTdicxmH05lLyXwCz3nu3u3ttD
	eGiBaWbDLTUJ5fagqhelpyP4W3igA4ixau8D50lUx+wuZXkyYNkwYWl+nlESXIquoygZ8uohY0r
	5hB+Q68ByVzgc8PfqU7ACdFZmiBveGe1L/E+BX9rBjAToa+XvcEfxOmNDQRyahqWqqPTatq2HjJ
	/iqiHkXtv2Uv8ZLtQKNmHtj8XWJhUQGxaUX9xdyc5g+KrMmNjmSDAn70a6eD1QxLo5Yo+K6qBW4
	y9DoNaM5N9EBlKybFLdzWqX6+WUOXoY/wi7IQi5/+Cxp9s4W8lBj/QYo7R27yhqTxvE+WmPeIMi
	DIVE730jNFJMRsYLUH5YOxeendELE69JU/fWFFTVoetXg1he6W/0Hdo6ia998TNZOX636CBq+hg
	ooge8lVGIpES5DzjVh1txLcxHxpsqfT8P2nkID0Sm4YToDO7gWwy8W99JcJhzg+GgR+7Phus7wl
	0o7MoAqs/cOKsU9y73BwVmCSqPrQ6MlHDiS6jmVkclwOJOS30fYTXyXFIHik21felTkHAr5fxbU
	niySfT8X9QjJy8EEIKIfQ1NvSyPPWBj+G6qomSRonYZA/P6da/Q504xqW+J/lcmzbHRYjYouK+i
	6qsJ3pYYTfK+1lFeoGlRiDd+vKrfgu0ywY4ADqKXgNnju9na/fqJfdwrlHL4KkPnTCj9m4PUie6
	ok0LeVjFA4Bqr2qTYQUgJ2FhhGWUXpnpWix2MlHBFaAmXC1FOu9zF1oo5RyeyI514oDFhq2c9u1
	zZECv/1oKiJfdPD9raVuLYN5hWSpI14TObY=
X-Received: by 2002:a17:907:a089:b0:c52:50e2:2028 with SMTP id a640c23a62f3a-c59ea946bb6mr282704866b.44.1797994877155;
        Tue, 22 Dec 2026 19:01:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:16 -0800 (PST)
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
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Wed, 23 Dec 2026 04:00:45 +0100
Message-ID: <415521edae1cc18bb0a938996fab670d8a1858ba.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_rx_msdu_coalesce() takes the next buffer off the list before it
tests the remaining length. When the length is used up but the continuation
bit is still set, it takes one more buffer and leaks it, and the buffers
behind that one are handled as MSDUs of their own. The early return for an
MSDU that fits the first buffer leaves the buffers behind it on the list
too.

Test the length first. When length and continuation bit disagree, free the
buffers up to the last one of the MSDU and drop it, as the
pskb_expand_head() failure path does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 40 ++++++++++++++++---------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7036e37c1090a..7188aad8d958b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,19 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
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
@@ -1766,7 +1779,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1790,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1813,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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
@@ -1839,6 +1843,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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

