Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267819;
	b=qok1lCphdY6GD/nqtd7FAXtdSSSaYfu8rue4Q8/ylxSAnAK39vb380BlHog8vvCK6Xqo
	 4J/+Qam67NoySFdRppElto3oMITROWnVU01RfcRgaxSuLy7rSAl4aX3on0CyPlMKRDaiM
	 MyD2XWKce2x647ERfGP8aMQvj/AES0/DTS9lq+VvA+gXLT0Mjxgp84GACe6PoLhFa336T
	 0krsst7QEtiGZcd9B1pejF2tHK2JQofnuxZn6tKI0KKFOArecobhZgUw3P/bn91i6mVPW
	 kTqTq/hnqxFkOU8NouFLIVXe1nqxIKw7QEkvmlcpxrvyW/3GwHFjjK0f3aCDS9nvSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=;
	b=SDRJgRgjESqx3dW7bCpUx5+Fqf1Q4DIOvz4yjl7tsdbfS5TyZ7VsarhscbaO5WhiGdGg
	 zrNgmacfFL4wyF9kDMdRP33Dcz0yl0LfNBGnAu812uCCxGMkBzvYPwdKMekHFklP3mUDM
	 3FnEzkglDSp4fIjWZ3TCp7X+R6ag2Txv4NMX4lbyGzNVzUCqxLk4XoIlARk4HZzsmJ5Wb
	 qrbs4XgxbVQxkDJh6OMrgJWx86AHtZ0m+TjD71pnF4gbnQ2x+uV7RH6iEe8X86kOWF7fs
	 YTOgm49KUtlpFLEOTbwGLUz/XNPUJfq/75LwQ+mLTFy0Z4ITomE5fq60pUC5BFjFe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyIq87kK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPLdPv9x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D998606A339
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D998606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyIq87kK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPLdPv9x
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBOJ43451139
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=tU9URVWJkQI
	eGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=; b=KyIq87kK9/xANQRjgD/cnNSxF84
	G5eRN8LzDPcbbedKoSnOmbld3Abf/8gKNs5Cm6tA4E6hZimAoYfIZweU485wvmPm
	vpFWMb5djNj14LL894N0RsdMgB2Seq/yp6eRnOF4rWdBLFSrfd8ZwwNqxxAz7oAL
	e5M1KMFJ7K+InYCELDqwrCrFEPIUv4eIj+bUpOQmA9SKjp5C5oMzxToQTq4/QqD3
	VPG1R3tYfX4XB0FelYEZZPHgkA5S2DxQzWzczbnWmE1ZXCeLE4rAsNBrC/NEwuNJ
	BxmBdxSSwzZXCzcE5alwETZN01WNkfTiorZl2vNnfE2Gt6fl2QrmcqL9A3g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh3pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2243056a91.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267817; x=1797872617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=;
        b=RPLdPv9xKR2CsXDbsXZeP8dA/VjTnFNQU3EWjpzpt4lxjs0H+vsGHvoOY8BfMzmtcK
         rlsb9/7E42AO6QLOapyiVQcY+ERLlTZvYPk3C4PWz1jd8pvEj3ruiJTzYdLmv2cSh4NP
         dCrtb8gno4QD4fvjb8eOUfkFoYFRezVrouNaeK3zUhx0BoFwIBtX0KOWzishZb4czTQd
         3Q84HnlfQuM2hn0Kk/7voppUk4AENTqCoWs1D8Wmh5862qOrOvGd91R143LXQ8XQYp7X
         mnguFLWtxazl4eePZ/0Ra0KEetOx/CbAl05+S3sxML1GoWU6TI5lnvfciEK5Ol2Gtxoi
         4ujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267817; x=1797872617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=;
        b=plWPBV3ILxt5AW7yEqtc9BEUTgBTCMbH01OdH8Peks9WcTXHz79ZwF0d3LzyTRG3CX
         ww7F7G3rRwfswIMMoQURD2RI1ogvqXCMMutxcCM8S5wa9hivk8kUSkT2NR3haNpTNBeJ
         IgZeaoQNGyObXtZaZKRurNLl5ovEIYA2o1hjEITNtU7gMMQC7b8OUr3K+Oabr17C6zpo
         Pg6/jQd1R2/uqJQry6zVmb6h2IMazpveHanPPMOISHydgb/pBvm8mR0v/XnzDWWKAS0M
         50RmwCo6LWizIyjVUe0AF8Y1NzRrBLpGodqe9bBLxh2V7fhqzR/Dzj7A6l6J+n+UULhE
         wAVw==
X-Gm-Message-State: AB4q+uFWnnxfX9clrmkwfSvgv9Qvp6DF7y95cx1jESMpecDlfUL/CRSE
	CAfCikmwBtuiUlPg4EY9reI0W9BoYsvs+wftstMW4KMd+nBJagJ7eNp5hrtsS4y4dqLMxavP8CC
	Pglocm/u+64LmdyzMenWHndMNFUfuFfajZJtTSv15vrfLSkfPTy8LYjYlps37FLuAz4CQXYoT/e
	Um7Q==
