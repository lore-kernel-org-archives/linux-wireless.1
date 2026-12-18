Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586577;
	b=wlhN2AJ0XT431LTQStOEYzTjjHmEoe6VHBiC1f2nTzllTLnUPTBPDORa6Y5L3yI++jJ4
	 jZTSucZWvGKdEmtkpXgR0SEYDcH7bglIJSScG3Qpe+/+pwaUgajBX7Ho6cX30ewhfg/jj
	 MQ3FgbpPswiiI7HBDp8p3lqCnBlWtYOsObID7TRck0SESag36h/l7WrfOAhZLkM4sqAoF
	 YwfVNfJe7XPCZNlOIBM4lv3jj+VS/Lhp5hkq/0Gsof1Jq4TMwxWic2lsLIZcb0CciqzM2
	 jvBDTNCpHIACvp37DGEm/sJQilmUoro+38Eq8m5PtU0qqyz1udCKvIdsdKd1AM2kZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586577;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=;
	b=h/QxH4v4GWNf/JD2XpDjJ49SfLJPqOSac8djZZ0YwjrQ/BmBMGuai9p3cJqkmdUzXXR1
	 gUTxonU/0B2vymeo8LPcRsvHQqmZag0TpEotf1gus/bcQiCFLTCIfVppj5xvW+oOWMkxf
	 T99MCsSltQfr/thGbKGNSXsTTiHbtmqs/fJPLxdUzVryqbEiSOLuWhtfgLsavplpxIghY
	 OwIZqXH16UdoBrE9R2QASbGelQTsNSHKHe0wESWOv6MNXo3ikPZx+cnqw9l+4Php4jJNc
	 MDOyhVurqjE+Yb8QpCm25488Z5mxo1j7t8RCwsGhyrEF3G6earLtxy2C96JIiRh0NsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+ZcE9zq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkaZP6aU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE71B606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE71B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+ZcE9zq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkaZP6aU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QD6m2853080
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:36:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=; b=Y+ZcE9zq7WGVL5Sd
	auFyT/dt/a8xYfs2P1HIwtKjp1GcN1tc+j+IpCA9nqcdy9F+DlTweteGKUuEC17X
	J2CzGdaLAEsXPWa9CRsGuv98L1PvXhdBvDOf2zIlkBLSuencWDtV+rHZ7DglyXki
	LZBG/JaLp/F9w2m7mI0gh2bNgYRWMxiafYOBCyEE59+sU002Nt7/jVVNwcF0Vrbw
	FCUTzZbhoEQNfZiNPHpm41zt0sqQITxuXcM71JFZ3NrukClJvo/G/PMtLatZ+/A8
	bNbc9KJdvxu5FWkNqhaySC1xIK1z3Uw3lGdLxKJ3ZFTbv8Wag+9jczkpusBJTdNL
	uxT3hg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8rb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:36:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so1921581eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 01:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586575; x=1798191375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=;
        b=fkaZP6aUJjnPSVgpqAxNH9VKIJ2sK9SR8dlimx4SWKWdupNn9UlGk/6S7C70Wwlm9t
         2xumubE0COuljVbb3BvdoKntZgIYprvaSHgeh/vF+faJeAAEztVX9CiWz/b0JChw+QUp
         hsEtkElFCY68epx4sZYiCrwR2TXdVouo3mU+VA/N9XQ4y7vNAAwMv+uEZoVOBUeJCjf7
         aaJEVkelnBBJWcgYxnPtS7nPurJBQGgG3jKWXVpJwIr0Jr5Y5in/8uFPP9lgumR1N0w+
         nSrXcGCTjd/71AmsqQ+thj0ytUkkeoyKawmZJNIJtT8+GOQM5mMXvUBzWlze00dkXtvm
         OB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586575; x=1798191375;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oo8EeKk6nSrQna0pD/nwn25Ox57uw9DnnXgW4JKAvEM=;
        b=qLZpPYoyGvG1CcAnSM/BxUFFk/dnCME7hNz4bGK8yxQpSzXa60ub21Rg9/Tuvlrivr
         cHF09NCbzWlvlQM2kwdTOrlHnNA3WLFE4mh67a+sS/SH/1GScFMUnzNsUGLbYsMLWGCS
         GqFmZN29HqW/wHyTQb92P/M8k2n7VBuNShH+R1YkYnB9bW6mRa7wFhEOhHkDBBScXXMJ
         0qnQfgLG8xvrSPSocsKlIOFHHZwWgjCovYuhRZ/a0PaOwLW8ACDnWfulTnsWDXOl534H
         dqKiD5pmmT1y3LWXU7+IZ55+IwAXS2ODukmG7Z1jxSzpuhPgm/uSqJWqjtBfFPwgpw9d
         Ty8A==
