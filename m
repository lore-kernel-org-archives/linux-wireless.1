Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748245;
	b=S5/N4enByvWycCUsQU+5LG0m+rV09Nw0sksTMLacA9A4QStjkhJtSRwX1Efw2bo206wl
	 Ncuq8KvyjEqrtKl92tzIx7kKpfkC1otMR7fWBpwqRDhqQi6xGtJNBTCCpj3C7cSTDpFDP
	 TKUWBi2MgpMfGnK2LDsLA1V/FIWcThSPFBCoZAxxg7WI+Db4gVM4WlhRsj6TsHKd0weQV
	 rIEMAnyAnZAYlmHE79tgRVn8zHHX4BH4hU3ZlZsDZiznJWYCsktjkCnjzwYmoU3b+q8HP
	 fjpfRxnQ273xlUAUoKOTMt2+6lbH5Kw8l8eaS+ldqHrQWj4WnRq6/bgKgw3sj5PgyHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=;
	b=qsc6xRLCp6ewSmV3GmCiv8PBNuPLrsnn8Vl7Bqv30vRMb694GOmQX808qKQUDGb7b2dT
	 WeN7TFyazpU8i78cDuSqDG9Q89Op0DYuc7pWQlbA1eTzCGSfJGSiCw5Gx4bSfXrXCnMza
	 x5iVOymLO9j/PNVeSJq2YPBeQgVnprbXJM+PjAlVCrKF1iilVyTfP3aAu0eCeolqd8ZQj
	 sLynkg0pH9iamu2vwSlHKl9Z8bwGInD5jaBoKiIoOLAZvqBrgDhUEtZKrzmmO90evcsTr
	 wfWPiV4afzzJyyh7yERm2o+lpZCOg5Tqsvnj4vRgU+aVwus4IRfgoALVhfg8LJcl7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoRBwRi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dxBQWTVE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D28C606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 16:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D28C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoRBwRi;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dxBQWTVE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8GEpWu3241511
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 16:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=; b=MLoRBwRiKgC03g5a
	S+iR3eI/hkUKv/nZsu6FvzPsxov42xCuBAUG+FnweW6rTwKL/Hp/5Xed/rDtI7v8
	AXBZf6qzTHLchXQU3kszge/dCA428fLznEwicjZ0WJhJoTQLTvBqrklvPjVZ7lw/
	DNxKwmQqzTxCksHjGT+H0+njvpvi/ClmiGFjtaLyPYemgZe/q7cdXM+KmeDHojDa
	Aw2/tDxgAuKZtivNaKw6BNR8uPI5sr+H/PxKkWaCTq7e0MWheVfytgrg9yfjdjTu
	5CeyYI+xTV6/j1f751brMKshsE0xy6XL200aKGiYvDgL/1KJWZk/0ewZe1xL6bBv
	a3BY5Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcv33f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 16:44:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso4424450a91.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 08:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796748243; x=1797353043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=;
        b=dxBQWTVEiOKtFAroSa41s4ATL9ztlha3QYvUeU3/5p7dte82UTJ+LZrfLLdcUGTCtb
         zczw6GWFiKYLu8jSCDIRGUSNw743iBg6U4+1yZXpyOmjNn/U20RyZqIiT4EPd4YnL8zY
         VczTBWoBktRrN4ltGJ6nvRlpKhAg+iqEwlQM+xTIEpqP0xXjr4C3IP6RAIkJdyPWT7Of
         g55DGm85CfMyqaiP04n4lI1EST5qFEW21cLnoVkQ240XLA/Dj4gYgS+mrHzmpsflQkDi
         iFvRkzWNyI/jT2gKLfN6XFrsFgbxHCa9H+CfHxEmEdPiHzKCX841zMEZTNyiK2R6Fz6p
         ObDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748243; x=1797353043;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=;
        b=t3S0t2i1knyKaQ+a2H3d2jduVbTdX2T0SX1noom+h3t2gWD/5FnZVtEcAanFxwaXxa
         1Dab3p1tUY9g6C+z0WB71saP6QkuMdvOG2jOeGqcUPi1qLdiBUFif0FWo3oadfhB4kli
         4RyEaTq7sPHHRLrB8+BxlPKLFrmrTzZYTweCr4ergPokXf9O+vCVot4f0UTH8jLdcXGd
         LRUPzfxuvWgjlGNJT4a73qiyPGAFX9EhVphpq58xaIVVarateFWqhr2GfOHs3JmU3tGr
         FsAB0MAEhzVyCOIRCi5qULUKyrrHn7J+thUMS1VHnIkrPqnoCzz57vmk/VodHdH2ntlC
         cO/A==
X-Gm-Message-State: AB4q+uE1a+akIN199b0+12DI+SA2/1KVBXovJnOGRNXtX/20R7prpCvj
	l2sr0OFkbgCzDtzTeNlmKFkDWYgd6Cfwk3iIJAVz4GOB9RBtWYkP9Mzf1MNnJDCZ1Joxvi3ZbsN
	RJcdYJWmcyqjkSAz41pgQ6PJ5a7uVtGJiSTCkvBI6AwEOasP09CUhKTIRWC8Qku8TU1xIoQ==
