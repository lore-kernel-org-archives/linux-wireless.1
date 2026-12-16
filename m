Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400769;
	b=ZFUq5cOPKq0wM3MZVFAY8kvaK6Px65koJzA4JwqD9+ewiCD8tnItP+3CUmWrhG3AWGW2
	 DIFrx57B/KShoV7qMmAdgrwF/CMI4Z1Aujbv1T/7sP3OlFMyyEcdi1feD45URGekgWMta
	 Ot3cF1kAG9iv2qrtYqjg1IRIRjk2maPER8+ZrARUSOT6uyk4bjjfrcuVAscWjjeuNrdBa
	 E09T46DpJorsYQHaGQSL2KwNPjw7frokR0F4/CYyc3aleApM12jpEBSFB9fuBpYF6KwtD
	 K5mp78A+gEeNZ5zdVd+gff/h97wRMkkDefz5OyHg34knod6XbySSgJfkutmnRhffnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=;
	b=zc+l946PkdkvR6wJy2HEiXGG8NTbfmVGK24bdVN8rLGkDSjOzxPNJ9LqJMMgRmJA/XZ1
	 xw9JdXOlBiZ/UfaJGsrU+gHPnHVQiaCR988CtuI7W/rsixaDPm31LuYak6vt6cXc9KpR9
	 iktCwmIQsLjesqEOf8XGYkOPPt71NWNEni7PMQKYqIN1N8tiu976M+6jO2pYb72tNqYiy
	 NAZj5pkvH4IQi1uHLrxBmoxw8su5cVInla56eEX+4U5F1TmXuakE0sH5NMsf9BtJ3kmpi
	 Iymx6Yqg5SEAcYtP/9WkY1vZwsqFagC+iBVb5q6OycCyp0sMx7oVdzvhdxL6a6WX1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XggZKPuT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMxNitHh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CE4606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XggZKPuT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMxNitHh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rg7Q2956201
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=; b=XggZKPuTLOqqWwR3
	fO9EXkhcam8hANeKTcJzzy7X4OW/LR1c60tXlNbm75LXVb+FWX8ykkjEeRMdhked
	eeDWnHAYOyQSPzmHRRQrUYjGbs6Sg3/Bebf5RUikZrbFWGZvGL+asYUC29av3Odc
	ctCmEQx8HmmwLvO6jU6FLdp4zmABYXGjGrnZxlIlcitWKmdpYACBTmnWreg74snW
	VIgsbJiyubEUTCe7Tk2bcTlqN107gwe+JDE+oUyzPncN4ug0TbPyLuMnOsMkUWlT
	D91eto4HxJPVHIhQe+ykID5Zw5jacNTDcTJlR7hG9fqpz0LMxlovyg2mxYVkYgoA
	LPwRfA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs0uf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:59:28 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so14756125ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797400767; x=1798005567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=;
        b=DMxNitHhz1D/O890RQ+wUg0uTcH/e+7ik4ITbEm46rcPEwS60q8tvKNWqeJkoh/ELZ
         MLqSCM+HAEVLi2mHvqVn7cOeHXrHt2Jmt5sBJyGtOYHvRUYaoa+YO6pRBlKZ1d9uVo4B
         FttoU12Fg1OfoYhf0pD0zfBzUvEY4G0+qT1FWKb+pjiqVx+UYkmYOFZRZjuFmhVK0wwM
         YSc0oOTDsb58wcbJLWcJCJIbuFdYnGl4/RWxDyKozHdoWG60qTIG2h/CMJqz6lS75rKn
         rWV/eiCDC9ZDUyk21kVrvRQ+jPFcsD6rsD1yNlWkB9N7k87rJVeLJZ4g1eUjR5XUxtry
         X7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400767; x=1798005567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=;
        b=Lzg82GI7StVVsMQUuiIORZsIHK0ddT929XvTD0cEOy+99qZB2gp7nLIkiCfec1qPnY
         KkzIbwnmVNq3qZ9GVEcirf2Zs3CSCm1H9TDy8uzwCZE+mu0RcgVRdxwuWpcPrtQA5K9I
         oQOlAigSwWBgPuLVkGGAOisS6xY884/VjKrYYCoia4YW66ERMkMXLaEvzGe8Gfakf69C
         bnbxOoTkkymqk2dQGmbA5oUyO0JUoD8h1K7g4JqlnC21an2arfDdSIo2UT0xvsVDjriM
         cC1UEUXXneLXVnaKTVWOQhBC+bCOHjJMDteUr5uiFR27Mj+MxQ9pw/X2YcfQymdDftD1
         DkOQ==
X-Gm-Message-State: AB4q+uGvZD3vZMw+97eLp/l6RD0fxALldKw8ByWYtYWCdwbFebMSCnPl
	QwVtTmSab7sYn2WDGWPOPDwVKUHD/H5Qt+CfyHjRgfmUD+LD87URp/nZcRCJESB6/Cv6ioxrLst
	328aEjYrl9t48OrGRYCW8go76/GroKCWPZrnNGONv5LEhfSu5AneT3LZUDLvXZ5EEFOCT4Q==
