Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575465;
	b=lKxM8t4zukBWiMw19jEQXaHm8s03JxDXFKHuVx9182wleGYH2a9U6a/+95Aq+kzEI/rL
	 z8kc/3BYBzq+QBzMp3Xhkn1UUWV4fU0zWqiIjt6UXiaCMJdiuexGNxXkOJ5VqG+St3IgA
	 CCoFwJ5Tv4yLzYWHXAwboUF+GuHEmgmWBqZ07CRXitr2znz0TD4Er1vNtgyY3qfeiH4ZL
	 VAMurfxIz/u5gdffofu5KEL3onIz6ZydazXQjxryUvEoMuGzX35o1sJa9WlBq4Qq8hpW9
	 CMTdFRQcrrTrmapgugJTNcnF3qCJvY/DD1j/jrYEIWY8Ys1WUcQ/S3Hc86XV20nSBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
	b=hApbsTcZvR85cqWETGOspELWs5sFELbLZy4j4RgnQUookQJ7qoMeoizwV/EgnBkaziDj
	 DnNfYF6343bxGRd2+GoqV7JerSMnwy9qFZsq3+KUM+fAWBNQYEck25VcncTAGJ1FUpXzH
	 7kRfOsUPAGOfyAkHtf0S7ow0WLvXB44yCvn/aBGn6Y3UAe7LaQ7OmdNWFkPlF/FQB3TDe
	 6ASSbC8BRck/sIu4lBhz4ymfxshpagFy2PKLcc4sGcmrhMYvEmcgBonAhPuqy23TkUhR/
	 B+Z5zTPqU7ZdUttEr6YxhfIZ2AEOS5BTXROVDx74PsNT9C9P6tsgZozuotGwVMJLBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wm4cefVp;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B9860A2625
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B9860A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wm4cefVp
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3237911a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575464; x=1797180264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=wm4cefVpp6w9zslUjmWzqramD5kz+WBFQXPaEZE4BQ2k90db31WIV3+XB/mGr1u5DS
         8hNWhWB7RkuLIzh74blLbQEiDyVJdGKmtKLZVnd9lSDVYRMz2Fcz7q63Tj7DF+56c/Mw
         hbdbhgNtD1OPBlSSS160qRXrnlBxOJLIobelQt79SPi2jBvnUbHpNCnVOHE4w1qcOT/z
         Hs5U/zmeEKAQhLm2Nia+LJftii5JpY+AF0mRIOu7r6PGiLo1piPuqcCi081zg6aDyrgV
         pfB0wXs3uvo7EyId18+35thVVHEJgt9nP1fwzVTzhDzdY+cfdioaqOL9D1xk0TFLKwJq
         C/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575464; x=1797180264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=ybsIs0Zixhf7kXR/pUgbhXis2pv91ha/v4tKDeaUf9Lw+zptT3oqZhETQe5NO6O6oD
         +2GcaQI90652/5vDdx6Q47QfPHaf28ai82upPgFCNM9numOlCg4/JEBOZ412Bo4h6//7
         85t5nljPtlnxbQ1ssP4Zyq3bCht3CvFOuqnK1+af0JkpWvoLSUy0NpKu1S+d6o5rKTnV
         rJtA7LJzegLm2SUgk7M+unp+WE/K5BMr64HhWi8pFN0MC/4Id1iaWYpDkkY+H5zDbJaF
         YEgxt6Xmca5LCbqM7olPSsebvPif6ZP432ISatTRGeitd4RN3zGmGmK8ynl/kLZUA+/z
         168w==
X-Gm-Message-State: AB4q+uH1kVTScWTxaIfREnQs2dSz4pFTfDvcMs3NcPQgZi0+uoYGaeMC
	svhIOG+RlEVHzYJWCSgRb9dzYHTW0ejPi3lcLJFpZtUtQD2h0e1910a+PkX1xMWwLg==
X-Gm-Gg: AZFdTZcjcIkLDNaHSzpY68WbmZ6gejDYenraVgMxHMfHA4rUtCWBa7e3QeG1uJzn3Ae
	0DaUOYcO2OVMSDhf/9b0aMw2Q32ljBWPg+zcurpb3WRrUfiLgV35WEj2nQvufH2a6sL+FVnJDO9
	1z+ntWaFf7I/Fh7U+SWX4/j0TbZHp8hixuQN/iTVPmf36Ow2HWhfJR+o9HqyfVrCFWZHbvwpR2+
	SEj7ZaLhirujLi0Rk36FyxY1VK38/uVI0ozABphnB8gx9S3ZOJbAzQNnhNUqN/txjlNKkF39E/D
	ZW9FOG+ndM5NiigLwj6jzXZoCQ1DmT04gCTEgHOEU+cXSXYIuTK83QH9QYsQ8iNPqMsRyn1CHIw
	NDP/8/LOqt1PfKSjEH7wI1XkcQYQQFOTOvee1riBt9qamPD2CmTNP+tDOvGg8Q2hc6GNUKkbIYj
	P21P50ea2oRTMg/tTDWY0ReQGbaF9XJILNBMFtyILd5JwTiPtrS4qSOF9pWEPNtzOvSiQQsy/qk
	n0v6UfZ/yCqMoeTt2VJvA6Z8hdWtF6J8QM3lRBYKQVibQeX15WU4za4jannPJqgg8CD+rXEJLeF
	NbQIe0fx4k44DAkTsbUYp6h/to6IqRKcXe11JHo319An/EhGE9oLc58pPK3w+lPw4rSZ3VPD7up
	qAAxzWyAd4FHwP9AF5zsZz4581JvSml0p1mRkvoQ078OuGwIofx28jGbPxfyMykBgqB4bc5M+jO
	A+OMirOfRCEjEFudNPmlEtoj9aujHaSf/+F+Xa2JF6Or2xPciTx/v6oYCiBkr7SRbLG2W5mkxyX
	ey7BHCL40rNTSbCnvRNygOLnozNlCyUi4wH20iKqY2s7tYqvA+beYi/RPkkF9QhONvtURNMdqaV
	q4VYQAKMDUA5r303lfoLLqlGocsEkd5DUg335iVKZeU=
X-Received: by 2002:a05:6402:3554:b0:6bc:ab23:98e4 with SMTP id 4fb4d7f45d1cf-6bcc04e38c6mr4895006a12.6.1796575463687;
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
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
Subject: [PATCH ath-next v4 07/14] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Sun,  6 Dec 2026 17:44:05 +0100
Message-ID: <20261206164412.2654357-8-julius@bairaktaris.de>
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

ath11k_dp_process_rx() counts every buffer it takes from the REO
destination ring in num_buffs_reaped[], but returns early when it
completed no MSDU:

	if (unlikely(!total_msdu_reaped))
		goto exit;

That skips both the processing of msdu_list[] and
ath11k_dp_rxbufs_replenish(). Two kinds of reap end there: one in which
every entry had a push reason other than routing, whose buffers are
freed, and one in which the device had written only the leading
buffers of an MSDU, which stay on the on-stack list and leak. The
buffers taken are not replaced until more than three quarters of the
refill ring is free and the host2rxdma interrupt tops it up.

Since commit a1775e732eb9 ("ath11k: avoid additional access to
ath11k_hal_srng_dst_num_free") total_msdu_reaped counts only a buffer
with a routing push reason that ends an MSDU; before, it counted every
buffer taken, so the early return saw only empty reaps.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty
list and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9f6872f2c8e1b..bd4b72da47869 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2870,9 +2870,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2885,7 +2882,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0

