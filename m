Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573163;
	b=Nk40KF0+6SxEj0aXaKjdpMCfrDTqXKIJ0L7zgl+5PcW68Eu8n14QAyYSV79Go4/UzFB9
	 ImLOG9rbkeg9zLhklckVo+SDMW8No/Ln5nnD+UoEKIQTRHdEafZ1yk8War1dfWbJO8Zwj
	 eNXn6qi/sFrYIYf3yOLhtA00YJjxuSILPwCU4iQEsocoI802aNugP2wy3UyKrVGvtMABl
	 KZO3JWFgpE++HmRSo32VIV3oFW8v1dIhYMEf+N5pL++hLsTSjHBZJBdeCxA4TABfEQIP5
	 ernBs6ERquTiF1tKp0/BItN+68BGjNATHUT6TB3oK9MftZgrSdDrZGGJr5im0Lh4sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=;
	b=aU2XqepxKmbpD3z49CfWdy0P4hoCrKIeIU5cKWaNFys5Upq7cC8e0x4d6ZM283wbrHX8
	 NBFExFJCfJhzj7UK8H/mB4wZotbPeAQ2xEXRzkoK2QRtLKdgBEHCKM1VxZzD0sgLH9q0E
	 87/zaF2z5bW9xfKBN0AHsD2vUISuW4LT8Re6KoiWfnLBOyCIk4oxS7vqL2A7kBqTP/PrL
	 GjYBR2wsVMjtFtpVVBP1zLn1owUAfL3p/WYAC4ckb6hnVwSksmCqnb+GfEflZlNlL+pfz
	 HIHWFhxHlgO1RRoR3ju3cM6iPIxSPWNDGKTLx7w9XEDaR8ld8vvSLLMbjjo6DcxYpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o/oGYsoN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fnRIYYhL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A58606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/oGYsoN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fnRIYYhL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b4xI938189
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=; b=o/oGYsoNcCddkWRC
	cZhDjwfgq9Uj2ylpMX2ADhJacInePToNZ2DFbxHgwFpz+rPtGGxYcnqdkjkZhv1g
	t7IBYmYIf37mGaq0Mmdkct7WB0C0cegkB0xuD+pw/UtK8XL8cvUXq3ETO9ot3Uc/
	208FYrZserrfiRd6wcT0UJqbgVDaTbLTYhZTpqAFjZDJV9mbs/gfGcsOslEK0X+7
	mRRb2Wi/aeI++vqZdGmiM6Oa2hK1ysSH0aRNom4EXqaGXX5GAO/f/I+luDVx4kKT
	aFu4AI9IyJKvr1GF6lKT9kLRZXNqda3cCmmbldLcihKFUqnaj4IUlsfqV9DA0l1B
	9uuTVQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58r9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:52:42 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so194943b3a.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573162; x=1798177962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=;
        b=fnRIYYhLSZ+faI4GAyHytpSwf2gjzh+fXFoL6zYJgUcm0Wlc+czJuqWUP1PmaX1sHL
         RlNkFFHn0K73a+uaaF/a5mpflHRyYkBT/+79WLEpIHW1gq3MeCBEzjAu9sTErlE85QzK
         lNR4XGvqAtyKTTxkAl6o8xYwbGkRKWA9cE/ZSAVa/e7A+MGFaz1WZA/p5u0D2d8Y33bV
         6IRrgJF1z1nYYJGD27e1cbNlRTL5LJw2qy7iHdULqWXATSqMMzi4VOWMCL0mN2BoYkwH
         bhSJoWyQrqAUF29Ib4/JkJLALdJzkLH9DcgiI5jsNExvC3oM/DIaYgkzjuaQJ9rXA69j
         6PwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573162; x=1798177962;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=;
        b=wsD4PLE3ShhHMTs92gX9yEUmuBRAGZZOhWXHuuWx2G1LgcuCCCUMJLTy613UIWVhFZ
         un5ga3TD+nQpyw30Ywlru2WZjKVUZlv2b850KxtJqIm2T6t4L/S6SbSugwOyWGvTfz5a
         SIHpfrK4VRQUpKH5tZeU/rBwplu5weFVLiK1QhCKAfNfhSsdRhg/1V6pUdlvVbKg+sbt
         aOET9QtA8ICe6g+nUiSkpoMWL0kQqLNOZIWfMrifTi3wb7wPDkYbV1ZXOXg4epHQdkcT
         VcrJFYc0SQygtny4RDRiRRFprk6fu9+8FkddEGQG9n1bFR/ebsLgtgvJz+50vBkvvTel
         c/4g==
X-Forwarded-Encrypted: i=1; AL+hErH4DkyQ3OBeBEvHENGHfxa1ryNJAJnJ5QFNV/20rcOz8tZ9jaG8rx+/cLW8paAaWdNZG3hgxp41DR03xZo7hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqaaoD1ZYVD3lO7hW2ATYo3ndlBh+NCmHx36UgeD3hOP6ePus
	PSn2Dx06d72uW2Vm+Nd18kuVnQWIB/LQ3G5Sx0g4e2wUHjUW1tFBxGsHrw9f/xRncYHNyhM9X9g
	sD7l60Tx337vTKu3+IJ+mZspI7zVPk4mCLDzCGmDdgwTdH85MkICLNaiESNUOntynIj/VEA==
