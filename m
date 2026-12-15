Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365312;
	b=T03qM0TtPU6oaDaAU5c4N8Q2j9upIJrYaSnuLdkKKISbvmXGCLzLSWH4dU0KwCf9bp6T
	 hHPRZDEBnWhHCCGqV5QZNsBxGuLi6cOzKDJKBZ2BWQiTlHZfb+0cZ8owsW2pJIDxGNfpL
	 f9Xre8AEL6vrpzCbN0tA76iL3LwJhb/xuIGw8FkAa4WexgeDzzt8RSawhKjRswU0kvlAI
	 /2zSwVNwZcQEK5gr9MW+btEJMPmunHJnnU5r6JlV6V8Zt/NEhjS9qKOJ6v64CpiYYXMkC
	 un7by2zES4SkKLbHVlNcMRfKna47ciriGoPu96ErndlMgzpXSUGUuDUbafRAwqnfrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
	b=pD+1I4QLglJxzWksdzDIns8k2K2gycy7bGyUY7UqT3swM6kxvNvvlf1RFunpycyBQOoX
	 pyuh8ECj8QO+CnGRfncMsg8TH/eFGZBAK1SuzvH2J9oROLYarhkefMBsPwfQBbSLHpo0K
	 spaObPf6dPz6G1m1PqAPRbrT0/YAIUDjUXxeusJmBuN50HF7+EtvNr5o3lejuAbH61Fam
	 8iWMdNO7wdH8zAg128gnJjQQ0oJxThaL9QITLtfPeeM0TSqxadJFL6VajbBYzbCO3K24c
	 GJ3HQiuEX/ds0+npBGCtRnfuSbw3j1S/etRCN6HXoungRQ+RgFn1SAxgNlUs2B1pHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jc4c8719;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THDl+AfA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB85606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB85606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jc4c8719;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THDl+AfA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe2fw2028486
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=; b=jc4c8719TT2VWVfD
	jGYJW8xsy+H+czKqcdtcFPjFIJyF7/6XwSQ1TNY/nrNvsPDT4sl76+9SZZIKiL3d
	NoOBCDAtHK7rna+CChuxVSotCMW7SwbJp631mGSyUOovNJj2KjxR+gPQs7QDKlwa
	6tkRgZxAIYNVAuhCelCsYo4/rFdGn8nd3Z/kfOtj+i0wHkLHUmnYBzUt8sW4p6BA
	iQfg3VFznHeiJ7YDjzg3F/jq1+eNo5cj0aazNVkszoYhdUcnopw2sYqDbiPG/eF9
	VQJcMMvokytgaDSPpIC/u+q2eSRrIqVNTTl8O1n9ATAtYjmrqind0zon1UyT6CK7
	Oh8eDQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0aj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1199332eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365311; x=1797970111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=THDl+AfAp63DLwGdRmmK2RDEW9DQbRSR3dQ6u9KMsfBCiwbVzGJ5nct2fZrALm5wDW
         jq3QgkcrJVUeBfU8+lDSx4ndDvAlENTiUaNEgIkwEGFuj8IrTFkvYYPSsz33spAa0czq
         GhoWnSWYglasr1ncS7LOI1ENO+iabYzi3+TYvg9q2+koDPLom969f0qkAXz1oQ08aPp5
         QXUHxzQOZoqKqyYm6MlDZCC0yRgGeuOk+pUJ5GUPJgE59jjrFnA2up86xw9BJvjutgt9
         KamN/5D/lHDI1DEgYSq7YLfSI9kbuaawdayi9IeAwZzJr4B1/8T0wBJKKrsBcK+DFSwV
         Mejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365311; x=1797970111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=aBHB6F2fnaadLLNAKvbjy6PpV3RnJhzrVHEXfN/2MVoXo6VeTvWHkZPMTa5QuPttKc
         kmetdoATT0zfkW2YZ1k35WtnBcOoDLqto6E39z300kanhiWtU9U+zWmxxWl2LYWyxKm7
         M0FSTTj5RAVKQhqdDRYj5Fcayi+EHpdQNnyHVw4CkTWN2ngNJUdOsVt70Efm9aNXSGHH
         99yMN+b1a56oDbZQ/TDNhnxn/m7W84j+4LG03pmVjx4eqNfhDkYcRMd0Fcwje1DpF1iw
         FF/Zh6/sSVeIHpwEwQelkT5/VgVuQvjjbvjSuNdKfv5REoEOTOsVecBRWOaOQsWz8rrR
         KFWg==
