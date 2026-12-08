Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721261;
	b=jWYB1m4Ir6QOvwwgQJzaYtVH32iRUzrCKPGcOADdB3ybTY4INd3YXjXQ74aVu5/vZPrU
	 HIEnGNm68xM6xpKHl6f3oQp5I3xisJBaFVG+03INiNsYT4wO28/whBkDIe1e2vOnWkETz
	 OZuq/bERlho52ITvvJ5Fk87TpAse7WOFKnfX9k80nYRcYWJoXZmOyB0nsvBNIr21Vq7Qw
	 TPvreHhicxB8ymBAvKdv4OrbULs5stKbxkHvJsApZiJt9fK+CgO8mZ1kPtrRypzL/GpQr
	 /qSXB4DW2DJU/eSILsB+s92OZbvozyaRAQHomPPTL3+a/XVAppU7SLu7gE3nZrh4FCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NkCx8InVoogdbpRtamu2D5OxLr7glZig0Qqr+OCgS80=;
	b=FFsHsrIE8SDEvpMf/XW5llXQT5mcuVzd8MgtxgY3AmaK5WCZo7sinN4V13nQaqxjIXr7
	 kjVF2W5aQuW9oGqhnIkWfiLlMGWUND8Qpn+RjPOljum3bOmCX1tknEukbPEVjKLHnWaSo
	 AnBrLdRM7/owqQP04Z8bp9RrYR8gjBAP/m78WmTrgE8CqgVv2V2NC1lR51egsi0lzmuUI
	 DvxsKrvyLeKf0OYYCofDrfPzkgX2i5UBwEtI+EKVyqA91M6JwSTo4yGici3AoYfyo8/vY
	 Y2tulzMdBDwpmDoJJLaECAxM9GfnPB5LvdQlze8erdmIVJUGzg38DCZjMsbHdNcdWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Plt1LChs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IY/FEQqf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAF5606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 09:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Plt1LChs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IY/FEQqf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87oqBs2448574
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 09:14:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkCx8InVoogdbpRtamu2D5OxLr7glZig0Qqr+OCgS80=; b=Plt1LChscN0+Y6Jh
	CzsF8+KAbaNCtcyCVPIqn4a77UY3HWsFMYAGGBtjl4msPeEVDt7Qm6dawaKHqc49
	EjYrgS5ssznW4CPt3D3W3tgizBXs/UJGxT2b//TB7D8EqCBEFbP+ChxfwVvumMBa
	3SvaA4Wn5leJrxHOzten5jaQdzrhixWA63bf7J9NEoA9x1GkOuLADhAb7PYIBWK+
	MOvZpINDDGExHezGAZvWt0h/y4uC7TuhyD9ci55il/kAqMENyOkAEtU9DIybS0pz
	7CJxCPNkoCzR4UAMng/gBYhOsnqHIyVmzSSmthfty5VGdy2g/kVvyz6zYdbH570b
	m6Oy1Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68asb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 09:14:20 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso43748145ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 01:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796721260; x=1797326060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkCx8InVoogdbpRtamu2D5OxLr7glZig0Qqr+OCgS80=;
        b=IY/FEQqfrEVBwytODr342FLYpm9Cgi+Cn0Ab+OIy0Ux2IfVjjQ9LNEvMwg/mD0Ze8r
         87q4vrk3cOiY7B6iixtjjo1qNLu5571xQM3P8B44tE3UYyagvuhkJVFIIGtPic3G/OOs
         /4gjCQ43u9IBvpbyIpCCRcOJt6kzVxaAUdC2NEesfuBUng2sm93v/kAxOUtjqpXKEfL1
         SpFjmKy5kYj4k6j+8PPG7uqvQ4rKQKBIjjyOF6KmnXb1k6ds2IbsvncPV+z5G4YtLuXl
         XxQKnn5OqToKlB1Jx0vik4LLjq92e0YqXVWZMK7Fsj7ejMZAV5HPKb8XVcmrgbqzML1l
         ZDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721260; x=1797326060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkCx8InVoogdbpRtamu2D5OxLr7glZig0Qqr+OCgS80=;
        b=Nv2lrDEikPdVzGPH52XbSJrXkckGLi6FWgTZNH/ARywusINR677Gpx+fuNQ4r3D7J9
         xV9D8ubwNypDYznc6UE+GxGaZQ704ATV4emv0pK//dUjHbXYZ36mfnyt+pUZwh6T4Hzu
         wN5c32zwjL4aYjsJbUQwZD/tBFP8uozApoeu+HXQWICXSQdFLMnCagYFDqAjYgfk8Ytx
         C7UnUzR0Z/8LWHG7V1wE5+QrlcPthttDcvbfs1DHMWsNcLxh2BNACAfZBGSEBikg+JjE
         5OtDH/TYyDJ71Nap9GhcD+KQMauVKIy55DRBV2ByVNgDANperMsIPdcKY5n+7q69h8yr
         J/eA==
X-Gm-Message-State: AB4q+uGgjEuZbA9orY9yYrueJ+LpNi4wjs6wzBXyxGiGF11OH/PoC6tk
	ClF8FDmtxrBpi2qGoMgmexUQDi1h6IEYRYh582a6LZLJEuYgbmv7X7cG6QQAQjTlMSvcGkSO0dY
	BLIDAR0Pr8rA3df38/TdxQqaW/K4Ajv8zz7GkYvTYGLDtJtchGxN9s5en+0728h5e8LLv2w==
