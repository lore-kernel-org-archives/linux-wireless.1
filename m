Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413940;
	b=Q4N1agXEzKLpMD2jR77RQckYAvRaa0qvIa0lfuLu/lqa+2SJ3XQHopRw76lYFs6EzD3G
	 J3stHpIKTbfK1sEmTzTHDYnuNfgihUpjb6T7w3znUwsx4X3qIDpwp12QkjIVbcaApjOjl
	 WzVdgjTdl+78lTsMKY/BrXWLnF3Yn0J64lglABAPrGeXPf3329HrPwHS+4KgWeCxAxh/a
	 aXBYJpPGbnNBE0KLEzgonmAvGo0EQndqeJz0l03izhLmc0kCvg60x0QIOrSoWrZxau0u3
	 pOMJIwoFH/lekzoUsoXXQXqHYDfybFfG8vYSacRXnGRGgyejPbArWbq+4lkYneO2pjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=;
	b=dcOxdV+i+TTiSOFl7EaRdiitp/j4EJayF0OL1uJyRM28pfBM+J/o+N3TeelWHYSaOoac
	 SkvyCW92dLKZKCpDoDgkyYxaYXAvCTjnfSFBwFQp14DQf6b2hdIFsyl/VU5tWu6sko3kb
	 z2zxQjQX+D6buWIAINhIhbFejh7Z5xRiFQ37azM/2u9EpRNg/u48VmXVb68rpnWzlcn+o
	 x/O3nnrTqo1zsopKhkWTyFmFhqYzkT6yl1H43vx4rm30jvuqzkvR5bdBRqZSTRfmtxcCQ
	 6A6oylhXuSTDnkqlr7qh5WfuAiyNWKmaLG0qWbortEKXdJia2A6v94Vf1C9z5wZDSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d1rjMoJ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKmJIXMM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27B7606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d1rjMoJ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKmJIXMM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLcu3034859
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThB
	MwLen8pk=; b=d1rjMoJ7v+CZqxO9s5kH7wDpiAzO34VvKrKse8sZ5NZ1CIgXOKk
	zBSjFrWlPvp1FYpdzwV7QGK7Z6UAz33kYFSLbXf9dBAx7aaLzzSR1Qs51KSC82Zy
	oEk4+Waz549v+5E16PF9clOSsuonU2OjBeLtuR/4JmjP0TSFo5Dseq/gxaERyMWM
	n3rmTHD1r5ef+UwIll1zRBaE9fu4vqsd7Ren2owHYARqG0Sf/lSjrkKUcY+bOzcd
	dklqiz8Yiv6OBzAEBdF93jD1ZBliPEICP60w4T8nXp6IupjEW1srou3DMCkE+xi5
	0osHE6F7bW6WpHH7BpTSg2qWYXkGtdLKJ2w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t5d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2470070eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413937; x=1798018737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=;
        b=RKmJIXMMBLG1VdfwOEhzwdvr9FCrbIplYIr6XCxCcP6+XdSBPHnZyd+/VnB33+AOnn
         vZur5xLXmZZTjN8Y+7h+wlboF0JPKcvbFP7e8VIz/l3YIU3gChNVQohn70N9AkRYK/9D
         RM8qN34hfA1nB7Or7TGp3AURjXhBPWhEakZUe/FLkTrmURpCj62JUNzNzlxT0D0Ge89r
         CAn1RJBAp8suoAobdozl/95je7OP2ebnYxUgWcnMdDM+beEjSbeJtOJpOHO0ryPl7AHu
         bY636IWp8utskvzV6/qr6YI6pfg+LCFqqvidb/YRFecUcQNwkAHLwaQ+B6gyzrZ6C7ti
         srPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413937; x=1798018737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bypp9Xre5yVhL4UrDmOBT1SerYOAgZYyThBMwLen8pk=;
        b=1CSzNNpUA3Yxk6O//EwGkkumvh7STZ/CTee5XlsODYDo6FeCeDLHNh3yEvxotw3IuQ
         mkfl1Vr5zJPHHwgxpUYdNCv9qyc/9yrVMDZY7wW0VkS1YQG9WfGOPsCeoxnVPlV8QuAO
         7STQ4x84kCJShhwditCcHKE65SdwWFkUwmtgvucm2y5mAOlo7YK5FE3V+uN/O/4/82qS
         C1wPChoka4g65mNkzik3de/ENHRPJV2p5LjSf65bkCrl5WaRLiAW+AXQUD4G2zRqyNhu
         JmHiVxslB32Jvi6zUYr3elhr9EX8MEnvGkr8/hOdNTu0KJBt8Y8sFV4oXpc/wYAcOBAK
         CMuw==
