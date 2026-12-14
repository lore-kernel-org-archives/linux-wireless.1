Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261019;
	b=pUI885WDD4DEVr3VeeZNhVmxi64iubUPwLx4lHtxt8vCth2Q30nY1etVSHQlSO2Z+M3H
	 yI6g03geFOhzyPr97s/IzmQcIBwg4m77hamEDOqIrH0P6dq4juADclaLY8i/GIAz4Q2bY
	 uhMcxPEcFPdNK0sVkqVm0zne7n9YNBjXu82yPihs5LhHwJaCApp4qtoh87aDJ6wir9Wa8
	 tcTnHwoYUmfRtMAPMtyM0jTEDWhLeO0VjmubWSJtG1ekM9XBa5jh+KFFGAvDzi6vjuIvE
	 3HKosnMceOamRhua1XAGlBDaXHyfdruwIIAi8LNU+9ik6eJxNOAji3h4p8HqrgVPf4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
	b=zZbVIHT5AKSZNg6+5OBRRN0mKZIiVPkACseO5BkuP/9iHbQ/q60UClnXcOe35GvOHMeQ
	 lG4D21TS8CKen+d1ptYWsMiYEglpfuHGKw3MyGeymu0QB2ZLDwhfxYlmZfScyu4IBOb4+
	 BfLsyQ+s6vt9eBszDH+Rtkbh4gueKjaPflkwrZW0iwnA1g0OoHzg/LoemZCGAuIrojUk4
	 it55QpFzV1DTJDIa3gHNKVgerdcOy6T0TcYESkIex13UmxwTqtIN8y+w656gCuyg5GfGv
	 T2xOEAuB1B1yWy4ItQrwpu34fE+oyWmDDz0HA8+LtEQKI5n2AKHuytc2u15N7I56MHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B84606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B84606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk3HI1530387
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8vtn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5714021eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261017; x=1797865817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=dbrR1som5J2dGjmwbwVOq9hG8cGGTCnJGu8xdmilFPjKePt/gGNwr/TgUSc3lMXaiI
         ZhnC+5NAPb97cmJ2I3iqUWGYCQAzEHmPGTUM4m0E6MVIbKcIChOmNwWyceb3Mfsfg24H
         5okVx9l5kjs5ltnAOBhGILMRBX/13Ya6Cv3IlcWCpHEXXzU+CXo0UnrxnPaPgxCzet5E
         xiYD+7e4KgXzq2DcdY4cE17U4s7ErA9krOS9ERl4gVengzZmr1IhEj8jJVD0gROAgD/z
         EC25ZacDAt1g7DbVqrUNk3yZXhl+IZ1JlneH1AM/0Bg1uwC93Idl/HK3fylqTOgosJ26
         68dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261017; x=1797865817;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=m7uQrL+WjXmehSDBt9ghtY+1QD82pKnuZWSLwSjhfS3jqAOYBq/pubSL8dHZueHJAU
         tpXhREh1ooQW6XFfl9o6j2DbfZ3/u0y+0JXJJh2J9OnxMS9hrFQcmPmr4AKf6H++ugPG
         B9TaKRUHDq7VdTaFXmC2WmaOlgwS/TMhGHDxtrHiJz3I3fLoRoGrCxhHVibYVmyFbZxB
         fhS2G2xEE+7th3d+pVe0I/Wo3o716LbwNZMyFf8fxkmWxY25CmdxhnAM4DDcufjrufs5
         rprRkawloP1CVcJ8qKAT31of5RVfbM/u7XdeD1PPrH9NGfE2zR7gDHcrAjNmNHd9Qqfg
         Pr6g==
X-Forwarded-Encrypted: i=1; AL+hErHps0UKu04IlbTiwhOxzz0QuCLXqPGiwye+JwFY3644XSiuz3CSk01v5owktOAbAL4dvhCJSd39FeiXHf8EnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwSpgX02YcaYfCKa4MYxDeSswxRo3OzM7c51z4zKOwCW+UVbLK
	yQlRfEec4U2iS+McS0QLRnokZsQB6JndzXQPIzmhu6U1iJrVTirA3/+vFwKb8lsDj0slmVPSuev
	2Psdd6C53eYSHfgXo0rxhNoIm4eBG+jR8qS47kvLCAeMwxuBwLmdQAKI1kCWxGaTmBb4LwA==
X-Gm-Gg: AZFdTZcfo0M2sGcWb6IeFbyD5uFK/n7ha4OcS7ovjlqEhpXRfoq6lukWM9rXzmggquX
	gD3x7YrTGxzEbmPhRToSocB48KhXATb8j5sFYhk1xosi0OS9DHaCo7KFomEmC91GdKDMLx6AMB1
	nl8lbZO3t3sAewiKP3wwROPRMfV7tnEeCFQ89at0hsLqGVrTssWHsZLlsHEas7524qq3fS0Yo/p
	NGcXcp1EOa9SVKQ3d3PqTwtgbOuHzVKzrbr88ZapYaxpa+M7dlUOtyohYPT0C03bdNeUDnw1vcV
	d+qJE88vwEisGuOyaW8231VovuMuyq1kuzluYso2/tYtXXYQH5b5fRI8h7HS7JPdKa/u6qlWlRh
	/T+PiUU5r+6RNgPEZ/xfKuHiF20Jrg55k1EEwPP/dUNj9x7TfQAiOxf0/eOzNso3ifVgYCIGGn/
	4Zl0i+Sw2OS0cBcD3VInjSC08wJcUXxvzQxjthuVaV3EGc
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814422eec.17.1797261016347;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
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
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX75EQmA7G3azz
 VTg5yWTsk779XgpESGbmCUyFxCHzskzAxOAoRyKRNt1WfTNd3v3QsqMX2na5znzrRea2CAiaHx3
 +Ob1HGPV7IQV6+fWoMrDRUktGEt+B0pTcJvsuz7CB6NtOFfat4dS048Ksd2pV54BR6oxwqnoLIW
 h0xMzdwF3/GHiTbGjjOShOdbDscZ26QJiAbjU5SQAvEwIClQalj3SisTPQenQ46rGI3LviW4HUh
 SS53N0BPg9jBCK6JfLjseXCJqwhsd7QDreDF8+3kt7+t6kz/5QYKhnQV7OQ5VPVvdYfvpJpEVD9
 zcgKqUBeNkp56BIhLkE2/BxK8FpDyD/hT/z5DWIjYzW1A4g0C2JM8V5xpuSdEDgB+rnJveXhNjI
 oyGNCWAxwlgHocHXchfFkQLokqBRs1y0Ve7SZWHJ5fTUjXsWlLbHd4nikDpPIqgJ1ksinjNp/Uz
 AVc2oIw6fyhuOuuN8uA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX4f3v6yBqSxoT
 G0fR5Qo5mFcTvxSL3/8YwO6pDITlNbuLVcQa7vkyhJlysj8sG+CtPtsB/ntJpW0R6TsSeTabets
 NwYXNMa8+eSH3vYZVuK/SMp3nxAFA4E=
X-Proofpoint-ORIG-GUID: 5hFVDI3ESJ3Io0DMZ_Fm5K0yKd70Z_KD
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 5hFVDI3ESJ3Io0DMZ_Fm5K0yKd70Z_KD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
