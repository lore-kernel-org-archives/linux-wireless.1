Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588427;
	b=Rd37lZ256y3miYM/Pj220uRggfwd9VIXVP6GTKtUAv2v7DAa8jWvwAEIIXBjsOG7u0EZ
	 4Q7HRiz+JNtALh+l1L1cT/+gcAxvb+wLFIpqT0j0Ei+2und0pTCnZX7qT9KZVPfwRDOCH
	 VKOiRPMoDLYzh5qkCm2Vvd2jCgrhm3LQ0HPb9A9gcdFZTPIiAUA0TX0UGb2QAYgTy96Wp
	 y63E35rygiaKGxRdFiEY/1YXOgwjqNtht8idH57kG0OryJMn4PMQyuXOJFZ5utrX4efy5
	 k16J0rE1/4JVUsOt2/Tkg4nuWLId5brNiK7BAONg1Y9szyhG2jEzz+slzx1FoqlE+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=;
	b=HAjUY9kHS+++MHyZBBhPsaFumc/ME9VnQhRcWlIIgb1wbNACRvm0gm+dyB1eZXiTwnPS
	 PkT0vewOYcpW8fffYx74iURsRDivTnXrrqTXU3J6R6IuRDqUoxWwgShwfxdZHPCg9H/VF
	 gaoch/AuTbgcsgZioMSgHlzfSyNYRqyz028n5bts4WIdKw+mGZV3Z7EBRFEpl7Prmw7MJ
	 YBl4no9VNSZNTYC5nu8ophhsHh+k6n4zR64QgM8qmd9DZpRLIk3oJJYnIHGWvh+w1g0cA
	 mxiZjOtn49OXWMn/mg4f0uWVvZWftiB0yItXIuqwVptWBF6c9YOloj8Wem9Pa2mYFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFsSQB7A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo53FHaD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA19606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFsSQB7A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo53FHaD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pw3A1470333
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:07:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=; b=HFsSQB7AtB9SnZzx
	IICN3NvP0LLsuyorCW4QuZjg0+pY5R7wY+bWlyjSt73wzvCc+ioVAArIWYNAPtIM
	VHiOrMR+q+D5WT/3wdbaqjKvvyLn3HukQJKZ8X4eVTHpTRJy9SyyUBYm+SHComhN
	n6nZWLP93bNTfWKXu9gD+5kYwi7nZ89xA0TwNNs0r6QO5DsXYFz2AhWqC9FR1K5t
	TzT4VSLm2+OQ3AkwkdDOkVFd+jWwRnxv312wgaZXTwBqVGMQ+GVLElktRXDS5Ob6
	+aor7ZxE+7Rxwyvb0evXXEWauZUkm6KGzfzqPVjdATnymeZ7RnSAxUgaHks6PGG+
	+fuipw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59r6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:07:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f55dc6138cso5561165ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588426; x=1798193226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=;
        b=Oo53FHaDnVhNhy1Q/b1BdEMBU1qnKVIKG1IS+FjP17iaUoxWS9PnwBg0+lSE3Qll7a
         3septDGH6JpXASJqttwv47fUKb9IPeirtQA0UuHFLFJn6oqEI6ZgGQKaHftTARTZJai8
         JV4tfAslBgALJfqH2lcxD7yYa1KNjFxhcTs2pgZare3qhuH4fM+WYdvBUWg+9bzCfvo8
         +IAeFwI/xMFwoZUbh4t/gVS00CYOhXCy9okVi46xeIGxd7S6Z9a9UdFkim1jC1k0KBFb
         Z8UdazXgXoJ7tzjnnizewCYu6U2HKMlWOURL+xM+VS6UmuSt3NK8gpykuodRLOauW3ml
         v/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588426; x=1798193226;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=;
        b=xgmIzS+LN8aCYjnQ/BOtaUltXw5TvBOHuVYYsX0bJIkseZat++NWzyrDea9pKjuVon
         c/GM1WB5nTmBqnOlc0+mf7Q02v5lsc8We7zXLY8q6lgGmnZZeuBUcCbPZspafmZNMs3N
         Yr0iXdzAa0oyW9OjlbgGFSXKQtijJDVFyAFYLLtSJSO72uAGhYVtHA3l9YNoUaTDAXcY
         YP59OH1JJIO6cbQpv3Fo3UZTF+6Gv9k1Wcfs+E6WzKKpeyiXODdgJz4CN/hyAna/tzo6
         Bd5KyvWJ4DiMVLhwxcU7vWxmMUCQlDdKw4IkbD2UUkFqgiWNLQYt+EKLK4Pg3upMRGP5
         h/mA==
