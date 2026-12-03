Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261382;
	b=CTWdMoP4sUh/QZ6rug/zQQ4C/dsrEVnysYd2lf2/Qza390KlzNUBEmg7envnCoAHcJT8
	 i6PNF0A2iDd2kcfXNxf5lQWCsfqBgQ1wXQgPS/REeKrCBsNmNsl+CzbWIq99cobjKuhQH
	 RS3FaPIC1RKCHpSyG2/MFcIwOza753oX/efr6Tbri67Q9deuh5b4NIQXCFSdPfEdeAEpJ
	 b/iYa3O+HBcMOu3l6XtaDV2/vnQBbo5nhHMZNjLIRRRQxLqR0SPr379AFpSrUxP4x7hgQ
	 YZDGe9T6TXtJvBRrSgsG9LX7LZ8KHMy0mTA05J/TpThjwiNghaJ7e3B5QFBiH+K8yDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
	b=l9vcCb62K/CIm9xHaPx1W2IPuct99T33HNcM8CUznlZCBIThJBitif79M8EnLhH2hMih
	 WVG40F1UkFE0SGsqAJxYKKemxVqqheiME5g9i+LTTvdmbzBV92I6DwxsIZO1DBpVzS7M/
	 HU1QNESn0dQvbMZv4jJChOdjt2zyJmNZphZNzXz2vSjewj0gtg4zIZsXURp3wV7rF0W+B
	 +pFmusQMxAPAoIeGJprPN4pIyavkK9dSho4hpyFDtzTRuucr9jtV/+P8BVMZ3vMIRESou
	 GAN0vdSFT+VPwsWKo4XRfEIQUAhvhCmHX5JRUvddHvPouNxT69X382z3EiveN7AS0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UXNfe/pv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LaxV5D5M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BE6606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 01:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXNfe/pv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LaxV5D5M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305th62577671
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 01:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=; b=UX
	Nfe/pv+e4pAj4MfUA8hTzK1E7l3xqYhYy7bk6wLRYcfOB/G92jOaKACVeHTnEvXd
	5wj+hSj3LSVVVRGdwSv+alaJQRVCNG+fL31p/bXuu9pY/qXW2a5tJVxkhXLbyvBT
	bl8U/jaF2YN2pxA/4o+nYQskJFtlOGeK9yXLrCaG/atBBnrRYXekj9ndMcfa2N7v
	55zTHrQqpyHq/07HacQ0Vjnz269bZexzMeoFZ27E6Y47YsEfS3EN2d7zv6w96dqH
	c4D0Uqc3Eexb4woxAGvCcpAmIUaVW++o3FMn1NfTjxhWHj9RZLoW+LRx4ZQSXaP8
	YKzSvS4zkvSS8NOUcyeA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4336fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:29:40 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so102978035ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 17:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796261380; x=1796866180; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=LaxV5D5MY1fQdaWNn9fCzTQvHFEg1Y8KK6cV0PwAORdM5UxYXUuR2riQJipk/TKfg7
         YuLksQL+NqasFCVzIfR31rr1E2G22zSGgcP+0D1jO5F2+jM34bmvNcyOGGBEClSPlZHA
         BwIdOgRQWDZtIBbe2+UbkNcKT8VL6udChh3uAOvHGMRZAo8vSxkatMI9bNWaQUjYQn2Q
         xvJzpR3ZcFcz5f2nR+8G3+uFlczE01KetxkLaXo/oLMnOVMfVGPamgPdLKEfFu72+W/Y
         5CwI90jl36nzxsMdOvI3YYTLPRo4MJrW6gQfc+au8qVEP8iWBjOs7nqL2s670sBsS5Xh
         YwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261380; x=1796866180;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=jCJXucj15MHDkl9eTXF8fOWdtX/cDU135jPzCykUXTL+olYe6xxJhGMQTY9NzXJrpE
         ZtJNLQes+RDQm0xlydQNGfLs6F+n7wEcYKPeSslw0FvfJYeYBlF64yf5GzWAk2fX+ni9
         hOxrGE6ifilFO6juPp/006X/6OpNEzcVNpZES0Dw7PrSeBFbKUtyIj4kl/rWdbApGphf
         tBIfXFLCJJ3rIm/QveLRmsj1zHUnRBh/rxm3S30swUoy3aDlI6bzK5SmXTQ7jvrOtbj9
         Gh/oUA6EFkH21KCESERlP8JvIhr5v7zGibthYlINHZQcE8KphrygE1bUnTJevQP8jC6U
         wvdQ==
X-Forwarded-Encrypted: i=1; AL+hErEwA+RcNDXXIwCZ3ow641WuawZxxQAgf2yVVatUATz2NU2l9fFrkw/LJIiKcQRI/2BiZPTH3i8vpLSSUqXUNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/hTT3pDXu/clDrNtDFvGKEzb6GfCvdK0IULK4ROYOao3yARapu
	NI3Ftg3477jwEnFJxerMwpKv/Nh5Zx3klwakh+aAFpqbd/iiYIS7PdcO6xYfUUiURUmTEBwbuFp
	gLVzFaLf/vnY3o+zYfcKzBr6BQoCA19kEm2O31ctg3Ncdxf8cxYxWiFtfOPdlJ7Cr6lY21g==
