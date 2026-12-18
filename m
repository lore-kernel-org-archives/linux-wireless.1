Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593965;
	b=1giZW4vmLa4TRengpzBDAdTevbhBEdZXyb648oZQYdtkfPx4xyFXAzmkP8w1tN6wku9h
	 iUBnhFG//YYdsRHPvCvXwlWuu3xKU5fsiQgn03pZgq9bPhWVxubsm+sI+x+ulZPizYQL9
	 Y71kGs4Gx9EpC4Ir9Z7qmoW7tK/Iq/x6s5pl8mErv+CHKs6b/dLCkhADMVcgHBlgTtZeb
	 iAUf1mYMN1wNHYYbXmt/sFV2I74c5qCX3ZpbFENKKEAIjuBcUuy6Z8ycG+ZkeeIyZhXLP
	 R+BbpoJk/ua+32AnUgbWFv7TKc6gEZebSwfQehHddZi7qKF9Rfri74Rk1FCG56oCjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=;
	b=OgP3gEDWOORrUMZZDcHNNEpTVE7E7V/YQgukBHxxopdJE6dV7BITPk7lgNSsaVmMB/pO
	 Zab9vvjbtNMn2CAWGRvE/Q5Ls2MvptxxkFGyB7hWQdcO7AyNnYTpJE3ouuNHY+UH8xM2O
	 jh6RUIPQvahjTWgxexwf6zvoLkLE26s8DD+A45Rp3z015EZ8hQPrJuMIsT89tKf6dEhYP
	 vVgQz3cx3Np5rZJyFwK8UeNjnR5iKeUvXwTA3B7CB60of92ExD3GqlTCBA9qQ/tXHBAS5
	 1Atsgn2Y8xMFjdBJXo43NJd/jH3t7IsZ+oAFnOqXHGIJ5foKmdxmhW+AZHenqDzrm4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ljyswf4r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VjtHkg8I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B830606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B830606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ljyswf4r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VjtHkg8I
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6RW923386
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2UfR5SoVynx
	bL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=; b=Ljyswf4rZBUnHrGrGwikVSuDDWB
	tr1zOie92CmLqyg+syT9MI5kHSmzCiFMf3D81RUkROQW37MSrCnoo94+COwk0UMh
	IbGglQYee8tdZBfEwr3Nck9HDIelVPXJftnlRbwmzqWQQHTLj7CsWNT+kNcbgea2
	GJyRbj6LkjKOwQG040HULZ0nDvP5ZmMp8qqdqnp1AX7pG43zP95kmkhp5ZHwu1X4
	Oo3JyilDHKujEFBAaVd9dTffRFRQtUu1O0BTFMQpnx5ExMbTIiD2XRRFGQNaiY32
	PAYyPn9Tl4uwTaMf9n37cENt6HCMoqPhrM5D7gCUSlpkbEEERCFGDyDF/5Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hudc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2147026eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593964; x=1798198764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=;
        b=VjtHkg8I3vYK7hcDdBovSXwY4bKT2sLiovyLZbhRnNCxdxllQPIhrwCmTqxw8m6V85
         +qZG+UX1tehXy+1NeTCBqG75fP2Y+l/nv/pltq4BzBnEf4e3i4kEpJ/XFpVFeqFyh8mT
         e9VMZGE2+yu2O+jQ7tcdrtQZZFebeFgokIlgu0xbvyVIRCT62K4hSocMiN8PYifwlW5+
         DJHbEyO9itfYRnp6rRje9zD9rSXgaxWHpdj8rlnw+5XKQTitnnDoXFuLbulXWbNEmlZH
         ka37jEOSJp+1slCOhptEJzaOmcWKaIE2FsAp+a6NQx4L0XUZHmX7fMv+b4V+/TA81ZtH
         cXaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593964; x=1798198764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=;
        b=YnlGrocfCuyJYCUBT/NXfUmouiQsnUY5AdmwxWrb2HJxYU+JipdwX403+467xaNzQb
         c0ELX+uQ9TUVeEyvV9t2/mT5iT8f0SbNn/YYYJVNKh2feXAxUyekwx726eNLJ8eVKODI
         iZlA83xz5mASbpSgtEqqlMPm9IAj4nDVkqMwG6U7kF1EJTpjoF7b62H3A/WpDZJW/JXu
         4tkpKwtsTpiQawG/bvIz990XcjOHnacMrG5JRChDCZxY2S09GYinAofcLxwvLQ3FYCqZ
         Kq3i4wLY6rAiWcBrn7bI6i5UrAk2zuoeEKb7cHqxSRue6rcbOAmEG8giGU6YAf5IKiRQ
         JANg==
