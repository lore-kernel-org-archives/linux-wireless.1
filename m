Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921775;
	b=RMUwJD6hJSflaWFsN16u7ZZ7fZWRCn9wIimG9Lllse4PmXWX5paZA+lvxaqq5qpSMwWj
	 ZOpirQ61LOoFHccNoRjl5/nQw6qXQoyKF2ARbYfbIvUWZIrQMH1+jPiKgsDnOVSWDXQzZ
	 1mbBp7v59yudIRvWFX9ajTuIHrVAOZUR2hwzI5zPOAs2rnnBqSc9Ot6TUGH54mAB78MH2
	 cyLyyy7Gdl76aVIuGM4LcmyxGdZPZkJgyJbXLFmb+PQ8RWCouo49vWfGAJ/hy48waRJ4v
	 tFWqUTNqEN7nROpMRXnLVjzEXsQkI6hyJRcMWdn9eqbdrm9nxSKWvPYUseALq+UVS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DwbmbpfXHHg066Tik+WNKrUHDfDFGuoJxc+FqUWIcAM=;
	b=himkhhfpPkBooFXJHHgm27bE9mmOK0M0gYzIk3stnrVVMI7cpqENPUsgvK09dw5+qhRY
	 lDZujEiGLXOr2J3XMp3fFY5JumeW8mYrb7hXogpG56PQZM0OtUjlFYbbEZsAeXTUyGoeY
	 MBmc539zCXlfUMi7Mgu15ueVgeaCm06vSJuC9UWWDocfyhI5/lrg8UlPryPPCbX6215/5
	 FpmZFSS8RqK+yUPaCn+GAHBmRABMKyUDbatQ1+Q8k7MNuzxhS6nmuVeQdzpg4oCK+ZcdV
	 x09G313LneK1axfU+/6kwLUa0HqZf34qOlAYs3uEbQPb7c6x7TDRzajzyGXlxflZyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O9IonZU7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZkJwDo+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69321606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69321606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O9IonZU7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZkJwDo+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADWI143177979
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:56:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DwbmbpfXHHg066Tik+WNKrUHDfDFGuoJxc+FqUWIcAM=; b=O9IonZU7NYj+Gs9W
	opzBGtZrpdZJkNB2BbnzsKR8Bjs/iOjhNzhurjAAORS+Xw/5o6e6lejv45bgRjpu
	JpjS9H18U+/Ip4zNirUDdwow6xinYOHI8FTMHAtgJpu215ETaZIWbmLs5QuNQr91
	XC0L/GOgkt7TqKleVaGS2JWIsu8CW4llDFB6shvubisN9AMDeYEEmJGsBw0l62R8
	/sKZ6iUgNMmuUVIBGfkxmXXlFChsa0iGifmRMaowgERhRw5g9gBhPUkZi5oWPGBB
	2sJu4F1oN+ttMQBtH1qYMNiCHXul37N8tS0SD3XQnSJGVp7TkRDkVGIIXQaiczkP
	/bkLMw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8jdmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:56:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3875029077eso2707122eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796921774; x=1797526574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwbmbpfXHHg066Tik+WNKrUHDfDFGuoJxc+FqUWIcAM=;
        b=dZkJwDo+V54e5TmDIATr7JFYueh88VZatOoAZbQXikyHrJMsTQc3MDq896iIVaqb+z
         qL9bs3etP8m+2ZSthkB8jIaJKNYS/QmF78XGj/TA1IEPnzF3+5WYXnbFTEmkiHtyg9TZ
         Ks0L9gpASJOmUJFIEYQ+cM/iwvGj9CDK3dUsNtUBbvTWPvQuLwVP5hVqfOj80xWA1j7v
         IV/HnSyRtX96qv4lQ3Ngk4CJmQvZr1NJQNKpdHCwbTrYGmsVTugvuq5NLICKq1ziwDOT
         YA8L2aKJtKO5D5utKb12tk924GATdWG4l2kFIo0uT/E0FeGt6BrjD0pbmVAeS/Ngjgeb
         myig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921774; x=1797526574;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwbmbpfXHHg066Tik+WNKrUHDfDFGuoJxc+FqUWIcAM=;
        b=EzY5JGvlPrn6wZtFwf4xDH3u+MCSrVhQ0eLT0ofKe2hq5ynicGaU/BcpDmqqrbdcn/
         0Dc0yyxHHGF41gJt8MnPB4wcKOnCxfvQj5uD+ngV3JqzN4/LnR+NbZDa4j7y+8KhvVeX
         KC25Ve9IkkfvDWC1/QLia2BMSLRxWdC7rrqRohtrYjjeSoa3nwm8diGF3BNjE41cjbgv
         4B0k+dnBL2sHCjfieOX0dwFIFIhHHLr0OEo5f2A9GpupREQMVZiYgmsWREvIpUy+ARQp
         mvCC4pa//5GFkzm3hAxG57OSgRx4v0NBNa6K3hzJtKcEcsGw2kHkBZZRKFCil8QwsuuK
         grjw==
