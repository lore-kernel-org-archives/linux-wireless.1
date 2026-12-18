Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577150;
	b=FdB7gexRsdCKxLTrHrv2sRnZQwaO0Ikk0EM75GKkrhV4nF51Rjx0AG1Ying7u0sHv3rH
	 wsJG1gSgoIRRtbilqT86UEzLbJYo1ydxPyXMrUdF7YVLYi7ASgJTDXB2t/0Vsp5Eja8D7
	 sgxh+NttHYI1UEizKrOUus0RDRJdTI4E03VLlNzW6GoIwObd3JzwQPP1baClSYnwFyuqG
	 fEZd+DA4VzgiwGz8KAUPNBYXXTBb52v/GM8o26AUzMsa7tOB+wgmBgwohKESXVM5GqvdJ
	 DY+NtEHJ0Q65FXac6vsFokz1JxJXRelhccppFEIsd17hlmqqTPwmC5u/WUesGmHPELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=;
	b=D917sb2lqBxLmt+g0iQvrEmtVSDEkiVFqX16fgUl2o/LpBdi12wmBJwUB0IdkTz0OQDi
	 2BboDKuFtrV0kgi/7eUAGbwqWfTVeRveiL5xHwAKn0S9n9D/SJDz/PxpvWQ9kBkaUpUrJ
	 arxmkF9iB3aUwNQxphNmovIWR6I8ypBSdCv6Ttwhd69BAVmR7vcuKPzijNteFwsn1qzxz
	 ux/KdKP0eBvZEdCeVzwtU0jc2sARbTbX5vLA5fnAxusHPxTuh52ykuPJuTG8v1wDtqnAC
	 PSkls20q7++rw36R1cSq0YJD40oIWdPRRIFa6RdWkSigOUrtPnKslM1YlzwjyqX6YuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XTMv/6Gf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBAmjKMc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F9A606A685
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F9A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTMv/6Gf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBAmjKMc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bO8O2660925
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SQCAN/hB1j/
	9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=; b=XTMv/6Gf26OLER1gACX/TuyfuYk
	3zdhZPs3knRDEtDZrd39zgK7YLvDggroWULUY1F7iYkbM667lkNT0H41aQQ4bDYV
	9wFs9qU/1NPkkvFqZO8kq7jMEbAZSgwkO8tks1BB5Uh/Wrzzr72CCJ6UUAP6Qr0g
	4g9sdMWXMqrUi4CyrAvBdQd9rkFBi5djNMM2MgjgAE5g3TRyRWlIdQgO+Gj31vKl
	NZd1rbMifIWj0X+MW8dDgDnQbVJlDdLCtRd1Z0pCz48LKSNyP0azRNLGiuStzTOD
	cgBQAKJ7mAhr5S4CnjfGza9VLAJgytVDMZ6D9tVeU+REOxHuC50Auhx4kWQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312wum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1715552c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577146; x=1798181946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=;
        b=YBAmjKMc3kcmJ7C8PN/cPCPGDmVWPCvVdOtQywX2QicDQt1ftp1pemzuU1GXk3gpqJ
         ZKy38sT0LAhcJyYyzFhyDlZthOq7DUuicZGVFMCjZHfb4KIdy6RYwwmJqk+HRkT/jb31
         Zxgf3EaKTMhyeEpyH2UFmwNtprmNz8bRMZMCPWu9IkhvEL1r+emU5pHI9YISv/mw3ecB
         cTrgomlbQSnhjbKq29i7HdlBVD9qWqQjT2oSVO9svoBQuyNdneHzHXx6OTOkwX/1H3Mh
         5Gh/j5NZhdPmAuns09HIGSQfz91Nqt2RfVf79+FMfegaPatV198un0tb3kTFVCcrH0NA
         zJCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577146; x=1798181946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=;
        b=URVn9QCIz83g1acWUqo5BMAbTTSF5W/4O6SepzHuaWhquE9YEXwjk5DNngpRSZN1VZ
         Ir0vNcmLhjsZXJ9OnfTMFQTYnq/AUr/UJV0s7IpK9Vl1uZOnPHLj7iDcxJgbQ8GhWXXk
         RXM2Ffus4eA+9i8lNvhXa9+UQsLccQbf4+fvwwaB825Kd9B1YB92TwexoGJUqZffKyEo
         cHczItZUD8gnm7zb2Ej98uK3DPrFrsk690MbvfUIEYQI2pi7nbHCiLe2KcxMtTMo7Ddz
         jJCzwKxxt7r8UEqqwXTSW7pa0Dwdri5hCj2AGtfnn7B+pCgr5iKSFwahINXDkQOjUp4k
         UYYA==
