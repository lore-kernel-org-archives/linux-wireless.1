Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414438;
	b=fI0pFPibRkb+tF96sfhXBFHi5xt+hxYVmuVElwJrYBUUk4KThtQYnMG4d0FiFNKWKSco
	 xNk61P0ZHDM2SZssNKLr1h54NdmIQTRdRfTiEzLVdGj/iYYitq2FbjbcBsijofoNnc6Ul
	 0P1pj3YnWpnR/Jlmfkott6xKswhplCl+8vygJZ6kJLs1FH3wcBw3ZqxDIFa3E9bhBvcqx
	 lU4DRvAXQLhiao9hSWd8YyLjbXthPIsPZpbv5OD8/q7muI/TdmwgEzrPt5DrUVDhLEUMt
	 x/tyaH2tVulU/BrezYNGK5hXuYuNGG7AOsqduwNExCgxGLvcFcP9v1udWXFjpJRbREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=;
	b=djWmuj0UPzpXtl+J2P4v+K8wCNaEWTxQhjt1UZRG1gLj3wuZ19nGAY7y1UBoYYo5VyYO
	 1ACYZN3/iuH5pOjGYZz7B3X7PqUVEeY5AoF4VPqlHRZLR9jijmN2hGF9kfW/k7Qimfkue
	 WT1IOBwKeXJSyok0IratH9iubJ9jLS5TOpxX+cfnOwPeIzFH62dsVhVn/asJ0J3/F3tF4
	 Rk7+AfeZk5lyQGSCYSTTCIf88ecLKHjTFe+jRM206uPhKZXOlQHp3l0floaFXb5PDeWyE
	 Pdr2Net7kXS99eXqDNnFYbjQyFSQDEWbUzr1u1Za2EBhbjdEx3DPWi30p73ggbsAQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWlTy7gc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NlyoEGTw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C26606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWlTy7gc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NlyoEGTw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B5w03436840
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:47:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=; b=GWlTy7gcdgbE7wen
	1d98AZoGESqTrn1Y5TGTmHlS/pekcGB8O/OjQ+Xzn3joTXVtze8709wOrOztTQHQ
	yoWiXcD7MOg/xEw5bysWmsI0W3ER56GSCPlcknG1KGbZ0Mbos/hKTjslKNgU3TNT
	pMpTYgHYC2RnPEMVlpYaiJniy/eiANAiLJQ9jJUBtoLKrf3TZomMBNl4BZatUbF7
	W8wBPQ8xeYG7aJM2L2DvFrE7XbLleAkaCEt5tnbCdQ26F+9RTnFC3BguE7wjCuBV
	k5lJc160an/Tck7ozMtADvXqFYYe1yUb4mG4spdOgwQ/bNThkXqsMK9MIAhZ6kfi
	2l//QA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1y9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:47:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1848105a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414436; x=1798019236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=;
        b=NlyoEGTwwKGAj7c9Uwt7xTwhefHmA5xD9muHzPEDBXkk00aiQndYyfvR9VDZx8MN1P
         LbTUVmE5Hxbxv3jodmGVT2kIW2hjbY4Q3u79/kU1dCY2zWAagjjBZ6df0WeqaZycA13g
         aP3Bi/fPkFrzaa69wot2piRIZbm2M1e7AADFZlSIe0BFDMiVAp9/7xRVcl4Jy5aQJBAX
         Ymhn2nmHi/27KsGZKKJfyCeLbs4SS9so24q9WWyvrXzKp2ae0xziSNSJyxeWL+KCKCY6
         w6y3nGGtlT+PvjtJXiTiA0SmI1ohSopiaMe8zBXB1TIAA0uttT53r4mYL1orLGtJBElb
         K2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414436; x=1798019236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=;
        b=ZjCOK2l8x0w9EgwSIXX64NxQyjhOlxAAP51T2QI4yZh0sOm3h40cGfzBv/nRxr77Qw
         gY7JNlCnX2BCGB2i67Clwar96rEbz/zPmLGKB792nne1JbWil9obciJbvNzS9QeSe7Xd
         KVTwycDuc+BlCyHLEa4QR03ycXYD5CEA3KqYl2gUTBE+9tSSBq36VCw4VPEvUa5ksboH
         jADP5SttfD0Oc1+j/uF7SvgA8/1H24lSfmlwyS4VkiVyG+pIGtTaJmQBfJz+ct54sUso
         Li+nrZdG4Lq3gREkrRDSSimqXwXXEE/w7yMbYCVSL7O9qxz91mCwtCJyyPeE+0f6EH4M
         H3hQ==