X-Gm-Gg: AZFdTZdjH6qDzy4db6hcvVracCT3zFQVNhEtaKSpTG8AAAiriVY1GL9zGgfUZsVs3Ju
	QiFewczSE8SRje1IKmVuVfdMXDNzdLTufeT0DsI9frzzoCDnMmhVPiWjVi+PeButB6xFXFpLTXA
	ty+fF9mxtGQZZjT4y/WzbdPy6nmD0SHA2m3OO34bSpIG6vncfxhpi1DQ5lKhTGh7MjvKk1HSjq6
	VdHdLmt1oMRL25rA9tcQhbEFu/my0lfF9uF+8bepYKqgztJo4bBAqTgIPHS923Tb5aBZh7KiElx
	yqouigMi/dK8kO9lxXhGzjbterOs2vHj2fKV4gk9Wy5hQRIJEGEcBkte2TP82gbdDzwIWgLRSU0
	WCoLqczYfMdW9Hr2khdzu2PKCrqRfW3ujCn3B/gMm55M7Q77UQ+DZL69HBgbqG8TczEGtwvNUrX
	+b3nvUPsIbWDBE4vY=
X-Received: by 2002:a05:6a00:13a9:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f187e10ed1mr3539942b3a.17.1797573161928;
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a05:6a00:13a9:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f187e10ed1mr3539930b3a.17.1797573161439;
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703f22sm9829589b3a.18.2026.12.17.21.52.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ae4b207d-9ea8-4e24-be32-db3f33a59443@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:52:36 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: Fix AHB IRQ error handling
To: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        P Praneesh
 <praneesh.p@oss.qualcomm.com>,
        Raj Kumar Bhagat <quic_rajkbhag@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Balamurugan S <quic_bselvara@quicinc.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261124-handle-irq-retrieval-v1-0-e2403fac4e9f@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-handle-irq-retrieval-v1-0-e2403fac4e9f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX2bOrbEsWqvWt
 7WQDwf/+xAhKbH/TPxdf6plLLidPh0q7nZb5icDXw3RwZ4Nje4jAuc4AZrtlzrhsYmYL8CPqOZ3
 JlbfXJ1R/dNuJkXO+n/kiOT0KIjTFolPmr6evoWJBX9OKlMI0k5Dmd75hp+9fBatwkKeICsmHB0
 T11R5OksUXVBKY4Bwp1HfFThuTWmlk3JjaVxn17ISL+T1xnHKuuVIvJ1xVh9yVCKNc1rZfr9Kvs
 HmEvV8nyqpYd/+mvp3uvMejFU7XQHxRf/c8ZqfgvrTIIJQ4LMCg97z5AZcPROV18InZfrDVQqrr
 SZirB7WR4P87uZABNGtUIvOvxa0Fs+GxRpp65P4s/R6zC77bGbDdeMn2nYurzr+q5s/ExuhP+/I
 Nu4zeo6c/0MmKldJdWVM3jvue/M29xxrMBpWtZIw5rA1VmjHsf+KIEIA0d7ZrS0o1LRFapHGVD8
 /QNQDdYq3u9D6ocBfQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX8EABSgbwVESL
 9XUGdF4yzA9q/vT4P1C42NSTIetySqIK5M2oqS36H4BU80jSGa8REV4wq5RqtvBylkFSbOI1CyI
 Fgnh4TRRK9a7l6suVsJZTXGMLFJrCN0=
X-Proofpoint-ORIG-GUID: Y0Az7t9rV5reVUIri7_5cHEellbhnXw4
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ca2a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=EKuL9Fjc_-JIaweOFXcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: Y0Az7t9rV5reVUIri7_5cHEellbhnXw4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023



On 11/24/2026 2:57 PM, Aaradhana Sahu wrote:
> Handle error conditions in the AHB external IRQ configuration path.
> 
> The first patch checks for failures from platform_get_irq_byname() and
> cleans up allocated NAPI instances and associated netdevs when IRQ
> retrieval fails.
> 
> The second patch handles devm_request_irq() failures by clearing the
> IRQ status flags and updating ab->irq_num[] only after a successful
> IRQ request.
> 
> These changes improve error handling and ensure that IRQ configuration
> failures do not leave stale IRQ status flags or an invalid IRQ number
> in the driver.
> 
> ---
> Aaradhana Sahu (2):
>       wifi: ath12k: Handle IRQ retrieval failures in AHB
>       wifi: ath12k: ahb: Fix IRQ status flag cleanup
>  
>  drivers/net/wireless/ath/ath12k/ahb.c | 46 ++++++++++++++++++++++++++++++-----
>  1 file changed, 40 insertions(+), 6 deletions(-)
> ---
> base-commit: 03b7c601b6e314115015a57061f5b377afe13190
> change-id: 20261124-handle-irq-retrieval-822eb8c8728c
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
