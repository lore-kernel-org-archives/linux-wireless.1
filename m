Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191779;
	b=JhiT4ZtwzSngdjw+PPi6OMDX6j2B07QD2L+fk6x8A/esJZ9WMC72ImymYB5OzauCt/7G
	 mTBT4ThXgr043mo8AkToQnHo1M0wX+0P4g9CjcFeBHwqao0UlS6uJ74bZPoqP4mHiRDzx
	 ELBGN5nNdS0w2/L8vFyXUsZ4Krxteg8xpWd8gzcBxa6JoQH/dQa5MpVNoU9/6MPOsFBny
	 MlFnpGhlyTwdUZypX6bLgmdETkgpEJ902XIreadF+ksYDIqjkHzpJ2P8fxAXZwbqBWEEe
	 veyZhPprbcV5aV2jtgqunn4zfdHWgusEVqHQ265Rv/oLAvu6htFk0oKk6v7pROHBX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=;
	b=LazI90R57x1DlT2gHA2/Q5bGBferGX87dQy/Jx/Odt+5mu01I4LbO1f/xIPeZMt97G8M
	 g8TXsC9Hf4Do4g3t0YwrLNfh5+KliDJH3MjPtDuoj/w9Xb1kWzzPJawvz8b35b0FCTUrk
	 nv2aDPNLL2v4WcQeO1Uw6j9J7UygpGumkvYspX2XsBOaoBVD4IAcWtuNvGbWP/swpjAmH
	 oeF0RrVAVHX7gSA6/YJL3ZcRTVhW+ubraajJNw/le5Ao5EPkNIirjETYKb2t4UCOnw5fX
	 vB1vH8NJPwNd2GvVW610EwbCrz266EAc5x0htdUax4hw69SEck/WKAdGpIMBB3xtw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg5ZKXjP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IcYZk1Rp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD2260A3804
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD2260A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg5ZKXjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IcYZk1Rp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22umgS1038237
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=; b=hg5ZKXjPdRMzQzV3
	53BKBivJZQXokhbiduSpi+tb/J9cDwNzgNmtXwY0l42BKNvizznyKn++i3pSvuMv
	v5pQxe7oozkrc6ECgwxdhAvFkh5ss9Gtno70z3KyRogsmMCpXd+SRPAagX08V7Ec
	RUP4KCsjx1UNq4a29hhKZTihQNrdXeWBa1KYEuqNVU5MGtaWWn99IbaL19ne7kh2
	/OktGs1zpzGbVm94d4Cvsh4ehbVopFw5Z7T93kZ1lYsy4wRV9vMl8E4Nx9tj+d2C
	c9bTWIkEZB2LQgLHnH3XnM2JMerDi1F6n+6iszexedMX6t0cdOzN1uLvbv1jzEf2
	s6YDnw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8a0qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so13740296eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191777; x=1796796577; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=;
        b=IcYZk1RpO1xQb7j8j3F/b+DzLkDoF42mv88Aeu6BMSljxM/dAJ4VfMqoa6tnsWqu2M
         YJ2dSycQIfS/QgRUe083+DCgPWGLY87gPl0+isZKcL/v3mXY3zNsQ2oWIVVpr87G4Vzw
         fBGEj36d1Kodgg25/t4pVgqzr5XLGQv48+d58i/NwoeUv8G+MvnEVr7lrm/Zh6LOHv5/
         oVw6Q4My6R2b+koxNwSI6v4rQ0cPjIy+jz2MQrPdzxMSUcKOsLMEPo9y8MUSfDAxVbxf
         UGxu/fvcoxb2W9fqaLoW295ZSvBdF5v0njEs2YGoVL6tIXoRVSYiL31vdLK5ebBMHOLL
         C/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191777; x=1796796577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=;
        b=BwdosDMEbOgwNTdG4G9ZzSPk9UWwC81W3FHXgPmlc3aygYdJklqwGFIh7McFVCKLF7
         5//cXQmt0RRuSJlQjOKFvn9gN2DDoKT0TFP1JrNeC88UF9+YHSdf6HnbAR1oo8Dys4Hk
         w/l3fVHEub3W+gpuiYw9ClwYvmy9U5hNaDm1+MB7VMrRzi6scy180N2cSkbIQTA5DNcO
         7XxTDgpm0uVpOVsB1oFIXoo7ni37NaM1IoYvTHBDfC77Rz7XgdFf4v2NqB6D3YztLGnV
         jp7qgQ6Gy0RdsEuC5cGrqYbpeX0Ej4VTmRDK7aZBuK9XSr/qYZC2oD8pKPtEQK04iSMC
         98NQ==