X-Gm-Gg: AZFdTZfJdmqJI2gmuLu6v9nVHbGhsIYudRoXjqT6TR/3HyzRGl6dZt+B/P0BnAAMK/Z
	NIoa1K6dQSYe9VWFK/cUHcWeKJPMjE7NmthiibaULTVj5I2mLbeLJdxXarbWEM8U8LymRh2oBP4
	WIf6ayw58jU3/VaUgEQ6tUQjiTmKIcrYbabTyaansfeDDsInyiiG98gZ4MWFRW2mCmQ3kk0jVrT
	uKILMt+TwjHdKUv06YU3nGES7dNpWwCyZ5yW+XxfU9p66Td7+FTcfMVBy9K5BH5e7c9rQ38uJhI
	NRXJsEcZoKLvU4nCw1y4thqStsfnbTewEyMZG/HXcp4k9wlPYyVsrPnqS6UaLY9vX5Zu/waIHSK
	9dbPzfIq82YWkM4+ISu9FUONyVLhE7PPHo+MH+fkHyPf2r+BugCotcnJxpC3WxEb3ihcH3FIJQ9
	oVjnzxzp7Ku2w4jQJHeCZ5fUMrpncpaAzR
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr1515795a91.7.1797400767011;
        Tue, 15 Dec 2026 21:59:27 -0800 (PST)
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr1515783a91.7.1797400766498;
        Tue, 15 Dec 2026 21:59:26 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm1178523a91.4.2026.12.15.21.59.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 21:59:26 -0800 (PST)
Message-ID: <f76be4e2-be2f-4560-9a1d-dbabeef61026@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:29:22 +0530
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
Subject: Re: [PATCH ath-next] wifi: ath12k: fix NULL pointer dereference in
 thermal cleanup
To: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ondrej Machulda <ondrej.machulda@gmail.com>
References: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2228c0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xkXas9ZGZ0Bi1HDZmxgA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 0B-MBOnU5dbG9_SpcnjnP2iQKfQcredQ
X-Proofpoint-GUID: 0B-MBOnU5dbG9_SpcnjnP2iQKfQcredQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX5DVuKmOR3p1A
 0c3fjhMge/51Z0veIOFmiwAG98ZqojwJPzoxgOp8ecafy8KqqBLJBRjCGUR1nxYAsYraGxa91WG
 QKWppPgMwQXVOz4KKf36KD4mNJDHgk8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX5wyxKg7JUrK+
 +30It5XdDaBmALot36Lr55Rbb2zA7tzViwd9MNoW809Kh9/adXTJDFfsthJU2nH0DxkvPO/PJ+r
 cUgTcGui7S5mkvMirvtJTSmWl4XT+X3Cs6uqKoXjxn0UXtl7tMIg9RLz7dIuQsbdeigUrBt2LgM
 BeuPmClESCUNo2mcqpPteHuTKvVZkaIko5j9tDnFgP/2cvcEtOQ2vRZ7QaN7rgxTtb/yRCGMrcm
 DvbQTkMyvsLbf340RV/EZPyKZidK/9jS3MXfCsRIHqKf+qDcXazEpxVjfwac+cxQLJJf20Vz9Eg
 6H8z3HNjMTqQCDp6OyKLAEvrZyzHQSqhKOrbrNFIXue/VTyHTwDprmfS9AqOmYZ1ad7ERw/k+W6
 th/fuV2pSi6pholJfKqbGqxuFORMKf8JU5qZi/Hod1XgG7eXelRICsew0AR24lEGeWT426+VPpd
 SfrDOUMcy3aIpBDc78g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160023



On 16-12-2026 11:24, Maharaja Kennadyrajan wrote:
> ath12k_thermal_cleanup_radio() calls hwmon_device_unregister() on
> ar->thermal.hwmon_dev unconditionally before resetting it to NULL.
> hwmon_device_unregister() dereferences the device pointer immediately
> via dev_name(), so if cleanup runs on a radio whose hwmon device was
> never registered, or runs a second time after a prior cleanup already
> set hwmon_dev to NULL, it crashes with a NULL pointer dereference.
> 
> This happens in practice: ath12k_core_reconfigure_on_crash() calls
> ath12k_thermal_unregister() unconditionally during crash/failed-resume
> recovery. If the rest of recovery then fails, thermal is never
> re-registered for that radio, and a later module remove runs thermal
> cleanup again via ath12k_core_pdev_destroy(), hitting the same
> hwmon_dev a second time.
> 
> Guard the call with a NULL check, matching the existing safety of the
> adjacent thermal_cooling_device_unregister() call.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Fixes: cd93e8c23ebb ("wifi: ath12k: refactor per-radio thermal hwmon setup and cleanup")
> Reported-by: Ondrej Machulda <ondrej.machulda@gmail.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222385
> Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
