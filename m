Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173443;
	b=fDYqcLqXMJ5NJFzclWDIL39ZPvJtxV8Oss0yz4MSSCxUliVkTW55LMiIULQ6N6w+pMkY
	 1kW4TyND93WmSsELh1E6IxjNQ4apKMT4Y7dYC3+DAsOkyOh0pGagT8mtAqQfXvphDU+mg
	 V6Po9rEZcbv/gkbqn+FQvjMjxZk6dN6B1caC1RRiazqeNHjPdYbhnt2BaeqqmETlfmXP8
	 gjZ3mrZncopKT77X8IlNkPB1pF4e7BM/l7iYZUh+x7aUmCCNd3aQCgWP8+/g85q+h/k4n
	 3s/9J8LILoKXKU3y/e2w7kTPpvqs/xPUBOBwlZJt6GI0Hj6MEl9KXXSDR20JD6DxMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
	b=XBgDHGjkJxmeoFdRknaZBhQUdS0//dATsZ/A/F4beBbIq2dDA3SOhZiWWfF4yNNvqGM+
	 HoOnS/jWVEGTK7M0r0H2sDxNT1qeoAC0LXWEm6cQtIAhXjwlNVyjL/VFtBSewCa50Ec3x
	 mSTVktj5fPntet0QmU6ZwFfc5V66OubllNYOOVW+wmuJ3BHIQK1ZeLq5nrVsBVDSHNeCK
	 bDXgbabBX1duMwrNTq/Ow0QsT3d64kCAfl7uE71rGb7S87GJpE28T6H1tN0EqiEa1Jb2Q
	 mBSlguags1rPXWvYr00yvf1UiJseYXF/nggo0guYHAMf7ma/I92Hphr2AmYcI+Z2DoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHLQTqNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/rde+Q0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5545A606A329
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5545A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHLQTqNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/rde+Q0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP411bX2452710
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rOn5RcDoPjz
	mdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=; b=aHLQTqNS+Jids82qSe8cYnZ3Q5F
	y5Yt6oSCxlgP0H0B6CaE4IsO/4Q7ZJB3wdHUgm1hCCzwmlp0PwBYcaHzM9QhdVxh
	qP0pPOwjJu/4RyxffmDjMFgC4q3IqH0VfhYGZ+Mw0IQEWBM75r4OJXnEg6Yo3dD7
	kXiYhdLnF/XmdKJpmoogVd0csKuzie/wAgtUTSNv/C9GHJFQg4+7n/6IQgLnRsQz
	muZFuJ3vPBkUnZ0NZw3p512C96GwyyTIAnVVdMIDDTZZ+f7tzkAR50SupD5mzjPe
	FPFVTLOpRFKbh1ktWhIoWwljwP0JJHP9A8l8MrtR4EvD9WmQWk+LgzynNXw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00wfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:21 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1644416a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173440; x=1798778240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=d/rde+Q07bLvqgHJb8vU0aqt8poPK3ESGGKaaoXXwXj6NdfbPprIN5EUWpeo0Vy5ZP
         W945pVIu8cL4oNMJeZB4Z+gDa5vw+syN4ry8tXYL+0pxKcRuqbyWK3aDBoF3TMYLtBgo
         SSKX1lKx6zJoVntQ7iG84X/VrP0P7XjVP8RZkai0EWy9YGvccrJzlgEkerCAJNlzyKCO
         1T4SKlTCnYsNbMkaJbjn3ex7TJ5xDd8aNJAyWA6oKgTNqgQnEp+g4JSQy5bL7ib1BU/F
         8ZDd2YNgKY+8oNT9sM8h+QYw1d+HycseWBGjCute6kk2sFymOZtrUfYyzSQUWTYHJqDy
         wXyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173440; x=1798778240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=vLXFnYBhTHdcTCHJ0FuuV6yGwv+7IK5r5ZLJ8zejPQEMeAne/qtQsG7f4qIU0he1jB
         WPfwxqa4ER4TlBLlBruSUIjwDflxwoM0Nz/admeShGyukKsh9UtH73EGOoCd9AO/kJhr
         ZcAUQOyPAK4F5f+uiyPHbFIJOTIb7V/w3fNc9yw93khBiMlZ5l8+gOwGXuhDotGWP5/O
         UCRZFgoOm3u9SX6PgdCoGmVqO55z5oCqXGpbTtV7JC3KbSet8sX+CNCh1XN/1+zRpQdG
         ENeBzNLYykMaSe+DahYQRkWcxH0Tdlbc03TXNyHLX4AHDWRbkkBFN7m5RFmOy5zLq4C0
         7OXQ==