X-Gm-Gg: AZFdTZdvIOfmMk2z4FqMRvf8cts1/+30AXqZDhE6SPONbsqP6/uX5IfhUMjv+buGsMW
	R52/ty7gk4JOy9kzOvkCqgLeQYyOYQFK4ubsGLdqZR+/QYPctbaH84jdvv3b8mvcuv353DNHLOv
	9fKvBLtbX7Jxs8T76YRLG96JO5eer7jQ3poris+qwCgzPu50hjYs1X1EUqz4DE+9o5CA4dDFXEN
	xf2aRy8n8aNayKhRQY2OY7gIiSOaRGGat3a1wmqLiQPjwvDlyctv1WNXRvfN5xS3Rav63ydiPxC
	QVKXURJqgp+ADLuh23/LD8gub3WF9RdGKyZqUvhzHG63kgufJjSbilJ+WmbV2AKYF/JsA6OzCcd
	fVfPPLGuTJaHvTfKes5+yPUFpdNilD/JzENv7ojRLdxLhB94lglIgBxDYniPt7sz+nmled0woqQ
	YgorsqojFCDQ==
X-Received: by 2002:a17:90b:3c8b:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b86f725863mr64098a91.37.1796748242515;
        Tue, 08 Dec 2026 08:44:02 -0800 (PST)
X-Received: by 2002:a17:90b:3c8b:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b86f725863mr64076a91.37.1796748242081;
        Tue, 08 Dec 2026 08:44:02 -0800 (PST)
Received: from [192.168.1.5] ([122.167.99.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f8322dcsm2383477a91.2.2026.12.08.08.43.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:44:01 -0800 (PST)
Message-ID: <32e6a31c-7b63-4e3d-981a-7adb71d7e806@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 22:13:57 +0530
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
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
To: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Language: en-US
From: Sriram Ramachandran <sriram.ramachandran@oss.qualcomm.com>
In-Reply-To: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1833d3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=k2VTT+iQtd27DVfHp8YgzQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=cG_gfTx7M-s454GmOcoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: mYEZ3y39y86nf3U_TEpaFkdMchNPF3Xz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfXyvlfBRUjB4EU
 KRUOGkzRqEjYJfRXybE21JQ+uVKrw+sAUDvnxUWMwfq4pWI75LgQRvCT81R1pOcEEThDMHtvywk
 5IiN7LSJYgQOoXg3Fdv/j0VLcVqgZjJ/3epVE4Zx5l7qRZBy4mtMhfsfTnA7ZcVNnHdhXKl0+LZ
 5FYPjKM+WX9QyFvqN4eMk+Il75Lb4kL4ZuZGJtq9EJHJvEKi7Wdk0uKnIHxaTgvN+mveFbr89uo
 S7LsnscpRdVK8NrmLpV67UZOXAEbsky/9HAZLpaNs8QIJcXDIDUoZ4cz08G1l0SrsXzYW2JUaQd
 Ul+vPWMcIsHswqD5eKbGKDkgsMDOvH74Wo39LfdsrHRE257MiPKgmVgREWIjQBTniOjcyAEmcEB
 CMr3U+uFBHODDqeBXqdJnqIgiiyPmMGe0yd4kJ0YJltfGwLZKtBbew5PziDaIuWo+IalRZoETzO
 EMUogZtHm/EEIV5ZQ0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfXyTVVPkHgawkP
 umGWI3JYSHrg1+Jx2hz+PZKrklwZw7So/0a9YRaXBjB+mkOeqwZc1suG0YdP4fDfJAwutbZctah
 efn5lKfOsOykU1k3VGR9u707mcPN9as=
X-Proofpoint-GUID: mYEZ3y39y86nf3U_TEpaFkdMchNPF3Xz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080059


On 21-10-2026 23:03, Maharaja Kennadyrajan wrote:
> From: Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
>
> The link-station lookup table is a single rhashtable at the ath12k_base
> level, keyed only by station address. Rhashtable does not allow duplicate
> keys, so the same address cannot be represented on two radios at once;
> a roam or split-PHY overlap where an address briefly exists on more than
> one radio is instead handled by deleting the previous radio's entry
> before inserting the new one. Because the table is keyed only by address
> and shared device-wide, a lookup also cannot be scoped to a specific
> radio: during that overlap window, or due to stale remnants, the single
> entry present for an address can belong to a different radio than the
> one being looked up, silently attaching the wrong radio's data to the
> wrong arsta.
>
> Move the lookup table down to the ath12k (per-radio) level, and switch its
> backing structure from rhashtable to hlist, which is simpler to walk in
> full for the iteration that some code paths already need. Each radio now
> owns its own table, so a lookup is inherently scoped to that radio, and
> the same address can occupy an entry on two different radios at once
> without any delete-then-insert workaround.
>
> Update ath12k_peer_sta_kickout_event(), ath12k_wmi_tlv_fw_stats_data_parse()
> and ath12k_wmi_tlv_rssi_chain_parse() to use the new per-radio arsta lookup
> helpers accordingly.
>
> The datapath's link-peer table (struct ath12k_dp_link_peer, in dp_peer.c) has
> the same device-level rhashtable design and delete-then-insert workaround; it
> is unaffected by this change and remains out of scope here.
>
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.5-01651-QCAHKSWPL_SILICONZ-1
>
> Signed-off-by: Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
> Co-developed-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
> Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>

Reviewed-by: Sriram R<sriram.ramachandran@oss.qualcomm.com>

