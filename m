Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399226;
	b=PHa5Ti3kqBQFMlyVgyO+88yIqlwnW8Q3sV/IL+O+nFYaYPnaaFjybjgTDY5LDRC1yVuI
	 ciEfvqNVKPlVNwf678HGz2tqpz/Xc/cozyEVEKdj05GqUHluhZ/Axk4v1XKPdkCLWmN5y
	 07pvA1sGdM/CuJsnru00AkNMGRSwitNsrpH/pshBpvWJ41k/4Y0h9CTAh4q5WdJEo9fKE
	 lG/7sw/sb9hY28eWLj+5DJO+vdUU90n2J7QTLqglwQsmk78W4XHp/PoTuclrOkNZvOVWx
	 gF60zFTca8OKO4kkM4eXe4OvVxogGqBRkAQOExmJvp4oGQ2QmsS5kS1itrJmavhhfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=;
	b=U/PzK5MSv2z6eaSScIbc+tQTdj9fwRigdzz5hUd/UiMdUYQ7ab2CHWNGo24oSz/q5F2U
	 M4TWgtxLcMITeyjXUofVc87M07ftSKfkMV7q03MTBsWaibzTw6HnOcGp6Rwg7bYxHn9w2
	 Y6SKSDaLzRINZYnKL9HRS2NjKWnMOwkw2FNjrmVeRGhPAKURWJlZncULMb3qFURsFcZgV
	 zsnB0I0F/z1+oyWZVd9e50Yr/RyMZK2Rt3SzPo9MXPQwi+QDiX1b3SskEC454YlelUQ95
	 1kTpMBILpxEYslYfAC5kSVx3o3zQ9i5uhQqysMSUTl7SSH8lQenatq9U2ptGiH5oncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loVWLiJM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avaU4zNF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09E6606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loVWLiJM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avaU4zNF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23x08732721
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:33:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z6kd0seF4d+UyQ9ePkrxyM
	FKKPUuwijgfw2vdTjKiBU=; b=loVWLiJMe5SdR7GSLOnBOMHnCVZpUq7bK9SZJF
	XFuiDZLnvzB/Udw23e7gegJYhvwiSKaIaTOpAgw8Sw8Z6cz9TiT7y8S7eGa/uGwF
	MQG6oytkaVYhXRFcoyWTQq5HzsVIy6iZGJ7GGJuKL69Vag2homme66e/WHHfBKAK
	Q5nMtyaiaTvo3t8s1u/zHRE0sTOzuIOz/TYFb6unMtQgJ9RCbrUCpcBSrktk45wR
	bqRb3YBVbtYx6D8ULa50QjDyiuqHexLGBObti6F3iqHjnhQVhr0FVSa1YmKeckNW
	YyNmzFeAqUzE/0mclumY7WUxAKBCZcMgAIt7URihOJdAwnTQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjgpbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:33:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so1226913b3a.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399223; x=1798004023; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=;
        b=avaU4zNF/UUS30P5e4LYrPBC0TdwOMh4qdNUOqO+jLJyVB/ANu/iRK9ZLvu6TJVTmL
         AD3phgLc5VLweqP0VRMk0bZ0CduzCivHP5MeXCLqWBjxDR7sDyDDUqP73HasJbOGaRxR
         6KHBy/RPd4CnpcqWVUWWi0ws6wo/BVjnRWFGoNPxPGSf7SQdUjbWRUW7FKVxpYXSqtn/
         /DRKv9loA11dAJ+82v7Ntnml76EQ7P0ItaP7KkyYIoflbjLraktRb8cOc8S6oZ61EoG1
         gVLQdyZT/6s+Lb5psHD81u21WR0QhIONAx4vMAoqPByarzXCw/fImpJGGuQWz33yO6mz
         sz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399223; x=1798004023;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=;
        b=NJEOHWq9PI4A8LO+FOovrf+LxTnrElDyQ5btTcxmq1e/CaN2GJW2SYnSYKvcCz35g+
         wKYODYGWJiRIXwNH3C/ibddw9T+J9ZHBryoS1/wcrCty33bxOsbUUH0ANmfLLunBNxDy
         44ZJ24mLm2n1oWpSg3yZ9VTOlxMkaupVLf8a+CFq6P8IDSQdAoPeqhydOKkhXKotpFXj
         eNu1F7sycgu+YruYSbWtRO6Kenv7heI528W7eIv3myFgD05sM9I+1KaGNLPloHVHGtpt
         r2t55vo1Kviy+bIQ9Yq3398BUBwEZ+INDKARNdmcR1Ged5ckGS/zj4HAdwd9X814ijbL
         Qlyw==
X-Forwarded-Encrypted: i=1; AL+hErEsy4lz4TtpYpm3fBd+62ohvHi9+rfMvhuW5JIoF0MMuwjnKHBJAF1xPTCkK0DtsetVv83d5mhFm3k5tf504g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqGKw1leMqazkgN/QlRM3dtiUQFhAHU3m890O2TW4ek6rqQjRg
	Qa9gIqU58ovXpJzb5z06M3j6A3SzF5bFha8S6WEsPVqzGi53A8Vh5Jb9L2h0kGK9fvYVwm/3K4B
	+b2kL1GO4PKe9v3mCWJ2JURxhtcTe/12zXK70vxBU0SymQLOp7SoqchYjr6w04wHPc4ULHPlZHG
	IacQ==
