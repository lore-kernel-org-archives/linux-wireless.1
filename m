Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575474;
	b=oYrYzblW+z9Vfwjsi7kfRroEMCe93SfPrtI/FrIAY4E7H7NHfP9adsRzBqaE+KJEpnOY
	 cz8cGeL3J4r9QJHkohNChZOYDseYRasuPzkmBe10cyYm8QBqou+YBFFMV1lTe2evEgsKa
	 J3sQ7qWwfsDveG48KbAHKRklJmej0CJNBI8XdOD019iA2GSdxGlCmXenBZTPTJHbivnmH
	 1eGDQKdTLrZrXCPpMEY/aXE6KTgG3nipuRU17iEOInNIVi6r90iIR2AOKIleAqB7LrH5a
	 E777OtE3GKZzFr4FJ9PGI6Nh7HEeWRSNeQC0Xt2r6o/FkmCOY1TeeV8+RZ/WfFrr1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
	b=KEEMIWXwwNN/RueGGxq/hb/z6yuMNeGwQYlPQUvOtIFUoJFmrX7TkXmgqxOJvaNzVpcM
	 IZguxPR04mRc1vVqEDLpEaWSytWUKDE4zDDDeXSlfYx6l12QpZDr614cUY6Tnu2bPRY6R
	 4CiK5mBHvhKGOoCX25r8wn+WCv7nZiQyC44DkrX+T7KQQUUdk6b0KjjIdORYzr4aiYj3l
	 BiX6epYUh2QJZwkbIGhaZQInFQa1j35BdcEMGn9SmSMn/uSZoCRO6u/KmQfVgWb1VGsIx
	 7a86TDfnQp3nratUBQHHqFC2NfWCT3oiefQJIOlv9EgMOh0bUiDf/xG8A588aAG1jsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HuTEEvEu;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5D960A261F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5D960A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HuTEEvEu
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2780693a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575473; x=1797180273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=HuTEEvEu9y4ZErQvyOvaCdriN/LdKwtyxfcCnwGpS7N328VdIqEISQq2TuaipxZnF3
         VdJ046GYbDVMLqAwErDGb3alaS3NHrNM540rhr157AyFPTS++f5WU41cmpMSz6RozsNC
         e8EikJV8kHgaSXkQNtehiqu1Ue6is9sswOcyeleUabSe1JrNKOJuVyAYUbcK5+xigXme
         +WPJ5EV21mpvGhwFyAIxNCAOIRhHoIYyg/NmavRtsFuRc2iigOSuI2BOhG5fMD8GFfZ3
         vpxNWpqz7YEw3mRE9OUg2Gm48UJeaY8LNN7NZGgysuIwP7P7Hosf9xlHNW1Vb8dDXWMQ
         s2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575473; x=1797180273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=mzdMnah1MrGAswVSmemfohgeP++1lJeQ9dAX2bUALAm1iEd5c+KymBL/a91ntrGlpV
         f3ZZetzOwcOidaz3gkDcf7OWQB01A+sNDEVfGPKrs334+Gtd1AswTwJQbfvRyA90T8E9
         YQEcgapT/8YP5eiiF7GBZAqd69srFYNosGBEuvaa5ZdDdm9rWOPughxfvxXKY3qHZ4la
         D62GQJJWaGtvDfvMtNiPby7uGzktlBEO4V/XcnRENZTjAp12+QSRtxUQVNyzHS6PEjzs
         NG/JTAihvKLhiQwUu8iOOpj+2j2Cdiw8BAPPRTEPqx3c4+yS2njoweNujZ88h9bxvGYk
         LkLg==
X-Gm-Message-State: AB4q+uH0fY1JYBqBpulrPUTdTU4B+42mu6XqplMnQWJri+r0iBM+qxz5
	F17S1YTFkiY2GS90afhNeSmMxLqxuYaJ7FGyeXNKJQiE3J7MdR6Qov62CTJUxsM8mQ==
X-Gm-Gg: AZFdTZccOjXKfT3T2Z/9QqWQeN3dWSV7ozT+qjlNyRZ/6gs5qTiuy5l/gPGa5y5v5P5
	xNaGX/SwivGmr1ffLznwGysO0VjXmEMYJPs/rmjDs5bIy/yuCilMrhORLUKzEnOJwALX6nKNtbP
	NzOvkqhzDM33J3LRQgGBFNdKpcDERg+zSbmT0++/a0mWhDgGXZgcs9rHX+kT72+Zjt8yqNHht32
	PSGOkI8q8uURcbI7mULtaPWun4ejQ7+8Iz16c0FUD5ufdCyPIiedbs//3FnYk8vS2EE20nwpuiW
	9siiSfRLtdLVp1tML2xmAni7SbR4UQnweOTeyJoNkRayBreB2ykrtsu1oX1xHddG7kycawE14z5
	uNZ/qjv+nj4uv/GXOosMc/Z4H95UZSJWcVBRns2Y5HnQ36YzhN0UeCPjl2kMz63jh3KjoyZjFmT
	KEMEmLuk6Y0dE+mYZFYTwaRE6HheQ3LQKd5vBZWYJhv+7yOTYJ41/XYLXEfCi7zt9ozjVg+sGPV
	ITcGbrObND/ph1HKJ3V19uCMPivINNfAHlipErclX7bx8sIF4g8PqFD8pXZiaC7HcjGR0AmYYlD
	+GuYR38JZ/zgP7oFWwWeHuMj7h1GKJ/htjDk6z0fXg5okSwJV8vZAy8TJ/EyD9b28p733Ez2aCP
	K7yklmuwMaWNh74CBpMOhdkFrX9PqaDmz5Y/0dIjyFwaCjLeor1f8LQVkv/ne5GDzhLvM/0GG9B
	rx1JHpzgcCfyw9xkjUH7XLtVCVnwtUsD2HgknJCYtQDaxImRPjdncxF6g4UqoFfcydFxtZMSAnF
	tcANqG2svqnObbWxLb/Obj48sHlesFzOzL+oqoQW23Mp7bUckhCWBdGmK7uUjVF6UJQC71GdV8m
	vZeA6z1xcYIiNkPVs5ES3brpoNfYyrxLWOVQBF87C6c=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id 4fb4d7f45d1cf-6bcdf72b008mr2337438a12.12.1796575472934;
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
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
Subject: [PATCH ath-next v4 12/14] wifi: ath11k: copy the peer address for the RX debug message
Date: Sun,  6 Dec 2026 17:44:10 +0100
Message-ID: <20261206164412.2654357-13-julius@bairaktaris.de>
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

ath11k_dp_rx_deliver_msdu() looks up the peer of a frame under
base_lock, drops the lock and then prints peer->addr with ath11k_dbg().
ath11k_peer_unmap_event() frees the peer under base_lock, so on a peer
unmap at the same time the message reads freed memory. That takes
CONFIG_ATH11K_DEBUG and the DATA debug mask or the ath11k_log_dbg
tracepoint.

Copy the address while the lock is held, in builds that can print it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bf10f94d17f97..a593b52cf8643 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2568,6 +2568,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2585,15 +2587,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0

