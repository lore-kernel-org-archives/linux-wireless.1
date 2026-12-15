Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365285;
	b=XyzNx9j2Vmh6tyOVdx7FpDJikiSPcajBckTAZsmHFrpfACT/0Tyy36MXGa9vCbQe3cJB
	 veY90DSuWJTFcb+RZgXBWLSmg+wpMixbuSojZI9gExKzdO2R7YLy5/cfJOOaFTHpliHnA
	 8RMY9jm/Qc+RkycvL23cEAQHwEoqGQ4CV6UJKhgMct8CtR0WbBMsdrf4SmVDBlTdOFckd
	 HI0w7ETTBtmxysd2S7LtU1zH/3Hf+bkzm4yesJVBK+fR2czYtBUK2LWMU0mhQPtvZuGlg
	 EkruB6zoFDRKmXoTt56FEdN5X2eMqqxH1TyBbTGPhGZq+syZE+Wc/nnyc3DvsprFP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
	b=bIaB748yNtdKpIYVM9shaERa90lwJzkQvrIaUJERDYdGr8qAi2WBQWH1a1OuUhD511KU
	 k24CEdecEbrMHA8Z0OPbU6mGXCOrb88JcCMU2y80jNC6ymENDH+nuF2WgNcpMpC5+01bL
	 0pKgR3r6UjziHegK4RAv6jhZeWGLnVlcTQPugAfcYsbnhy/MPBiaGC7/plyD6ePi4Y4KT
	 vRmyj5D9NTN5nU5DpAsI4p1bU32PkbWSDC9Lj2V3lDl6eZ1Rs65Q+s8wEQz2jVYH8dzRJ
	 IF3GweUP3VmUX0nKM3PgjQx5GOtrSl1gBjuZHPgsMI7gTF13T69QQui7VHBgrb5WYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="j8PFm/5C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RYCTvn/s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8C1606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8PFm/5C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYCTvn/s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJRorc3480475
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=; b=j8PFm/5C1icS1T/l
	LHSEoY9k4zc6tj+jtDQB0JE1JIBpj3La2/aq01pF0dR2GNIUKb+ECcTfCVtEQrzR
	qyj9KHlk7jryXBaHlTGBlZBXvwpR1rIzZmn676pqQrrWa8b9jDKh+sV9fBCTsAt4
	tRYQ3Nh/ibERWnYMj6dk0aKZo8zVozm+NdCx3SXemSQ49Sd2WjxQghf9H2IfDOfN
	UX6NDlT+fApqfeE9tDWZR0E8ZGk9CFvCfbFtg+zi1/I4nEemqpk4WtEL5Pz3spB2
	LxdLYYScxsvOG/l1o3rQbzfsdNy+qlyt+iqWx8KQGgQTn+HtLea/AnsnMFNdA7WB
	UtVTEw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvg493-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:08:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1401350eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365283; x=1797970083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=RYCTvn/sEwJ5KyqkktVVh3aK/jqA24w5+fBuVt5WaEP07wTAWOvzkKFKYGQFrz5fHz
         8nwp4gKykMRAtdpddA4XV+WAd9KKkQ+l16G6lpuMpyQDI7UoCHFAevClEJs3Z11JwtgK
         UUvDMt9h+eLxqlZNkO1H/NWFgfiwFL2y/NlGy5Yv6jCcKj2gDH5N+zDoDnsXrbHVploH
         r9cUCgVKfcy4OJAThJFE/X9nHWDxDq3HyMjnrQn6RWxFLZP1W0xQy0J6NmOQYlxYxNCj
         rHK7P842WZy+504pVrwYrjJSGa7DkZWXheEW+LwZgfSSueU4AdmsfYzXrBh2Gv7zfDNA
         7s3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365283; x=1797970083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WIQzwwKvGo6UION3uYfYECFs0hOeZ4M7ZXWQNbBU+u0=;
        b=z7OZDWpx10MYa5btPnX7lJ1aLJDDfZQqtc3xu37fD5F9z2KnZr5xaUpVsWpax9TlnZ
         OEtp6aokCSYCpMAJu9qMoWNS3smLJ+T4FTRTEtCYJwVAnYI30oGfzKumq22zdPwJ/Dy/
         xDTwZTDoU8Io70DCeUqbzMJXJyJMmbvCpa2OCMDeO/ahb+ZKr4BQvypPfO3rPGOeUqps
         yDXBfBlg9sJoq5tED7GJYT4SRFx+nSDwIyM6D6NDwT0Bw0HVm4h8p2dP25rBd3aynT8Q
         IU3Q83q/rUpb5DRia+SRwkB3CbolfecQtJ1129zU92iZ55omu60UquqnH4kCBf7+TRue
         v1Gw==