X-Forwarded-Encrypted: i=1; AL+hErGRfHmtuSzCz2g+vZ31/7tA6DGTCLDwGCTFEajR0wmV7+cpAkRlY9I6c9zVYV5uuRzYcvmLaz+ijy2/EgSgSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZadC9+mL957UXbr+tjD2u3EPBJh/ZZKEJ3aJUpyK2fLUXH5NZ
	BpnSlH4Je3tim6WpikKYu20K9xWkhB9OdTJ19nqA5/D7BVrlf9cHgtISJ7f9PUuf1rY2q985CGk
	WvpXtzOU0ZpEA6ndI8OutREt0y4DjiZzHrH6SzNum2B4jzwlp5wVxkMOFWdf1XR/jgZr1seRkYS
	lyt4vt
X-Gm-Gg: AZFdTZfY3FP/JxLWAa+fsEm4YJPzsmqIVunC8CUNj7MHfKGBqLwROgsuA4dCIpjdSdA
	1MtZPCFCCNUen8BYHdnj0g8Cns2YhcGA3RF4M9u6e5pAcF6fSBNr4izhxooHwxmoF+vwth1ACo1
	cd+rGGcIkbOWimI+ZT0TNbe8Jgh30lhmWVEJLccnbo30jAH8NwOtQ7lyZmOjIfzuRWgRhUWH3oo
	dyUt4XGyVaJZQYPPVR/2FICAzkHeefcSFqT9fPIQ5Os+i0oY0vNkI4k+Uohu2AcmTAoAZRSuN8t
	AF8fMuDTHXHPN7/q+g+Q76toGN5OeAKVGmjOvhS1lgVD+UGimdmQ/v5B9vzYoIAMiW5nOdDFBis
	XQJjhs2MfaxKr8D72vMLhG0OJrK+rTCUj7s/OS3DRXnH/NljIx7PFy7TvlNLuHfREvshJsX+DlA
	A3hQaflA1TXxBdwHhtDr/te+eF
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr59870292eec.38.1796191776809;
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr59870257eec.38.1796191776271;
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:20 -0800
Subject: [PATCH ath-next v5 11/12] wifi: ath10k: move sdio irqs_disabled
 completion off the stack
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
Message-Id: <20261201-recovery-v4-v5-11-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3255;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=z/2kaAK6Ptcw74PKdNABRTtro3YHRx3Eo8KYvbVUACQ=;
 b=ByQWWQ63v4KYEzWHFbpmVmChRUSDENNq4+kCkYYlIYA9qFdlNeYU/EV4rSUX0yWvGiF2hsnG/
 t/OLw4NNrCQCWZ3HPX4lFPwuJI6YGnZGW1VkLoCHASnSLKFIgJM467G
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX67Oubmw4qcfU
 J0rBs/Rc+i/Ywsszl1AazKIEAg5nFy2JbgUehjuQSGuzQclyLePpKht+YvXKQbPa+XH8O+iiDfm
 /Wa7dpZwZhzPx55afeC0gi0GY/Ax/vs=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fb621 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=W37Kcoos9alCKp7sCgoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 3UTvZe1FS5_jnMISUGxUxvpnrpBHgTiS
