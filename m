Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398862;
	b=1/kq62LOLzQzOtmFfxgXor1r/OoirxudYTdMHBqZtgaUNqy/8GoiuV2NcVbPJciCEwnq
	 hbnKLSckZRAuwFvYmx2US1mwDsaVLTubH6k5/p0O6BiaW7GGShnXqbExRyTwj9Qx9fwfH
	 rA046ib6skkVTSMHYr79qckzVJuzgY+Qt3zx0i+iQU5dMq7wXST+1P6ii0dKav2RsPuow
	 piI8hYgb0tg1LKmAJI3TPDIsszglyAOhpXuVtoV/7bKs2k7csoyR0rA9qVvNwPASvqm0W
	 usnMU4k0Zqtttbu/KW9UfPjq9w2mXN0AU2gDNbQ9krZTKOo6pgij3GcosiuxlvbzlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
	b=jUgq4O+lwykABj+OASbcPwVvjcSUiuZbKqeJGtbhbVKE/Anu8LK9wkjgATkoak8dehyA
	 ZhjJ/XgoBcH/R/uvzYPx4cP1G2D9MzO0TOcGH9HKIuwc0427JTCur3MG4mF8KZn/CaGeW
	 16ys+/cKYn/ZXc0OGX3dMGJyLF4Z+PDkpCm+U2dEiLpIZRntAqPzfed8lsd1nzi3U8/5a
	 o9mbmtOX50daHlb53TM/Bm2Tv1H96t+sXced/MSzqfePPO0EASYzPZHO2EegvS2UchePU
	 nVjTj3c/Jw51s0XViUGKjkI1X67kx8yyT4+vCJMlgsjugszap/70v7nE/f1yOpG60+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcF0MYKJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YH7OBFlY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C7F60A2605
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C7F60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcF0MYKJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YH7OBFlY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b3Z52147349
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=hcF0MYKJCO3beqToUiQX9KkKwGV
	pY7PjbIx8vuKZg6uXBna5zcxuMgxY/Gy1SBl7awvEKHPMrHWKmpq5mY6LM2SbnMV
	8na8Ne5b93uoTceoSDY02E9OnezLHv8fQ/R4rJeeA40ZGczZCd6hlNnnvo4A3zZQ
	l3y4fY0m8kzwe+UtOaHzk9FD1npYKOgrRkYE0GrvlENK2YTXqH3a++vsubru9sRK
	VzSv1xt1uBH54d78ynCiN9zOERZk8A1N3FRIjm59tG2fCX7DUr6K23QmWkHW0fpC
	aJUot5//R6LeA58/8NVeFTaOwyHz4Cp3AMtmKfaXH6hikL64EzyQFTDvf5g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7s228-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:40 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso892484a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398860; x=1798003660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=YH7OBFlYd4BD9chpx40EfOfvv2qX9JmwtPk+Fg7Jjpu1hWN+pN1FNecnFyKGbS98Bd
         Bt9V/pQxRpKNaGvTHsllLsS3ux1L3QpgGDIJvRrr7Q0BBxrzkkLpH+7Ep9ScL9/hVfz1
         f/aV0AzajIHiQ9CugMJ/FE3JNebXshpFSOl694C9yYFs3JLTQp/fJLAis9/1DM1Mv/5c
         v471XUQ1FN9TqhdRzEWADEHkc4o9DKSOFNo8LhGQoUES4eA+AgLtv4o4k3j6JJ8r6mV8
         aZRopyJ/QFaCw2Gue89gQ4f3xlVPRR3cPaMq+H8ZQntlAH7aLMc9aCWblB8PpcQG06c6
         lVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398860; x=1798003660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=v0j8JKEsuZN3aRWb69Tymt8S8bNwsAZrzLhc/hREPMY766XXp/yphrGcNTR0tWuvpd
         Kol+YhppIiyv6e9oh7dJe17vpw6Ozz/MqQl7frifp602bzsMRgMpFgcSuUX0NzbO+5uQ
         VCz4ah5UxkZKINMHK6ZgDg9PCOWZmAUlBGp35F448WFIPBMUXSM49G1+QbQd2HpuBdTa
         L/oXM76KKkbsSonbF3jZyH/6FFcuKdrdVXpmZIu+DGx8c24Mbu0KXfovctL+u5uoiubI
         HJeHyVTLh5JdIsCKp4VgMN5Sqpv++W5f1iiZk4IGZuUgj0Ct8kDOEHSh7dbYjcRjXwHx
         mATA==
X-Gm-Message-State: AB4q+uE0DTsUDk9bp2g00HIaYVEZGvHydcdKWny/KaKzKdQOp94mJxoL
	8n3mXeCHNiAWJY8k6eP1z78daHuAK41knncNXoQwKqjKXQ+7hTk94CkTCizHw4tk5gKcdSGIlmK
	hK1vnY7PPXcfi+I/FCh6HvNSNmE3tXfBPBwLOBS2lNJmkpWnwD9iIVZfEsPGSmsIUn82K7Ku9xW
	EMcg==
