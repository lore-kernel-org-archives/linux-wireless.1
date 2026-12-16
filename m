Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415603;
	b=JOquDF4I4BCNyZRrDzVor9bqan7+AQifLCa+Ws9PEW3FkdTr16TbBRSTFDmyuXLTXHMN
	 w+TfzKw09xoPnVPhvd0gKjgoLIN64unDnvnEDuThsy4c5sWbxEiGiy36SLSO2iezab/5I
	 yCFohjr7A27NY5mI+RqCisXvbuO9oGkRnMOtb+HV/I3m47052o4UYZkGyg9V1l/V/PVfk
	 ++Vz1HrrSkIgOWJwVbR/XNRg7m2BULK3ZUfqDPr3h47VeeTG4Gb1eSpOzUNeh+Ar2cMec
	 9NjYeh6cbHiy7jiKBbDP8kSfKN9xJmH86axU04h8HsZozj66g31WpKLwE/iKISNU/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=;
	b=0Qh1g8yrJ3OI+1mA/AKCGwpKEXRhhxhaat+i6JJ+KGW682ioEHA3CYN/NHLR3T9TgNH+
	 wqsH0G+fFJ1m/L5ckFktqn4pwXh32Aqs4TMBQwjbrZpx29G4iYmR/Tq+twZTo6QdwYTdy
	 Hxh6Xog190ynX7CTJ9+GhG3MuwvYHbGqylsSKewlKTfcLOI+uAincYpplQcDcCcEnnyCj
	 /6gwe2lHcAzh0NtZqTj9WQT6nEtnVMOQnszNy7UATlke1DYoXwfePiLz1BacAIWhmB440
	 hx91IQD+PFIul7IGarZbAJA3zgimuPrsi/edBPfZn9dsTyC5xkIjfVpzxcQ0s2DspCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfOiEyfF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/txq+vu";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1CD606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfOiEyfF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/txq+vu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6X43805097
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LlYAo3fq4qRFcoPIHSv4M0
	FTqE0mjxHEWOVgiBdW2ys=; b=mfOiEyfFoE+OLbmS6QvtN5l1kam1U+nYkaXiyG
	PHZLUf8qGJFAms5/asEgcxyDNqVwX9bXV6fGkyfXZs2SDJpTWh/nBnOsd35tNY/S
	hilrvRLtREW6wMYngtgO7qZuBtd8bBBRZBdBz6VtCexc/64jfNK0X/h3Ns+pF8o5
	k+MYqI0jwx3BB2r/deyUiN1yRNOTQzYRDgz+rh7EXhnmk+X1SZPr4pcMTqlD91Od
	sfaxteJc0NPOqgrK+k3Yh1y48/hb3JyhwVhd4Q8T2TxRPC6D4Y+yCvmEe20tfJaV
	7ronroR3QkGcNNF71cWxHy4Ev4lH0Bf6H79BA4ZWmrNeLfxg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs206g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:06:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2328461a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415600; x=1798020400; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=;
        b=T/txq+vu/S2GEnBJrQ7olSsKs12QdJACGPsjhRRbDWEh1hwhzSI1fQHmr+uKzOPhe2
         YERfAOAQApvdMApJmMF528XecAGktt0PFiUNsdln8BciQQt3PKgA7AKFDwoXlO/egb4I
         M68iQmMqyx9b4M4pFBHWvhHvfdlAhSIY+eER+Xf578p+5VZT/IEJwOPdpbzC7Ju+zZAv
         F/In4YitOeq77BoebfTtH7chaVaajpsLFeMMivx5x8BchdCVRwbSUIR+3PbF6ubst7GH
         ZyNf6YIoiSzwCNjjX9G8kpHVzsXOVpCdhwBJSU1vBAvOT8CXnGslvEfLcAwkIje5s3sE
         oahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415600; x=1798020400;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=;
        b=nFZ3SJyGxituXFshWtdFuEFBjd6+Iy8QaV5zuRdnEpNbS6sva3t7BQYvJV5OBCOGgC
         07YcYX3y45GZLgKC4FFhD+V37N4LLl+dCf2LEmF6fP0sHfkL9tkeksCvbJHIYiDbHYeb
         KgHQuBpiK0C4tcckfGC/cDBOHJM34kxlezs9OkrVEmdrX1r91UQfW0EBe21dWWg6GR+q
         c94OmUPJwKWGfnjVaN9YCIgtq16tmy/sV6sFveBeLzmdyw/vCEx1rBfjZ3p9fyKE8qSF
         S2NS5JAPCUYhjAPtugnIJZVxvygxBAz47HHjIJFkBbWukuw9vRQxIH+yRBMQlUoYs28S
         U0VA==