X-Gm-Gg: AZFdTZcprbFrmqySyFSuoWDiUr1GCblW9QxrQYibTTFIpgWp42sMM9YQ+lR4LTNAeLl
	1wD1MZkpS3BKd/DBRQ4Z7+JTkgk6FV0N8G6+aUVjDh5h2OhCopWr/OwIdPOU01fodV4dy8rUJ+V
	21gCPV6dEUAKbBkZRsGeZhslP4D/JmtRXbx2J6W9JfEn2khsaYZt9N6m9Mt8Yy8t3PKM7xCaUY2
	N5nvXrQH0XVu5vs9TDNWlHqx4nwWpTffhpyEJDRL+yq5n5n+o8wyqkkU80Zz7MZe66to8JkHV5u
	5SSx8NUlzYTl2/UK57PUVRNpPiLUprUmLJEIjvqrHf50qHvY0cPhjUmZsKfz5AEnPIvKkQwSWip
	yP8GD6gWd4NDyFAoEEADU8YLNwO/7DFsriyM=
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594275ad.15.1796261379959;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594055ad.15.1796261379370;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm211352935ad.58.2026.12.02.17.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Message-ID: <6b10c603.0695fad3.107196.47a7@mx.google.com>
Date: Wed, 02 Dec 2026 17:29:39 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org, baochen.qiang@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com, ath12k@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
In-Reply-To: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
References: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfXwFXKRyuntDFI
 qpKjOO7mKrBzurNVbhOxpK7qE8XMSOJQXib54ADrFcWZ9GQ/QmJjj8anwDpA/IY9dI2sZpgEyYW
 8SoeALNFAmuW0Bb5ITuzZE0oxcb/uMn6QKhzyJK8mz9TVS1SsrgXOfiqNrgVM1Ls5NAIHoFkshq
 koWYqPCdB3bLwYujLVbY9duGQsgmd23d1Jbs3SrCcfHt2hlStCcu3G4Z442l2+2XFvMd1NOPSHl
 nGe0p8Ng8ihAZvqmYLMbH7829xn4ZrFadL+aP/k9WMjt23Ku7VGqcB7qV9wSCVCDyU7dLCkaXts
 T5AjVxcnniGLopTG+E4LR1vxm7jw1x+8V0Rs/QveAOhUdOE5H5073oFWYt8alLGhA/3eo4F+cK2
 PP/N6NN3lsOKoGFQEZqBV8I3ZyFvq4o9j7G9kNJXWr7LkiAlNVUJVZQL9DSINSwfzjwrpmImX1W
 nqLD86eutZwcbqYnfcw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10c604 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=z5DgdikIm05F9_nAy7oA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfXyGXSy121CbLU
 jJe8FhkSOpbHOR+p1wHjmCKa1FUAy4YzfQkIzwBvcYBiW1nyacqElm/N8v8BQDXuapYkL03RNot
 19xWdC9Kfmgjw6jrRKT6bCR97TLRTlE=
X-Proofpoint-GUID: eFBwUneCTjBFwhYTZcbww0v42FbOJqE5
X-Proofpoint-ORIG-GUID: eFBwUneCTjBFwhYTZcbww0v42FbOJqE5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030005
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list


On 2026-12-02T23:34:44+00:00, Christopher Griffin <christophergriffin05@gmail.com> wrote:
> Hi Hangtian,
>
> I tested the series on QCN9274 as a non-AP MLD across chips, which may
> be useful since the posted tests are on WCN7850.
>
> Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
> cards on PCIe, joined into one hardware group by a WSI ring in the
> device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
> six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
> Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
> entry that tree does not have. QCN9274 hw2.0 gets
> mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
> 5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
> AP MLD over OWE.
>
> Results:
>
> - Advertisement. In the Association Request's Basic Multi-Link element,
> the unpatched driver sends MLD Capabilities 0x0000 and no EML
> Capabilities. With the series it sends MLD Capabilities 0x0022 (max
> simultaneous links 2, from the three radios) and EML Capabilities
> 0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
> and eml_capa_present takes effect on the next association: MLD
> Capabilities 0x0020, no EML. The AP lists the station as STR and
> EMLSR capable with the defaults, and as neither with 0/0.
>
> - Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
> the same boot with the same driver, changing only the debugfs values,
> uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
> 1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
> earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
> Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
> across both links whatever we advertised, so I read the uplink gain
> as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
> and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
> steady).
>
> - Stability. Module reload over the running driver, six associations,
> eight 30 s runs: no WARN, no oops, no ath12k error.
>
> Side note, not about this series: with the station split over two
> chips, device_dp_stats counts "Frame OOR" on both chips during downlink
> runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
> unpatched run). TCP retransmits follow it. I have not looked further
> yet.
>
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>
> Tested-by: Christopher Griffin <christophergriffin05@gmail.com>
>
> The test runs and this report were done with Claude, an AI coding
> assistant, on my hardware.
>
> Thanks,
> Christopher
Thanks for sharing the test results Christopher, the debugfs entries may
be temporary, I raised another set of series extend NL80211 interface to
allow userspace (wpa_supplicant) to override mld_capa/eml_capa which is
under internal review. Please stay tuned.