X-Proofpoint-GUID: 3UTvZe1FS5_jnMISUGxUxvpnrpBHgTiS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5BSxR1VUKiUT
 ahxKyOMyfou2Odl0dRtvZwKo85cpxZCdw73yf4TNQgo2EVqmgZcm8vlEXl8lmi9U3pIb+/CEbTb
 nHVJxfHOixxwZAB5g6Vdm8uTaysK5VlZMHTgxdZZlBtL4s76Vf2Pc/Pt+804ev/XrXbrKKzOX1J
 SCeR2FWm0/q+FYNsB0HLB0C8Z/EkG/fiiumT4f8LVy0eAAU6doE7wcz/jddwCEdyvZ/pEc2mWL4
 8v6sXZ6cSG4xBGIVb0yEga++tMvbKoi7WXdf03/tRkokJzTOJPx/y0yTYz+SvK2/wpmlCDyCTo+
 Q5chAePGZ0V3NcAswlyW8uyKGWJABdh5zwx/oPNC0fAYYJMCWWeFERRQ29BIQLCYm1lyEDvxFW5
 VNycPo0n6pspJwPkUGKYEEGERCFelHYNAuKZHxcLyIDCPMDi+Behy7yBGLuTtfpjLWRYcgstm1M
 Ripx1cMmSuOVc0XeueQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024

ath10k_sdio_irq_disable() puts irqs_disabled_comp on its own stack and
hands its address to ath10k_sdio_prep_async_req(), which stores it in
bus_req->comp. If wait_for_completion_timeout() expires while the
request is still queued, ath10k_sdio_irq_disable() returns and that
stack frame dies. A later complete(req->comp) from
ath10k_sdio_write_async_work() then writes through a dangling pointer.

Move irqs_disabled_comp into struct ath10k_sdio so it outlives any
queued request, init it once at probe, and reinit it on every
disable.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: d96db25d2025 ("ath10k: add initial SDIO support")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 12 +++++++-----
 drivers/net/wireless/ath/ath10k/sdio.h |  1 +
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index bb2bb885b9da..2503af73ad67 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -1925,7 +1925,6 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 	struct ath10k_sdio_irq_data *irq_data = &ar_sdio->irq_data;
 	struct ath10k_sdio_irq_enable_regs *regs = irq_data->irq_en_reg;
 	struct sk_buff *skb;
-	struct completion irqs_disabled_comp;
 	int ret;
 
 	skb = dev_alloc_skb(sizeof(*regs));
@@ -1940,18 +1939,20 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 
 	mutex_unlock(&irq_data->mtx);
 
-	init_completion(&irqs_disabled_comp);
+	reinit_completion(&ar_sdio->irqs_disabled_comp);
 	ret = ath10k_sdio_prep_async_req(ar, MBOX_INT_STATUS_ENABLE_ADDRESS,
-					 skb, &irqs_disabled_comp, false, 0);
+					 skb, &ar_sdio->irqs_disabled_comp,
+					 false, 0);
 	if (ret)
 		goto out;
 
 	queue_work(ar_sdio->workqueue, &ar_sdio->wr_async_work);
 
-	/* Wait for the completion of the IRQ disable request.
+	/*
+	 * Wait for the completion of the IRQ disable request.
 	 * If there is a timeout we will try to disable irq's anyway.
 	 */
-	ret = wait_for_completion_timeout(&irqs_disabled_comp,
+	ret = wait_for_completion_timeout(&ar_sdio->irqs_disabled_comp,
 					  SDIO_IRQ_DISABLE_TIMEOUT_HZ);
 	if (!ret)
 		ath10k_warn(ar, "sdio irq disable request timed out\n");
@@ -2580,6 +2581,7 @@ static int ath10k_sdio_probe(struct sdio_func *func,
 	spin_lock_init(&ar_sdio->lock);
 	spin_lock_init(&ar_sdio->wr_async_lock);
 	mutex_init(&ar_sdio->irq_data.mtx);
+	init_completion(&ar_sdio->irqs_disabled_comp);
 
 	INIT_LIST_HEAD(&ar_sdio->bus_req_freeq);
 	INIT_LIST_HEAD(&ar_sdio->wr_asyncq);
diff --git a/drivers/net/wireless/ath/ath10k/sdio.h b/drivers/net/wireless/ath/ath10k/sdio.h
index b6ac927628b1..e15d941d4db9 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.h
+++ b/drivers/net/wireless/ath/ath10k/sdio.h
@@ -226,6 +226,7 @@ struct ath10k_sdio {
 	struct work_struct async_work_rx;
 	struct timer_list sleep_timer;
 	enum sdio_mbox_state mbox_state;
+	struct completion irqs_disabled_comp;
 };
 
 static inline struct ath10k_sdio *ath10k_sdio_priv(struct ath10k *ar)

-- 
2.34.1

