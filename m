Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240658;
	b=b+SbzSiEEN2ic67u1wrThIAb3ov55wkcVnkc2YzcEAccdllk6X2j31UMzyuLJPikhkoo
	 84LZO/BmYLBsR4HCbcXchyvXS8x6IkrPnmTbk4dqQKRENNFZotvdPu6dSovVpex41hrBq
	 NqKPGxW8XScvbo7tDv1p/sJ2mIXobELz3nyqjFyUYlq7skQ0fYf7WgLw8cXeVsNN7krRt
	 OYp7HxgR+IRmZtiV9cWLBy9TIJ8ZO1tbjq0uxoH1SsiOeS+uTnOq9PB75Ev0Xg0mvbReT
	 OiiRyPjFEWHamS4RBCXOr9zMStaKI5rGSxA78g9x1+tBeyZlu78QhK3/DB23pdPzg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=;
	b=P16PpayuGOtwIon//8MezMgl6pDkM1DZAx5fYr1IfK7sb7+1DCLpCqgfLCHUVIJAl8Rk
	 htO+MocSN84j/QKr/cVgjzk5+YC7A4l5YV025B3dsSUPFehXZ9CghQuXF5uUD52Uw0ne1
	 Y8Z3Uk3y2g9e4lDy7vw4steH+rYvNSnJ+kWZmNeJK07yR/IXgVnclGZ2gTRbYOuB2+jRQ
	 H7LjqpHPCQBVvbJHOA0BUB5ToPq0wfev+CjCvoRpDeD0Wl31L7BOIeLY1T1ZG0TRSb2v5
	 lgX1UxRsfYbaKzfU6HcGTFUO+RuY9PoDSSt8rNJBRiNlVptS/9xzSbutObeWta+Cf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hqSWilhK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxERR8i2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8734606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8734606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hqSWilhK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxERR8i2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAsF115341
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:30:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=; b=hqSWilhK58Vl/4+H
	LrmSRuH9psfHDcXgrDE2aY0nBA6svzySWNN53vweVqRuykR2XCy6aOWNyO8VOMaS
	PwrpM8sWVZ49r7+wcbNXStgQORBjhmaidBDdfe9qxzqg6WxRyQjG44CTB6YP4aOz
	Vr9XM4uusmguNErWbB8J6v+5w6yz/WebMIUU5b3vz49xmmJ+ogm6lDtFu59Iv7uF
	pU1luKnV3B3OZ9OXcJYjMJBBEcuaYFCQSegHufBL7SFoQeQsy2B4+EjGbgjgzvF4
	ySS+ifqDOo4vejbOmNdJ+91kKV7ZDSIIMGxicK6dyPD8aJikYscV8UpbHwgZ1Q9G
	n8cQOQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshh7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:30:56 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso1811523b3a.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 01:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240656; x=1797845456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=;
        b=hxERR8i2/nOlECvVzO5N8cBTbiAdGqXaYAxuMG0w5nhD/iDp1rJ19Y4oAJSqhGsLHY
         xV/8cmTBxMqsxGCxYvu9WqypHwLJCSu3JWErscAq+V31U7UrN/wq5ntqmO4CeSSnur50
         Dg/MTuTytEscZP2P48FF1wZMwYafjVeRLRjSV+ktQ3ZcRV/Xe7rDroghWW1zfu+Y7Z70
         rWlaP/LqlUXa4mzzXDQK2iHNQt2Gu+z58ijMZr8DBfk96ONl8if30JPaHWK8OkLFcQvl
         MkwVjhf5y6/mOmJUCUvEGKVHnMqQzZgKL4y2TTiPBQCOxsNbhaf1QUbc+SUMlfp3x6y4
         oZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240656; x=1797845456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=;
        b=bdoHqr1JaVLF0oxrV86z2cBpk6ssFsTpLHKnJrtPbXJPyfy9pCsnt6w8FWJNle8PyT
         kwuPlK+ehgLFJX4zI1tKajDzjcGGU9vMylbfGspXrh+TDsLQhFrMFBQwJQh1Vr8iRBXO
         MQklGGH7yR6my9ISVy/h3G/J1oXrcLtY/OnqqES0VUoJkM+o5aT5PEfIlbRlgLI9Nx93
         DPzsREkqkv44AekPNduKWw4LNJVefo5GESs8x4Ohub8xh2RGfJQ2OLdFV7F/0xfjhD70
         54Jyd7CSsIl5ksnLb6Z//PRdtH5SS+rEUL8ZUxB/B+7ea96IZxGuBmQLW+d63moBZ2C3
         7FOw==
