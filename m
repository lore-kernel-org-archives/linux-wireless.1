Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318992;
	b=iEDQyoBCSb/q6w4vJo4S46rntnUzRRDDqzhny/f9Q/GMivTv1DW/ei2kn4rltroAz9Iu
	 n4RwomgENuSzO8N0uHZ5mUw66tuUn08bHAxPO7uViZxd4Xf5sF8ETRUyaEsekQZhxmkHN
	 8OgW1ptEdzQxEQG18UmtqX6mKM/LqurHKIPMdVnJBLZGvGv2Br+zD/v0jZKMRcT6De/ap
	 oQyBHRyg6S1d9OlIB1l1fKnZvjJwbD8JK3eG6R3RKtPSBeXvRNJJeqeXYlNPn+OdmZNdj
	 CyI3bLKeLdiezaStOGS4Fl8vvxUmJrPUDjDvEk9yBtziJhzacWapMA08znX4aHfNZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=;
	b=W/yEsYNQMfk19FRZBJntAOxf7PB/W9XGAmQ+bz4J+A7Vw0zAe23T5AzH9Ldn3pocUyNS
	 +ZUIUsbPyHUcbEXaanOcVG/4pBrE72zxsRjCzFM5AJsFO3K6pKQvFiRVckGcPcHP6vkJR
	 DceuAIl44umvi1FeJ+/c6HPDwLdk/1SeX+9w64n8x/nz7otE6i6jFRQgmSGsi6YSqoAe8
	 qZMiMFfm3YJGJFivR7Gcu3ks3X2lRdTYSATQhrOgSUbJ2sGCMsg2ivQbunLePYOB7O1Z5
	 Plv1hJCBIrlBm+qfdqMtWprEXzBwn4Wxxlfuse+IcYkG3k+GlvH4aCc+d5map9C1WiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pTOkWwcC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVMy1tP4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBF4606A336
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pTOkWwcC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVMy1tP4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GYoo1867659
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=; b=pTOkWwcCdJRMNIp/
	zjp7yySR5VwPwnc9ALqWIVikh4J4cQD6QdYm2ZYBnlsxYwOHNjueQbDorgfT8Y+g
	NNibnInKCZRX1r2QvBoZWq45k1JkV8lMe8ybRLrNkzltl93k8VumOA274Ds6JsmW
	rt1as+vA2lmzbNSbCkWDGnMKHHLkt+f5OKnW+O7WkodBiJFroiWiBOlNM9nKgfR0
	2C8JwBFjChA7riTCm1sOmOxXRT2tDkQmn3lGS+TaOKV17YUQZEqCqHqT6ie7keOV
	w6cgdakQq7K9hAX0pA1ogMjWvD/4wAkd2gqo6HT94FC+cK/+itkRCSylELN2+LKJ
	egYP8A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcme2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:16:30 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso474789a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 23:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318990; x=1797923790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=;
        b=BVMy1tP4qKMWk8rlHVqr8RM6+FwMxVyLYg1aJyCt33GL5pa1GIegxL18/cMR9Dr7zu
         vggIMeukojCuE837pGs6KRAvAk6kJZFyMXRmMFHyG+PqQWURydlHyf1nbpkrps36b+kb
         zZfp56a7SGKwSTL8NIM0ZD1eQG2oB2yYKdZ9XqAiJHidCDizefQqOhcZQd9STKdtRlRi
         kfvBuElqLaAf3LmAaNC2MlCfjhKD4iMcNJKrQkZAafyHAXbESnWQK/aqVwdcBabBiO4v
         TNUSWaAyTQjl9niiGBMf4C+8oFsXJdFlH6zvA9TQyQIBwRuGGR/MgkJpjsxoxWRKsm3R
         6apA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318990; x=1797923790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=;
        b=CZWL8K5aAzhNLoZYEjOcN2BdfhddVDAgf6haERptS16r2keftu+yjqYSobsTbJnLAW
         zB79P6v5KnKD79jKeSWw/OZwzdYFVgwsXUbCs97PZj2sm0LOmF+eF2apzQoaDuj1mNXf
         9qVrwDLb8xvdaFSJetCkt+iBWr4S+WVR3JmeV90gAEAmiQYjSD+hOTsrDw8IKsuImMLd
         Wa+gvbH8hDoqY1lLS2KxZM/uSZhb4b+KW5V08N5pT8S8/i5L8PHoiIIlSjVxbiv5OlUS
         aJ9X3mk3/Om++EHNrZMMvoiOG12Kw1BMJ+irazotAGWFzdg5bZK1M9FneFy7fSx6melR
         aB/Q==