X-Gm-Gg: AZFdTZfLnFf1fW8V/Idwt6ob2doBj31hL5+PqPeTR54f+9B/S4binvh63TaxxgvH5+b
	tx2zbHH5wgujxO7lehCqtRZNNb3U0hLZxBWNR2iJ16xcgJQb95iDrLiXTIP//2fK+l0khnyKtEE
	Toowx7lMmRm0F8drITj/zPiJATOsy3S3EovrlTqnGPvqfg6uzMrclJV26HooNDQRylZ6zL7sWQT
	sI5DFvA3/uin5IpGRgt9umSuTt05e2AKfaoEYuwcKILwZpV3vv5ATodV/XmJDkghUFcoDOct2f8
	qDmuKPdWITea4rt0u9F4nrLNEnK+/DXpVS7/xZ5ua2Sy3onLgNt8MfbyWlVU/cKBHJoTjxM8EU1
	/QC9DfjqKA/ecVKitibi8q/TCXKs1giin1SQAl2hVKH72Z+nYc1oolIhIcFvzDH+8ovAIw3x2tY
	DIEXPEnXHcjRdK5TTDWlU/WhTQdMF+pbYkRLBUscQneg5hQcBvXHk8gxNP/vXNqj//X8WJKAst9
	UAaeqZreRM=
X-Received: by 2002:a05:6a00:3c86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8f0a1fb880emr999488b3a.38.1797399223243;
        Tue, 15 Dec 2026 21:33:43 -0800 (PST)
X-Received: by 2002:a05:6a00:3c86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8f0a1fb880emr999467b3a.38.1797399222713;
        Tue, 15 Dec 2026 21:33:42 -0800 (PST)
Received: from hu-aarasahu-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm3907372b3a.0.2026.12.15.21.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:33:42 -0800 (PST)
From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:03:36 +0530
Subject: [PATCH ath-next] wifi: ath12k: Clear spawn state on power-up
 failure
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
Message-Id: <20261216-clear-spawn-state-v1-1-b61f3ac3736d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAK8iImsC/yWMywrCQAwAf6XkbGCzh/r4FfGQrlkbkbVsUi2U/
 rurHodhZgWTqmJw6lao8lLTZ2lAuw7SyOUmqNfGEEPsKVKP6SFc0SZ+FzRnF8whD3s6BorpAK2
 bqmRdfs8zsI9YZHG4/I3Nw12Sf5ewbR8uqm/JfwAAAA==
X-Change-ID: 20261216-clear-spawn-state-f0fb719012c8
To: Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: udN4LKzuw16bpDL8Klg3f-BrulzNQ6tS
X-Proofpoint-ORIG-GUID: udN4LKzuw16bpDL8Klg3f-BrulzNQ6tS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX8zfuuq11XPUq
 pCOnJlGihsdX4ovNgE7S0+g3Q7HoVBCHc3YZXJHw5bijXTspRQQ32aytsm+iQ9eioctDpwZDXsD
 ZXmDpzBYBg1Gv4P/ipS/enYc/B0eerg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX2sA6IDFw20r4
 fOIz/fIaHcIaV+pUEZuv+7HRuqWDcLd/oc24A5dg1Ob/FFlD//OygHid1wyhhYVEnkATvjAPvN5
 F2uyCo516z4B86gHDSkbPyBbZwyrnKIAp24Gx9s/9423QyGdlMlzC+11lgpv+o2ZfZclzrOrEPp
 TgOQMbE6kA/2ty39Sed2eiJJfUcbOvUSzLH/EO+96UGUpyBntpl37ojuWqvR75CQHLRe8p4hfjV
 1GH8TxR7riPWouhyojUHrVUusYJ/C0FGI/gjhoTXSwJvgT3FoBlRzJhK0PwFSI0dWugHvk0d0si
 U5tlOe808RZGeez8kQbpDZg8VPhXIZoe0iCzjog+NjIW4C1R3iDewm+8O7dNQpRAFpIEmbFUCMy
 QPiWHtaBUcIQJYF6SlwP2FwdHQHqKp1Ea+MuQbmDxrpphVqYIrRSGEI2LeiEGPPOPNybs2Ym29f
 RgMbQFGKDIyQz9iq8pw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2222b8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9jUCgkYR78EaxrMQXHsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

The AHB power up sets spawn_state before waiting for the UserPD spawn and
ready completions. If either wait times out, the firmware is released but
spawn_state remains asserted.

This may prevent a new low to high transition when spawning the UserPD
again.

Clear spawn_state on both timeout paths before releasing the
firmware.

Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01322-QCAHKSWPL_SILICONZ-1
Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01322-QCAHKSWPL_SILICONZ-1

Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..6ea875f13c66 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -512,7 +512,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	if (!time_left) {
 		ath12k_err(ab, "UserPD spawn wait timed out\n");
 		ret = -ETIMEDOUT;
-		goto err_fw2;
+		goto err_spawn_clear;
 	}
 
 	time_left = wait_for_completion_timeout(&ab_ahb->userpd_ready,
@@ -520,13 +520,13 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	if (!time_left) {
 		ath12k_err(ab, "UserPD ready wait timed out\n");
 		ret = -ETIMEDOUT;
-		goto err_fw2;
+		goto err_spawn_clear;
 	}
 
-	qcom_smem_state_update_bits(ab_ahb->spawn_state, BIT(ab_ahb->spawn_bit), 0);
-
 	ath12k_dbg(ab, ATH12K_DBG_AHB, "UserPD%d is now UP\n", ab_ahb->userpd_id);
 
+err_spawn_clear:
+	qcom_smem_state_update_bits(ab_ahb->spawn_state, BIT(ab_ahb->spawn_bit), 0);
 err_fw2:
 	release_firmware(fw2);
 err_fw:

---
base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
change-id: 20261216-clear-spawn-state-f0fb719012c8