X-Forwarded-Encrypted: i=1; AL+hErHaA7c3gl7QPrjXMQIG58JGxcQRGjQEq7TPi7hBYfXMROXdO+TbiA3smntzoCiCdMRZC/6QLnotWmmcl5VFEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjjLCSG240C2X6JzYmBUt8e333h9EcxMEGrJmTx84AZvkItZ2f
	K0RxkvPopMFPxHBlF/rf+vWy9FEnwrX1yj8LWS7HLrKdp3OQ38skC1oStequTC3p/I6OB26PkId
	xXNPqecbRd5Jp80L7/knHADxJoQCB+E8ZTiZcAqkPfqgjTpg1KqZjNWZqDiebbZNLa+QrOA==
X-Gm-Gg: AZFdTZdz++gGFhWfOwR9hpXt8JGh6qpbyHqNApqcHwBf8xr3F3XzEq28AAWOzhBDDAy
	hyfL42m4x2bt1sV82n1LPlBUuW0akqnOp3J+SiNUy6tKQOPhLPyWA9U2oOYWjH4vSbTqPGVzvCi
	wdcDcZYxNqNKqtyBh8IS1HI9ejjYC1McBfJcH3+UhVK3diti0zLDfchLoZbXTDke2p0OQTAfdMM
	oyNCo6SOSCZAGeStDJus8hLRbk9vYv4e2GKk2nfj9rmdHxFMBVVnshDGni2VHnaMt4DUU0+ooUK
	6KhtqUeXOmcmzLX13E6D7DxgML4luyY6MRNHl3YQkyxiTUCeNdGQO++km01DRykQdIJeucYOAkN
	qrqsyeOCWOx41nMzL25Wcsll4ujuuJvauMck17rrULQvJBw0//aG7l73a8snfq6Y4Zycf4zZE+q
	ngNlZgcFe03sA+C8/GXnAqcAmLz2jwcP00/ZWc7x8=
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529900eec.26.1797365282931;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a5445d570mr529853eec.26.1797365282291;
        Tue, 15 Dec 2026 12:08:02 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm7085508eec.22.2026.12.15.12.08.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:01 -0800 (PST)
Message-ID: <bd7bc438-aad2-4ad2-9339-7ec73edf1f46@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:00 -0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: validate hw_mode_id in
 ath11k_wmi_tlv_hw_mode_caps()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
 <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX0XnVfavg4jMO
 9Qqh8U/8DFkCGI5+VorocDs0Zp1ltXJmweQ3uxlKXZWX/FLAVfJNFvXAHHf5nJcHvWkMwk9oPzW
 RThY/rPevM64tKbLNYJeTyS/+NFpp1c=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b219e24 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=l67plJcAO23U8pZ58dMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Sl9LQJYuIcJGfoFyw4LEobbDmK2P8-w6
X-Proofpoint-GUID: Sl9LQJYuIcJGfoFyw4LEobbDmK2P8-w6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX/mxjAdkQ2gNt
 +xroHjRYlPsGuDxXRxAuVsSK1HKBc0zNwE+9SbDrIbM/t/ydxlnCJE4MzoGNr4QXJi1sOttVpAo
 ZGeXfLSOzUw+xJ/2cFKKGKC59bEeCH4LJ4kco2e+fT4TMi3ExUtxNRrEU5cZs+gFdgpZoHYFRuE
 AsJk1cD0LWIybIbQs317xcqVhKQXyqdzzjoPLmvqviYC/+VuQ6Nvi5Kokmi6Kp7cNnzUxU4b8Ya
 4rbIqrzTmM2DvVa9hH0TVnU0+rKrE3gZj/DlEd/QqjxCUDDUiMDQ/xZmd2Dqyg7xThhHpk4ZWDK
 ju4ihMPo+YaAJUQL9u6Fi9HsO/9PK76cqljcxBzB0GP9Y2wzMIkjpt/UnhBMUlERjcjN+H7o89b
 aEAFf4aNbrBX9N7ZM6fQhDBvprN6B+1PhjdMKo0lThSPswUH9YK6FlMH1LM2/51iCjGZwC0tumQ
 ECEChKt1S442sf5OgkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150080

On 12/8/2026 7:55 AM, Juntao Hu wrote:
> In ath11k_wmi_tlv_hw_mode_caps(), the firmware-supplied u32 hw_mode_id
> from WMI_TAG_HW_MODE_CAPABILITIES is used directly to index the static
> ath11k_hw_mode_pri_map[] array (which has WMI_HOST_HW_MODE_MAX + 1
> entries) without bounds validation. A malformed or malicious
> WMI_SERVICE_READY_EXT_EVENTID event with hw_mode_id >=
> WMI_HOST_HW_MODE_MAX triggers an out-of-bounds read in softirq context
> and can panic the kernel. In addition, WMI_TAG_HW_MODE_CAPABILITIES has
> no minimum length policy, so a truncated TLV can cause an out-of-bounds
> read via container_of().
> 
> Validate the TLV payload length in ath11k_wmi_tlv_hw_mode_caps_parse()
> and skip entries with hw_mode_id >= WMI_HOST_HW_MODE_MAX in
> ath11k_wmi_tlv_hw_mode_caps() so unsupported future hardware modes do
> not break valid ones while out-of-bounds indexing is prevented.
> 
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