X-Gm-Message-State: AB4q+uHXa7ddghRKG45yd+ZyFllsZHQlyinkW2LWEXE0ulSE5c6xhFRs
	BjfcnMaatEKYC5MU6fE7q1LfKfljmfIweLr5v1B0k5EYx4XSEr45PtiaePBTsj2cbu1ni6lUEMD
	jcZpZoBg9WNJdUqA+lcKGMvBJcDCXHK7p79hifkcvu7Uq3goNmQS1lRR8lQUdesnFXrswQV/+4Q
	4djA==
X-Gm-Gg: AZFdTZe6outmQteQauGSRdZ889NILx0N0z95vuOTWDFTpRGnvvgOGmjkRPI2bBdKJrB
	hKsQiB/3nkrcFGhIMz2EFIw13VpDIw/xQ2mvq7BEpgSdW1TTA05Q8sx8GJq5p98F+Mmwt3Hvk5G
	X7rA0zoACx3PDHsYpZZNU/uXTFjvSPeRLd3KnnOI4KoeXczt9uHDZJHxnSkNsDCmllDKvNALJOl
	aOfjvAPy1NJ8qUf+ix8HUuQI7vBen+l1OQCq462ZCvg4FPXY4COQtXsnXUqv0Jn7B/I+ddGRnJ2
	jcovjpboxzMhtQ7ebpVsN0SOdei2OXVZtazgdxLJrcyNr9DgUkEE4bhqRv8W22HhzYYwEG1qN++
	R1f7WLtJvKDVw8Ja/N8Wj89/s6RbPqwICkkY9G/9+tiMjf7pmM6eaGyncLusMlrnDpfd4+MwqKY
	6VkxsN4er1t7L9TMysdTQIv4ZJj1sCsMk6aR/ACoOnsujjn+uJTuztp/89XRgsULDP7Z7cGow31
	1Hx
X-Received: by 2002:a05:7300:8c14:b0:386:b494:864e with SMTP id 5a478bee46e88-38a84d62e5emr2297997eec.15.1797593963813;
        Fri, 18 Dec 2026 03:39:23 -0800 (PST)
X-Received: by 2002:a05:7300:8c14:b0:386:b494:864e with SMTP id 5a478bee46e88-38a84d62e5emr2297962eec.15.1797593963094;
        Fri, 18 Dec 2026 03:39:23 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:22 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 01/15] wifi: ath12k: pair DP MLO initialization with teardown
Date: Fri, 18 Dec 2026 17:08:53 +0530
Message-ID: <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251b6c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=oNA2nwUw3d0HJZo8fkYA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: jO9O7bEOzmcaJ1I4-p-hwHscZbyVva9t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9WG+Gr/iEH/6
 5OBf8p0uHgycgUMvHGwwilgvaG9K++T90ziJ0g44hG6WJ0BTb702dMG9TQ6s8B0Ym7sG8EtDeGd
 2lqTvKuWNblLuyBMKrwSONxgN2iyCwyzu1O1MIFOrf8FLKyq5+AX2uFi3iW6WrVIBUtf+1xMHZ7
 hAv1CLUx8uQw3FEvFczZPBXfJpwNQRxQX0UL3CYfbu3vbMPF8u7cXg5FtUuK284IL2zgdQgqnmR
 KZU631wwkdx/GIOLaGu51FIisV/POSE9zRkJf5lwMMVPItGtRFlQYct82c1R5QmPj1nG2eLHBHr
 wqw7YriIvEiz1q5U63vUiGLtWP6gZ6anycZzdaJGqSZDQdfFZuPSuf1Foh8osQ4/LxAvtHCLh5u
 g3ZGZKgQeGHuWue9sHHOB8X5mRWOmxp4iUM3YenQEJRNUUVI5cOxPWPmNaNvhlBWrF8vOhfQ9Bc
 Vv1ZrKAS8xzu0RQkXOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXxoY/7P6gHbpb
 eJw6dbdOwnCyGPAs4j98gXdygwg3A6j0KM45QIXBufqHgCnmLvKy9fQQhazKQ8bLSFIR2VY+TR3
 C/u2gYrpjuJked3TeTmG2VMWnn84tDQ=
X-Proofpoint-GUID: jO9O7bEOzmcaJ1I4-p-hwHscZbyVva9t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

DP MLO initialization runs during hardware-group startup, but the
architecture operations have no matching teardown callback. Backends
must otherwise release these resources through device teardown, and
cleanup of successful initializers is deferred when a later device
fails setup.

Add an optional MLO teardown operation and unwind completed devices in
reverse order when a group initializer or MAC registration fails. Each
initializer remains responsible for unwinding its own partial setup.

Run MLO teardown before architecture device teardown on normal cleanup
and recovery. Require teardown callbacks to skip cleanup when the
device owns no MLO resources. Add group-mutex assertions and serialize
recovery datapath cleanup with the same mutex.