X-Forwarded-Encrypted: i=1; AL+hErH+WR8qS0Ynuts121qqzJE1wnbnt9uVZNTV6s2VVSJhw9GgLAt5SyCYqIzKCHxu6kASROoAiQIj+x+/DqlpvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuqOhmbHIxvlIWdBXcga7wJZHLsqoZ2r6H3xae8AgS0ehO+NM0
	3x7yp7bt7HCe+FPNsiXr6roJ0bD7USeexKdincuIhMQGnETpXKcYgQih80wu3CYMOPsJsb+sORp
	bvR6+v6tjrrjpVd2kIcELWq51kW6rNrrXsQOebyX92Y+9JKBG9cRivdhGlHL4rfUqInJEnQ==
X-Gm-Gg: AZFdTZcOsutJg1dnLhSeDmdhftS8ssCkxc5UvS4VjekbmUyqKt90gQKsJ3ktlz1wIoN
	3Fy/H3ZBvx5i2dL+F6dn9uVrfONqKp7WmyyyUewVimV2+UR0LhJkr0p3SxvA0e0rNTdIYrXsy+8
	GSVz4lmGr+UfbU+x3fPk1Qhvla3N8svsJac4MPXgLF4XVaS58Cx4tQC4hIkbCTc/Shohwvc4rJI
	ve9Prr1kVpmRlTGwxiEy55sfEZJyd/g74QfyoD1VDyzjDaowlWozDxyVT6V0Y8VbY8F8YWqHLtJ
	ASAiZljNy//VVJnD0ZE+a8jtVJZ3BB+TfOOBo10ipYAPhQMLN4vBiumkLJt0tSItsKeEZQy7Dwb
	sVbkQsVxh1AI+VklexfPHG3pFUKnhmOZ3cvWLIt6e0XGPU1iOQhg2tBSwwiQoR9yCJsCt4zDo7N
	YVv0TuElf3JprMRQoRIu6fchCZ8h1CYJvuY0ZeKes=
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550127eec.30.1797365310696;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550087eec.30.1797365310093;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm7015205eec.1.2026.12.15.12.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:29 -0800 (PST)
Message-ID: <87becb6f-8fed-45e4-b3a9-80dc6a249b52@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:28 -0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: check parse->ev before dereferencing in
 fw stats parser
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
 <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: c3vbHZOghHOK2g52erCPKbvVfDegPP57
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX/ZdrRV6dwFhp
 3OHXVNO2iUl4nDMDWiv41LgotU0nqbWiCe1nIPuTgyrc0QCf9L8PEF8R8IKO2QQUJKSP/lglUrB
 2sfGyDe4LGenJHZWMBcwVMdNRmqrk4WvnQyjrBehFuCYf2TFtJu8pGVLQm//f6GogCksEp0Wcjs
 pNH+yw8D3kw0bmGGhvp/AMfMwE2sA/6T0Assdzrys3gBJFBPowIT3EuIjwvhy2133ddsxJqRqh6
 Tnw+Nsxgftzx5ou9wwsaxnHZjwPKeRjt3nSlsiY/ovFvme0qYAJvlrfen1P2NWs9wqcnG4Mqnqs
 qG9OT3ZmXa4EIUT7C8Lr6Sqk44OiH7l23vL5+m5XIiAU+Ks49kbHXqQVXFR2uLs3jtyz4PZclqh
 BJL4OrdQ2kDRR6Xkp2xMkmd/SpBlSbhTbDQhkRkw9hrWXFhNaywLStlY8sob0GkkM8pVQ5IC3YC
 lKJd3pBTlH1Fb/jhCVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX9hF3kE0XNqBJ
 xj5GLzrpcIXdXDPo0Dn9tBJAe3+jrQ383LqiGIEfUDnt0QqtLEVMmfiTB12/R8itoISw1Ffpc8k
 fULB1btxO7+g/y9Z5BTIRJjJL/7CUCE=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b219e3f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=JlzvZ_q4JRY2hBijbvEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: c3vbHZOghHOK2g52erCPKbvVfDegPP57
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150080

On 12/8/2026 7:55 AM, Juntao Hu wrote:
> ath11k_wmi_tlv_fw_stats_parse() processes WMI_UPDATE_STATS_EVENTID TLVs
> in arrival order and only assigns parse->ev when WMI_TAG_STATS_EVENT is
> encountered. Unlike ath11k_wmi_tlv_fw_stats_data_parse(), the
> WMI_TAG_PER_CHAIN_RSSI_STATS handler unconditionally dereferences
> parse->ev->stats_id without checking parse->ev for NULL. If firmware
> sends WMI_TAG_PER_CHAIN_RSSI_STATS before (or without)
> WMI_TAG_STATS_EVENT, the driver hits a NULL pointer dereference in
> softirq context.
> 
> In addition, WMI_TAG_RSSI_STATS has no minimum length policy in
> wmi_tlv_policies[], so ath11k_wmi_tlv_rssi_chain_parse() should also
> verify ev and len >= sizeof(*stats_rssi).
> 
> Return -EPROTO when parse->ev is NULL or when WMI_TAG_RSSI_STATS is
> truncated.
> 
> Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

