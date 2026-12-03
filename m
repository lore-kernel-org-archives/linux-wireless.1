Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270384;
	b=EULnCIWgSHaUB6yLggCE9Gh9CGyEMUfes+UUi7fTVusouBJnvzZ59N6csLzGL2GFMQrf
	 piVEHA7K45aHtPdRxApvoJZrki3PFKvSkUBWy/g+WM3sq23uWQKVss9B7P6wOHkQgdYjP
	 P4zAMTrcAuGLU9d8znj5aS6r1vl6s+D2dvJSZbcNyLN1PZK8stFApMqYS1+hMlLCRd9oQ
	 Jb2OtcBH2zr24TnzbqXJcaH1gXb9NjUk+V8els6DCzjTqpk09DcZ/6QjsacxeTcOaJpDB
	 1MLWTiHH3IFu3HR0dbJevK2LIKfrsTB2D9GCYQRUKVpz4YmEQExkr0Dd+uGTsHu86ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=;
	b=sKW6uk2qQB6VucmwVSimKHjF7NQuiRn+RbrhBIuqFHmzATEK0U0vjDP32dZ7hoUBKMKy
	 L9jOlnWpmtCW/meMbdC9UtSzc+WIy8utX49BaRfkWxRrlRXpDiiRsJRmHlYWOGu/wauA7
	 4wCs6pgBaI7Da887XGLyzJpc2HLktOvFH4Rqc+NspQ2WPY9N6YzACJQ8TkR6zZNFM4ohn
	 0GAtz0/NV1H9yHph35gBPclC5zRJVnCoCiPJkZ4onng+S/I0XaGcrUpoKdmXRQpvkvOHi
	 YMW9mem4qMQyIzJuLjmyEXCVK4bZdXyHDTGywzGE80+0LrlMf5IKQcRL3gkIXJQtOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFjmx5eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avmV4tSB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D5B606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 03:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D5B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFjmx5eW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avmV4tSB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B33625S3563056
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 03:59:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=; b=ZFjmx5eWyY/er1rb
	op+XKSGiy7ETieZwcNZHRt7oVeCC+a70wvJ9R33CoE5o4G42WJMUUKB5fULyzmJ/
	stFdI9Rs8+9WFpv8JgMxbSXkYHxJVhJbpWLIp8jMOhhYWOosR5roGZrN3IqMOJZX
	s2Hqb4+kXgvXdjT9o6G9pQ0IETSG5CBDfWsmnvOIa+K77+jWoGWNIduEJfbArug9
	AtOAJHkO9uG0ORN/jNSt5V6eKmKry5scsk6FavYWj9nV22KcIYSgX9jZzzNoeiFX
	lLaALevhlbRqNSL1EnWztzQbkZmjqAQ/TsBCICryesmQrtXdl+NQYYzNeNbw8Uwo
	CpoHDw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3nqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 03:59:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so12164523eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 19:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796270382; x=1796875182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=;
        b=avmV4tSB6PpHVxws+blXGm0mUW5iP9f01lsx9/uIGt8EVaFg/bWhT/bOo7Fd2rpbkx
         yVNDjqb10NoKSJycuGrrbqodwwA8hXpV1wS4uqcXNfYIyFsi2jTIsX/BWmKPHa/Tt0bF
         PtAqBYFmyJcRcBg3DxPD24ebE2M6aiR3gRNJI1PMspS7dM9SeH+kbNAofW4K4fg4SJF4
         f3uTomI3Yypwc/vzJnqIbYZFIBdHL+GqOLWoR1ewEx0mbFCkwBTbAE/VbsRK1WlqIUf4
         b4v3yhoILa/5+V90HGP6Ly469hjCQO536tlyzNraIAT672J01I89LzeIK+yZGJCclIT5
         k53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270382; x=1796875182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=;
        b=eQOhcAxMN5YByQr3aE+9Fy9ebs4rcR0rzpGsa99w5/eJ3tzaRKx/G/EEnA6mr+CS+s
         CvqURyzHMMQJSzJ+SAdt5KeGqXEKXCNrnclje3TDrbGias0mIxe9ExfDyJ1YsIL8s2LY
         nZusmCeKe8jQcAOa/TNI9VsV720rcs3lUTyqgT3dBYMLYf/g9EsV7PqmhWvsMdQVLNR7
         0Yei+9qorVN+KrAJWe7UcJU0ZIq23KSdMZfRyaF0QemAzF4pYE0VUlms3mPQQkrMbETT
         kEjZrg4wrWEhxfSdUWf4xiMdf04bK2dAqvD2u2L6sjUEJ3ccs18bzvoZPDvZHOZXXAJu
         InYw==
