Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575463;
	b=QiGT7lAYE1p0ZLArHND/UhCevfnmiiDogHIOWWhczcgYI7flTLfVZfw20hqFYLgVD3nI
	 v42pCFrauuT8V9puZLTimx7wfU1fAjPKBCJUkpB6z4ItCJW0St0Z1SYqi0UQoaS5jpBQz
	 yJk/MgPmcmEjLJJjbZsLH3Vu0y7r5VUMakv25PkjCY2Ozx8QVeMlEeEvsjCIwjKGixYch
	 EXKRG3QMtinyUtq9d6Nm6rVstNfogMuf4FD5RaBuc0uFIwvrCFuTsNS8Nt3XNONCiakPc
	 l68BD+a6sKArgfSFYlbwNxR3/dS1qHUVGp1+nKs55jGEsECZlnRrdCkP1rPRUm4rAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
	b=yJIwwI4p+iDcVfAgHuVrJkONGwjg2kWhc34qFARBY7HiWZEApKhDyWN5dAHJUm0NOmk5
	 VNR7FqIIXTRtuRdXC6NI3cNL0L2Z0RhPjNT0GiMg5am7eSpPIkMteiEgZkPwhwPJYSoBs
	 AdlHh5g9UqMBkM/1PjmTb92zKrBpT6DEB0LfgjiCqmnGKz08theQs3czzTYldQmkjwwSH
	 cnR2lqNKx90WZJMo2GLHlHsvK/Ps9l8fRsTo/JffSLsJOXSNOALLvP1FiAVtKdbwwykkh
	 HDaxX/+F6YpkiBc+LKFl/clMoOWvHWkoP8/IshAs7PBHQ3bvtouh7W0iCYQlezj0wHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=doALoLDS;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3D1606A698
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3D1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=doALoLDS
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2780614a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=doALoLDS3kLiG0umoGb6XWVrmwACsY4eNm2Ma8G1HF3LbD2qMnuq/f1ySBoOuExxNE
         uTQEuZjCEWhxo9siQAkKlgwELnxDjzVGdzGcOyOxKkoeAsgjtr2S1eSwVEek+coXc5Cg
         rp7srivnbqA93z8J+9R1OblpVfLJ14RMS18+kHpQmE/cl9DT28xfYSDXEKtu0DuEQ4io
         rJiWwsv6rFox7j5/jFovwbt+1Sk2mpIl2eV7qwx7ysONAXN+SwUoObRcv20THyS8hm1R
         u4E6BbTzKtuKk7U3UspDlxV1KlnKY2n3CfnyOawe0dXL6tvwgrT/m+Yq0rLt4WWeMFwa
         JUfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=WqES2jY8+cDGLFBE13CFUPaxk3oo/zSYjBfBHKxw5SNTtOsIpS9UXa7/Xk1QSUufHR
         Hf4Uf6Oct+Jdw+yZ9bXEVmHHUogN0G71qxgc2KYLpHX2vS0rns/ZzSKg3rJqyuGm+HxE
         07e0Jg8fP3ipOaA+67VxG2q7ewBKNei5HGPzA6NmUWqAoqNsGVwGM4hAFbqNyW4i7258
         sDGomwg1rcSm3obbz7DX4JkT7nIgDBiNA5sT0m1kV2+O+U0rgNtAa5kv57OLAC9RebXP
         Tvor9Oe5e0zN1peVL1c961diCCGKW5no8HOIsgQNAll9iEr00ugCA5rbKIcE15/Y3jdj
         zRUQ==
X-Gm-Message-State: AB4q+uHp/aV6eijtR3hmbSX3fDi1NRUsYjQhQpVvE2+EsmpMHl2e4J7k
	8cwAU1axSDhcmL3blLA22n05Ul/DTFl/yyK9bgftLqVTcqrRPqsK7FHuCxt4XjZXcQ==