X-Gm-Message-State: AB4q+uFiitg/x+q4aeweFGgQqZYtwXoC9O2imiJTYtbtbbI2OPFjId+e
	3j2WLfXXb9rMu0ebnR8fGINkv4ZpOG+pffX2fYzioRJnJWaLRL5xKzfVZRkdTyQQLTKeGu3rEzR
	zz5D1qCmNeIM5BnaJmxoJi35XH6m8UNLBU40QzKB+NxYNUDi/3aBIZSbieSSUkEcqEaMKcd6qWI
	W3kA==
X-Gm-Gg: AZFdTZd2MqSSq1mLb5Ui5ZUUYRKRaIJrcvl0cknR6dX6/1dio3Nr3VMuD873BCyiumD
	ye1BVsKNvLwi/Px45VbB/vBLlceLaTfVWKFgWYv9606WDiaDUUd8iDfhdmMfp9eiREkFdlD3qyY
	AoZBI4eEZ784SbbXevTQqMfTg8yFE2Xb7Yu0hsvZo8QKJPehLaSB8RCOF5tUOFrW4x98TaTkIXG
	2LVYsEpDA+iCJwFHtjHWdukMZU7hTBwUCfCF/slcxNOc/K1p8TrCDe2PlLZCLxSZqYzU9TERD5W
	UgOtJi6Slyt7Ok1SoERZV2cP7IkiLkOZO93tuaZtIFclPyShpQIQAPHIKH73Xt9gcUVrHILm4e4
	T7Yl2SrGwaRodKTOivck+edH7jb3YuhXvcepGBYOHrRZGJGnlqVWnAHepmRlLLPpgTOQqEygqZI
	au6wjYS5nffrLPag73V4pvL+Mp4HIz
X-Received: by 2002:a05:7300:7304:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389bc346694mr8815790eec.19.1796921773881;
        Thu, 10 Dec 2026 08:56:13 -0800 (PST)
X-Received: by 2002:a05:7300:7304:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389bc346694mr8815759eec.19.1796921773313;
        Thu, 10 Dec 2026 08:56:13 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm22644950eec.17.2026.12.10.08.56.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:56:12 -0800 (PST)
Message-ID: <834c32e8-dcc4-4fac-85c0-9d0154488c46@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:56:11 -0800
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
Subject: Re: [PATCH v2] wifi: ath6kl: synchronize scan request completion
To: Vishal Gupta <vishal.gupta_1@philips.com>
Cc: linux-wireless@vger.kernel.org
References: <20261111143037.688461-1-vishal.gupta_1@philips.com>
 <20261208220749.3690388-1-vishal.gupta_1@philips.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208220749.3690388-1-vishal.gupta_1@philips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ad9ae cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=wcYsWIeKD7WE-2W1HTQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: oIUQLdcDOV42ksjDn0pprWgWl2HQnLN_
X-Proofpoint-ORIG-GUID: oIUQLdcDOV42ksjDn0pprWgWl2HQnLN_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX81nV31Uhf/1E
 sY2JEkrdqGXxeY5LUfy4at1Nt+7PXJQ8e/FTKFDrK2ARHLKwYAnKbFcLG0Gk+nlMRhBr0ZHNLwK
 o5+4wqtmH0Z01NkFEGFmHBLSOGq/4tq1IqCiz/23dQjRXJORstUKRfRAOKfKM9lD3B4QwbPpuQy
 4IlTOA49hDQaxrKcOH3+5Y9N4DdMti1BzkSTaSJf2NkEEqBkAEjodtlUwfHxq5zWMhaYfa62BCc
 YpDk0nRNyoQJGnDF3iLd9jYgXeyzROOjliG2KKyT1UhbwKhBiKKCrETRBaKgzQguotgY2Sila6g
 sx/t7oTDWoyPCIMb8ADYiaIWuaJmcxaYnORhpnQy5cF+5eivujBgL9vwc9uZlKGrA69IvIx/MoO
 JAdVclRaxY+UfshWLWuuwMGts70/0vDjjR763MSQ181zsqO4yMpTN3GPH4GxUIjR2EjCBbe0GL9
 QVLsDP2CCv1VU+RLW8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX1PPKYVZJ3MHV
 wfUNvHd+uQ4FkoMmAw+tgIhGPg0O8+ZyonVEOei85PIWYBPBvrz6dJZw7s6dWlztR5CF/aAeFsR
 zR4gcmlktQguJIlDlixRHtGn9mbZCb8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067

On 12/8/2026 2:07 PM, Vishal Gupta wrote:
> Hi Jeff,
> 
> I’m following up on the revised patch. Could you please review it when you have a chance?
> 
> Regards,
> Vishal Gupta

I have over 600 patches in my queue and ath6kl is an orphaned driver. I
process supported drivers before I process orphaned drivers, so your patch has
very little chance of getting my attention in the near future.

Just wait.

/jeff