X-Forwarded-Encrypted: i=1; AL+hErG1fDBGfCTK27+KUZgz0cpI5wr7D5xm46gDbHjD5cQu/GkksuUlPk65+HQyaYVgq2Q7siF2aZhjNQ3eRNuVNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGArFIXnjAB4DHQYPcxyCL24hZwz6IUfIYk6J7S/OdfS3IleKko
	xSoeWZkgZcootsvrwIoDBGtr076fjmn1oSyKdapPpMO2oZC86ClGiP9gnDh285DwpJuwSCQ4gKF
	2KlfCFYP0rzqoK93ZmIoOZ4z/pCK88rbbETCjs/tHzZZx9PLUkHUVXYCNhnDTG8VFW2fNFXtoqy
	lTcA==
X-Gm-Gg: AZFdTZdS0ZtScq6XLguCx0eoPNHxUBBQ2/4d340vR45QZQu2VP+7K5/LDdkIp9wP8H+
	QCerEf/3XZwWee8K1nCQAQBdyDXQlQ2tsyJb94R5mCIUUtg5mkPRSf/qQDNk5CpHJYLNQ51r5XK
	+O60yPsVKXlFq0ceExgxwUJu0Q3nBSPRKdO9PSGu9QU8gXwI+PfVMGQxEJ8/hsMhPRmjHiuWngC
	qHjO5mCsB5MXkb2yO/1Amop3H3GJdDKifF7kXNqG3ZpnvQUiSirCR5tCZmfwypbKYGMM3eNCrcD
	eUJs5Io03vPdxrp/Bf0oLzp4aLgPlkLcQ6DuDDyppByD/pn38NeOvSQinQ6FUL7QHSBFZpOVZ4U
	9VZurJRdMlElpyBJv7Y9Dq6uq/msg6XZas9A7F2Ux6hk4ui/5QTRMH8FT/HQAfFd4fwO+8dQ0FO
	AfBze1BGVg9pKCP07FoAsz+NMgWoRwIsC43C5PJ6CC
X-Received: by 2002:a05:7300:640a:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38a540d6062mr2725323eec.16.1797413937227;
        Wed, 16 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:7300:640a:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38a540d6062mr2725281eec.16.1797413936636;
        Wed, 16 Dec 2026 01:38:56 -0800 (PST)
Received: from sdciot-sh03-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm10563440eec.20.2026.12.16.01.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:38:56 -0800 (PST)
From: Gaole Zhang <gaole.zhang@oss.qualcomm.com>
To: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        jeff.johnson@oss.qualcomm.com, baochen.qiang@oss.qualcomm.com,
        vasanthakumar.thiagarajan@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com
Cc: gaole.zhang@oss.qualcomm.com, gaolez@qti.qualcomm.com,
        miaoqing.pan@oss.qualcomm.com, hangtian.zhu@oss.qualcomm.com
Subject: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer setup/teardown mismatch
Date: Wed, 16 Dec 2026 17:38:03 +0800
Message-Id: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX7Ggh1vm8Jaoq
 5i4BX2IE5qVhd5TKOVY8IuIWVNixylIr5xMnP7QhctrMafDwvJrDnOe6IgQpoZMWN7mXFc/BjkY
 gcEhnwOeDE0duuIiUQ/NOX76mXRSOTa/h19PxstevYxPjw251u2B7vyHuF17A3n7Mv8ZV9j7boi
 acSj2ZQ8Zf7ZpqSQb84Cv4Mv2DHquzx1GCJKKxquWEbGs2S3BqtPrnDlwLzLpzw/FjvivFPBRZE
 /yI0xXTc5bnKqRTcTZatNgDH3xjQLGgQ8qSek8dHqrDgytzCnSdkJ9mqN8ybTccWopYRDofbcTJ
 iG63xk3nVLKW91AYpw670TAcD4RYnrvXmplONkUI3a90diTq1uOhA3wDMugracD+qZFBQLqjTdf
 6saXxNgGceP2RbstEpBkkt0kXXb7X7wnT1OJw1wO3WDih6tFV8LWicBi5w7POap0Be/QTvI6DuH
 t78RARehSZ0RV5ERLvQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225c32 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=my5vYXnmnFMK_WMpLRkA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX1AfHNe5xErPs
 OJpUF3WjB8G8ff3GRjSRJO2ZnNNcXGaw+Kqqiwt+58fHMjCxtzMBRvr/SqqQJZI+0cbVytnuq7i
 0xtBV3Ga8pT3k9I6NOy2mWHHWNDcp9o=