X-Forwarded-Encrypted: i=1; AL+hErH77e2EHPMogy2rHaCsJO0W9rRyHG+KsEplH+I8UK3ySwnz2qENkFFM+Cc9Qzgv5WtZ3CnP9V7tbNUd5sCrMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfU+IqAFtvrqsKc6SDY5S4eISvXJfBniV6bCMfBTX2jYxv2suY
	ZYnGdkGBeNWDW3m92p/Sdmmos/aMM5ny/IfFW0lGH7q/oqYRHBBuJj03fcuBIuhVKpx+Lc8NOj0
	wiwjY1LDdmh6t3S39Gl39I56T2Tcz1+vFp9wc1ylp++jYibjHTaHcerHpP7MASXk14eIsbMIsOo
	W3YQ==
X-Gm-Gg: AZFdTZeTSU4P1GioDywt/4Kx56Mf8tDqciKVeUEm2gJ4oVFFzn+8b5wBOPuKdxIXesk
	4FtfNB0Ax2I5Qgi8i5yovJlAGw8RDah7ceft6wZPwsWa6e8ubaZwPclOo5SPQBsc9NeNcXEPPqr
	nUIXzNjsJMC0LGSaDzc45LYgrHmKV4aScjUYrbACL9t6JM7mhLoFkgOe8JvZDuNWycNoWJsr2wv
	DHCn35qvBPIai/uoQpYRZjOOMhK8+8yo42kp13TJhsi3tuhr1Ghg/QY2fFcCZZDJYPKoKRc4U9g
	cE3oBA03v96mMw5vsYrZeTmw0MFiy16m0aTkYW5P4AtiXHD4PLCuFMwEu56sHlqpmxIC4vvEi/m
	vMPMoLdaPYfVShj0I0GfoaJjaQDh7UGRblOfpIDtQM6ZnqmiNrghkz91HyTW0CwJTtBdzyhXKiA
	58Pg==
X-Received: by 2002:a05:6a00:4615:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8e9ea4c8b31mr4024143b3a.11.1797240655585;
        Mon, 14 Dec 2026 01:30:55 -0800 (PST)
X-Received: by 2002:a05:6a00:4615:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8e9ea4c8b31mr4024117b3a.11.1797240655060;
        Mon, 14 Dec 2026 01:30:55 -0800 (PST)