X-Forwarded-Encrypted: i=1; AL+hErEwkmVMfnWjmJVBDJ6YKI4NiewsU5WtlkjJVGECI27ZG7XNeVmNrnRgBuxIEvclz/EoZKqxdtZvbiNQTEwipg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTQLRT2Wr4UG6vZuYzouG3HVzhJtIYbnpoRxSwI/JpqwQJNncY
	ZMp9Z7BTuWRXIKgdzs+XN2RMTkt0TpfSBq8BepDm/DBwEdbvHpW+d0L7ZVP5d2U3iqMCgsLK/LQ
	61TbU8Z/kLOl78OFo/Ot7Cd7lIO/ZR64dv7UQM6Q6Fpfp+VZB+fnLlezxJpFhZhN1gCFAGg==
X-Gm-Gg: AZFdTZeerkTxvXSLO+UHNvDi9mQ3Bpsx2XwqwfRlv8HYwuTlLUTj769AWn4rbp1vfrR
	yj3XcWcNNXTgFM5BcgEkXuQU2KvtupCBM1QYNTunkxNjX8VkCW3FNrbDA4BFi5/Cbwqw2+W4DGN
	3YuqJQN/lAe8S9pmi5bjqEeGTjanPKACAvtwxIEFAuK7tuT717FCNsiaS99irbsugH1Sty20E/n
	omSh+6i0KqtoE5tx9jG8JmLP7qC394Z+JZxq8UCbuUrQMAa0jZQFBQLPuUyaFBro/Ru3j9Ue5pU
	/rQpZti/VfePKw+p+9DxpTP0LprbS9czg74UIwbWaUKyiTRdA7GRCOGRwimI3jL6b7o0Y3chson
	nYC1q4x/gYixPOfQX2K9H/mWI/QjiMDmfwdpBzSepHyUenY8t9vDFdB5oNsDqZ5t7ZRwiBaHf5/
	/szx7NPeAmBR42gEJvN3KmidfgZd2Pal2g
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1820677a91.34.1797414436338;
        Wed, 16 Dec 2026 01:47:16 -0800 (PST)
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1820667a91.34.1797414435889;
        Wed, 16 Dec 2026 01:47:15 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f0ad447d3asm1560090b3a.52.2026.12.16.01.47.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:47:15 -0800 (PST)
Message-ID: <64c43141-15e7-4865-9b7c-dadff0e80c7e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:17:10 +0530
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
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer
 setup/teardown mismatch
To: Gaole Zhang <gaole.zhang@oss.qualcomm.com>, ath11k@lists.infradead.org,
        linux-wireless@vger.kernel.org, jeff.johnson@oss.qualcomm.com,
        baochen.qiang@oss.qualcomm.com, rameshkumar.sundaram@oss.qualcomm.com
Cc: gaolez@qti.qualcomm.com, miaoqing.pan@oss.qualcomm.com,
        hangtian.zhu@oss.qualcomm.com
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: V7jmMQiX-v4cPD2yxrcKZchnbAxF1ipT
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b225e25 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=b3mHnLxli88V-SqsUroA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: V7jmMQiX-v4cPD2yxrcKZchnbAxF1ipT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX8vg5m25g74Zy
 Kj83NGaBSN3TkfHsit8OzeWaRZn2JT3+MTLajeS0SJHxwFF2MWjFaN58BabSJEImDlh1OhUwtYL
 c9yVLfv5QkwQRii4ZTV2E2GZHMI0ebM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXz1IU9o6K3DjD
 2krwM3QIeGYlC9WSHycfi+xmrVhIVf1Y0mkJ34A4w4h7YuLyzoDGnE0LCw7Ix5GC25Gl5YpmK/4
 5q+/+iV9oRUOyUr96jmke2987cQ5PB5ABt0CcRM/JXiVw7FthT+nolWxMtn7Sg9TbgSWpgQjJRC
 5+dGBzLOK7g7tWG+DogIrOvQyl0bUuka70Sf7mKe8ZLHqxV/atDw9aVmjWAeAqcGQtjYBrUwrxK
 SKf4SthhjZyWX4rTBVFG/lFKNYI8KofVLp5JwLV1aEPQY6ae5IzMDIBqxBGItAuyxOONKfWuANL
 vpKwxa6Zdqyf+22pcQKMSjCWI2N/jETd2lxa5FScaSQ5IfMRof0GlM2dF5xjgFWmb8VRJ93exNj
 1xyUfWtH7ugS2U9qd8o+nzkqrMT3O5eQBmiFRZwIiBNHcN52mgKB7g1hFRaY+zZhsu348C0FqRZ
 IqUvCx6xK3ATS1EEiGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038



On 16-12-2026 15:08, Gaole Zhang wrote:
> From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> 
> ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
> the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
> !rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
> allocation can complete without initializing the timer. Driver removal
> then calls timer_delete_sync() on the uninitialized timer.
> 
> The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
> error unwinding if RX pdev allocation fails before the timer setup.
> 
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check. Apply the same check
> in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
> also access the timer, so the timer is only set up, armed and deleted on
> chips that actually use it.
> 
> Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
> 
> Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
> Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
