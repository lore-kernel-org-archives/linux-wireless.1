Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009430;
	b=BKqbEuxC/5W9iKPA7eIGXZcGtsZfRs1qJSwdSom97DyNf9QtlGBVrET0CaUVt3b85qek
	 1nQAL+Urfrq/fonPJLoqQNaOIwyg8VshyB3UBzkSsw9g5cGVMcn2g0lJH52b3lXUNKLR4
	 yj9BLW9Cic9SxWu6o5+TlPqE1wTZtHk9j9WJazI7TWA20jr3bShVqota7vmcc0odbHqoR
	 qnCaML3JLVoMV/RqtRQvTUYDfzfBR5cc3hGqAW226ASbWRdd1NYLmkZahVNFFpkqBFHjU
	 vkYsZy98eFP5YGl1XyFHU591JIdhTQ891+tGKV3opxGggx+gmJ9iDnrycdbH0naneiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
	b=tam3GWO/Y1MMVE4Z9Lh6iy7JLhNID5sSf3w9XJhATucxK62SpOdpQ9pNkFxcXvneb9xr
	 Y8r00jooykuffkt0qb/+6XBJ3Vr1q9KOpwlpVeLcKwlXTjXLY8WJAJ+Vcs4MOn90lfZ0g
	 R7eQegO8q6YhT3kmwndDWsTL0cB5wMqIipVoRl7XeaDZjzrcTVqXrkcHLwRlqVc9yiZDG
	 2dPPmt5YPU6CT3/t4aTzH/lMu6dlYFFPmjp8Czyy6wH0VfVY3e1jvPEAcFrEUeZei3rxU
	 UFH9AoFQilec/UZWmdnqvMzl7yLX07WSVo+6NOQoHYNNh3L7Ox8qhvJw3nOjFEXvUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFeALfdG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKX0hV1Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2267606A683
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2267606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFeALfdG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKX0hV1Y
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN646M3778925
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=e0TP6lXDZ4p
	rYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=; b=CFeALfdGgXTQnkcoTAzIFs2S021
	zTwErLAyjQ3b9ODDjF2jtV+EQSOQ85wmRtuclNrlWpgH0Fycz0lDq4ziaHlZ11dN
	sedxAdtOxUSH8pRdXNO1QBBMzHLor+P2B/+4xD5XoRZSDbNFuc2n6Lm43oH8HhAi
	Y0EXz+EDBuYbWGInB8s70CKDuTU0Dffca7qaY0Ws2UA75NIpsvfCGTz/nUGGLQ8Q
	pjDJZuhO7k/andHt0zRkf3gkZaZI5Kqokh8l/jfwa/6n8T3Bh+ZVuY6nlhZIz4h1
	5dzXEYmeLW37ga7fm/fe411pLUoOVNL++q1RXwlP4MZ71V+PK1CZpoHP42g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1r6bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:47 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so16986755ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009427; x=1798614227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=UKX0hV1YrlRRhW/SpixJ5wLVXtydqpONukMLWfjxYU4RX8S82q0QDNr+AWvt9uV5T3
         2Eh44HscLsLmXdlqu17Q3G6u8LDXf9g+3zsQx+IcUHaHMuWOVGngP4eVkrFhiGS4JZjL
         cEtZBQb/ccJ01KAIRnGrGjQ+tHDjztqy61LDR3MHn14rJmNIXpIQXgOsjmsE25SsiMpY
         cTOOxMvbUYZ/iqP71n4b75fOh5IKhOjMvYPCCrsnVgBf8vdtCb9sCQbOBlH7464v81O+
         6IzMlPcIztzmMvnXkhg0PP1V/N09CX9HlZWT7u14HS0Is+/hkclBpqk3ToQ7tAYiIePx
         EnsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009427; x=1798614227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=jrfFMJAALfX/t68VbHTMljQEYo1e8yifmhy0PHtnK1bc/xy5vLgDuHy+3bTqgRAFzj
         OTZZ0f9WKGFdPn93eg+HsF41pAE5EEWAgkWVnZFj7EeIPJ50+uZQ6wTrzX748Ov2aSDA
         qc4nsuIn/pE/PrvT3f2Y5nxTR6r7kiU4v0yHbmvjTFgn5H3H5j0+NHhB5cM6xCi2swtG
         P9OOMy0Ha+NrO4FkH+1/s1LabT5NepPPG01i9mDUWGF8yzr7vhIWBbDJLArWmCGhKZqa
         E0Mah/JZGZjBEsCakXk/WheSLXKP9vw2uLn74ogmT5EydkRwQilS+JP3AKN7NJIqTdXR
         d/xQ==
X-Gm-Message-State: AB4q+uFoM4TkAOolmPYPn+6qo5ibpbX1GQUQMRXv1dPyu3//gj0GLyAe
	i5V6Umw4jDRqIPrVAWczDrlDU54SPIvE84rY9sFVTh5+RdKXcEKX3D+KfPyQa7aKm1mIP4N0Ztk
	dJ+7Fi1ctrhD5gXvVmA0ZFfkh9MIHrho95i+1Ndt9xV7+MqvSLChZ5fKNshHVx2SNkelE/w==
