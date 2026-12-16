Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398850;
	b=TQ4XZr/sk4J/gu+PgT/SkEknQvwtAoGjSnz5dFge0OZwwc90REAPyEqmNHtbGM7PsoYk
	 LVo0vRQf3Gu1tiFaOKGiHtSvXQZxeQO1XvtVFfAfNGuy2bKhvmqs+LE4ZCLcIr5yNc31T
	 glV3uSeihyRKWQuGkfKJ86KzH4g/Ym7JrqNu03vF4XMSIOLySrRnp9Tfy00h/BcDIPWFS
	 5CLP5HiTn/OU/E+LJN1s3b0/uWDBTRJL3ni/1qIdCIJMlVmtm1xsGG9CKOv6BPrd4ldll
	 MVj8LsLAdmuwFIXh/Q+H6J7MlFsc6WejNgJulo5nyp4PFngjPRVZoX79fLGgqGXH8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
	b=dhlHOWepwyHJjMfZ/1qUwZ0FczIuytdqVjlPeOhSre0c1uJ6XSPA0+KjEOVs1vg9E653
	 ZgiQxenq4EDL3wvAfeNxB1OAl3OrKkqYvJf0opQ2WNcFPX3MBQSNdJQIIaPXO4SL72cmU
	 3q42SZFSJG7ZOCzl6V/Q0ZcoR4ITRRls5OZatM9MFxYOXEcBgbxDFowoOl+56OPlfj+OP
	 NUeC42WhOxqgfi4Ed+7kn1soXE5Bv5gXeW+M4YYQUvR/rlPGHdx8qRZAK3Mqi337crGwW
	 owh8Zq7ZYjQlP7wXfKGZlm1oqz//+yU5ghr1ks8sLL3LV4JaBhb/zJh/fEae/GaWJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PdDo/1Me";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtQmFiBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7C7606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PdDo/1Me;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtQmFiBe
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U0x41861654
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/xjY+RSOGr
	8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=; b=PdDo/1MeYbxNDq9Z//HQE06fd4r
	5qDb5snzqJsnBm2z1LcFf1mjYG77PiC4WPoGBqog3kEu+muSgj91QnPSZlHZJtnq
	gAD57jjcHXMIdE+Tw9pM4cMcw59NmLLOU0DShmFsMSWgZBgi0oeQt9jcUci6Smhc
	NO3VVjd80E3NIh8ZbMpctFSzMOFLLiWCZdI1TaLQYvuhiljKGVScEfdLrGBSECxv
	/WpNCYs7zJD/tAAz9/kwrbCw5WyZ59eWLDcsCandiBuKshitxnrprTtj3nYT3qsA
	aaoEDWEs1STfKBZ4oo3/aqp0N/+IVOvoxVOVTL5PqKEGbVcKgljEtPe0qbw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0x6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:29 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1536202a91.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398848; x=1798003648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=WtQmFiBefjHT0VjihmO2iecxFqWIicQH4mBuU1UorT1NOWjyLggTdGp7bmMomSsvM7
         NxKJPE6vnmEJf/rdsqlVDKg03pv6nHYpbCDbIxBG+bPeU1GuzGYkr0Q51t6imSHm48zL
         GU4zo+qZAT6HWLqkqd6EswMXIbKUgw7BoCYUeI2l4qOPPB2J+9vXOI0JiPGLZ51SWXcr
         9qvohg2CwVB/LctvRLsrS3FLjtsz8I3xBIwb5LfKkUg7l0InYteZ+q73g5UbIcf/EOk+
         vdt2F8enizXDZsEAKweiADXW7bcOUBxiugw1UKPrjQi84Cw5hJRoSFG7mP6iPxFjmEnw
         7vMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398848; x=1798003648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/xjY+RSOGr8oW2PwpuQ5SI8xfgQ9GViIgWBddIpsuE=;
        b=tW5KTgII2e7TlIoi1UoPReVyT+8jBGFSZmKJDoBn0jXvF36GWz5n6Q+1Z4kewOGnKm
         vTrBQK/xxh8lF5vasTa87PfcA/AZjCFo4GVK1/stfcG0H5bI+zROwol3Z5x2dAB9HwRv
         TqTfjvePNoPd3qNUypYNlTws2YsWf6pgxuZgKoNZhwT2IgJeHX8e1EKa247cyYUYxs7t
         QdBzGvZ2LJv/4N5J1CNg5mL2REHXtk39QWkAnVjLQGwx/AKjSjHBKuQmiJ2u/hdONvIH
         Wnq3Zt305JYaOr62x8OaK+ddWEO4sVbIeBcb72CazGriXZcg6SKfiLU4TTGO9J03GTVy
         oHQQ==
