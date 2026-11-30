Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029216;
	b=OWmEsRNHuHWCzLN/mH5VhQvBPNJGUKSXRAumE3uQmYDPysNKMYCTskLilSnfGT2NTu3P
	 zdaCZoqAfBnfO+y2PxlxRf01FkVkKVk9+JyYDw26VLDW/6z2kDMHJoS1LWbXgRXumJ5EW
	 y0Xaz8zEB+PEtUhtaRF+uE0wZnryTCP/gS/lcXk9kbtp3zwR7gCYejab9+OBYZfu1ehZq
	 3U3avOifBgDZonXJTdqxsWAQZqhZRJvsFVx9BfjH/KaEwuoad65LOuXC98zctWnVCjZoA
	 AuTaLIk+Lrn0B9a7kc9OxILg87L2QYcsatdqrZagb9LuORzqyVlB5wl+CeQyHyn0kXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
	b=B5RmEcuS10VJS+6cy6j8TDaARLI/pO51O7Ugqa94Q00JjenLLmU2AelzWiiVOjcc9IO1
	 kM3r9Tak57t14vNCn81EtrC8tIcWCZLhNDVC1dZVPFZYv0ee6NqvDfSUNCsziX19Ku9wz
	 MCTPlw8iWp6M5+f1NZBQ1OVUhzDuUmxYjeJnEHVR/z+E4g8LxJiYLL1R7T9B9DevDNSA/
	 3CIS4Wb54OkjEwurKGuokHUt/ssdrlxDmLL4cMgwo26X467J52F428alMUqScXc13fxIk
	 5Si+v5Fw69qmej1Wz5Il5b+90lMVdxBjbtwoljLZAZphMHJ+/f0XvdpFcC97ISTH1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67354606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67354606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GO501808499
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=; b=GLha3CcOA3CErCKn
	0bmE+2/7VBkb5Q0yi6LGsog0hhtvtQqd/n9FWGyl6MBzL8dy7RVBObTsxlhC8qye
	WaAtQjnUu7MJHYXsf4b0lgz5sptEudwmOtWAwfhKzuiWoVUdRXj5XK9fTsRCtwQ6
	A8vJdaBUXtrzFmF4K2Rfvjt3qOYF7RobuYUVbyyxVk4KfHxkjxb5WqYPvnA0/1j7
	PzL8diItcaecpkkW9m0+A6aqFCabUnz9PKoCzPw0N/rn84gfHhjpFEHnguemetft
	3eTN6wavqn1+XkpeGUxZbb0AvFyehBlKwZd4PGfVJhkSlLDE6TkqyDNuMuN3wZ1G
	OgheWw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5j42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92100ea3296so20840276d6.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029215; x=1796634015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=OFuzJbSKkaH4qpQT0bbxkWtl2SyoFxqSRoHZfsGI1ikdvm0ttStEoj6K/mgeIgax+h
         BC74G5keJhRa89pH5NkgHIkLA9arIMP9SAr9IJXz0tfJYBZCSMHCIga7iawCmwEr2tVz
         kGeQtqnML2kBzi2n6CI8FIznI1tn83mZ2T1ICtNyN82nYXTr0TrDBNzXO/gPHTLNTiy8
         i2ubDYVgNlcwUyCBWKM4pmBNJV9qjX/zNU92gfNgFjHTabpKKBPTFfvecForw1XiKbgP
         KwnvXCawo0QA9KiqfYtDVBYy9sezzUWLnbihfRyJr85X4uag9MjJomw10YVf8xU4DNp2
         dONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029215; x=1796634015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=LNZlAJm9AvtYQHcKtO1DclhjsvUQtjFeSQNYrFHCYcrJwkeIXS9yJeiKIBT95fRIvr
         TTlBwDbU44LFblbsJpxpSJtGkKurkbECs6bKOAakgxhhqcFXPMdtCqlefHgbbZjQn2MA
         OX9jjNzPvWhHklVls66ZLkSlYtuxvo9ybR9aMkf8d7ZV4fTtPwNrH5LqEjH5zMmkr6uQ
         W42d9qjuQrfClFuw7mHNPQslPG5ltbRH3w9v/QV4dkBwZECsDhhMrthNPbMs0+SPAmEt
         D15z5KLoq551dmWRS20Ny4Yjo+/S/OLYNFmpXZX9gcKqN/5TdTmsCDULdBstdrg46w1T
         N4OA==