X-Gm-Message-State: AB4q+uFw+bzmd3+kCe0BwxWfR3T60iOLUp0u2HzHZ+BxVmnOrjBzsNw9
	s/GHW2nugY0294xP0uW0J2Mm0VlD8e+jV/iEY/mB+bymYKiDsfBwZH5hovLrkH8Z1Y0WmuflO7b
	Zy1BgIAE6c56DQ4+eRh3Xoy3FOMc3W7SW9dSiovD1KZbKNVvwJx7lvbBxkJH4lTbyo9QmEw==
X-Gm-Gg: AZFdTZchgyfGaWx5MozbbwQr8Fbg+aezmc37AWMZrQf1DwHHHogcvmwdQ3etEz4VX0q
	99IEj5xiRnO7zmj0oSP1p+r20t2mqeO02PL96bHoS+d8Q7NZGPLtwkOLqF/9hlighL0S73KW+LO
	gJam/m6aDRGg9qFI/GR53zdlngEta3JcSmnJ7tv1QRMNAdGp6sxU2QUuvt2mNRNVK4lPYRMz6j7
	6pdPdG5SL81CgC4jRzq99oLsXmBEj8eieBG8yB297DbTggHT/oL74cSI0ltVykGmGv2MRJHVqyw
	2PxCpBqElelaUa9jpmyhDsDgvO/qp35dSWJOuJ+S62QvTwM3dZ+m7LTSvtKYcqfllI+9a3eqqUZ
	qZJj1P6TWAuBg44YfbpLA/nflf68YIGa96yJKa6+vEeFnf6enxctkgdtK5jmXexhOAJwgwB6gW7
	TdLgJigHp28MlpSMJOkVp3ICby/fe8Fdro
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1314405eec.30.1797586574820;
        Fri, 18 Dec 2026 01:36:14 -0800 (PST)
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1314375eec.30.1797586574279;
        Fri, 18 Dec 2026 01:36:14 -0800 (PST)
Received: from [10.209.173.133] ([171.79.58.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm17990258eec.16.2026.12.18.01.36.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:36:13 -0800 (PST)
Message-ID: <9b58bd84-96d2-43d2-96a2-8d9389b5c7f7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:06:09 +0530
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
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eBd3RpZgc9FCx9fnwCZW6zRhamQCBOSb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX2Kf/IaCqlLb6
 Z1/rxELIyqCTB2N9wrRgr18cqHiAFu1o6ZzUUPM6nFQChcykdvkzsuHv/ui4MvkBkwGS3svxsqb
 DgKM+1fmApMyADwmYOFJUqYwGpj29mw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX/l3QDcch9zF2
 s0GXWjLI+I1mJMp1rRLys8UfMgRqh/FFFSg9FNswBTP4k8i3hRDCpz5s1uVXf+yeqUbufg6AMf3
 pCwVp7y4mmKfx8+F75B68CsKEi7sn5/Ykbrd/6v2XyNQ3a5+MghDxcwiowR2lRZLWmTPffqmXKl
 Akzn9AajnX6wUc15Rm8FtU1p7NHAsY9XnJuNSiPFFO85mUk8zACnyMavG8S4YiAOBpgPiGw5hsp
 4m2V8mlGnKfQCi29oPrYGommNg1mGJyFeYX7ZZUAsJLQn3FZ4VfbIsMYJvCIZsj5HnxyGS65C+y
 W8Any/K3wgwyVrqs6GMawsT9xv1v7AZ0/T+S32Sy8QlgHCViqv6yxYq7cNnDlq8yxEkeJGMjdNs
 8iwf0ZPBXNoofWRAPVQRnKucy5HsqD+IMEpvwAFr/wa+kex2ifGwIYjHCkm/goTouA7Utgfltc6
 EZiBU/JJ3Jj9fkwDXMg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24fe8f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ci2qnIASxekkkkGm2YVB4Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=agKMZU7W3VNHJC5h4JIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: eBd3RpZgc9FCx9fnwCZW6zRhamQCBOSb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038



On 18-12-2026 11:47, P Praneesh wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