X-Gm-Gg: AZFdTZdam0Y9JF3Eb4lwvLSkFPJhOnM+MB6QbgE54t81hfv8PBegVU98E/2HSIqw+Rc
	6fMJfhIe14NHzhn3+YJEfIQcRpH88QiId7n8R6dzZPpsZzQnRYT1QetheNNaKNugkJk/IhpwOxg
	mhSS4bfaZMAGrcxW4Qo6ETPhHxspni2tTYTAzvAWuQRYK0n9KKDcXv9ZS5zFVV4SuwkYmylGwWu
	1nekuOmsLHpaZjbpyyrlHKzHL7RBBo8JGC8Uz2vLt5g3/0PlEC+rgG56N30xmmInEz+ZCs0kDEP
	MOYT33ejeeX6s1nCuUmxGk9WcwUfFDdMVX6cDHw0JL2wqQ/ieJQdfiZkwYgnVc01ggFCL9NDJjo
	uEkxiMeyPAaVKnBPi0JzKqBrVzH22PR5StUA0zVtRt1JJd6YlVE1rUfvT4xHoGP5bBhJiOE7n/p
	dpNs+nwfM3Rojw7oCZH42NDVAk5BaKXhyzZ+6glRGRtrZcpSE=
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982525ad.27.1798009426522;
        Tue, 22 Dec 2026 23:03:46 -0800 (PST)
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982285ad.27.1798009425954;
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:33 +0800
Message-Id: <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 7xSkImWmeJ-YH9tEOtlj89lDBAPBkk0o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXwfV4q0JoYIMM
 bVjC/ibR8v5R5eI3KG7fGEOexhP/dIRkwaoK6ItROgqppu/BOZDocycVj4h9mewqrJ1rcVYDNdS
 rOdpg62/pbS/GjAK9GJB9QXsmp2hbbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX2z4uNHniGcKS
 gX2iWLOJRHLgRXBlUJWJYeNbiqlysyftg2uWjge1Ze9mGp9uqXHfe7TJxV3Qcs/34mMbUkJfCuk
 FUIIq5auTP5kdSsQeTZlBhprby/MmO8L8O19wskTeaWS7c/krIE6kfeCK6JfJx6vbN+feyzzmMB
 wfyWBLF15aQ6oC59JUyl+a7ToA3xqCWQ9Dpc5ZO/6E7QknsrBV+Sb6CgIcB+quGva2PXcwRDniJ
 3aDVys14vtNhgq6x6dOa8k4dbm747pH4sMYo/rYAd/o00ezm7jpnQHnRAJj90NgfYcgom+DXGoY
 asAMYGQFni9INFOMvZQrUd08x3U9prVpTUbnGoJOzXCCaGHzqSEy2yBJU1iJ0u3BFcjYDIxA12I
 /s5uRGHO3FHwYfczWnRAlRdFRRH3sZCJVxHFXSzB92WgKoQMlDZxvg28PfXRQq8ghblOcW9G3+3
 8WQusjQ3zK+ukCRxgPg==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b7253 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=8o6kGE-dFhJBEltvZYcA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 7xSkImWmeJ-YH9tEOtlj89lDBAPBkk0o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025

wiphy_verify_iface_combinations() unconditionally rejects combinations
that advertise radar_detect_widths with num_different_channels > 1,
even when a driver intentionally supports multi-channel operation
involving DFS (for example, DFS + non-DFS AP). This blocks
registration of such combinations.

Add radar_detect_chan_limit_override to struct
ieee80211_iface_combination. Require it as an explicit opt-in before
allowing combinations with radar_detect_widths and
num_different_channels > 1 through registration validation, keeping
strict-by-default behavior for drivers that do not opt in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 include/net/cfg80211.h |  8 ++++++++
 net/wireless/core.c    | 10 ++++++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 46ba0fb27b14..1a699df71381 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5940,6 +5940,14 @@ struct ieee80211_iface_combination {
 	 */
 	u8 radar_detect_regions;
 
+	/**
+	 * @radar_detect_chan_limit_override:
+	 * skip the default validation that DFS-capable combinations are
+	 * limited to one channel. This does not imply concurrent radar
+	 * detection on multiple channels.
+	 */
+	bool radar_detect_chan_limit_override;
+
 	/**
 	 * @beacon_int_min_gcd:
 	 * This interface combination supports different beacon intervals.
diff --git a/net/wireless/core.c b/net/wireless/core.c
index f4153c249599..21213c3d2c6e 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -779,13 +779,15 @@ int wiphy_verify_iface_combinations(struct wiphy *wiphy,
 		if (WARN_ON(!c->num_different_channels))
 			return -EINVAL;
 
-		/* DFS only works on one channel. Avoid this check
-		 * for multi-radio global combination, since it hold
-		 * the capabilities of all radio combinations.
+		/*
+		 * DFS only works on one channel unless explicitly supported.
+		 * Avoid this check for multi-radio global combination, since it
+		 * holds the capabilities of all radio combinations.
 		 */
 		if (!combined_radio &&
 		    WARN_ON(c->radar_detect_widths &&
-			    c->num_different_channels > 1))
+			    c->num_different_channels > 1 &&
+			    !c->radar_detect_chan_limit_override))
 			return -EINVAL;
 
 		if (WARN_ON(!c->n_limits))
-- 
2.25.1

