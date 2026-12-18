Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589326;
	b=koz7ojIgYLUl2W4pSSdUdKh+Kz8rRCDXbqnCHSz7gucVJhlvPkORZSI5FLLWPuGzPK89
	 +0AiqW6UTlpWBFL6Va0ZsbDSmSfEEWI4VVJ5LK/DtDO25LmxgFO78Ou4KnqmfOoW2x5oe
	 dLUG8cVqj7vm/ghQkLaj3PIcWVhO5y0fokrCJRVZTkOBqhSacMMz0PL1RcslOXaT24f6e
	 j3dWSF9uaTlt6Ghah9DHEKkbjCu4k9I6SA+cbEb1cWZqD7zLVg1Gzq0tiC+NrqrGVGkAD
	 QiG5VgGtpOybskGLXU/DsbKXkeCLk2sP2PuMnoHeV5lkXw9LUaS1PxMTaSmdI6YUbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=;
	b=CBOPAT9xtKYJXpsRelExeXwloyUnVN+gRKrF1SiLt/49s2TylIO96z7NI0Lo4cl/3cm4
	 JFoJ/G9iN5VQAgLNIHfikuY7L/S71SRazsj7VA5ru8g7OvdYseZfuiSSHqtRritJOQ6cb
	 mwtrj87pCGI0DB4+vXHk3Txgp5bprfLLMXE8D68b8vWX7nyrVBvVL4VJjarCNP/xUS7uv
	 0pEHdaYKo1pNpGghUDQEjolP9hrcmiZYl0X9YzxANnJFDAnjEhwaptFh1j9MmFxuoWcgY
	 /BPe0orcV7BzVQ+yjAt/lic87/8Rhmfboyi2XKsrjcMM7Zfi5LNir+wUOWhWXyVP7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lbApF6cR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkokYVov;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCD6606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lbApF6cR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkokYVov
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8Fr2015403
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:22:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=; b=lbApF6cRgr5eR9Zk
	6fRhQS5GS6195OpX9X95RfmrYVRlKwOUwkMp+9+5oV3BJUhlqhxRZ1AJUhE8rKaS
	TBd7Q0KKUiHmMn9lOojjlS3m1D9uYx21pldFbSYb179DoadrR6nISC1oPLODOut2
	72tgi2fSfGLOLdu5n7kZi1nLNc63XT8kJiNfYyBRaMYtt8+0AeZtrZnzbXwqDiHF
	SLx/1YDDg8bsdsyXCvo4yuZTodb7KmlpYAB13yiZXacPqUIWeGNoTxBLZATpiKwH
	5ZRbxolivPSO+yix2nqT3GQQH/7gMa/pVqHtFqYPt//mrpOuFtXQo534yOpvip7h
	4rD0Rw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab6bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:22:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2076668eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589324; x=1798194124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=;
        b=HkokYVoveW5pL4bilXfyZCkOCkHEAlxkzjK1sSuTibMM5KDRh/LcrqBsRvA3M33zxY
         Al+E7EORlkb6tiYoMmFou4vhlFcvC5sAKy9sT9gWdiYBNtsvuOrFyxMckyWY+lO3hbGu
         ZO/CnTZIPaEKsPA5/ndWr+Id/+eUmSv3mChmsv+XLJTHehErSClDc9o5gocGn4nBpIyv
         PtuDe47/Db3iQlwmwc5u9D9K4bY8/Pw4H05elX0o3nGfyMKbgTTKZN9CxuO+lOu1IrmV
         aGO+WZ1q3IvdchY1y9ZDlDfr3+ckjevtZfedMLMG5D8gbtdWDZtT090Ndpekf3YNZVni
         Yd6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589324; x=1798194124;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=;
        b=pvgVigTt3B+jrFiLbDsrO7Rd0wqur+vwezV7Pj134QKjuRKaMtT/q4G80YF/KLsbxU
         pAN+a6Y3L0LCuKNI8556LFxD14JYaYthCijzUr2Gphxzp1XV/lOBDPvNe/y60N3IeFXa
         hw2Aue0NIeFjj6a0b5bI1Hdz1kckOtdD6pkFZA8PBUwVZ8d8KsiZhxafOvc/Fr/dqfCw
         3tHWJK24czuvEWkB6eE0F6WavrkPo3CtJridZxw+slCzZRWUGCWoDVhcnlHPXk+Z6Wws
         HU+ESnP6T+L6BWig/BfL6EQDEIMjKF6G9H3gnBmQmhSWL657ABiChx897QgC0ZNsge4i
         0fYg==