X-Gm-Message-State: AB4q+uH2TdqEJayS7PfTGoXohQGjGV3jBw9B55GZz+sm89pdR0EEVg0C
	QRuGvZP6aDU8ErUAi/HozypCnfkcj3fMLCdwqNcIilreVMwybZw5cAYBYDsEgG/OYU+VDjyBZCO
	WEx0iLk5krUMDimjh1oagWTtpo2FGHHsXjyord97uK9TpGjaBX0dCh5rEyPQVg1KgxFWuEQ==
X-Gm-Gg: AZFdTZco6NUc/sZF4+Ehx8nfUENnZj2uu0ze2mdrZUeEbIy9YvtMbfHFEbWrHaCKoOR
	WiYXA2zNpn4Z9e19+L9DVdVZeUERzZtHUuJegUXritiH2ITs+2U+bqFAtyNItrEO+6xzBXW68wM
	225Dt/XxwfRtW67lqScYb+82yPymrp3DLGHn4w89rlg4hPYrsdDiDH48iygJnD3TCfOnuLMCepk
	Qs64ns3It2PIZRIAj0zpggPMJMhdDSuToizbgHNhzR+rwTlQ78YAhHgLiV6OfV7j7fhGAzS/Ryi
	Uz8Oxnvl7okcNAmiQUVfZ0zLnYPY1erVYXf0vGHizO3ABDeF8CfrPsKFDmCUcdQqR5NT4q4eH8J
	HK5OtQoueLWpviY9G0J+wT35zGFDcsgWb6LZz6LX3oJP7xWGbeD86VI1/kuXfIypOYTBIh1IeTs
	oqdCbTSA2OwVkrhUqC24rN3X4xn0swGmHtJ9MHKe5DaCImqR0=
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852393a91.48.1797398848140;
        Tue, 15 Dec 2026 21:27:28 -0800 (PST)
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr852367a91.48.1797398847440;
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] wifi: mac80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 16 Dec 2026 13:27:13 +0800
Message-Id: <20261216052718.796129-3-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b222141 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=wOVc4LG05g-LnUb9HfUA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: fg6tes-NzFxeHqciYp2u75TawPqOX-Aj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX7XD4QwGfFABU
 AXlW0vbz3M8IJZjUP2xAfBjfVvIOw+WLBmSYW0padUiEV9+RS00CBopzBfCrzycRyuwAZjPS8u0
 yFF4T9lUqfT0SRyNwCFDdCUbpPgs3quUT22mUPcQYFQgfVpPMG2NMheBp7skBcveHsNpF9RbFp4
 Ax0IPmY1HnbuLaLH1iox+qCLyTfKWTesJ/PEaGEacmVt2GDbG0mTS0wvNi31Ilot9yppuxNNd39
 5O5wISaBNZmOqaW8OuhFvRBUfURs3MegYK164u3lLFo47ekbAE70l8sv9sg5/mYHBHYJ8apVq6u
 5DB2xKSwQ8hP7vdB7fk+XrLVjY/dLJCsAWtKVxG5SAjd+S13we9TIknBAWbtHlL4sOVZMi6zP7v
 XFATm32/Vf8l5iGPlOGNmEW88IqYAQsX19C+dPtinclVdp945ikdSbLEE9ISHTfbSQ8x2pQ4Oo0
 i8H28Su/Pk6m3T5x6Dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX3nqnFPTVaTnF
 leRH00AaBZk/zKhUQ9rOK1F/5xdMJoRE1mtAYnzev88Z892Ws/H/9Bu2gGHt+cdE2udwwTvZtmB
 02nJSax+ljUywEN6y05vqn3w2GNbJBM=
X-Proofpoint-ORIG-GUID: fg6tes-NzFxeHqciYp2u75TawPqOX-Aj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

ieee80211_ifcomb_check() unconditionally rejects combinations with both
radar_detect_widths and num_different_channels > 1, even when the driver
sets radar_detect_chan_limit_override. This prevents mac80211 drivers
from using the explicit DFS multi-channel opt-in.

Treat radar_detect_chan_limit_override as an opt-in gate in
ieee80211_ifcomb_check() so that drivers providing channel-scoped DFS
handling can register DFS-capable multi-channel combinations. Keep
rejecting such combinations when the driver has not opted in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 net/mac80211/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index dd00f126f037..10e1b210b3a2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1113,9 +1113,13 @@ ieee80211_ifcomb_check(const struct ieee80211_iface_combination *c, int n_comb)
 	int i, j;
 
 	for (i = 0; i < n_comb; i++, c++) {
-		/* DFS is not supported with multi-channel combinations yet */
+		/*
+		 * Allow DFS-capable multi-channel combinations only with
+		 * explicit opt-in.
+		 */
 		if (c->radar_detect_widths &&
-		    c->num_different_channels > 1)
+		    c->num_different_channels > 1 &&
+		    !c->radar_detect_chan_limit_override)
 			return false;
 
 		/* mac80211 doesn't support more than one IBSS interface */
-- 
2.25.1

