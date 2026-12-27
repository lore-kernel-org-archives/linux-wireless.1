Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397823;
	b=Soci5GrfV8XfHi6O0F8wGn+nN6iE85p925t87HLQOF7RuTsniula5RGwCYKCSmwleMlh
	 jBTyMbquuw6NmS0w5C4GDVnlCrWXGFyz8TGxARWYpuuE84eas1REx4qY5LyL5b/GELKuI
	 jW9wBqAl5ECFVZEUXJj2dO9teI75BWhwuBB9ds/YTmsBElv/ZmQgqh41F2jqtPhFtfwpp
	 aN1378ynyDyugDAoPVX0Y0soPN4ECGgpMGvWKAEvHAjNJnr7DQMiG5hNhYjaX4hA6YpBr
	 YIdOzCX0Pny8+Sh4Q9yjIdsJnIgBl44Z99QT9AmVAakPqDh4/PlBuJ9u4LRthjsMrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
	b=PnXnnUbtverQpdFClfw5WtWY/MR1/hvRg9AFZpklgKD7I0zmyec9p19FVYoCDDbLr5sT
	 wJrS+vCCvgOTZVvmCFN4dT7xmoGPsNQoecIC6z0IgSbwpfkj58WikOTVdUpw2NQHjXEyr
	 mZqrsuNl5lPI/Gqa7gc0TRMU5GwG03dk1vEb5aB0tSlQpLzd1HQ+GBklHvmEi34mnVekb
	 xnhaCoYaHt5Rqq1m1SSPHa7Yj/5N5yxnMNdZLAX7rAC9ms4j08s1Dc61LJPiRNyJkferC
	 W0dqKFk1TrvkjiddBbv14PEyE3ar0Mwk2sfkIkeDeSOeWMeS9kNdBxUzu054LyLfVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOKkaJ7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xgw1dSJf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65EB606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOKkaJ7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xgw1dSJf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBm4cP072779
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:57:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6NO+sWnNGdAs+I+7SD9juC
	ryuzi10rEYtycANe4Q8GI=; b=YOKkaJ7z1nJ21L/oZmqWIG0WjEW8/zPd+JqTzR
	emFAzo92w77Cv+/vxyBYmTjtDb+KmXwKNsnHNRmG7N53wDGc24o3ChhrzSTNNcJj
	5S2iwyZY2xy1xAJ2eUG4DAj18duujyln5KAFACSHcy01xfFqNJcXi+JvAzpqOcI9
	fB5EStxhI/O99B/GuhTBfHZa/liAe4hEP5M6hNNzqvhQaby6UiyHE7Pns1oQcJgz
	ybii8ynzuiegUGl+SQeOIsXZPBOsSiU91y0ThmM+AE+rbaEUPerv07YWAwkEwATp
	kfNepQwjy4gS8QPEcESeCAI5Rtlwmx6BKJp6BY3ZWjOfti5w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0txmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:57:01 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9541f7a9888so640742485a.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397821; x=1799002621; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=Xgw1dSJf6DXaU3R9kTTzxS8hnCkf4N4R+Toy3kU6IChGaah5wGNIKZt+mS3trX7IcO
         kcBpKWp1zNi3hxuYzrHd5Qa0jqRNoLqPQeN1HwLwKzFqyJWzoij1z1rAVY/ndXByQnmh
         hz7IwpNNlf3lV5eNOg1pIkjsDK1sX5R+hw9sniVQ3uIJ593QDBF4IBjiArVIW9iElwng
         vSEw1u/fyLVc354R03LedX5vshbKek2h9J+BP6EQoZbumdYONob7/IyD0ca7+s0zuEnX
         g+M80HxMFyK3W4vZj3iti7F2RioZPXqviV7+wo3QRJ2p6p/QvHjAwZMm0bzkrD+Zyy4f
         HnoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397821; x=1799002621;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=ayg4hafd3wOIvLHW2SA8I//6p9kwsumO2QS97rRASvoKyHIyPMFEru0sPNGMe5gqZZ
         tNdRAndMBJf1Ni55o38BJkVbYEkj3/95G/uhWfupOokTdUat2R0kTw83mx/2TWCUBAC4
         y+GKtgoA4NKJ95vTlFBc9i3thjELdHUjc1DrO9YDg0Pbql2Q1zaqRqB8w/1IVZg7nREv
         N/npHnqWVzvTbn80aR5FZCrGalSzXwui8slY6pageVKmzHnoLNJh30iVSz/XfllobU1C
         /CMLgjiTj9w9f0LBhjbueJoWQZeV/gbzi93k1ysX059nNOgSU4k2xT9y83j5b+nVBBG2
         69ww==
X-Gm-Message-State: AB4q+uEDGDf4QuQDVGISsPH2kUVK1ctzr9kxLTWcpmRRsWZw083Jpnah
	NspHVECrxpPE1hPgEjBWTUXqH72kpRdNyefHFfM6GemjWinbd6iSxTgmPDSvH7vFZAtJjnkFaYK
	kiaxNRSR1xOf0VJT41AWjkhaMVxapnutPi4+FywaO+1j3L/cxtizAW0c/RBlbH+LDTa+CuRTDsz
	DgEd8K