X-Gm-Message-State: AB4q+uF7XLt5W0tFGr7h4rfAaWw86pUCvLS39ahCKJYwqRFG4T7+yymR
	z/auZTIRxxe+QldQd3hJ2knq6MQfD4QeaTof3+0LY7cpKH+qrhdsFp/SVbFQRux0hvLgNy8gvQf
	iXRETg2/67O2wR0aaTA4nqBTqUVn1miu8uubkicZ4fCz07HW1u8XRfObLMMw9ZBXzleA2bVpvFm
	gwVZKw
X-Gm-Gg: AZFdTZdzMIQz6OiHILSngEIVfWi2K2LR1/hwr7o6Yln9CzBThy46GqPmnvf/AfzUygQ
	8FjvgO/ac1c32DxUQ7RPLEP414pATAk5etGrIelwVPV8RvlEhSNsMqfb54UCDWRNsNL4/hp+zOt
	16SBCdY8cYTqTZh0tg9AFgAYKXQ7P3hZ/gc7XAHKBjbDTWM4bGu40cPfXVyY8z/wakCAUsQ/FIK
	zieQAZpvE168ggNP8zwmNw5ElSjK6QyxDtUJAt+1vipF/qKXUAPdGKbiAWIEfp2NwJCCNVPZrtC
	yT6+lZ0Etg9XHxaQPruJhYLu5snd91nibDrRl41/xQbn7wej2qexMV2x9N/C83lSIq7IPGK+uFW
	T3mRN323/BPcFzSsBMwEkaOOy760Bbo7o3kzB57E3a6UNyL7oPjwKsPWAfMW/oZDdKo1aCIIKCl
	o4u8wf3cJlXODZjQK8QB0KsrRFHwbqbdGgmEODQ8I8IX8t
X-Received: by 2002:a17:903:374c:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f548ca5555mr36478985ad.23.1797588425956;
        Fri, 18 Dec 2026 02:07:05 -0800 (PST)
X-Received: by 2002:a17:903:374c:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f548ca5555mr36478765ad.23.1797588425464;
        Fri, 18 Dec 2026 02:07:05 -0800 (PST)
Received: from [10.133.33.154] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm94544355ad.66.2026.12.18.02.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:04 -0800 (PST)
Message-ID: <469da655-adcb-4f34-8794-b6cc35b296dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:07:01 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on
 CUMAC setup failure
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzYWUSNjDZPkZ
 HAtEytk8pHZSfdB3x6k5wElb7kshDe6RWicQjqxWNu9BzjW6o/6WlfRIwwghvKStHJqL/xH3y+B
 j21kZOr6jgmIokL7oJViyub7QSqkoxDZBK5d+oSeo50B0ctejwHx6JSg6N5bEAyRAGCgvVmkyR1
 JZb3OgjA0O95GVL+32FL6DmnVHQty7Yqd5ECgOrJpQZw72MeZ1unbMKb6ge3Q6/syBKSOtei2lO
 +B0D/pas9I7NpXfRsH5MRfm4K5Lhd/iV+7BL9yobeiicXJphcu04rVEhrZZXFa2DuvoZclj67ZY
 mLwxYFTlsKgXGr8gv85S8EkGtGMaegJC97Jtoxaao+TBILc9IzTyKKxBn6+XivslWKMZChDWP9m
 hfwbTEqLgJWhcSy4a6KVPQX9pVaYWg6h477NxSJ6Pxo+szRLKo4y359DelW2t+MSWdb2qqhphzU
 IzHd3faByA5ugO+7Crw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX6Mew/I008QUU
 jSQfMn6uRnGeyGYjMe0G1GQeMFAjvfyeJiDutf+LYUpj69GUd4VHCZEvZqaPTj5iA+W4n0M5rPM
 JsI+TXlKcs5Hb8ZAvm4nW8eUgJSLCKo=
X-Proofpoint-ORIG-GUID: LsVoW0NFD6qxRMMJBy6PaEq61Ej8vDyU
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2505ca cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=agKMZU7W3VNHJC5h4JIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: LsVoW0NFD6qxRMMJBy6PaEq61Ej8vDyU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/18/2026 2:17 PM, P Praneesh wrote:
> During recovery, ath12k_core_hw_group_start() reuses the registered MAC
> hardware. If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
> startup can then incorrectly skip MAC allocation and registration.
> 
> Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
> The MAC MLO recovery failure path already clears the registration flag;
> reuse the same cleanup for it without changing that behavior. Use
> test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.
> Preserve initial-startup cleanup and the original setup error.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
> Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