X-Gm-Message-State: AB4q+uFa3tfN44NYIgRk+uBhXCBqfliyYKHWRGcqn/5zknhadodOEQT7
	qDsWWQGzPjKHQXVwCzstgmAVSDNt24ZUephdLdRdTQKiQ08ddYElWAZ3ypPgSTFgnqs3//ZvZD2
	YXBISJM2hlMPQbiVjTqeaF+hSaXP6E5Ps2Iwr2BXExTPfmp73d+Z5PHhf7g8xsN95AQh4VMSiHW
	I5VQ==
X-Gm-Gg: AZFdTZdmpbk1flG7Dbzq60EYnq/CoqdsOgQa+gsoKQGKLr7hoLCY5hY+QTRwM5GhKOi
	5XGHIUc82ETrtYC5hcVKKHj5tLzpVPEBQywMdr2cWm8n7KTxBXemFm0bSOAqadW4r27rSmGhFx0
	IhNf1j1GWZbUm3081nKNtfKBJa2s7mnsUUvDSVRGY4yv+kM4GIGtj7JbQjZSJ+t/TtX2puNEpWh
	fVkCMM2vQTHmsPfzgGzf93qEO9yGr1rH9msYL+I0MUAvTkCwK/yRmS9RovQglm5ON0iw1LHPwBO
	2D7HzQQ5i8CQCDf89zd3Uxp6AFogdC+JZy8rmnpbPc1Bsr/i266o7O1IJqd4uDjQowWWiWwfU2q
	Y3Ic59ny4gCWRhETbe4KUgNvBfZjMqKfStKgmtQ6uqV0VV0USt0lwJYqbUQps9yOsATk6WJH0yW
	zWh1bnBYdbn2Usgus2Id7PoJdLRReZ66aSqP4bxKyvcYYi9f4dVuV5psQJcBsQV17U0cwnOpyw2
	0+kjA==
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1be979380e0mr1112923c88.11.1797577145592;
        Thu, 17 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1be979380e0mr1112901c88.11.1797577145066;
        Thu, 17 Dec 2026 22:59:05 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:04 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 8/9] wifi: ath12k: align DP MLO initialization with hardware group startup
Date: Fri, 18 Dec 2026 12:28:19 +0530
Message-ID: <20261218065820.2192534-9-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX0n47iHE6sRgi
 qCmsPlbyYtrI4JCnTv9JU2enzNLNnbz4zt8s273sm1CTI2HzzNz9NRHBiFCezc0Ph629oeRUr3x
 Nx1tqCoK7H5R1/aoS6CPH3UpOnfr5ns=
X-Proofpoint-GUID: BkTF-L5P0dUhjE4Eavln1Egg4CA2SkDP
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24d9ba cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=KxSg6yJO7S2UR2O0JSYA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+IjNL8v1mqyE
 KnLga9yM/AeoCwZxROhkk7X3dMDIB/pB36zrguCFJU9sQd8L68PvZ6VSlAHu9l3ZzwF0ItkrQ8D
 e4wtZ4k5e9s4TleZORYAXZ1ppAuiOl0QIAFFcB8zTtD8t7TeBD1UEk/23davT0nBKlc9rikqkOm
 LSVhNjQlguWPkoAIG5p/+u5mDRtDYKZ+hiXjYCeME0Ci8fcWGwKkIXMN1Nau1HCw7W7rKdLsqW2
 1Vm738aw8Guln99AbtHMEtXcIkLwHVQf6sCNSoINl6a04r5FwzfZNRFxhMLzriM92gsCPPKhQ8B
 hPxTuwH9FufxY/oW4GK89EqHy9uherM+l4xG0RLCyz251BX2TpfqyYFrV9A/nBfxyEGC66mcv87
 dQvQzoZ71o+eKL8zDTPjrHBsT9fRvykKMk7VtDJhIOIiEp5dCM0KTOcQu+smjBp7j1m3mYmrRwZ
 uBz4mS/I2eA1Yp7GMqQ==
