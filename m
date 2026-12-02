Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191771;
	b=atz06utzUStuc1s3eoBN8uxzo0vgE1GRJcq6EMpmtfmaYlZUw8InSVmIVzvrdE3zt5ou
	 Euo/Czrz9TAOEWQVbsdtxUuBswjUhfGW80U5XEpAQe/OUBjopl3+OC2Q9AK5jDjK6lMwh
	 4/tvW+A09e/RWJHH2a46eSbijSHBHIFZjfmV8qLbD9OyxQ4mLJGaCqQ8bcyOF2Iy3Pb3H
	 FfDvmasPrsnez2Piiu50jPmxENlmCZhcEQcrdOSGTHPsBGS4iIDVP9z6uAQ+AtJvofknD
	 qRQj2hBfftMLmee6LdZYhkvziFyNq4LqqobSs3t15JMRza0TqOKoDPR7v5YUsvzKdEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
	b=Y/B59BPb+9mBafyJQMMS6XNnIjoPsQuvOU5tuK4iBqCA2IrHhuNs848T2K6gaTwasqtc
	 ubM2OtgK5csxAOeMTwYLMOtMuHuy9aKnjzFrbdoSe68XSv6ZDFr6MyqVMvMm2QZFgYM7W
	 fM9NzfWxISiPE2xE2WBAnWasu8f2HYfBgOmibNrC1eohXGcrh16LXmRtgAQ8LaGZNqqKc
	 109+7KW+rr/CpwbjC0/VYgvNEbX94q8NQCR9DPTum2zYjc04vCPMZ1TCC0x0S0HujuOyC
	 P+rgCr8bCMsuKkPD2z4YIFue8ed6DFDi9xd56Uf0Jz2PETSoR61nawTmfJtD3n6yUZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbCiIAxJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvbNkoyS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EC3606A336
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EC3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbCiIAxJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvbNkoyS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uGIq3158755
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=; b=BbCiIAxJJ1NC9V7N
	A3iGl1uSnCilo4Ys8auhGtssAJW7gcqO4Bi3DW3V67R7Kyi1vsdekfDZLgPwPTJz
	8nUSxUO+pBG3gv33TbbhyQQxhiiB/fvQBE4j4ior6rkxOu5K7J2Mpz6IcE5Qtels
	pkfRirHYp8NSkC2N90tLuXwenc635emjrzp01dztVAsy+atKm+TNx5YzE2bA3LEg
	SiEo1nkUZQ8kvAT6irUbMyP5qg6kQZCsCdxPPHowq6NGvdJZB5soNQl1yyfD/1KF
	5X33keydKNSRjajQJ2b0VplEHp8sikkDWR78oBsh8raBAeHCGRL0UhQswqXWR9jT
	GyCXmA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1a1nh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso18678542eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191769; x=1796796569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=CvbNkoySjXr0IJSCvhU+cD0yjx0Qr01L+dcgfLfQo6zQc8/w+FRLZRREn/Ubrgs8kl
         8Ntt0fqum0DUY2TRuzpVZX+eYENM/uKN9kxm0EUiHfzOfWpCNIWtgcL3Bf+ICCNrbXEu
         wsFgwW3QurAv5K2jtg//zqzDb9Yb2NF//IJnLUXVh3WR2IdEtA1eZLCEzHVB+PMQMwvN
         lcn2vpuoORPt1PjhyVfvBZmXns7QvkmuWdCynxxA8IktQe/Zye/zo+/JFcSS2oOUS5ZH
         Sh2VZZdGB492avhW/P7hHYvMtz4rB6W+ocsOhCbhoRXD7cMUBNudziR87lfbCcJlGIuR
         t0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191769; x=1796796569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=NjYuYPStF/Zcmpk8/o39M/kFTr/MuyE7Uxedc9sPlDo+3JEdguURSh2bfm0T2ALHtO
         mKuxWWW5u8TRPE/dcQdzap+lI6RkXi0iM8r4iPP2kcQ+0CZbHCTK21Nig9FSGiVs6D2F
         mc4DcrUt5qf2MRWa/J1khsVpplRZ0BawjqpKVVkAHNz2XLQiGS87ftuh5pt0d2kGw4FW
         4TJBb6vNGppOCymyjI/IVWucC8IYvkwGIpIxCHs08bJHB7mbIDtVSRF0q6ZInHcx2pi/
         H1mMah/2XBNVwpZL1QlsA2z9OsL3Sb/8GiP8a6OdK7f2e/KyU8mItTWsxXo/IeBuYSRw
         Td4w==