X-Gm-Gg: AZFdTZeWkSpfyUu2uBKqTTaAj0FEeiVwIiUyDt5eImbMfPcZJx42FfzThw8Yc9hy/8x
	IbZL5sUoI/DH8g1iKCka5lgB1yjOnos+2QbKZHtYR5iRvdgtgah7PJ+7FZL02dAkrNiu3w7yeb6
	crRE7RMJ4ia6xpY9GYqDc/lBvBkdN4oZZzr93Qe2FUOzh4N9ZvYjphsA1MtioT5gSoNF3Ew4siy
	hkkYJOQY5fjPNPMBT7/uJbg8SlFadYY+9Pil1HazNr+wnsyaF60gnU7g5J3JvHkJjf+TKyuGdGO
	tv0OljpHXUGZRTpMT4OgLgU/+xipO9FonzJ6Evhos261SaE/d5tD7ZYrbuKzvFtrNSU7XzkdGV1
	kBiNH6SroTRNe7l6t+AJf9qBqCJLa4ADIhFx9AT0Lf9o7m0PgtHuJdGAtPM6mJYeyASr6KBRHpV
	0yrQF7awHpDMkRv3Jc/OQoqAPg640Gvf5sQo6MAnf2xqU3h5v3z2AJaB3Kv7TuPGt74t9kmorB
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213804285a.4.1798397820650;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213800985a.4.1798397820116;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c775898a2asm17282711fa.28.2026.12.27.10.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:56:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:56:56 +0200
Subject: [PATCH] wifi: ath11k: add sm8450-hdk to usecase firmware table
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
Message-Id: <20261227-ath11k-sm8450-hdk-v1-1-51011983ec6d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHdfMWsC/yXMQQqDMBBA0avIrDuQBKvBq0gXiY5mFLVkVATx7
 o11+Rb/nyAUmQSq7IRIOwsvc4J+ZdAEN/eE3CaDUabQxpTo1qD1iDLZ/K0wtCOS7by3lCvrFKT
 uG6nj4/+sP49l8wM16z2C6/oBFGJrKHUAAAA=
X-Change-ID: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uZuFWZAOOn0WcOJz4JvG1D0jmngRR6UD75L6reqIaow=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV96UbvPvZLMcUfBviEW3KI5+RCQ/pBSnbgil
 T11MdbsDxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFfegAKCRCLPIo+Aiko
 1QE3B/0eqPKxgehA4Rx/0LC5mgaCVwbdN7CKfuR/qHb/WFDQMQRaBpSs3+czraxxA4ebAknf3K+
 mVRw5atB/Oqdjk8a8llw1grSurfTy4Uuf6/pe1bDbDi+TNcQqbp0LnEc2F+jT0d1F2C+GtPR+HO
 RW5k/spxuM6B40OmBjipjkRF42kOgs4WvyXyZe79F1Cr/yI/YiZvNqW94o6puoS5a08zN8ah8k5
 sLnsLl8mk6bCmjez1IbGRwMUMvEoMcE4oLrAv0xcCug1BphJenh5YmGPG6UhxOAkU/S4zy8i3a1
 f+bsZzZMIi2KscGIbAjSt3dpgxDvztRwNLlypmIbLH6Qd1wp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b315f7d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OmfDWemAdIdMLaf02YUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX2lwL0lpOdlzq
 qZR5AHkBTqQeog4o2MUHmmiF9gsKW8Fh80b1B4jJ06SR4ITHCv/klhZQsRMrD6yLpphz4ayO+T2
 BshlwnYIVKcsxxI/0pkRMEIQX+BjiBA9DMvTr93DRP+t5ydtlDfgXINPSkRteW6YPhxFI3aipIU
 uAhYxRZ8uWBxCgZ9NNxt8GJIbo5tcluOoOeQfRwwKKdFan7GiGB2Jtl5lXR6d0iBZb+iQMVollx
 AR4mp99VCjjltr2BC0bzU2zQyLQnnQqKwIeTlVtSh5z37pj+Y0Hq427XL7uZWyQL2XDeCNxxEPR
 ZmN06rFH/1dP0cjXZwmWBuUrOrA6Z9GrTgXKFk0C4A1Eqrtc7bxu7GkRW0EAtQLKu6UjD1mxStI
 ZYj446Sa4DMQ+gKpAbQDaZCi2BN191N6cp9wJqwtaDg6zMIf0/09tqCOhzgJMYgIMqn7an68hfg
 JelgHSPuWwplDsGv68Q==
X-Proofpoint-GUID: IJ4Wyb8br9Gbx_F7T2bTpEgweS8jYo5o
X-Proofpoint-ORIG-GUID: IJ4Wyb8br9Gbx_F7T2bTpEgweS8jYo5o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXzO+hbAefsdc4
 7TGvaLuJhF6FAOtCR84OfLQzMy5REzzWpMBFBPEIpDJc13ti96DHd1u2iSZWX/K9OyQ9MBGy36t
 u/Q1QTvLpA11g6GFXc6W+vo6hNmNKPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

The board files provided by the vendor for the WCN6855 on the SM8450 HDK
are not compatible with the standard WCN6855 hw2.1 firmware. The nfa765
firmware loads these board files, so use it on this platform.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..c2821f50041e 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -1055,6 +1055,7 @@ static const struct __ath11k_core_usecase_firmware_table {
 	{ ATH11K_HW_WCN6855_HW21, "qcom,monaco-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,purwa-iot-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,qcs6490-rb3gen2", "nfa765"},
+	{ ATH11K_HW_WCN6855_HW21, "qcom,sm8450-hdk", "nfa765"},
 	{ /* Sentinel */ }
 };
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0

Best regards,
--  
With best wishes
Dmitry