X-Forwarded-Encrypted: i=1; AL+hErGmw5ZzC+cVLJkTLnv/Tv0ebjtbGho9tUGiHb2vExVh0wefUDybi0D+BodUTUvNnO54F8Xn4uvPzfHmXVQfBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UG4s9kHqbraSe9KR7iiJXAM16Uhea2/rKtRr3Rt17VQ+oGFUF
	gLNYwgO5x7VbxMElmNBOn5hHMJfoV6XYjcorzeuvhZucgVVed5vwh5i0Aha3vGfXDEYonYPAJPp
	XU8G2E3WUmOq/D456P4V2EQ0iybRNhoEClWR0mAF/Y0XNUJdjq4+7qBnD4gfJMfabiUN9BA==
X-Gm-Gg: AZFdTZeDadLDT29VHItS79zuLlI0xo5oI51Bc19opvQwcUx8t1gcthFudJzm+JEykhL
	nqS+h7VMVUgYiDTfufok2KU3RY+4y2wX0egXIt72di57qx4Zy/62a6d9xMAfnrE8NKolZMLJsBU
	j+uJPDkGgpS+lWKcW626i0mZNCQ92avPoov8OpN5WGYyIYBOQnpdUtcA0xilGHITe0bG1ahVH8Q
	kxiLd518DXoGo4QYAYLhGXkjpNcLkyb70ZG/uVVd3/ldJjjSNZ6pVtoo7oQsYmAZj5hv3bSVn+t
	p+UPW5vIrFp5ncx7awA5Z6p+3brDmoN9ySmIasX3w7N33NCEZLQv3JWBmrTI8DPYZT+KRfPVLvT
	uhw+swfAy5SjHQPZhY3UErkmAWZV8+0v4kY/tmzQaqrBa71rjIkwYWqYj8g+3GBoH6rLW0Do=
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049796685a.0.1796029214591;
        Mon, 30 Nov 2026 01:00:14 -0800 (PST)
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049784485a.0.1796029213988;
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm13950758a12.21.2026.11.30.01.00.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Message-ID: <f4a7758e-463e-487d-bcc5-c0dd8765ee52@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:00:11 +0100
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
Subject: Re: [PATCH v3 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
 type
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
 <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX/bx8/79tKtu+
 B/ldo7k/DqxqEyy+kZNitzq87uBeRDaWJFZ4QvVITxFunhveIxNspDX1dKz3emkW86XI4z92NhI
 jxRXiSY+NxnZVb2DE2AknwVsc/QfXMlBznj5Rw/ljAev5Bvm0scgSapGxTFPappnrrMvHozru7z
 hMwmI6bNr68sEtZpKw/ESR+X6QJ6HlgiZBrHR4p/IxOxqPDZYmlnRnYDTIkNi8gSzWx1n88IAVW
 gJNYb7J7CQL8nSG+7Ch6EpjsHPiTcy1zw41B6gkJ0ro5b41y/1dC0YCgZU4TQeVOnkeekZx6up6
 xYb/eFZJsYEYrvq+Ibmaho1P2Qy4VYpaBQEJdWc9o/PveFkkNKbTt2JwFmRXVQFvm1KLc4IfN1q
 jb8WH7geRUNecduftmfbTPXLDj8usrUdOYWynjSeiboZQNKv14pJeZ2OB/Ad5zmORqb6BH8Brey
 dDa1zg4ui/j3sLQ9QJw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3b1f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Knk3v0qlAAAA:8 a=tb9nwaExClVePTS4VbkA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXyrR2QITnpr6r
 0ffBzp+Q1OKSikjjd6vBrI85YBZWNlKekLvx98VLIEEvHg3OdIptBKbGPWbecQkUcnSHIVx4d6Q
 3CWLW+UNcQYfADYk8N4eJATQ9IRbick=
X-Proofpoint-GUID: CIxI4uEy335hXsrmJlH27AbIi_U3iZPy
X-Proofpoint-ORIG-GUID: CIxI4uEy335hXsrmJlH27AbIi_U3iZPy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> request_irq() with IRQF_TRIGGER_HIGH stores level on the IRQ mapping,
> which outlives the driver, so a DT with another type gets "type
> mismatch" and -ENXIO on the next probe. Rely on the DT, as ath10k does.
> Every other in-tree qcom,wcnss-wlan node is level high; msm8974's DT
> fix goes through the qcom tree.

The last sentence has no business being in this commit message
(which persists in git history)

Konrad