X-Forwarded-Encrypted: i=1; AL+hErFK1EyiNci/mjSnVMzE06u/y7GE4CLyKVZrxaXIUmfgJD58HdZySvY4Q1A11VHkciGSqlrpBSHHGkkVBeOXqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0eCBFEFMSiLjjMuMkJwbH/bZtBANsZvmNjnHh2yK60DQDPRqs
	DZEv9NhB5l7Ili4aUdr1SZO2vSkIWjRD9aGOWC3PBoCuTguAAODPClzm/lsZLULY8oYJXuImmMX
	Q52f/FcFiioVX0Whd4GPgb3+FbnB/fg92vRaxsbzvi1qVzrAvBN+L86tUz/CSrF+68pyeRg==
X-Gm-Gg: AZFdTZcFS6Lo4Cu4Tua5LUxqCs+TR/GcqdTiDGJNuw6BBaH1SojAiA9bC7MM3odFWkI
	6BjnnSSi+thopO6wH72EsPutdpOIFnj0cH09p8sVTs8/2t5a93qbgz43kXRl2mXjZci3N3xp4ow
	9VNTD1JkYAzytxbdaIeTfqexp5yrVsq3UP2mykzBFLgVqIVQJYAaOfwYm8m8oS3a5rY3aXfWCYd
	TjHxxHihqVhTzZ1HiAvhj1y05X2e+RHHT3f97/DvG/CjnFF7pbiWcrjidzbYO7roAx/POhBcty2
	4+rkPzuEhn2FxtfrpG74xFaM5J5KYcxIZb9rJrgY4KeX07J13T0KL+5DI6Y/eDR80nQoTlF/u2r
	gU3PUcLD34Yt9Ui50HxaGxRJUXEC1OvNpWl3ieGNWZ00s5r7WcTEWNRNASq1A7yXU6lji+37N2B
	d1HyB3uejV6TH0tKgoOfIo1oChtcoxR6xc06Pi3LZQF4r/PwcfY8ZNbTLI01ii5cKil1Lg9I4y5
	/ZyX7Zf5g==
X-Received: by 2002:a17:90b:33d2:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94c96e4e1mr1300616a91.10.1797415600343;
        Wed, 16 Dec 2026 02:06:40 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94c96e4e1mr1300592a91.10.1797415599774;
        Wed, 16 Dec 2026 02:06:39 -0800 (PST)
Received: from hu-aarasahu-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm9442731a91.16.2026.12.16.02.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:06:39 -0800 (PST)
From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:36:34 +0530
Subject: [PATCH ath-next v2] wifi: ath12k: Clear spawn state on power-up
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
Message-Id: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKliImsC/32NTQ6CMBCFr0JmbQktSVFX3sOwKGUqNdBipyCGc
 HcL7t285Mv7W4EwWCS4ZisEnC1Z7xKIUwa6U+6BzLaJQRRCcsEl0z2qwGhUb8coqojMFKap+KX
 gQp8h9caAxi7H5h1U7JjDJUL9c2hqnqjjPrlnO0vRh89xP/Oj8edp5oyzRnJTKl1WpWxvnih/T
 arXfhjyJFBv2/YFxs2109UAAAA=
X-Change-ID: 20261216-clear-spawn-state-f0fb719012c8
To: Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2262b1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9jUCgkYR78EaxrMQXHsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: CIqljo0OdHQ-Mt6SxmK0EFXcdDrzKhzS
X-Proofpoint-GUID: CIqljo0OdHQ-Mt6SxmK0EFXcdDrzKhzS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+c2V8QYr8eVm
 s3/KUoRdj2fPwduviAzZjQ9lwCn2CAAlnV2lZRvosGhWabHQo0UjO1W3ijCop+h6RLuYTtS5YXy
 Z8JisfvjkRJEyjXBKhM/sdPiANy7iUQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX1pMjdkAY5rDa
 W0EgHMbR/CXaPcwqoSwKLlVxS7GJbZCqOFb0ZIofqKoRIV6DbhSzAt93Ew/oJzFig76i2WH3nZ7
 4hTbsouppJpQomR6PWSa1pgtTG72mIBz+xfUavHFR/CRT65WV26tDKHWsZ8B6Lb3hecS7OpxaTv
 44ViteK74sVKxDhcBZ/JBZkWgB9fK6mIbgopHxvnWXRmL/nrtXkMbKJrLU2MVxMAy1CKe3f6uvf
 149GHDLr7s8+UdRdqf6m1HG7fgeUli6ia7lubUpFal95rv7I5FOP2oUazJeOAfR3QTTmmnYn+I0
 dBFGcsXzM3yl6njlvvasN4gzhf0qNiy16KVh/rUuIht2x1D5w3oOIGn4eVbjKvCsJ7MMwsrEOMO
 1WOeUKwstfN0qF5b0aMox63Ky0NWbOwaHQDwEtSDsdzN+AkdV0Awl8VF17GXTtHNPFOtMCvmBPE
 9e5dXGhCZsvB3goGvVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

The AHB power up sets spawn_state before waiting for the UserPD spawn and
ready completions. If either wait times out, the firmware is released but
spawn_state remains asserted.

This may prevent a new low to high transition when spawning the UserPD
again.

Clear spawn_state on both timeout paths before releasing the
firmware.

Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1

Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
---
v2:
 -Updated the Tested-on tag.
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