X-Gm-Gg: AZFdTZfh3cwWM4W/sCk3isDHTKfC6Lfrx8ljYTpe3GrIdfwN5otnkF84O+ubMTFDKwV
	IzlkvsTacn/jXht1QbW74p5kue7ghtJpZn5Ha9FuCm8QtXhpnyvTI5SMFNldhOL83V3zwJqkVVB
	SFYIgEeOc9fEJcV8e7u6uP9CO0Rb8I8fuTbzg3oZix8iu+KtMymlr2Xxy4MP9qmQKIYZpFjT7AL
	rMcorfJ5FStT07D9uEckNy6b2Eglf9OwKnFYKPzMpXMJjrJEVnH5r/alMqYKZEI9qupmeed60YQ
	MEqO6WBqoN79vPmAlWLhaIbYl0Z2eaatqifElu7GId2dic0ZiC7dVRNDTDJXCpi2hd/QmJnpvch
	151yQhYkTMmMXLvBgfOGmONiQzpR7KjxUYVShtGdQguAA2Xq9WDx50sIUrw/ue2wANBHaQRUq9X
	DZiQmjjWm76yQ90MlsKzw7l4t8Igjeok9fv6o6kNSZj6arvBs=
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190296637.69.1797398859723;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190278637.69.1797398859138;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:38 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 16 Dec 2026 13:27:18 +0800
Message-Id: <20261216052718.796129-8-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX9cJJg3Y12JlF
 UXWruVPjvE+CQii5XK4ORMdGFY2t3IlIilWujgDDIEAJdHuANWwSsqc/T7t8bbt6SlwAt/V/nqc
 tt6fnWhC+iyq1nDN9XSjAN4NRuuszkREqLkroVaMZqc0U4IBkjdqlDgz++Vs5/AiVeNqsf+vDdV
 Nf6o3LwaDJPtPIbLNJMuUkvkgp/iQYFud/rlzqZArjrGXIkFba8nT+66Rt0wYWO7vvUGKfMtF7X
 Bjjot9OlkzKEnziS3dgMDHxSiCciH5j5Fh8MlernlxIzwdZsNXna9cU+YSa8FViDot0Lz8ehy3Y
 /BoRrUuQf+rktdOveW++CgL/ph+wfch4sBolkFZugKa25s0d+jy2ReKm8cRWbhX+XC5GZmzsH7p
 9qlxi5f0AUnqVkclyrnrvEDcCOrk0yij1ojDCWvwv2wOMe2nZElVwNyz5Rd4fx+opzGBTz3Wc8h
 r0XNAGpyYsuBFDbvv5Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22214c cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXxcqETvKEo0Mk
 WJKVyf7+/GPT81g51IHwxS9IbWzBY8Q1TH0HKS6yjWGPvEUoG9Q21kLdpJJDVwHmNX0Kzr226Ds
 8XFkyrBNsSrqsAlOi6ScQth7bJ08K84=
X-Proofpoint-ORIG-GUID: fOFbtEvkHTSYJaJrtmGjFdLnpJzxKOGu
X-Proofpoint-GUID: fOFbtEvkHTSYJaJrtmGjFdLnpJzxKOGu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

ath11k already exposes a two-channel AP interface combination on
hardware supporting dual concurrent stations. Per-channel CAC filtering,
channel-context radar routing and one-DFS-AP validation allow one DFS AP
to coexist with an AP on a different non-DFS channel.

Advertise radar_detect_widths for this combination and set
radar_detect_chan_limit_override so cfg80211/mac80211 registration
validation accepts the explicit opt-in.

Reuse radar_detect_widths from the single-channel combination to keep
the advertised DFS widths consistent without maintaining separate masks.

This opt-in applies to variants with support_dual_stations enabled:
qca6390 hw2.0, wcn6855 hw2.0, wcn6855 hw2.1, qca2066 hw2.1, and
qca6698aq hw2.1.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 293f89e48e2a..7338fdc157dd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10566,6 +10566,14 @@ static int ath11k_mac_setup_iface_combinations(struct ath11k *ar)
 		combinations[1].beacon_int_min_gcd = 100;
 		combinations[1].max_interfaces = ab->hw_params.num_vdevs;
 		combinations[1].num_different_channels = 2;
+		combinations[1].radar_detect_widths = combinations[0].radar_detect_widths;
+		/*
+		 * Opt in to DFS-capable multi-channel ifcomb validation.
+		 * This combo supports one DFS AP + one non-DFS AP concurrency;
+		 * runtime CAC/radar enforcement handles the single-detector
+		 * limitation.
+		 */
+		combinations[1].radar_detect_chan_limit_override = true;
 	}
 
 	if (p2p) {
-- 
2.25.1