X-Gm-Gg: AZFdTZeowmWQC6qD14pAX29bIJQP42pKFSG3Os9E78ZYevDX4g+BO71oO/CeN66nkqo
	9N/CJaIyaJWpHZ3o0m4kt97wbKCPNeFGi7s56++2hACNioei2ZZSW2IvovPknF2OoKDTQobD7In
	Fv8NIzInA15klmRb2iSJAzQA5Bc7kG1N0s0Rprg7KWX40nD7DzIZ/VqRkI/w8ozdSMkBSlIvYyc
	YDSu/r+B4tMBV9Vh4rSHdYVe/kS/M6Nf8XJhi5hI5YIJCAQ0KtOjwTg8ys0bRX3Er9GZV5x9jRF
	6hPSmYB5Q6f81lro7VYcaH7f+X0aGXuVRL/tb+y6utfDhinkYcoMF4rxdfG2NnBaXXpzz+cnYs/
	48vVLbmgnuYRqqjcVCE9Tp6iqnD2pR8Tae02GyYakIYjR3UEd0D8BPugyogVyhOklSRFIYIhPU7
	fMMHvA0lyHGvszfVtHMZYlS4x8oPVAGLgJnpCS1+GKTgz+/uKIS8V+RwDhjiVCIpGi6WYdfQ5+h
	oYMKV16gFrE2uIOcbQDfklHfuFVdhpZN3K57GQ7Hw7A5JHZrKY5FulF5w5t6k8EqoiLlLjv56tr
	JjCeHnhWdjdKzCuLuT4M82YipKHULDPEZ7jv0bc64ic4AsFp4qHjFYLWkA4S2qyX45qFF0U+nbI
	jAYgoefWfiaDCFURmlyJe6bs6H/MeuCDeX/C/fRO8eNk+BAS5XpSor8gwy9YKAybsDtZma4ap0N
	Fj9a5nEm5uqY3GJxWYH9aqDQSQ8XtVTyPK8+zPzStxNo6P5TADfzDJfRGyKr8jters6ESPuBMhs
	zXRjjnkvuzgVKoSzyJpLo19ICoCWvVtYPuxf7pAE66N/HGW3xFkRWqnUG1Ir/bMjeeRUSXZVdr9
	yopvg9SNCmxp48RFEpurgm9+7SPtUy55VvHklHrP8y/+f6t0e8LbPLA/EMsQNVfF
X-Received: by 2002:a05:6402:249b:b0:6ba:b20f:60ef with SMTP id 4fb4d7f45d1cf-6bcc1643d34mr4110412a12.14.1796575461919;
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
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
Subject: [PATCH ath-next v4 05/14] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:03 +0100
Message-ID: <20261206164412.2654357-6-julius@bairaktaris.de>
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

ath12k_wifi7_dp_rx_process_received_packets() keeps one
ieee80211_rx_status for all MSDUs that a REO reap returns, and
ath12k_wifi7_dp_rx_h_mpdu() fills it for each of them. As in ath11k, it
clears RX_FLAG_DECRYPTED, RX_FLAG_IV_STRIPPED and RX_FLAG_MMIC_STRIPPED
of the MSDU before, but not RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED
and RX_FLAG_PN_VALIDATED, which it also sets for a decrypted MSDU.

ath12k_get_dot11_hdr_from_rx_desc() drops RX_FLAG_PN_VALIDATED from a
group-addressed MSDU that was decapped to Ethernet, but a decrypted
group-addressed MSDU in native Wi-Fi decap that follows a decrypted
unicast MSDU in one reap would reach mac80211 with
RX_FLAG_PN_VALIDATED, and ieee80211_crypto_ccmp_decrypt() and
ieee80211_crypto_gcmp_decrypt() then skip the replay check of the
group key. Whether a reap holds such a pair depends, as in ath11k, on
whether the firmware delivers group-addressed MSDUs through the REO
destination ring.

Clear the three flags with the other per-MPDU flags.

Found by an LLM review (Claude) of the code.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index fa591a03ecefb..e373534457496 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -414,7 +414,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

