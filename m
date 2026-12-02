Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191776;
	b=oy0javO9ppH6ogoo/6/xTB6icobVK9NyKfyQVb1lxqd9rdzfYfTmzYh2d1FP+C9esspf
	 yic1DAwUpVl6Iq534m+gysxp8wklglbsP2FtwtIeQ9c8a8IhfDJYohs0roZ0gfAdkAbqm
	 TlbwM0U0XcLOneD8vFNe4oY5dUi1yCoZ1rLzzD8o+Y6x+u4IJ+tIfQNZzt+5vIGVuiwwG
	 Mtan1l5reELGCrcRyOYM2I9jNi+EQO7YnZLQUtwRH+2/HNmT12VPh8xKN0R7K4QXrOxBE
	 qIPnzXVUNgeKk9ZMqkiQtESRiyzjqcceAEhBuI9JOP9vb6vjLBZ+Lze20Ufx90GcESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
	b=B/tHuP+EyAoVbcQjp5L6tH5HxTVCvqs8Qz+64NUE9q3kQ2pNRnKRphQRx75ex41r3Kc8
	 L1rXsFYNjU1lVJj1F7vP/u/Ey2dvuT/I46gvHkuZDE/yB6OldLajV1gCUKdF/7kI3KmLT
	 2dldQBp7gzBiRX0FHgAcWR50GFuensFw7XVE4jaTEVU4fGeTgU+TJlOkdA8kMC9JYj/pA
	 T1PsFdcygiXNnf4r/7W+LVE68SMzUIRBLlKUIISdFlgtMDq3vG8Fc02MuQ5JYU0sDZfbM
	 B3NX64kAuXdjU2pntchrRF67GPb5CWNwsJYyo6IWnQmM8ubQ53kJeiSASHF5IaJs6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkQNo2Sw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LRsMYwYg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C94606A692
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C94606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkQNo2Sw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LRsMYwYg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u8oo3048670
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=; b=RkQNo2SwQyxTXpf3
	4yo4fFF8Su/owDrfaZtSTmfs6wFi0Wwh9dBssnHkiZnouQMIWd0EntaIatxgWmy2
	TRKgy6obc8vbK/TfCrmktn/6U6ec8dFm2ki+FVhognv8YsGj7XIFvdb/rZwrX8Ux
	7iccVzxUDY5RZG+nyF27/BLA2MYF1V6aMqv7xbBg2i1ASfLhgg+4pk4CuiBwcIj+
	KDi4aXxyCoff4cUlFh23L7g1XGKQGOfnlMBVak53kSVPShIy6E33NHwkkd7xfBsy
	nMZYZmeFrGoPBCiIBaSUvWgvDyUXuiofsHGE592R5J1RTSqBetNiImmr/A3lzCZx
	MWWljw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2d09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:35 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so18661480eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191775; x=1796796575; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=LRsMYwYgBQUYm/RT+OL1aQHrPCYJrTRb+cWJf58qrQHCcg98aGzusj9vsAvQJ0A/RD
         1q9hHsak2rWia5wMtls7PWcIdA0e/SOTo/uYPLLEM8itExJPP+mUYW3ftOmT6pWI/1sY
         UcZKcFiUiwa3C2MNiziLPFStg4ao1Btlc6bsxcCIPHm1oUviOoPreYJg7uJZ229fNNfP
         Hpz0DmfPv1o494bAUqTPA+Ysh2uiZCVqZZAdl+Cxr6cf2rv+6c1IgE6Y+43zzxuT06J/
         cVDaWfGSwwOt9YlCFz7zQiObdlOQw9v1xFuBiGrWIUJLYRDWAmFBLCD7phUANqFZ0bUn
         Ed/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191775; x=1796796575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=dwvtXIc5zi8tjW68t7hCzfiRTxHgUpmRd83XN9djDm/58jhdFoiToMMyfE0aHi/GzW
         xEbTVU5xycJaFo3s9gz7Wa9kgw1XSEUFqFzIulxFnKhziTk1B76VNcLkKF91Ker0Pjju
         VUV251UuuIi3zfd/BuRrSL3OmIHPIeMZir9kqPvwqMSsz8ROdXCgrNeO8Wnk3H3hsXlM
         uGnZjyHBkx4aoIDYTggGSKBUjraiGtNafJjnANLwqXqn0GbJ540bVZm8rxJVLK73+vjT
         6n5ja2w/omsQvLuG8p+oCVWjulSPxurbxh6JVGjqx11t/jK5goeFb6kz8w/BTQ2e68nf
         1jcw==
X-Forwarded-Encrypted: i=1; AL+hErH4lXVPxghkhr5YIOpyYk5k0TqglUcZHuPrxs3um6fiWGApdadNGTDvhraQIW4wSwrObVUA46536UWzdnh5ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5+K73fYbG2mQZ2lKDj6MOu1mB+gmpU2pOwjgN0aQ3SxiOvk0t
	j2hndYnowcABAyiMY4GIq5jvKV7dc/MLiBnzJjHYwHBVfrhU99sJtPjwlHsf887Tmy6m6Obb7l1
	cDGYV6n+sqa+Pj8zD7pTpm8XeUIellxM0hAgu2mdTsqiUxJAtyt/3ocsXnOlZg6JQ+Wi+qJzqXo
	egqnva