X-Gm-Gg: AZFdTZf4fhWZGKMZ6LVOcKIE/KvRHQ6IEsLbFetzwUrUQjkvkCUV/ZYPpZ8XjRy/zRr
	Er4zQlUqA59RIYpAcyRZ+9wqt5Tv0V8Ip/sY0s3oRgqS/9Gz5RgkImGxiBMTuBB2fnw51I9hjgQ
	VV+7nMo4WX/TGjcBDjxydJfx2m8Kt9iIVKeft3KqXv0p4MYrJVL/bYpqcfJ/Z439aODfuoXrMqd
	Du7vAYwGJINlr2d9D0lhvpEbo4waHxxrKAwfDBHXDkBeNxXxxnfLDD//R4+isXdKBRZYy7iRPAZ
	h166X24YxKwpprxo80Sh5dTKNBp4QtfpjuknroQ5BzRNxNPGJs1rsraL3a2zA4owinfGIkZxRlB
	SNZfrbGXBJZGs8X50wOlehvr1zv//lBuUEAlfWzzvN5MoH2KQjR7kKR5Q+Pxmd1Qd+Ax5GO2QZb
	XAjlYEW2Gfgxg1dcR3yIEr2ISq3wu72RCJ8wfTcPbBsI2oV7BPJNqBD9LZUZU43HpE2w==
X-Received: by 2002:a17:90a:c88f:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b8e9b8ebecmr5454039a91.0.1797267816651;
        Mon, 14 Dec 2026 09:03:36 -0800 (PST)
X-Received: by 2002:a17:90a:c88f:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b8e9b8ebecmr5453968a91.0.1797267815448;
        Mon, 14 Dec 2026 09:03:35 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:35 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/4] wifi: ath12k: fail RX setup when no buffers are replenished
Date: Mon, 14 Dec 2026 22:33:05 +0530
Message-ID: <20261214170308.676922-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: OomWlL1e15JvoNpUSp1BESvDYdzIxtry
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX4lwt1ARbhUSx
 q19MICirEdXvVTKXJy6XAV3vhUbd34ZO2IULq5aQ4euFZ6Nno4K/89vgEQYBXeCA6Gcj7XFS0Cl
 BVn/HjOePUTlruTyrvRiXrGNDqkTiOnFcavdIHXHRpsEUs/meY+vVh3Ke0INfsM7ZgJ1f8XXn+X
 U8vJpuoTe2ROgmt2+SgkUqH7ieUt+aJiwKKaHhNhEuJNBzdCsM11W6W02xgPr+NsVrJ32BXVWXs
 jf93z2+J4SKU2SwPK07F1gHDpzpA9N9M11/exbswZGxEzIbyrl2GeDOEp4ZyGDD7iAwyH9BLFFW
 QktdrKhJFRj8PgyQWW8o9h4DpGcSv8ljiuP8wHGfKkImR8TuANkZvWyiriuNWRepEKjhZaREhLa
 3pRoBPD5PNlPW5RkQ8o5/KLwvMwPuzdS2CI7YA8x6z2CiAj4xd4oQa4UoCITvnVG+F39Wz/0dew
 YZUK4zAiyVcJn766m/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXxd0qTxkJBLSU
 TmGlqfDp5oiqocpwEQfcVGKCK1W5/ZpvAAR/e0jvncZ+nAzz8PGTy3BL1hfQXsfhRTqswF8YYGI
 omOM0X3NT+I1UXHRFWpyXuDnI0I3myY=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b202169 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=doLdKHgxkAnkZTrYugAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: OomWlL1e15JvoNpUSp1BESvDYdzIxtry
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

Initial Rx buffer replenishment can stop before posting any buffers if
SKB allocation or DMA mapping fails. ath12k_dp_rxdma_ring_buf_setup()
ignores the replenished count and returns success, allowing DP
initialization to continue with an empty RX buffer ring.

Check the replenished count and return -ENOMEM when it is zero. The
existing allocation error path frees the Rx rings and propagates the
failure. Keep partial replenishment successful and leave runtime refill
unchanged.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d..564087a2bd3c 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -237,11 +237,15 @@ static int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
 					  struct dp_rxdma_ring *rx_ring)
 {
 	LIST_HEAD(list);
+	int num_bufs;
 
 	rx_ring->bufs_max = rx_ring->refill_buf_ring.size /
 			ath12k_hal_srng_get_entrysize(ab, HAL_RXDMA_BUF);
 
-	ath12k_dp_rx_bufs_replenish(ath12k_ab_to_dp(ab), rx_ring, &list, 0);
+	num_bufs = ath12k_dp_rx_bufs_replenish(ath12k_ab_to_dp(ab), rx_ring,
+					       &list, 0);
+	if (!num_bufs)
+		return -ENOMEM;
 
 	return 0;
 }
-- 
2.43.0