X-Forwarded-Encrypted: i=1; AL+hErFZQEgmQoJ/2KdrLmfIpDAkb6Q1H5SOlV9AgJaXjEO5UNhy/8AhJiQLd2W65myLKtB1o9taEc2eCLog/Ew5vw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rtzLOZ8R2RRryNZcHApzDFcgif9ubUfOcB9UcICghqbdE6ybK
	hH8jn7u+MG1AHNL4gv8FziMafsXcOTiFbHoK5eJYnIU9r5BKicxDH7Uewn8If/YKU8Zbm3ppH3M
	kbJv/xUn6zNTJcvvFmsfiysPctflR/g4ToOxDUAT9qlN4naDtfGyQ/oKA44rif42QUmTXid8C8b
	XpfiEk
X-Gm-Gg: AZFdTZc/uY2M3s02fjm7XbXJ3gVPMqpFI6ETDUqmvaJ/+3Webn3Pkdwhbb35cIDfG/n
	jaiECXVQgEzMrV/lT17UrtdpHNCo+O83dRH9VgD5swU2W74gDULjxaWdyP/ZZR77Av6Qf/95heS
	68WmLWiB+5tW51FWPuqPLQm2KhF/703LqWm2LMt5SX1mf3jKeIP4ReSYfskqSSw0hmUVhlGExPl
	Ga79ilZQHkVTPeC2Bx/T6CsMg6OjK1zRj8iMWYhKN3XVgpWopA5uEut+FDYo5jpyHZh9cOMHGHt
	gk2yIbzBzxqWOWys6vk8SIeYurU3P3uoome1iNiBbwYn6MfQK78qktO/ak+i2kRLnsSJ3isXRik
	gd07TPC5TQ0gA6NM4RQv7bgU6bFcUI+oaU6H6WpRgK8inkCHkTzkIewxweUlvwCjZt6ktrZjnM9
	VDP7IaATn0AnuBBYGSnu6BFZgN
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123525eec.29.1796191768956;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123498eec.29.1796191768216;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:13 -0800
Subject: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=4095;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=AP+YxEaqhAd+NVDmpTVSzerGv4dD3VdqTf/keQwcs/0=;
 b=/bnScMnsEZjyCn8x1qq63Gt00N2N1HEgFpeUde+DDpKqAHFbR1cbLycdP92yqHsCBM/Guwgj9
 9Yt2x8NdLxvBy+prBCJUQaQZuYg6BCIdCIql2qvUCTXRYzimhur4RWq
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: ooB8Qk3eBy4bsAFxy3gqSJgGKEG3n8PD
X-Proofpoint-ORIG-GUID: ooB8Qk3eBy4bsAFxy3gqSJgGKEG3n8PD
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fb619 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=6QK6Bl5UZFK8huMW9Y4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3aBKEhqdKYCR
 nHdzTsvyovOvjYxOpdc2C2knhQmv25K3Vq504J5hgpRJgq5BAruf7zbHCNxo/Zwp/F6CXezBava
 aT/YNDn1g30V+etvXhDF+s8ErGGrfLmSKPxXaWPGSCkXhiAwbTsAhqZCsA3PI8Bs1kEl8+80PJv
 9cVSUPpGkKZl5Dv/scclcWFVccoEQyAQOKbYV+86/9sNabTg9EEvDXrRIOkGag3xTjUVPvaUo8k
 PB5dyGKbIlww2MKXJ3ZOKVMHP8NQGFXsec/d8BafyIDnjmjIY3Rm/Tdsx9ftdQUNmUpfRrKA0TR
 6ZQwfiXIYgV0qIuf9qJALEWYG7yYU6J/XjUBDudHcoqb8/igO6s7bYDHh7uSs87G/O3XTka+fJo
 QlyHwi+9TqUL7o+P/BDlewYzlCAaftRSUbpk2aNLD6hvt4ulv46Uyv/leZGzaCdCQqEmlKYfi9v
 W+waW7qRW+WJHlbt0Kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9F4Jmtcd6t/e
 +k8mXV2+j+cNUsAhVZnNHf7ZnTkZz8nA6/eHS+tUpMkSjv+RdCG+eYQ1eQiJWel3IFlwwyticMn
 9PVNzB72CAXi5dBM+cRkh89zUIzwd38=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