Received: from [10.152.196.198] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2ec5sm3056695b3a.17.2026.12.14.01.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:30:54 -0800 (PST)
Message-ID: <bc88616a-046a-4d68-969d-8472c83111b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:00:51 +0530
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
Subject: Re: [PATCH] wifi: ath12k: fix QCN9274 single-band radios ep_count
To: greearb@candelatech.com, linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, Prashant Gupta <pgupta@hindutool.com>
References: <20261206221724.2333229-1-greearb@candelatech.com>
Content-Language: en-US
From: Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
In-Reply-To: <20261206221724.2333229-1-greearb@candelatech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX0LHHaE7BJTS0
 2kyuUBLYKmheMwqgk9+8P+0i55ZPhDerSCpxg5L2lZuraFQFubDr63jvHXcpyWhKDM4O1Ut96DM
 q7kf5SYvV1KuonAE8TFECZai2ZW7FkM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX9BRmxap1eIt/
 1Fm5x4aDhuSVathmhjsLLd3JUtfr0J7QrOVhUpkDaJ5Q4yYIbusUAa90YDecQ/+Tnb2ddd3BUTH
 6xZb6QDsl1qWYY+H5+gLlfDMoumsdekALzGoTlkANNX9dHG9kEupWumU0vjlIIbXHYpzmPr0gAI
 bi5AAKXsaOeEF6Jb5eFRvS+mcPmdavmhg3eN2A/oCRecRw83P2GyfQRoHvXYF6pjhwBDq7saDJl
 4CoG/zxT84xx+SHRegumwrxImJLfgYO+2Nx13qhmQ0gkKgcm92rs8OfSjK+LNbGd6JlaIz1GqUK
 XVhJ/FRyN4JaMXI8wMXQi4LqEQP+/KSqDvMn8d+MbTaY2ynRrO2S9DwbvAD3vkUMkAOa/CBrlI2
 NWn1j3GkoD8kcrE8TmXTab+eO3QXCOHtBMWnInFJyhLAbZkH6/b+xcoMObTeZ2eNU0pec5fSpIZ
 1JLRS6jipjes6Fk25gA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fb750 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=uYVGJH5IAAAA:8 a=wOsz9bTxAAAA:8 a=HQMb_XyybqLBemiNKPAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=ZkEWZNUrOYKkpCLSUeX7:22 a=ilsSsJWkNhWPqEnvUjJP:22
X-Proofpoint-ORIG-GUID: iXqbeLbgldeQYAkSgSrjShQiwOBpf9dn
X-Proofpoint-GUID: iXqbeLbgldeQYAkSgSrjShQiwOBpf9dn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1011 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140037

On 07-12-2026 03:47, greearb@candelatech.com wrote:
> From: Ben Greear <greearb@candelatech.com>
> 
> QCN9274 single-band radios (such as Compex WLTE7000E2/5/6)
> have only a single endpoint, and radio instance will fail
> to load if it tries and fails to load the additional endpoints.

We have the single-band QCN9274, we see the below error log, but no
boot-up failure. The device (with one endpoint) works as expected.

If you also see the err0or log and device works after that, update the
commit message accordingly.

[   45.618584] ath12k_wifi7_pci 0003:01:00.0: HTC Service WMI MAC1 
connect request failed: 0x1)
[   45.618625] ath12k_wifi7_pci 0003:01:00.0: failed to connect to WMI 
CONTROL service status: -71


> 
> Limit to single endpoint in this case.
> 
> Tested-on: Compex WLTE7000E2/5/6 with QCN9274 chipset, x86-64

The correct format for Tested-on tag is:
<device> <hw version> <BUS> <FW version used>

Example,
QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

> Signed-off-by: Prashant Gupta <pgupta@hindutool.com>
> Signed-off-by: Ben Greear <greearb@candelatech.com>
> ---
>   drivers/net/wireless/ath/ath12k/htc.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> NOTE:  Prashant did the hard work on this.
> I do not have any non pcie based qca wifi-7 radios to test on.
> 
> diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
> index a9241d290534..e57c1d181382 100644
> --- a/drivers/net/wireless/ath/ath12k/htc.c
> +++ b/drivers/net/wireless/ath/ath12k/htc.c
> @@ -775,6 +775,13 @@ int ath12k_htc_init(struct ath12k_base *ab)
>   		break;
>   	default:
>   		htc->wmi_ep_count = ab->hw_params->max_radios;
> +		/* QCN9274 single-band radios need to cap to
> +		 * the fw reported count.
> +		 */
> +		if (ab->qmi.num_radios != U8_MAX &&
> +		    ab->qmi.num_radios >= 1 &&
> +		    ab->qmi.num_radios < htc->wmi_ep_count)
> +			htc->wmi_ep_count = ab->qmi.num_radios;

Do we need the last condition check?
First two condition looks sufficient to me:
if (ab->qmi.num_radios != U8_MAX &&
     ab->qmi.num_radios > 0)


-- 
Raj Bhagat