X-Gm-Message-State: AB4q+uEAbWAiG3m8wdmDNYa1yUYivIy1GNBSZlP1Lc1bIJszXwWWy/Wf
	Bi9WPGc3IDAu/h3Q7YGRdPpCGVoAbocmFXB4W05gpiAuEpPsFGh20++6uOZkYCAnMoh+gmzdpEF
	o1ewxipdHoJ4q3KVU1IS1airr0X+B2CCpIcnJcr63Lxtz62ZP27DRO5OO1NVRxXSPDT9qWpNrEs
	ywrA==
X-Gm-Gg: AZFdTZdjMZLVGu6Z8qjXZw7rpXnic8/jeuuYCQaInYJcqhJjKK8+VbiSJtuzUfq8rxs
	Ah4H2jqgrmbworyxmPRiZbJhL15XkUpBEOErqPVBTXJ9fnk+Hx0W45pGqA7hewSkUOYZQdI3B5j
	F62EyA0PuI9Axa6PaENyHoto7lsmWKxElIhoBBjbpV82VtyPNqFaPcTMZV7Kqt3Ihj52R21PmbT
	4TFTe+/nhKHqoDduLrEaWZe3F8UzFc1q7Z+jTPSCN8KJZKfBjB6DQtH8hUfLHdPRUUQlQ7Ge9Pr
	PhbBwiHuFcglcmF7wi1ZtjQaOZCUf59mDt5k56sCyaVoHPxm/7qrg4b5k/OQJ/D7MwcidNm8lqZ
	t94VSm55xW+miXsACkc+7WqVu+QoX4w80txuW/MWD4wtANNDkEFwE2Hv6xVuikYdo/bM/ljcnt5
	nzo9jonIT43kPmuJY0ure7Eooa3dPQKLoR
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr7895496b3a.36.1797318990167;
        Mon, 14 Dec 2026 23:16:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr7895476b3a.36.1797318989664;
        Mon, 14 Dec 2026 23:16:29 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm1023766b3a.10.2026.12.14.23.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:16:29 -0800 (PST)
Message-ID: <93d1f328-6dba-43cc-b420-360f1feb67a2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:46:26 +0530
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QaO6r7SGOIanVthNQqkX74pStAJOqxk6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/GK0iycD0ej1
 KlP7UxZTJhAwEDsXT/SrZX1/3yJ2pgz0WzMOwJsxNWq40KiWNQIT7GaWPP0h4f+gHKm09lCTxWm
 75Za0WGPLrEVeg6DoMI56/fT7PmbiqJflstLp7gYGibezqjyq1fSQFDLEXCHtCl1LwM71gEpcrM
 YbNqii3IiHq7agt+hpkjq/CR+FV5CWb+aXLnk3fl1ASuHlOwSWlmcQ5dJ21uiD4ISDs1gMbi95R
 KCwZBHhyqvgPIJUlGUpGC7uM+cgKANmFfnqbHFjAEpwYUWiLWdSacUwB1/Iv9q+Fxvn5aMYIrA4
 H9rngBs5Y77vKf3DKfD2afO+VqTxDk/8BIaMvXAaVpxFtuz0N1i1zjpKkzjGndLUzAsRhMKSauu
 st63xRaoV2UM3cTe/Cjw3T1Ad3ofC9jRSnmexfX6YmDHyHeQqNJ8r12GPo1PlV655y/czm/jOJl
 y+IFcoTihW278wr2R9Q==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20e94e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=OZc-PO7mriSotr2SygwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: QaO6r7SGOIanVthNQqkX74pStAJOqxk6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX7B8irQ3tqY1h
 g+wqGQIjR48EggiXZg8mKNAJtmpUuQgOzIFh4tuNYfdhRpcb+/M9y2GoyBahkKJQs3p1z9lz3Gg
 bNlhqqxG3QVHCh0xziq4TdHNYDoMyN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028



On 12-12-2026 08:49, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