hardware is unreliable") added a fail-count based transition
to ATH10K_STATE_WEDGED after repeated recovery failures.

When recovery starts, ath10k_core_restart() sets
ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
the time the failure is detected. However, additional waits
may be created later while the recovery attempt is still in
progress.

If recovery ultimately fails and the device transitions to
ATH10K_STATE_WEDGED, those later waiters continue sleeping
until their individual timeouts expire even though no further
progress is possible.

On suspend/resume, these extra wait timeouts consume watchdog
budget. Crash logs show cases where one or two such timeouts
are enough to cause the suspend watchdog to fire before the
driver finishes shutting down.

Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
handling when entering ATH10K_STATE_WEDGED so blocked callers
fail immediately once the driver gives up.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unreliable")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index b617066df652..e907ca1aed3e 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 	return 0;
 }
 
+static void ath10k_core_wake_all_waiters(struct ath10k *ar)
+{
+	complete(&ar->scan.started);
+	complete(&ar->scan.completed);
+	complete(&ar->scan.on_channel);
+	complete(&ar->offchan_tx_completed);
+	complete(&ar->install_key_done);
+	complete(&ar->vdev_setup_done);
+	complete(&ar->vdev_delete_done);
+	complete(&ar->thermal.wmi_sync);
+	complete(&ar->bss_survey_done);
+	wake_up(&ar->htt.empty_tx_wq);
+	wake_up(&ar->wmi.tx_credits_wq);
+	wake_up(&ar->peer_mapping_wq);
+}
+
+static void ath10k_core_enter_wedged(struct ath10k *ar)
+{
+	ar->state = ATH10K_STATE_WEDGED;
+
+	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
+
+	ieee80211_stop_queues(ar->hw);
+	ath10k_core_wake_all_waiters(ar);
+}
+
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
@@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 
 	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
 		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
-	ar->state = ATH10K_STATE_WEDGED;
+	ath10k_core_enter_wedged(ar);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct *work)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_drain_tx(ar);
-	complete(&ar->scan.started);
-	complete(&ar->scan.completed);
-	complete(&ar->scan.on_channel);
-	complete(&ar->offchan_tx_completed);
-	complete(&ar->install_key_done);
-	complete(&ar->vdev_setup_done);
-	complete(&ar->vdev_delete_done);
-	complete(&ar->thermal.wmi_sync);
-	complete(&ar->bss_survey_done);
-	wake_up(&ar->htt.empty_tx_wq);
-	wake_up(&ar->wmi.tx_credits_wq);
-	wake_up(&ar->peer_mapping_wq);
+	ath10k_core_wake_all_waiters(ar);
 
 	/* TODO: We can have one instance of cancelling coverage_class_work by
 	 * moving it to ath10k_halt(), so that both stop() and restart() would
@@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct *work)
 		/* hw restart might be requested from multiple places */
 		break;
 	case ATH10K_STATE_RESTARTED:
-		ar->state = ATH10K_STATE_WEDGED;
+		ath10k_core_enter_wedged(ar);
 		fallthrough;
 	case ATH10K_STATE_WEDGED:
 		ath10k_warn(ar, "device is wedged, will not restart\n");

-- 
2.34.1