X-Gm-Message-State: APuU4Z+f/8CMS0qEMJuHYAkjsTS6qbmehTXufdbHAbJdpYWZgzudsyuu
	dpIxwTgutKFM5VuAD40f51jvM/gRW/WyYyaX93AZCqwW716Mb1iTeu2N38FeL+t695ihA6QKBgr
	7mAdzIKAX+CEWbwkKHcf+SzvHadZl1eaWysTjhQVQB9UfMncZG4zAT2TakjpihAVfaoHK+sFfbX
	da5Q==
X-Gm-Gg: AZFdTZdzLBPxdhqiy9BU49zGh579w3FWwhbkpBVUXcNpakizHN1btx55pALDHxIBHVl
	X1djCCIfGE3vSEKrtAag6BCewVokcjt+waI+3pz/NVv8OGQXbW/O5bu6MczBXZ+qZAQwo3jTcBI
	2S30+9FlGDefpQhYn4IrBi2Ts8sfUucleEFHI+D5USWXr/ABaRxYBqf3CVZ/f7cK7xqSlzvm/ca
	zf5Ui6m7vZvdgmEXkSbdg9ikIKGFzFF5shjz0dkSbBlnP2ENfKNVFJO3fN5AWlzhekiIAVf8NMc
	22zFejGO+fUFtdBqIQ+QnTCSQjY7eSeuMdjADc88pF5xZCh/+Evz16O9sS2VuvwInc8FMsbEP4A
	9Pt10FWGRctBrlF5/KevRGneziNAAw6zUJg6gZPDq4P/twkia/dkJvfY5xqqkVr/8n5QQTKfZ6U
	aDkkH7+42LgptI9ZowdMch
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr779753eec.35.1796270382471;
        Wed, 02 Dec 2026 19:59:42 -0800 (PST)
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr779731eec.35.1796270381936;
        Wed, 02 Dec 2026 19:59:41 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38744926333sm1362826eec.27.2026.12.02.19.59.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:59:41 -0800 (PST)
Message-ID: <34a91fd7-9614-4cd7-9d75-d30d6a2861f7@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 09:29:37 +0530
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
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10e92f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxNSBTYWx0ZWRfX1BgJ5jHt9veN
 TEgGBJZnfbt9Mhbsk2kN2JkMSjFoMClJXAkw52CGMwkF0XdNk1FAMGpZN7Hs+geWg4epJeCgitw
 2SNpoFZ6uTveheO0/ti0SNR6DLym7kk=
X-Proofpoint-ORIG-GUID: ZG-nJy1ifAw3IjcdVNnT2ay8h038Yjqe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxNSBTYWx0ZWRfX391kumDWlIxo
 /rYmwxZ4vci7TsUXi6F+YNIvTz4afEbCZHdxl3w7Ppo09bH5dZAnQpmODwNN7ecXs5Ledo5uB55
 uNdEv25Ga8TQnD90Edtvzk1lm+sXngMkEU6ScYlNwOBr/4e0HyaTQJKNcFh+lcu2CQ08ESAXrJ0
 JPgJUASczZyUwkfNIO8dbnq/jjP81GPjYIvSm36mh09jQu4QQapi6LiRVz0Yzj09RzMXw/ogIMW
 tyVwrdb78MjNhPkaiP4P0x6pA4wJWFmgRg4HlWE8W8X0GaPDnTWJ0JR6vtvInwengQIOq/kU5Cl
 PiIEcPXUyyqcC0KONyhNhCMlGW7PbX2s6HIBs/rxx8xlrQmkeBlq8zTJds8bwFgElV/RM5d7/A2
 S10CfWDViaFauCrEyP+0SXlfEMC++4RO8ef2D7gskDvxOAKyytlttPOcLQdyDVMd/qw+g54ct+v
 TBcpSOsZeaAHknkatKQ==
X-Proofpoint-GUID: ZG-nJy1ifAw3IjcdVNnT2ay8h038Yjqe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030015



On 03-12-2026 08:36, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