X-Proofpoint-ORIG-GUID: gllbmbYGNKMtQz45KtEdFvD1iroHDIP6
X-Proofpoint-GUID: gllbmbYGNKMtQz45KtEdFvD1iroHDIP6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>

ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
!rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
allocation can complete without initializing the timer. Driver removal
then calls timer_delete_sync() on the uninitialized timer.

The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
error unwinding if RX pdev allocation fails before the timer setup.

mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
can fail, and guard it with the rxdma1_enable check. Apply the same check
in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
also access the timer, so the timer is only set up, armed and deleted on
chips that actually use it.

Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/dp.c    |  6 +++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c | 16 ++++++----------
 drivers/net/wireless/ath/ath11k/dp_rx.h |  1 +
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b904b..ba1c01b19f70 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -876,7 +876,8 @@ void ath11k_dp_pdev_free(struct ath11k_base *ab)
 	struct ath11k *ar;
 	int i;
 
-	timer_delete_sync(&ab->mon_reap_timer);
+	if (!ab->hw_params.rxdma1_enable)
+		timer_delete_sync(&ab->mon_reap_timer);
 
 	for (i = 0; i < ab->num_radios; i++) {
 		ar = ab->pdevs[i].ar;
@@ -916,6 +917,9 @@ int ath11k_dp_pdev_alloc(struct ath11k_base *ab)
 	int ret;
 	int i;
 
+	if (!ab->hw_params.rxdma1_enable)
+		timer_setup(&ab->mon_reap_timer, ath11k_dp_service_mon_ring, 0);
+
 	/* TODO:Per-pdev rx ring unlike tx ring which is mapped to different AC's */
 	for (i = 0; i < ab->num_radios; i++) {
 		ar = ab->pdevs[i].ar;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..47b6b5f8172d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -306,7 +306,7 @@ static u8 *ath11k_dp_rxdesc_mpdu_start_addr2(struct ath11k_base *ab,
 	return ab->hw_params.hw_ops->rx_desc_mpdu_start_addr2(desc);
 }
 
-static void ath11k_dp_service_mon_ring(struct timer_list *t)
+void ath11k_dp_service_mon_ring(struct timer_list *t)
 {
 	struct ath11k_base *ab = timer_container_of(ab, t, mon_reap_timer);
 	int i;
@@ -624,14 +624,9 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	/* if rxdma1_enable is false, then it doesn't need
 	 * to setup rxdam_mon_buf_ring, rxdma_mon_dst_ring
 	 * and rxdma_mon_desc_ring.
-	 * init reap timer for QCA6390.
 	 */
-	if (!ar->ab->hw_params.rxdma1_enable) {
-		//init mon status buffer reap timer
-		timer_setup(&ar->ab->mon_reap_timer,
-			    ath11k_dp_service_mon_ring, 0);
+	if (!ar->ab->hw_params.rxdma1_enable)
 		return 0;
-	}
 
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -5785,8 +5780,9 @@ int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar)
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab)
 {
 	/* start reap timer */
-	mod_timer(&ab->mon_reap_timer,
-		  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+	if (!ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer,
+			  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
 
 	return 0;
 }
@@ -5795,7 +5791,7 @@ int ath11k_dp_rx_pktlog_stop(struct ath11k_base *ab, bool stop_timer)
 {
 	int ret;
 
-	if (stop_timer)
+	if (stop_timer && !ab->hw_params.rxdma1_enable)
 		timer_delete_sync(&ab->mon_reap_timer);
 
 	/* reap all the monitor related rings */
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.h b/drivers/net/wireless/ath/ath11k/dp_rx.h
index f69d9301e0a1..b1fd8b3569df 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.h
@@ -65,6 +65,7 @@ int ath11k_dp_rx_pdev_alloc(struct ath11k_base *ab, int pdev_idx);
 void ath11k_dp_rx_pdev_free(struct ath11k_base *ab, int pdev_idx);
 void ath11k_dp_reo_cmd_list_cleanup(struct ath11k_base *ab);
 void ath11k_dp_process_reo_status(struct ath11k_base *ab);
+void ath11k_dp_service_mon_ring(struct timer_list *t);
 int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget);
 int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 				 struct napi_struct *napi, int budget);

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.34.1

