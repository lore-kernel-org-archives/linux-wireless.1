Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994864;
	b=vNimsz79bU+BplXkE7tza43GpnoJlutu2tKhdD5LpJTN3gyzIaIUpqzuYEmAsySyfW7s
	 YvlgDQhGlM89GFTU7XXtZ2OvWGrA7JKXrAD4W9BxOWkbsLBHwbmRn/If44alKqmQVQInH
	 lWW8HFjzeiT9pxXJzfijRZPIx9QRao8lvhGU6kgvvR1Dteveus+fJH2AUcFnJ1UxthEuI
	 LDX/fcmtTyYry3PB46vq+0wXnjdns4IQCVFBKShSiCBtkwvSH5MH6j+eG2Ry6hKngEKsb
	 jn/vxq4LtLg9W3FVTmCOjRe1CgYbAkCLc0JTcnZLd5KWu7rYMd6LqEgC4Qslw/Me44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
	b=HucGwRs5UUkInZ2q6ACtSQQlcTxzR0hudIpGtzAAnBjN2VZSKlucr8wRoowbrnTrw5fx
	 x5qahE8pWw362xlV88Gg46+ExnIau32c5RYYRDJG5TgoqPl8Q95HcVzw4f/U8iRdyR65R
	 Q49O/acG4oXxI27PaS4hGIOytjl0sWBVq1XEmBl9SgdSdWaoNkxehIEaG4zE2OZsXELIJ
	 H61eUESst+qQGjzU4wRU1W4lN36J+9JRTqPM9reQYev354uNYRz+/sq01WJTpow2pmk4j
	 Iq438UxrQtUIIAcO5eH6njPB+Ntrt/QS5brGTXR6wCXcYM/eiQ5S1T9LUWT6RFYwaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V0DlE5vs;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E3F606A699
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E3F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V0DlE5vs
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so237187866b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994863; x=1798599663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=V0DlE5vsmioyXPTuKScnX68p6qCzSoLNlhlhI984Cl6HKPk91AgGmYYcXf2m+lP7tk
         SvYR+SSX1VRq0yN1/BJo1+LFad12zayURj4182SU0+9i8MMu+5zy1hVQBjvmGjdV3hbE
         nkkwAdDp2ZNb+20E1gZuDNlp9BqhncOEY34GVumRUmEwF0XUu4mPt4Nw1EykdXX1RZAs
         K91VfZcdbCC+B73hZ3S9ZmN//B30ORsBX3PJ8O0MLLzqdz1yC+jTnZ6shZXZMHyOF7DA
         BsV0Xsgy+ydRMvfqp1JYQU28KAx74KLCefMuSGl1cdGhcP77vJGrRb8B0thLGEV+R3KL
         Ucwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994863; x=1798599663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=YLFqgmWF6rFAgBsgM6b+6kjJRti0C/jQqGOa51y1lpKLOTZWmGchJdbian4trvA6a8
         YwDFlN3oX3tjDmbKPOALKBVx1QztxOLZM94Yqt01kfZfxTybXqz1bWVj6BUNqM0BJNhk
         Y+U/coNdHBMDCBs0tBYh6JLK+0SJZqKkwkIeAzEIEgKLKq9kXhlPqbXJq+Gaq91i0gh7
         0JUmgK/XOxU7QUUUTnRu5hMXjUBXBDCCNbAoRQt9+kSo67YiNjcSGvbzwgekWJlHz8b2
         qawj9xT4QITOk1k83vWczoc3nG3ADCWQYWdr6nKSAmyngbN49DHzo6KInDkKHCe+5WDx
         Hb8w==
X-Gm-Message-State: AB4q+uGEI8XltfYFnDfwhfwOd0RKI3N1C6s3g585788VG8PgGmVdOV03
	0DHjAM9GUsKNdp30rfwrauXDyo7UvnMx2dq2In2TTEo6aS2vQ/HaLliwpjHV8CI0dQ==
X-Gm-Gg: AZFdTZeB5UuR2kTBqRYfbmLipgi0PATUnLQ2acCgWE4xF6bl6apuGc1lbLg8lGc9W3u
	QKMzIJMEm1xSHBBPnWr+pnNB7esU0AzxBy5dmX4orqBxfqw/nywtkZ99Msk0lW0z6eFNGsk+SJt
	RiDthsSifIylCnoJF6ZmIzOzqWJFVDnKPvZ1+dVjIOw7cAZYyn48vQfZFTaYOrsCs96xzjViFdV
	JuAg2AozXTU0Nv8pEXxp+zMdxlUwpFR03kBuXQ67RWgrjXgVDKOm3PzmAsUcmEXjVfiYjhHtiep
	blONhF5quuTUHSyzTkYP87gHgGQ5+pulnvYiDitHyI5SGzWmH/7F8R/VpmvGNC5wVBIjlv4BXqT
	twql0h+fDtwvacnaAi0Jao/MWQDd1pbdcN9EOBTMLc6kkGFAfHRG7bWTxy/iRISs+YvkSROMJPJ
	yXenwDqSq4KsY+mPkIARlAdwP/oc728JFLhdaBRjVqxC5FonakDSVEohqaw6ODUTBoR6XMyriKb
	higN65mdoE3LZsZqXb8Lagwqop5mU1/8NyI/n3UZZCp5qkMJuFwmdu/4GhFd09V2NKJuUY4NK/n
	ZNcmNdluvVD5lWb7z1ARiBEcPEwpioYR8nzfz8xi4paf5EV10G+SnKRhK2sqbbsv40osu5pYGxu
	R4Q13DICrlCgdXfuwjMIyVbtViE7Sg5aqJ1e6DHCls+s+a6ctd/Hc/tni/Kd1ppnzlntsgAs+oo
	3jGT1hws953ntE/P+WUW1+SujeeMxtUvLwszx7U5n1AjCillnAk+H3YWjz1owVpJm3tof61iLdQ
	h1kkr4h+8X2VILtQXcH6z2Vw14sGheZlsV3I78TA9HDyRuhxGTxCet/C1w58ZZlCSQwmRiNQk6P
	tWVBLevIE509sVqzCHSG1L/tc5dUQcifdw==
X-Received: by 2002:a17:907:3f09:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c59ea804372mr242256866b.18.1797994862573;
        Tue, 22 Dec 2026 19:01:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:01 -0800 (PST)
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
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:38 +0100
Message-ID: <17dd5d8aa5cba7395b13176c608af28eb057a85c.1797994596.git.julius@bairaktaris.de>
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

ath11k uses one ieee80211_rx_status for all MSDUs of a REO reap, and does
not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU behind a unicast
one would reach mac80211 with RX_FLAG_PN_VALIDATED, although the hardware
checks the PN of unicast frames only, and mac80211 would skip the replay
check.

IPQ8074 with firmware WLAN.HK.2.12-01460 is not affected: it releases
group-addressed MSDUs through the REO error path, where each of them gets a
status of its own.

Clear the three flags with the others.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c5ba68a233522..b1d39120b428f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2384,7 +2384,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & DP_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