Wi-Fi 7 partner cookie-conversion setup allocates no separate resources,
so it needs no MLO teardown operation. Its underlying datapath tables
continue to be freed by device teardown.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 42 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/dp.c   | 15 +++++++++
 drivers/net/wireless/ath/ath12k/dp.h   |  2 ++
 3 files changed, 49 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index c2efe535e44b..e3f0bcf87b92 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1147,11 +1147,27 @@ int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag)
 	return 0;
 }
 
+static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = ag->num_devices - 1; i >= 0; i--) {
+		ab = ag->ab[i];
+
+		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(ab));
+	}
+}
+
 static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *partner_ab;
 	int ret, i;
 
+	lockdep_assert_held(&ag->mutex);
+
 	if (!ag->mlo_capable)
 		return 0;
 
@@ -1160,20 +1176,20 @@ static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 
 		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(partner_ab));
 		if (ret) {
-			/*
-			 * No local rollback of earlier successful devices is needed:
-			 * the caller stops the entire group on startup failure and
-			 * releases their resources during device teardown.
-			 * Architecture callbacks must unwind their own partial
-			 * allocations before returning an error.
-			 */
 			ath12k_err(partner_ab, "DP MLO init failed for device %d: %d\n",
 				   i, ret);
-			return ret;
+			goto err_mlo_deinit;
 		}
 	}
 
 	return 0;
+
+err_mlo_deinit:
+	while (--i >= 0) {
+		partner_ab = ag->ab[i];
+		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(partner_ab));
+	}
+	return ret;
 }
 
 static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
@@ -1288,7 +1304,7 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
 		ret = ath12k_mac_register(ag);
 		if (WARN_ON(ret))
-			goto err_mlo_teardown;
+			goto err_dp_mlo_deinit;
 	}
 
 	set_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
@@ -1311,11 +1327,13 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	ath12k_core_hw_group_stop(ag);
 	return ret;
 
+err_dp_mlo_deinit:
+	ath12k_core_dp_mlo_deinit(ag);
+
 err_mac_unregister:
 	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
 		ath12k_mac_unregister(ag);
 
-err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
 err_mac_unregister_destroy:
@@ -1505,6 +1523,7 @@ int ath12k_core_qmi_firmware_ready(struct ath12k_base *ab)
 
 static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 {
+	struct ath12k_hw_group *ag = ab->ag;
 	int ret, total_vdev;
 
 	mutex_lock(&ab->core_lock);
@@ -1514,7 +1533,10 @@ static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 	ath12k_wmi_detach(ab);
 	mutex_unlock(&ab->core_lock);
 
+	mutex_lock(&ag->mutex);
 	ath12k_dp_cmn_device_deinit(ath12k_ab_to_dp(ab));
+	mutex_unlock(&ag->mutex);
+
 	ath12k_hal_srng_deinit(ab);
 	total_vdev = ab->num_radios * TARGET_NUM_VDEVS(ab);
 	ab->free_vdev_map = (1LL << total_vdev) - 1;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 9b7bfc8857c0..0c62dc29193f 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -51,9 +51,23 @@ int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp)
 {
+	lockdep_assert_held(&dp->ab->ag->mutex);
+
 	return dp->ops->mlo_init(dp);
 }
 
+/*
+ * Called with the hardware-group mutex held. The optional mlo_deinit
+ * callback must skip cleanup when the device owns no MLO resources.
+ */
+void ath12k_dp_arch_mlo_deinit(struct ath12k_dp *dp)
+{
+	lockdep_assert_held(&dp->ab->ag->mutex);
+
+	if (dp->ops->mlo_deinit)
+		dp->ops->mlo_deinit(dp);
+}
+
 void ath12k_dp_peer_cleanup(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -1508,6 +1522,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 
 void ath12k_dp_cmn_device_deinit(struct ath12k_dp *dp)
 {
+	ath12k_dp_arch_mlo_deinit(dp);
 	ath12k_dp_arch_device_deinit(dp);
 	ath12k_dp_cleanup(dp->ab);
 }
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 9066e8f63d9e..0ef0e066847a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -437,6 +437,7 @@ struct ath12k_dp_arch_ops {
 	size_t (*get_hw_grp_priv_size)(void);
 	int (*rx_htt_setup)(struct ath12k_dp *dp);
 	int (*mlo_init)(struct ath12k_dp *dp);
+	void (*mlo_deinit)(struct ath12k_dp *dp);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -686,6 +687,7 @@ void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp);
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
+void ath12k_dp_arch_mlo_deinit(struct ath12k_dp *dp);
 
 static inline void ath12k_dp_get_mac_addr(u32 addr_l32, u16 addr_h16, u8 *addr)
 {