X-Gm-Message-State: AB4q+uHBvi56vKSxRg2eUhlQ/yeD4zn8SS0czialsULvcuGHvEyo/PFS
	kTBbuUG+caLQHVTamaODhKNsmw2O/eY9/0m7mjceLrMrWXxDOfXdUM8DQwuEFHmlxF68dinak74
	FV1gLCnQs415EUUHo6ClcoQrILVpj58wcGoUMzOJtj0lKsIW2my1TWYu87N1/bZ/4pGkNJQ==
X-Gm-Gg: AZFdTZcTXOcJVn6yihOjBW0vh0ygAQZw/n0t+asdNAO+lQ/mtCk6p+JlfhOYfv65AuV
	dNjQGTkB75Y6Kak56vLReQE++EOusuNctEhW9Uc0awOXD06JPjQFD5pMi9Mc590ix3PJr1dS17J
	P4q4lncOB8SUpnOmo/5+cKC23C9IbLyxutJsCHCezYJH4KHh43IUnQ5M4bYAOiytdD0FyO2k5vt
	81zQfjZV4SqNWk2CTP9RVeMFo/oZ7FXuVzSt/USqfO+6Dv5kYM6OmbBvNOfpD36KFfEGHpHV4rb
	poQchfBegGIYDz+wzsi7909LvAojD/DshmGjhYMqPySEuttNgtSheuhuM2hiJ8CArTcatKQbSRD
	sPi9mrT7dxoRNTTEyIqK9+qHFJX9Oxxxj+BnqiVjgBpEflAske9Pp1tI8fxq1uqWUQ11X2BIaPc
	wK/nL7TDPLPGL7bQM/6bknBcTyIVKyDIor
X-Received: by 2002:a05:7300:748e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a84d90922mr1985258eec.24.1797589323565;
        Fri, 18 Dec 2026 02:22:03 -0800 (PST)
X-Received: by 2002:a05:7300:748e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a84d90922mr1985228eec.24.1797589322941;
        Fri, 18 Dec 2026 02:22:02 -0800 (PST)
Received: from [10.209.173.133] ([171.79.55.191])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm33921200eec.24.2026.12.18.02.22.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:22:02 -0800 (PST)
Message-ID: <e5b931f6-b641-47e0-90b4-84fee2612d53@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:51:58 +0530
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
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25094c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=REBnXfFiq9avrh8fUZwCrA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0bcgBC5oXOqa
 TK5mCxwNp9F+LxVbryXmWIBn+Eq+MHtoFinXZpJh+UCxtmg26alsi/7JRFfKAENFjSO3bdHm+0L
 MvyvPFIN/21+g82NxzYWqIuogua6Ltg=
X-Proofpoint-GUID: sSJR0PgdlePINdH5BREhFXBmLJoO1sqt
X-Proofpoint-ORIG-GUID: sSJR0PgdlePINdH5BREhFXBmLJoO1sqt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5LxGouG9Nh9z
 XC3r4muKvm5JkDZOGA6e65c9IxyIHMe8b6drVkAVsP3DJ9rN9qtLuPlDJ9awbqQzpzU5oyQRPoQ
 9CBeocHRYXBSggu7j0yBUbIWzX6KRjAGaqMtRt80AOJ1ZT8IlqaywSRpAv4XvbCMQIEUfRXhXsw
 uVg3YjfGXSPUAZAH+b17vUxOMHGhGo4N1Wbi/fE1p6HPGhhr3e53Dj5Ew6OjTGMuJdc97exjRh3
 2sIlSslvFGc68iGJ8xz4C4cEkroUv89zBLBqizNmnsnlF305qZHGQJfSeDFMZGY2YaHRz5FGkvn
 WWOq2zW//6purH3gqdq1qUqrv5ffPHpklfa4EvS1ReiXsXpq+TIy8rqn3XAfOGlEr3mFjfaGtOA
 NxDE+8GeGUBR7wnzxT6SudHUUDu7ryb8mqk1QNHAmG5/3U3IwMdQGkTvH1/jrqltvIhJf/MCp27
 6qDqCAnI+uiteuru3aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041



On 18-12-2026 12:28, P Praneesh wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
