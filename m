Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=oFGu+60F07OpzISzQ3etAVuQ4FVuW3TemWmthVeC6v7YXHH36p60vSEikZ45nROOKa/0
	 cfuD8UKeOBRdZNmsQzzjXoQ00IxXPA+wTHCJwgbc/r7oYRc3hrrnrQeK8T5ZqnmxH9w6F
	 U8wtOqoi0oOA7kPn8nUwtNFX+TYERnBEILOlLtJylq3yutKY7oqNMqUoAmqyPlh0ScNCE
	 FrmfYM+8xQDtXUZvDtObunlvcEdedGlD+NUoIRUYcw69urUCuJWS9eLDROAZj1iD0sx+C
	 VZ6nAo2SaGKFgQT8nPrxbjnLbsp/gG1tOhFqcubBUMdEMspAmh/C6W4Dt6VLfJ7lNCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=uKJyxV+XBy8cIb1UgYIENvtuKJ5R7pQ5wC8EsQUlE4KqjelcFngwo63VXahGzfvMPuvI
	 f/Wu+8LlqSg87gofetlbhamNdHRDf5QiJeuxskkF8/EjyEzoElgSnrqwQ2EjeNbUIR3Pq
	 y7Hjg+/FLd/wr1gnqOb7oP/A6ykTalqBDoCvLk5dSdmrXfW3aXYsl24Eha7HC6G/CLbtG
	 egO57ygYpz02pQyteXKQCP7jWFW1s7J++on8mRBr9cjqOBLV+TH5H1pnjsxBBQsiGlR98
	 n1TS0+lrEsrx/LKDbrSSRyxKpUJdrerpy5onvRkeLJ8yL3v+bKFqDrN67dpxax9AdQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EF2606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu1UG755640
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e154g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a489564e1so2300361eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 09:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=SB2rpcBhfL3rRO4p5LhUyjU7n4hH9C9VtIR6XFiAYvdt3bfaCgbejm/pJOMWwPrnOg
         BApi4joR+7Orh4ErG2e1C8oAmXk3UwalbEYVi3BiqzuNsGeMl8YO/1iXqmXsjFOQoZ5f
         9fDO5NBndaNzGGicRdrJGUt/t9nHGHnFqXdGBm2LPgYMZ/Q1YbmZyGZ2OFpJIZsA3Ko6
         hPxkDBsnlZvHpg6PDnvImOXKJssg6OgsODl9WifI2rKtQqhp9OpxsGQGn9hNGupxqphC
         N3F3KZxQ6cLX8Xok4ILoC7/510fasNIjr6AY2hhR+qPJYUA9shw3IxZ3zeolxQaPieLb
         B2vQ==
X-Forwarded-Encrypted: i=1; AL+hErE+OlOsEo6YprgqBHQfcXmO9B1TIYvmF2fXeUesOHbIC2pn6Ho7u79O5N+L1Gj0vsqJnE2HoslnkGjuCL6EmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgva8lVyQfaiQBrTwXiJvkJaajVM4lOC+QmsVeawkyu4n5n7Fj
	HrcqDFjbgimKMWYIhnNlOS5bvzPwL50ZavGKIOmHMUHlR0HArIBmaWUbKdcoVgW3oJ3ZYEKM3XH
	B0vF6a85GBKJuLTPgDDnkuWnP+mLvMK0AcBwDJpxbEjEh0RpgxJ6GMWZ6ILVv+EIJFCQv8w==
X-Gm-Gg: AZFdTZeMiumAttdcHE/htYkCC3BuEc/jxqSjQvQRSwBTshCJP+dJtb1rH+43AcAr88x
	2O3/rUPoiNxlBJHb6WDY+oOFl8CSCo6fOw0JpbWkKJIhaC2Pvayqro/usyPe4m0+E+7y2wPi1YT
	9lpRqxNj4Q1QuhPlgVTypIO/H3112qrw+OX0dSKUxSJDotaKmsi50mTAIy+8KbjtauuOLSikjUk
	iq8kaUiCwlF5tDhC5+Sq17ey1FBDT0l7Lek8QIgySc7o1fo0PxbXIvDJ3rLIYqL0I2zcvZpg/yz
	3asUFyHuauOwTfMCQr4240FjZBB3cJGQXUpcqAswIszcre/CCSEb9SHoZeahRk8hcdJ8sry7k5z
	hS/wo3bLUHIk5qnzrchnhg93j2I/c4AJ9O+OtUQzK+4/PESuQcgYzoUFBL+9HBL60koA2Zl03x9
	P74c0QVBeSStTV8ofLQgq0lX8/i+VEF0++ag==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010671eec.28.1797616175951;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: s-fIu4nCChbST1SIGG7e9BzpftjeaDgQ
X-Proofpoint-ORIG-GUID: s-fIu4nCChbST1SIGG7e9BzpftjeaDgQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXyf7LNPtHzCKH
 9SQu9Iqikwd0xR1mIx6k6VG3HJ1BKCGDqXHpJ8cJjHQuf3Jjr2yTjdLESrltlPB04xIsOi3hcCV
 JShbQnbvkPk+nQ+BinVltVCC4e96ketDgARRJReyTyrXXnLVBWz+HPsTw1rPccvhICD1EPqlJ1G
 xlxwNRLEZZUsnLVEKM3pBwmAJVjPFLu0kyD0C8Z1hlrTFaqNgI/LxnbpBiPLP03NPokkFwz0T/r
 8MvHVAoIHUMFRggTDAlf2+nPlAoat0QzMbetSTRFEKvnpGHG4x0AnlIzT0EdqKvbe3DEdqVKjnw
 KRYo3qr9AGJMPnN+B7LgkK2pXNK92X4waeUspTxHZF6wHWG0tcPIBgxkaQppgLYat+jheSLWt3G
 O2ZVdCjkqfxp55rpu+XnRDLd44Xkz4YCrjxpRIBoozB/tjvcmPpJPU36kJMh6H3VIFggp8SHCkK
 614HbWoWMUQvgWcPuig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXw3YgM+qy5eLA
 /AU3dLbyc0UoilOupfd2pfc+prjtLOgY8PbEptScLea6QteG2jA8SYiiTgFZUAjj5HX+NMBbxLw
 7KYHBqwqoJpPX0xMkq3IpWqUZ0mOD1s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