X-Proofpoint-ORIG-GUID: BkTF-L5P0dUhjE4Eavln1Egg4CA2SkDP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

DP MLO initialization runs inside MAC MLO setup, between the MAC MLO
setup and MLO-ready commands. This mixes stages that manage different
resources.

Move DP MLO initialization to hardware group startup, after MAC MLO
setup and MLO-ready, and before mac80211 registration. Firmware does
not require partner RX cookie-conversion mappings to be programmed
before MLO-ready.

Run DP MLO initialization during both initial startup and recovery
so partner cookie-conversion mappings are restored after the DP
tables are recreated.

Share CUMAC configuration and MAC MLO setup between initial startup and
recovery. Allocate MAC hardware only before first registration, and
unregister it before destruction if recovery setup fails.

If group startup fails, its caller stops every device and releases DP
resources during device teardown, including resources initialized by
earlier devices. Keep this existing cleanup path; architecture callbacks
must unwind their own partial allocations before returning an error.

Preserve the registration-state cleanup supplied by the MAC MLO and
CUMAC recovery fixes while sharing the startup error paths.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 74 +++++++++++++++++---------
 1 file changed, 48 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 3199f4be22f2..7546d7de5b1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1147,10 +1147,39 @@ int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag)
 	return 0;
 }
 
-static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
+static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 {
+	struct ath12k_base *partner_ab;
 	int ret, i;
 
+	if (!ag->mlo_capable)
+		return 0;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		partner_ab = ag->ab[i];
+
+		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(partner_ab));
+		if (ret) {
+			/*
+			 * No local rollback of earlier successful devices is needed:
+			 * the caller stops the entire group on startup failure and
+			 * releases their resources during device teardown.
+			 * Architecture callbacks must unwind their own partial
+			 * allocations before returning an error.
+			 */
+			ath12k_err(partner_ab, "DP MLO init failed for device %d: %d\n",
+				   i, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
+{
+	int ret;
+
 	if (!ag->mlo_capable)
 		return 0;
 
@@ -1158,12 +1187,6 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 	if (ret)
 		return ret;
 
-	for (i = 0; i < ag->num_devices; i++) {
-		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(ag->ab[i]));
-		if (ret)
-			goto err_mlo_teardown;
-	}
-
 	ret = ath12k_mac_mlo_ready(ag);
 	if (ret)
 		goto err_mlo_teardown;
@@ -1244,36 +1267,32 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 	lockdep_assert_held(&ag->mutex);
 
-	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
-		ret = ath12k_core_send_cumac_config(ag);
+	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_mac_allocate(ag);
 		if (WARN_ON(ret))
-			goto err_mac_unregister;
-
-		ret = ath12k_core_mlo_setup(ag);
-		if (WARN_ON(ret))
-			goto err_mac_unregister;
-		goto core_pdev_create;
+			return ret;
 	}
 
-	ret = ath12k_mac_allocate(ag);
-	if (WARN_ON(ret))
-		return ret;
-
 	ret = ath12k_core_send_cumac_config(ag);
 	if (WARN_ON(ret))
-		goto err_mac_destroy;
+		goto err_mac_unregister_destroy;
 
 	ret = ath12k_core_mlo_setup(ag);
 	if (WARN_ON(ret))
-		goto err_mac_destroy;
+		goto err_mac_unregister_destroy;
 
-	ret = ath12k_mac_register(ag);
+	ret = ath12k_core_dp_mlo_init(ag);
 	if (WARN_ON(ret))
-		goto err_mlo_teardown;
+		goto err_mac_unregister;
+
+	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_mac_register(ag);
+		if (WARN_ON(ret))
+			goto err_mlo_teardown;
+	}
 
 	set_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
 
-core_pdev_create:
 	for (i = 0; i < ag->num_devices; i++) {
 		ab = ag->ab[i];
 		if (!ab)
@@ -1292,14 +1311,17 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	ath12k_core_hw_group_stop(ag);
 	return ret;
 
+err_mac_unregister:
+	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
+		ath12k_mac_unregister(ag);
+
 err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
-err_mac_unregister:
+err_mac_unregister_destroy:
 	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
 		ath12k_mac_unregister(ag);
 
-err_mac_destroy:
 	ath12k_mac_destroy(ag);
 
 	return ret;
