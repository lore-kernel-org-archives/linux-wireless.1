Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032411;
	b=D7zNJQ3KdjZTM+dQ1w0vPXH6X8xZeuIjnl63sgUh07ukqwVsSKvAF+a0kRt5GlETjzQb
	 KTnZ3K9Wt/zO+jPkPpDzGLWr63szCAnNEDaabC+9Ov/0LahZuyP8Qsgq621sA8J9IncRh
	 s/foJFiJELWkOzlfK+2va3fsmQ6LdjnKEZ1NMthyX70UFFr+PwzfJt6WtpNPyykTMrMSB
	 gUtqAtdcXqrx+GFg0Ow0VTC13V+JE1gdtP2rEIk8XZxGXTvrAiSaihxQl0XZIl6rCk2Cb
	 PUPzyED4LyQqP5wecVmuj/IrNfMQyWpsuK8mvRmohJ7X0ngVJlYmmqUD5jqdkd016Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
	b=VlwliBiZcALPu8PXuteLE5b+mBO7VmoUN7pp7i+0IaR8PVO0htYA8t7OM7f6Z1DExkDw
	 gOWlziFgWOUaaFksGnef7ICkpMRnVePWnZ7e02zgGwSJgWX7matAT2AOlqRw0CvH8C4sx
	 eEOwjeHe0yhO+4wxwC/W1t/yryhXRMnR1owY56YEjiKRe9FiHuTeZoR1hoZKaQB48Gdxu
	 T6116fGS54So7GSndQVsAsohFKpUfhWSmXmTvnMo2bQqpt9Pp+Jpi2JiYUyCHDa0HoQQ3
	 ms2op2MQLnKKkne7susRZ4m+0fvHeBxZDCmvOTtbUfwU4nySvizmEjba8iqDUB57vSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TScvBsyu;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B55D60A3833
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B55D60A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TScvBsyu
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so2530296a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032410; x=1798637210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=TScvBsyukscNgR20/itCkK/6FTAqHAU9Rp27pG7mTJo7gUkaWAOHW0q1Q78ecoxSgI
         BN2lcAG2+YEGi6OR5FYgLnBpHKLPwjqkM4pn6777TLSzWIBrqKrqhULYu685/uGprCem
         cVBsxbzcwJBRHhcfI9uhyGUpLv1O7B+JcwBodtE2LfeHzG84cbpjscy9nbvq9bmPb3qd
         zn0vdML2aJSkHE1bmoFaXqR4+WdTfyosqt0g2ZZuF4kOlxTo9CHjkPsgI2eZGXpVpjqY
         fQYuarkCy4sYddpeue94CKMpm5hbjTuuV1IEi2k5YJDZHEikvZMuZnJ6EKpAizjCnYrY
         3tCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032410; x=1798637210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=rPAD/gN2dJzmH5PzH3SaKCNhXiA9RrtftMZmCHy3z4I2W5It0RdESpbBoHAq+6Y6AD
         HKhYtxCFf0JfXDf+XyhdywJsYo68HPSrqvIz6UlSg9FVkADW7jTq8d10QgmqGfoZpt6I
         v22kgLZDq8qHP8R+Ai5FLbHKCGu364JoI9GnGbH9Cn6WYMRiZgsC/QorAkIERxifGTPB
         t4Bu4lFFugiRrG4lbsna1AqQdRZA9J673HLhteKYNqSbTWEmHLOUCYTYutvm9nhp5KMC
         a8gl+HS7bImjzwt4+/pqUL1R2F2BO7jrbr1dqJIz8K4KpiGwpa8cvbGw28UwAZtyuxJQ
         a6AA==
X-Gm-Message-State: AB4q+uHShgbjthlllzr2eNcIUNcGqFbg6I5Exukx6Ncu7aJ6up4z7Nop
	zX8gjrqkX1qnyEMlwieHWo0uuz19fDcraJeUm2aKOvtp5u2YGEQ/xrXP81/7cLW+mA==
X-Gm-Gg: AZFdTZdo+sVIU+/y4unQzvAmO/PW4YOtql+jsvwfdGFWTZXnyHcTTxZgO5tCsrTBILP
	M0iXZ/XzdDyBTdlgT3bi1QTJGr3iefPCsU6E2xbNHzXjNdNbqtgqINo8j8gPD3IdzWlapQQ9Z2f
	oL8V/g+CQPEGjoBp8i1X6Ag1Bq5JENJNdVcqM4bEw9cK2vXg51kv0yHT5rPHpsU1vlCzewsxpId
	wBnqpKewEoLMkIIfK+Xsznb9V3yCeyNiHcIMffwnwstjKLyEJMxa3P1ye7hKJzwjfz9UzgmVZcz
	JD04m4kH7Q+7Jin/LTCP1vX3kRvIOMHTtd5o8WTbIXraVH8ODjHmQYvutXYnWWDyp+1Sk0oNqZJ
	osdGHKcIAkCXLAndH6t+W/LK+srAd9adAX5F4O0SyaZIY6CO6PFmliGydyNSlirLkzRRt2YGXaa
	x8yVtewyu5jYCVzrlpXO65Xksmrhy5mbuPz9+Ta6d5/F3LkzAYoNXIOAOrIE+tYIYuP8lARTngz
	ciU6nfrc5qFPclWB+LKz9nV9ZgsqPpwaCIfTk/jrCWUqxEdb9BKSDpw6PcWyyPYZH4zY7cjCLvJ
	KrZQW/X8m7hh7XWU3pexWj4Qb5ydpZVBM8UauSUdr0CvDqAuT7If7L9bMBG777tRk/juia71ory
	+Un8T1Aki/tdwT15EN/vL7h1JVkQGK35Aawm+IECDsIw/leaQhaOa59w/Dhy04gMFbo5XxnjkTQ
	G19wcWhRk1lFgNkPGT544PWtevRn2RkL4KwekiUfazJwmWrIovxVWAUlDev3sddA+E7mCpn+oWp
	YkuOcuEvKug6ESLGlVTANHZGJhgrOuQ6ORCFos4OHk640ol5ehOB8LRypGtl4aoLhfNRP7AUHFz
	m0SybRwW/J3JeR4cgnbyQX4omAoRYDJV97w=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c59ea7ffca3mr390300666b.13.1798032409958;
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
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
Subject: [PATCH ath-next v2 11/14] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:30 +0100
Message-ID: <dc96014a618b1abd49190b16bad3fadb02c66e37.1798032364.git.julius@bairaktaris.de>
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
index 28bb578c3ff50..1d0ea8870adeb 100644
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