X-Forwarded-Encrypted: i=1; AL+hErGlqQA+EBj/7maCWXdne1TF4Te7Gwc7EtcCd9EesvUtt9hTQ8JkyvB8N+rEVfqBXTv1XGYsGU0Ea7f+IK8qJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvXnZU0vNIQ4JQ8YRxuRdUQgWRJLz0Se++9a2a/qLAS0Bhg4Xu
	e/QXRNIEimGd/quE6Op+XnvjxCpfKjSc0gTCs43zNe0jCvcWdjZ/YFuR8FRRRORlHQXjojlc7Fo
	mE76gvGH4HgvI8XQ/3xzm8sqGaBJJWFpzYAz6V1keRGJ9kqLGMdp4Bt2wyiXrDFdI6FeoIg==
X-Gm-Gg: AZFdTZcAvWjKFmN0olkuOX3zQHWRpUcMEP4WSdCRqFkPIcE9gEO8CKXdKKrJPgxbhWg
	eMzQJtSF3Jhqo4uNeS57r5QpIXLLqlYRC23nAckFC/8OKNbhfE3aWK2V0PfVav9w9QXhk4YICSQ
	K4iJZ2NWD990HSWF08/e02hQE0pGvIHgLmmt1k4gt+rDPqtovSIhSHoyAxmu8O8Hl8dJQ1sRJbH
	E58c/kjnzwQwbChV8wGtpekccohV8LUZ4nZ3TIGa82Snxd2niQq6e1I6RPvvNcs5sw7qQcRKGRw
	9i0K/x1Fz7xVefw1VTn9OZaEuhPCHnxdABRmDpzbDAvmX0mUtTpInxhy/rZzNuXTbi6RpICRy3d
	9AEuX328dJaAr1Z0XqJMWr89GQm9QapomACUwPEun1szXG9dSB1sOmJRPUWzI/DrHSAP/LjjWGH
	BUgmdZgmzxB8Zz161uPy3QFDkonK4V/9pj3HESok9+Kw==
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376722637.11.1798173440284;
        Thu, 24 Dec 2026 20:37:20 -0800 (PST)
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376706637.11.1798173439814;
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Fri, 25 Dec 2026 12:37:01 +0800
Message-Id: <20261225043704.3915154-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXz1f+0zQR/1wE
 goMIP8zWrJzdZWMwlpUEOcDP8kJziOlTbCbFU+ujghpN/wSNGCO1xjuook+TwNOtnS5DDW/kg7r
 SScUpBd8Uuxf4hZRie+pOMcy/u4QlUxXHi74nb8VTxv9fmwhTV7D8UP4xC43J160Y99lP0YMThk
 Jf/cGLAFWii/4HAToAO92W3PRGr/uXiwz9EvWiwgkRk51xvhbEf52Ns5d0glszbAJddBvfogTPU
 ailesIZhxA9Ls3GwKgHWOuFxqyTOhw1kW8PrFJNgcvKFxW8dNHs57R3wBKwnpaDXnbufcha2kBi
 Vwt2s0GSdCSKngx00lPNOrM/wWgGr+1Afs32OUmqaA2D9eQJDd4Z+kO67lyqf3hvii/5HewVXx2
 puPNCFBaS9evpfbxoPCRSUeqSxt+LtCxQ89prDIfY3s6fqVFVfVdmeI7yMxUxH9nTI2zVcRCwDw
 Bk5964wFsHjymPnhUmg==
X-Proofpoint-GUID: jkyCaG9XuZ2H9aQ8PmJErYP_t9gre2Ri
X-Proofpoint-ORIG-GUID: jkyCaG9XuZ2H9aQ8PmJErYP_t9gre2Ri
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2df301 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX6VmlY3WYrmpc
 HVLbpa9jcQ0zwjDTpxdAfd3NRgYBhL2QSpZ1zz7Nb6t44bQVkhllcnIbCg1MasYWgwgirfH+pti
 Ku1Z9786A+TZL3Mqq4pi4fWgSTFJqnM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b018a2c8da36..69d0d147f20b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -954,12 +954,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1