X-Gm-Gg: AZFdTZf40DSnUloEzRuWkZB67rlIZOwdXMeIMxwX/V8ieIIx8U+rWH5aYUWVCuW+Shw
	/oup+ROSWS37pgr7XX2KVAssLLeFD/mVGlZ/XPkX5FnBP1/4l2Ji8PzC/qFOWtkgj9i2aI5d54Y
	nBs2Deg+phfCtTlVz+3qC14lhDnSLjeyubZWuOo/f6dXngxBEtU+nrsTkDess1ARcrdKAwvPxhK
	bvTJtzfhBXeBW8/LjqmNGNjvfokqYAnaMo+1GX0ZeND1zAammPByK0MIwsORWmqb1THsYvWBdnd
	DEvRGyKGj1cdAW40WyTxDvuIiMP1CaaC2Vxx/nhZELUsXmuCqY9+hVkvL9ty/J5f6RRQFhwUjbd
	JjjbnN+N/vaPbQr9es9Fn4dBgO7ChTGSG0ovv/qRIms1sfRGtouh812qUrWs2jxOdJCqgoHos3a
	0wIJzBb0MFZefeC/WnWP5Qrms1
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878078eec.29.1796191774671;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878052eec.29.1796191774088;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:18 -0800
Subject: [PATCH ath-next v5 09/12] wifi: ath10k: trigger recovery on
 corrupted HTC bundle lookahead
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
Message-Id: <20261201-recovery-v4-v5-9-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=2546;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=7G1VD9fnHojiRQfARctNv6o4ad9dU0jx4Z2/UJ0BJxA=;
 b=wfIIQyeGlJgKB8gmDVx1GFgb6226wjriEPcq5vUeJdX8fdRcVzT0HUcLnLHROd0T+0tUyCokO
 EpHciW5tHjXBz0IWD9y2p4iZBVlviW/nCHGWYMXJ1Em3658G9/Qx76u
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb61f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1mh0D3slpp6jLL18LmcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: EpAkMWBpuyIdb96E0FnC46lnpjMfVfcr
X-Proofpoint-ORIG-GUID: EpAkMWBpuyIdb96E0FnC46lnpjMfVfcr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+hoKskRrqrkk
 WRG87ZuPLOjnMQjxHzSew6wG7X9b41zNdvd/uV6hiWRWW7usQMHNLUjJKLTlmKKzeFd95ZcPZ0g
 7CXe7cm0HuyYYKLG1vBNmMaaCsdCyx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5CEt+Dh/UY/A
 0cW3US5nl8bZGLY78ak1/m89kIuXsKi71+0FoIcS+IhTv99mwAQJ7p89q9YbTthUTlDssF3adEh
 JV4f9+ArZRTdABLbpN96o6o9z5mBzsNmyw9YVVlwNrNy3GtUEdRziQyD8gHCl3z6cNvWKv4Nq9H
 XOF9lyexOoes5L05aeCfLXGqqWRgDhydf9KS9oTGPNr4gBY/Krk6VbVQOiQvCjQ8sqmtz9Q07mj
 HjRxOhCpx5GHo9mvxMF2UzBlzGmsYrDo+9aFuJdQgziA0h2mEj1Hh9ShbzSSSqY/QDibrbYqk6h
 xpQv4ClmyzoNUTfvsZMaZmWMW/m4Z1KliecIgNiVEKUoUxzw08+mg+tRxNfdKT6uRDx5kFSOboY
 rz39IVVDatSimA66OhqVqyGYg/k4nWCqRYJpUJTMYy+f8AkMcnsbIrK3qu+ORUOyoQjVYKS7rgE
 jaqv4Z9RE2uIR6hGqzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

When firmware crashes, the SDIO interrupt handler may read a
corrupted RX lookahead whose header reports more messages than
ar->htc.max_msgs_per_htc_bundle. The driver then prints errors such
as:

  HTC bundle length 2322 exceeds maximum 32
  failed to allocate a bundle: -12
  failed to get pending recv messages: -12
  failed to process pending SDIO interrupts: -12

The handler returns -ENOMEM without consuming the mailbox lookahead
or checking the firmware-crash CPU interrupt. The SDIO interrupt
therefore remains asserted and ath10k_sdio_irq_handler() repeatedly
processes the same invalid lookahead.

Stress-test logs show that this interrupt storm can continue for
15 to 20 seconds before the firmware watchdog allows the crash
interrupt to be observed and recovery to start. RX remains stalled
and user traffic times out during this interval.

ath10k_sdio_mbox_rx_alloc() already triggers recovery when the
lookahead payload length exceeds ATH10K_HTC_MBOX_MAX_PAYLOAD_LENGTH.
A bundle count above max_msgs_per_htc_bundle is the same class of
corrupted lookahead.

Start recovery as soon as the invalid bundle count is detected so the
HIF is reinitialized instead of waiting for the firmware watchdog.
ath10k_core_start_recovery() does nothing when a recovery is already
pending, which would leave the interrupt storm running, so also mask
the target interrupts.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index 748ba6749339..bb2bb885b9da 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -497,6 +497,8 @@ static int ath10k_sdio_mbox_rx_process_packets(struct ath10k *ar,
 	return ret;
 }
 
+static int ath10k_sdio_disable_intrs(struct ath10k *ar);
+
 static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 					 struct ath10k_sdio_rx_data *rx_pkts,
 					 struct ath10k_htc_hdr *htc_hdr,
@@ -513,6 +515,9 @@ static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 			    "HTC bundle length %u exceeds maximum %u\n",
 			    le16_to_cpu(htc_hdr->len),
 			    max_msgs);
+		ath10k_core_start_recovery(ar);
+		/* Prevent IRQ storm. */
+		ath10k_sdio_disable_intrs(ar);
 		return -ENOMEM;
 	}
 

-- 
2.34.1

