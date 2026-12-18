Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587614;
	b=KWS+1Adf9L1wVa7GHbtvEa5hJEO06gzrPqa3LWxqPxdAgnf9nn8r36SKQFVenuSzkfaL
	 FzOL+uUm8LLhW8QBb6Gl0Nz1Ua9k67jBV7h2CqlcQtJ+8Cr5NfsJsESB+wxwVixX0RmQL
	 GmDQB0x2oMNMbEeie6V8//1iTMYKUXBN4NdCoevfcF9ceIDgw6dHTk0a5RMhjGcFABRvl
	 HvcCAGNvipWIxmGQJueQlPpUcFIFej4OVcTXNPY0I6X0BpXMiiv3lleNSCsXPghDFo3bP
	 k5BaqZV3d07mZle1HStJcKDYQisLLPR7yoYloGXKYbgmFWxkXbrSVaeLU/Wsd6yihTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Cc:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=;
	b=xlxplrW2yJ3slxBqIIgu12JSKW79ycaxyI/Yh39rWHmUF2KsJIEWEkzKDvdMEpfRQHLp
	 EQLFvxgGCX/thvytlWUCh7Xa/TV3lFi6t7l5WsOYo8zIhFUx8/RL5XvQVVUfrDUqZWCbV
	 1AoEN+qNRPXuXA1iKjL+1JJstxPXmE9BVBebj6IlkEW3oYkb48CRGvB7zIlKY3ktLWLtG
	 BNwKzI1o+opq2SdLlqUHMf/HtpAKFHCqumoMVJgSiIu8uCJq2Bp16Y7dnvlW4nyvBaIKh
	 jBa+rhzAxYusm6CwVR7l9Dsr52bR0XVGXtvrvqiwOVhmbeY1lRSerf824M3kcmgiRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqFdE6OI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU0pWMFr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD02606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqFdE6OI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU0pWMFr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PuVU4064060
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:53:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=; b=EqFdE6OIQzY+Em6Q
	puC19UODA7ajpsAeRDXBbhktWBwwyMRtP68rq9vqtSoAfNjtE6yZ1vJaEpX+uaC9
	o1hhjdSnUQ26tBUUguCBSEYtQpoD4IkmUD1nDn03heDRcBbaEzLWXhD1qJJtJRQd
	TZXjxYWb1X0R3TvS771FtJc9PIfvb4flBRILmYXHh9MtFu1LcP4/5zvd02/JI175
	1eOmBsRlmW6vEEn8+mn0AiyVzGeSk6KDGOn5KcX8OlAIClFdTEb1aPl2Yg3cEvQk
	RI1f4yRk2lh+eC+9LBbHtm+wn4QWwAGaILB65IbUhwYUoZg9fk02lFVlCbkz+LZc
	VlMr+Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9anr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:53:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1707036a91.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 01:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587612; x=1798192412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=;
        b=MU0pWMFr7brec2oiRxmNgZBOtCIXjVRfIFzdFipryxiDmu9sYZLb+OWCQlnbKHtgGp
         Zo/vgq3XEGdxgG/J3k2Ury3X+KAifSRtWC9GuCTp2tDdNd9NHBm2NCrhOjDOb/2KdNf6
         SSWscS9Oc50W57RI26DCe/ejJ3S1OSv6KjEGhlTVVyYaA5azSFTNtlnzwg8tftDHqg0r
         HpUk6TxtMTmbRfbf39I2qBcQCfLCldvI5z0ZyOevZLsw+Sy7Rg+JCn7DByxltSuuaRPp
         UecDEEwLm1vcuaw2IJa0F0xZqOOIFUqptb00LS/cezf/8Qo06e8UoawH3v61BVR7uIIE
         Es+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587612; x=1798192412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=;
        b=Xcafq/QEdxj5JSCzwLJQvjCmIQhYLHBt9VtlvASxHNni/ZxAyPEVhjeAcjhgRQnUjy
         yOrk4Nc2j9bqj2RifD161rjD7EyDo64QLFbACeGjqpm7n79T1InWMxIfDejLZRl0KINK
         U7pbKfFIjogJFAkKZlvCDJtEAPeJghUyjQww2b/o6ASam31xaOrTlFKmAWL1/Y9DnRcA
         5yf7y3MImaS9yLbkTgeC6h6Np5frXJ2M21fKEsyrLrwkk/7H07T3jKpTeimHNFWjl+Qa
         5PlIFeAjBNpD75JdfnDR1+eSJOK36o/CZEBIviP/tJSW4hV+OrX/7F6yE9phrKTOpxOk
         im8A==