X-Gm-Gg: AZFdTZeP8qYrp3pyk2mN3Uo+7Fv/xWJapiIvsNRmqKKoJVtPHCwZRhTue2GgN9sJTgI
	KROfTUW7svoWhAlMJCGiQ47VuTReLd5lOBiMdmcOC06IEpvIIpNocZEzH13/dcEyMenq7+Ieg+M
	nVIniq1gy11/8XlmSLJGETATPZYHpRFj7jwPJ3x+lU2qbQubqV9NX/z5tSuS6yakX1KtOWKydqc
	y0BW31xveDfOIkGauC4BdezcorSiyKRuQ9HV0vHQFqnVbWQJMB4fEMYXNsl/SigO09PKBKd8/7m
	4E8YpYCYFUf0u7DNdSLxPdjduh1tsuV1LLJEDW34skKGDlYnJjhXtRoWWUU+clE6JlaMoLXJuaK
	VLjIBc38J6zhtnbo+fkFqURdaBbUYjD+5E/osm8rLfV47ykhL/VXYqawmqIN37CzBvWuMP7U2FA
	YQ
X-Received: by 2002:a17:902:e847:b0:2f1:9351:eefd with SMTP id d9443c01a7336-2f1ba16c0d0mr165567045ad.32.1796721259603;
        Tue, 08 Dec 2026 01:14:19 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2f1:9351:eefd with SMTP id d9443c01a7336-2f1ba16c0d0mr165566815ad.32.1796721259148;
        Tue, 08 Dec 2026 01:14:19 -0800 (PST)
Received: from [10.152.204.131] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793fe6dsm65692995ad.44.2026.12.08.01.14.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:14:18 -0800 (PST)
Message-ID: <6fae2ed5-4eb3-4e48-8dcf-275983a71db9@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:44:15 +0530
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
Subject: Re: [PATCH wireless] wifi: mac80211: don't pass monitor-only frames
 to the RX handlers
To: Maoyi Xie <maoyixie.tju@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
References: <20261203084544.1180238-1-maoyixie.tju@gmail.com>
Content-Language: en-US
From: Praneesh P <praneesh.p@oss.qualcomm.com>
In-Reply-To: <20261203084544.1180238-1-maoyixie.tju@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DyMH4mb4X1WLsEFHwBBlZuGHmHnvAC7G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5lz16Z6GssZn
 8xBasROeCQS+FhElH7EWVR1Y5Ky/F07soh/JdcQOdsQRmyDO0QZMSWyFCD9MN2etHCjCu4LUMeS
 WzBFe3Yi/03cEOwRIvjviuIeXaetamc=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17ca6c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=t2oRT-CO0OXMdtHPDfoA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyn75YQyZQyM4
 rWQeirPVxhlkr0xTxyWU52FoHvJYsuDHf2eBuc1+N3ICCHS8AYp/XjR5+n9mPeGtLiBfNQlvdWb
 F4PwEkM/0WPRTQzblHbxOhDgiwbZKHOIl6YfeJlpobH1dsig0V2MspC9ISx+a2z93W/qZ5bNI47
 yivd1hrDejl4wRuz81KoGZAtk+BPlqKzqtjC3Z4f3UpWXdOD8mTLi6UktW0xkejxxNAE/N+AEW7
 aHr6QyOjUYX/TJSo6dBJbzgoh111Vz72OcJKsxvgauU1FTQAWYnwwsOoPjVVB/r9K5dmvDFOTEC
 hSdikobhSijQDNcATLOj6LeYfLydA5ZR7FQcrxbIXiOJ7HE7kNgkR3Cjh3rPMl/lMdN0oh5fIzE
 WdrpuBsXNGIUFvMWoYcbtbM8Uy9vZ+WEJIfU8TKog6OVhEhAbVLH1TugHEapy/oRMhg5QR57hMO
 1S1bbULJJ5CeNElgj8g==
X-Proofpoint-GUID: DyMH4mb4X1WLsEFHwBBlZuGHmHnvAC7G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030


On 12/3/2026 2:15 PM, Maoyi Xie wrote:
> should_drop_frame() marks frames that only monitor interfaces should
> see. With two or more monitors on the channel, ieee80211_rx_monitor()
> gives them a copy and returns the original skb to the RX handlers.
> It also returns the original skb when monitors exist but none is on the
> frame's channel.
>
> Frames with a bad FCS or with RX_FLAG_ONLY_MONITOR then get normal RX
> processing. mt76, for example, sets RX_FLAG_ONLY_MONITOR on frames that
> fail its PN or MIC check. These frames also carry RX_FLAG_DECRYPTED and
> RX_FLAG_IV_STRIPPED, so the RX handlers accept them as decrypted.
>
> Free the original skb in these cases, as is done without a monitor.
>
> Noticed during an LLM-assisted code review. Reproduced in a userspace
> harness. Not tested on hardware.
>
> Fixes: 127f60bfa98f ("mac80211: rewrite monitor mode delivery logic")
> Fixes: f92e0cf19ae0 ("wifi: mac80211: filter on monitor interfaces based on configured channel")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
>
>   net/mac80211/rx.c | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
> index a2356cd17691..650024af4cb6 100644
> --- a/net/mac80211/rx.c
> +++ b/net/mac80211/rx.c
> @@ -959,6 +959,11 @@ ieee80211_rx_monitor(struct ieee80211_local *local, struct sk_buff *origskb,
>   	if (!origskb)
>   		return NULL;
>   
> +	if (only_monitor) {
> +		dev_kfree_skb(origskb);
> +		return NULL;
> +	}
> +
>   	return ieee80211_clean_skb(origskb, present_fcs_len, rtap_space);
>   }
>   
Reviewed-by: P Praneesh <praneesh.p@oss.qualcomm.com>
