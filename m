Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448761;
	b=ba9DBGEyjKpW4xnCVNCrPDIvI8Vvgx/pF4bH9thcXvN7yMxXMP3TXEzK1Ek2s14lEnxY
	 sLvBueK6pnITdl9kEF2ewHPzBTsRfYNG3iEB5wf7ADmW7BaR5FEybsPoIJZmvUTq9OlZQ
	 ajFh7nv76yhSSa+6aFpHwTvqW/u12WkmAYPJoDlZNADKp3V0lb1DwxoL3h5KWI5DcOQXy
	 Nt9mnxfd2Rlh4vB8uCZ2tebzZ2d6g1S349rk0ZYgFfbNVlYRKhza/ENrH99tVJRotmhaK
	 BU0FtV0f5UBD5/fNQfg4bUU2E3FhGkCH86Y415tdzXizPH856AwdbueasiWrWgKKqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=;
	b=2tTStkG0e0X+u+sidQ4pORHJr6g9GxUff4PIyBt4xO/LcxYz4o9uQzP6OH154xyO2Yin
	 bkUbW0IM8UEIXcbOD+ovASpDmX1OcpNEaLrz3UW01jIbml9cSIIuG1pb1XdW1H1cMT04s
	 CJ9PE/irVk10ZvDXODKiCsU21FhVeP1jmsXqdm0jwlSU1hrd5d9iYtfo7TDqQeBnuB4Ly
	 +2UHuBLLg2dPg8Mx2uYmhpOKf27FBgxeBYMESyaCQ/imkMpZqfYZVrQsc4pmxcul/4/Fw
	 /wUUhZKnYkW0BvZEQeQ6gFGgAvOGkO7uUsGjhpnFpOZWgCvE6gGGiUDmVNov1+NtZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okGgxTdT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kn9JKB9K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DF3606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okGgxTdT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kn9JKB9K
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPoC831956
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Sldnzx4NZMb
	D8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=; b=okGgxTdT1pnA32absycr+02HFt1
	pKGWuv2wZm5JXMN7tYJsgw2EWFtZeP24tYwQxE9ligpXh5yDhqwAkFaWbHuZ48j6
	80QtMV7DwA5tll5EVtd0xsDcM98A15muuVibdackZZDqe3na+oZ1LJjup2/7yRcC
	7Trltel3pqHJO9LV2WrqyDOKxZlxS2l7Uh4nPGhn/sUf2aMW2iV4C88akcuj96ne
	0ZnzIJrhV9T+GaAF75yucFY+/q1+56Re4fam6w1R5nAuOvBhrAegkpIcSNHonZmg
	BCZ1VkOKXKsXe/SErplwRWcQF/Tp3XibUqFSDlAia+bR6usDORdqsCRMcmw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0jg09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so3774915ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448759; x=1798053559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=;
        b=kn9JKB9K7bfTRIzYAbu17PQilCBH3rHArfrbRMw/fAzNJUluwtg6Z0mocpGB6kon9R
         DeK8HJ+1n0LcnvKxvcduX08a5iBNZmSaQSXlNOQEhtb8FbKuZ5O1w5+DF1IyavqRakku
         p1otj0hrLANdrH9lv3CO/OyXRRhyxNOcCu3mLDZhelPM/FLnZ4iuTsKMfWvH15DTuJTn
         Sr7iA0L3aU5r0TjnhIfJ4Nv/QpaoPJ9ExXKwJH7JJvR/YOMKeIcF7zB2FvLjHQhDqcG2
         78whLu5wzZxqGyrg61vrk5gOP/Lug5HozDK2rcxDQmNAvaGksS+FdWP8aBAcu09U7jFc
         Tq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448759; x=1798053559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sldnzx4NZMbD8/ErdlwZQ/L7AcmvGopFE/ZcMrHBbDk=;
        b=cbTrXQqrhVTs2Yfa3HCJM876IR+Gduqn4XbqEd64NODmuusrmuTWhV3m3T5uMbkd9J
         sj13TIkuIEO8cEuywyV13HtQtCvpsRSCqUwtQAOA0KdxSHPiBW203S9TXA0coWwpHKJq
         JsspLhDwvx5etVLXEKhZw3tTBiqknU2wL14sSTw4VGrW4SUsjkOJ/deeVRkRF0GRMVkR
         b2dMNAQSX2Y0myXomeRQgHe2jmdPnH7EQo/9k5rNCKGRR0o6zKCAdydYjP1bGoilf+xk
         z4DIl4+prjbIuU4AxejyN7z78C5tJxsGffbURk9GyxnC7LTsZ2l/8p/kYBAKpFnvW68o
         /J1A==
X-Gm-Message-State: AB4q+uG60fu5osr6Gt3Xd5Ly8nHx2TacNLxQAHPTLCehGyozQOtQ5WPC
	SE1sticrOw9kFsjTY2YbxomT5fgWOJC/nOYtqloiiIItHzFvy52UxDh5r99z48RaRrCeMPqGNwu
	lawAQ2r6VQElW1+XhNxf07LraB2FisxZ8yH+Pa+DiofUTi/RKEtjikxcW9Jiu69oJB95SMgY4IB
	jKbA==
X-Gm-Gg: AZFdTZf5FI8hKtlFaIYrAL4ik/ZwxBTvVzRFm+Oz9xMTcb4nRB6nn8SbpxNICfEF7F/
	RQlAq8mlPEeE3QstmT0/YcGm7NjnLIdynP6VGI8zIMx0MaPFEZ1sp+C7qR+sN20z3ztjh32vEww
	spWwhG1nhwnVlU7+rWXuZyhQbGroEvXiXf8Ej0/z8upJKcRfwISKttJqAFiPOSZyQm/mmdEk1BF
	7UF1kCXNZYXufz5zhDAg0lmWrx3dzK80ApehRTHZqogPh+4ndXRCw8A+xQiG3XJpdmM5bGIv++O
	Gv68eMqtzcGEGqh4GRhQX1KRNLgrn+fUJ49KQto/lBNg2z6RfmeeRSPGzAb+dVMc0A2v0aA5ZEr
	9Fe2HcTTQWNcAC09BtpVLBNUz45U7Sf+Hc4y0l1ISqrMJWIMH9Kb7drPbFbPCFXjby12HqBrLEh
	eS58To5FmxBuL5SIJzL5mKmgwY/KZ+6Xm7/DYt74wquY7tkF86ZBbbuB2YH+IcG7SXKMSOAJ3GG
	LyZ
X-Received: by 2002:a17:902:e74e:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f53b353e7amr7749595ad.9.1797448759187;
        Wed, 16 Dec 2026 11:19:19 -0800 (PST)
X-Received: by 2002:a17:902:e74e:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f53b353e7amr7749485ad.9.1797448758671;
        Wed, 16 Dec 2026 11:19:18 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:18 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 2/2] wifi: ath12k: clear group registration state on MLO setup failure
Date: Thu, 17 Dec 2026 00:48:58 +0530
Message-ID: <20261216191858.3801329-3-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Yb5Tg8Pa_UMmFOZ_ZSjgNuGKCBPp9VQP
X-Proofpoint-GUID: Yb5Tg8Pa_UMmFOZ_ZSjgNuGKCBPp9VQP
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22e438 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=flUWxrl_P6eLalRZYOIA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXwfZVv+86FUtX
 PXD/UoTahSoJh4DT+aXc0A+1Puf0pOfq3qMAlOFsE+IoCizLTU6O2v9uYBrSKIyXvCK8JXyu+7r
 SUtC960bve2q84frQcv8uzA0a+qpBCU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXxAXoNKmrR4QM
 WDNP9TO22V5+VC+r1W6A5WO4ws2re+e/fPIIgTmfTsBZi9DzyRIhSXNAzChMj0MuCfYLCT+XXNU
 yez+RoL953o9BSlfPU3OZVpRgp1jYtPq74H8qQzpCRnm1Xfb54D2bL/UexEY4LbbLA1Bm+UGRCi
 uVpVKkP5TFFyCKR1xz4AZdqgwUuzWrSMMspC207/61mE1c7r19x3w+iVVHq0aNqKCcXkRIz50FZ
 QiRFLfxylKIpFZfIoh1H+25oh6KQYxhY7MhRax9lH0W3pLglTMKAOhBXASkWIdSti4bExhdxJ+D
 zNXpXrMbnb3W9j3RTpaiayXXJuiFI3Es3zKLDVk6YrT1qrT2FpLOevbBmQGDHWLRVTN2v0sdRqG
 lPYFuXi10xZ5dxlglzgQF9Y/cR9xXA2cxcbR3vq+m3e7T+HxCl6iBnWPNat290Umj2osbA9p8z9
 HAGymGq2AW2mOWvdwew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

During recovery, ath12k_core_hw_group_start() reuses the registered MAC
hardware. If MAC MLO setup fails, it unregisters and destroys the MAC
hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. The flag then
describes hardware that has already been destroyed, so later group
startup can incorrectly skip MAC allocation and registration.

Clear the registration flag before unregistering the MAC hardware on
MLO setup failure. Preserve the original setup error and the existing
destruction path.

Leave the CUMAC configuration failure path for a separate change so
this fix can be backported without requiring the Wi-Fi 8 CUMAC support.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: f33a8e418268 ("wifi: ath12k: Set up MLO after SSR")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c..291c2be0c8a7 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1261,6 +1261,7 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 		ret = ath12k_core_mlo_setup(ag);
 		if (WARN_ON(ret)) {
+			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
 			ath12k_mac_unregister(ag);
 			goto err_mac_destroy;
 		}