X-Forwarded-Encrypted: i=1; AL+hErGSXn/atkLevudb4q0b1uAQsD6j9ORORt7OuJSoxgEjhiH2aB/B+GZC2+2n/+PeIqcFoA4XBGiiUao0hKt3Tw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgMTxZop2kR9UNFeFG+61Iyn9s2eKgm1004+BuY268sVMpiWpe
	5ASighnxL+gTAwm7VNUxTSM0zApRzMhGTo4oOq1vfLjYao2GcFFUrIDPp1vSCsxbx2/a1o1Kxjz
	E/YQbEOfUtAc3bRYOk2WNkITikZ9ROeGX2VdB8HG2Uwq2AAO0q/NYbhRiOi7foqcgYC/uTg==
X-Gm-Gg: AZFdTZfyWinW0T6GKbHl2OO0PpfbsBIJ18tQJr9BqRIYAUX9QqdSvsJmKzVJwoZUg76
	nSfZNd2K7a52Fe8I2lIVgHCmSnHOgKquSxwf6zvVlaNJPr/ITm9zRBV+hrGbYuqlINX/Iu483pI
	wjO5UFNquvRWFPt8934eBNBywNYJMP8+R2SkCNKHmVJ9lUAsnXwsMp3D/OZv3G56Sd5KfBhd3EK
	2AjJfUVb+wLfPCc1yNqZcya25zZ+WFHFocBtF3Tb7/qPdMpGH6bR5orDGB/ZVR30rkVoW1cKAFZ
	mCmRd/WvJf3E/N5trPATcJPSow4jT0c41wpr63Ij3f8635LyznIZAaQOw+YO4/IOpEHjOKY1p+D
	yDnD9LX/3QN0tyMi9oSh9hHNs/ULdWmY+5x+u4yPndHMASMb4eDCXqsVzdCtR0TXG4uUcKI1mXS
	ysYYEAQ3pFFLveztCv4pCyYDLDCy8W
X-Received: by 2002:a17:90b:394b:b0:3b9:5e44:a69e with SMTP id 98e67ed59e1d1-3b97016c237mr3747787a91.26.1797587612218;
        Fri, 18 Dec 2026 01:53:32 -0800 (PST)
X-Received: by 2002:a17:90b:394b:b0:3b9:5e44:a69e with SMTP id 98e67ed59e1d1-3b97016c237mr3747767a91.26.1797587611586;
        Fri, 18 Dec 2026 01:53:31 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm21015749a91.1.2026.12.18.01.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:53:31 -0800 (PST)
Message-ID: <70754615-3fa5-43dd-b088-43b0bf270787@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:23:27 +0530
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
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXz+1T9fhRkDT4
 ekTYPfaFm8p2cA/3FM+jBBR/572oNpp4vxi6BX0RvsmfcQZHi+IIp47OF/5krTOpUQq4lTh7m00
 UyC/t16oivLTvJAnA3gvnYhb9uDkFQs=
X-Proofpoint-GUID: XuSe-Qz6HGWkjR1a8pZUSXXYMYBxuTzx
X-Proofpoint-ORIG-GUID: XuSe-Qz6HGWkjR1a8pZUSXXYMYBxuTzx
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25029d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/p1yfDZSH64K
 C2qL+1hv/+d1FVocn/YqmlPTiORZ+hsC5h1oZotN3TR/3Kt93eGDbLdGNE8wy3sNCF+t3Xqq9qa
 ISNOtAQgTzwkTJNQY503lwjPJYKAyVjug8bZYcNpkLkO9RkR1Jov5vOvMKVuVbtTs9ioeihqSPe
 MmOdNHPghJ/osQBn2dHYo11BN1fXwFx791gS7Y+jgK1YiZU175pUliAfO228KEz75cYSKCMMnto
 eaFUPmlMalw2yPF2eJGiKZNT6zpFLq9NRiWZ3RwjC9x5DsrNcpKSDfV8vND31kEml71jk7zIjXr
 tKzVzmoNu+UfWNM+jxn8cu5Crl6iWNS6cqtcwXyBAcIt5ecssHGQS4oRH9nOgr7UtJQhVGrtLwA
 IedgjQZZfgRu9o9ZN4OtyTHgIjZzsLUz2Y+OMV6OFWps9J3MzAAZt/qeO2J+5qCVA+tuqVEvIHJ
 RZaT1LpSnfnHa6D9sow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039



On 12/18/2026 12:28 PM, P Praneesh wrote:
> The common ath12k DP and HAL paths encode Wi-Fi 7 assumptions about
> RBM selection, descriptor geometry, REO routing and resource setup.
> Prepare these paths for QCN9575 (Wi-Fi 8) through chipset HAL parameters
> and architecture operations.
> 
> Make SRNG setup unwind its own DMA allocation on error. Existing callers
> already release the allocation through cleanup or device teardown; this
> establishes the failure contract used by the refactor.
> 
> Move RBM selection and REO hash-map computation into the Wi-Fi 7 HAL,
> make descriptor geometry configurable, and use completion-ring names
> for the TCL mapping.
> 
> Correct DSCP-to-TID table programming limits from 32 to 48 for QCN9274,
> 24 for IPQ5332 and 8 for WCN7850. These are functional corrections
> alongside the DP and HAL preparation.
> 
> Move Wi-Fi 7 device resources behind separate init and deinit operations.
> Keep peer tracking, REO command lists and pdev allocation in common code,
> and give Wi-Fi 7 ownership of its rings, tables and TX status buffers.
> Run architecture teardown before common cleanup. Route RX HTT setup
> and DP MLO initialization through architecture operations. Keep the
> partner RX cookie-conversion loop in the Wi-Fi 7 MLO operation and share
> the lower-level CMEM programming helper with common device initialization.
> 
> Run DP MLO initialization after MAC MLO setup and MLO-ready, and before
> mac80211 registration. Firmware does not require partner RX
> cookie-conversion mappings before MLO-ready.
> Preserve initialization during recovery to restore partner mappings.
> Keep the existing startup-failure cleanup: the caller stops the entire
> group and device teardown releases earlier successful initialization.
> Clarify this ownership in the error-path comment. Explicit DP MLO lifecycle
> restructuring is deferred to a separate patch following reviewer feedback.
> 
> Allocate and free DP hardware-group storage in common code. An optional
> architecture callback supplies the private storage size, defaulting to
> zero when absent. Use the cached group pointer in Wi-Fi 7 RX paths.
> Defer private group storage definitions to the Wi-Fi 8 implementation.
> 
> Depends-on: https://lore.kernel.org/linux-wireless/20261218061733.2138292-1-praneesh.p@oss.qualcomm.com/
> 
> This series is rebased on the master pending branch.
> 
> P Praneesh (9):
>    wifi: ath12k: free SRNG allocation on setup failure
>    wifi: ath12k: move RBM computation into the hardware layer
>    wifi: ath12k: make link descriptor geometry configurable per chipset
>    wifi: ath12k: move REO hash routing configuration to arch-specific
>      code
>    wifi: ath12k: rename TCL to completion ring mapping
>    wifi: ath12k: move DP device setup and teardown to arch ops
>    wifi: ath12k: abstract pdev lifecycle behind arch ops
>    wifi: ath12k: align DP MLO initialization with hardware group startup
>    wifi: ath12k: allocate DP hardware-group storage in common code
> 
>   drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
>   drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
>   drivers/net/wireless/ath/ath12k/core.h        |   5 +-
>   drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
>   drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
>   drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
>   drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
>   drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
>   drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
>   drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
>   drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
>   drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
>   drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
>   .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
>   drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
>   drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
>   drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
>   .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
>   .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
>   .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
>   .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
>   .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
>   .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
>   .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
>   26 files changed, 824 insertions(+), 552 deletions(-)
> 
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
> prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி

