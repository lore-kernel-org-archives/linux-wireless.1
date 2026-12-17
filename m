Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511649;
	b=YFy2FJ70LAi1pxnObz0avefyNkm2Bn/Xpeg0YmesLs4yYg/0zOKfsTgVB9eFdvSLRQ+R
	 76DOCXZUqBEP0v3OCEY0f1E6FbGUPmqOI2T3Ryojn78N1A0xZu/hdDFLipV5BcYkZq7Th
	 isHwPZjol21cOIU8XHhb+UG6aOPHU9NvJN4tkYBNsJZePUazMz82QgXnC5U+QLWn7mpAD
	 SdLqkde2iYuFSd4mi4ZM393NwwWDdIAT7TW1MjPx9rGwt5J+SdiittavNwWglxhvR1809
	 +mF56kJW1oIL6wZk4iLP3ouK4Dr53fhg5oKxzx58ajEFDVOXhdXIRhVVQzvMUFdPBTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
	b=QzsKEZAmCAATpI0tEjT0f5gG2YWba2yzX2PO511VW9kh+oIuJQUMrMWdMkBngkML8uEy
	 KvYqlj/to6Qxz+oPgYvhUxXW0xDG2ds72s2D/5FwgK0OMTOwkylq/Vp+y7Zu4cinOZIes
	 VT/8yJHx+tcD1XxJZfLsjn1kbKXZhOgAqEvvacZQMj/OUEJtjCh9CHvjLh6HHihesf9r1
	 Zv4C5Es9OQWwH1uupTGt3I6ZMDXi1lGU8YRH+vwyuMcbUYd1vQ59OPEmW246+5q8KbmVy
	 ko98CqS+eF1pCPlj3dpglfGPmDlUyiWwX+EaDJTjrcedTe040bcZtQJvLva4kMJ6kPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghsLm76L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ns2y/51k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633F1606A331
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghsLm76L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2y/51k
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdf63463523
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:47:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=; b=ghsLm76LLPYkdf28
	BbYRd5pTZYXMFmYoYqt7Ew2uJdQo+JloeKu8726kk1Q4wlHxYwMyTmUCh+kcGKUY
	9GTSDnhBAQFGfx1ZM1vWejTfIfWvdSxkRyq40bVZmFYWb8xNsKJCp37tR6XkgERu
	gf+RdJvPHHYrNyiBHZacLx+rE5pk0st+eF2FdUpQybRkd2wq6u1OAJDCpPM9l2gq
	1BW5AE7guXlUiXozC9s8dcfBf0euCQ3QIVbB0nni/kqQ+DN38uu7niMG/oV+XpQV
	jp2P+o3gY2EPeg/aB6+iwc61f2Q+SCjP5n6vdveXHI/XoOtfeYzAYwfZDtW2m2nK
	I5hLFg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgj458-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:47:28 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso470539a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 04:47:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511647; cv=none;
        d=google.com; s=arc-20260327;
        b=VRWEynMxYWbC3jXAMKoFj7YUdugWWv4ydlrgODTUwEGAcsdiROO2OdiySpjstVkHFB
         p5XkspTktOfUCMUIKc7QRxb983Yzttgquv+NHH2PCLvGTNY4xaoxwqtazIO4EsPtQYgF
         i2p7Pms7lISfN4j11six5tVBXyCnazAC9++Cuwo1IW81vO2drJKGFGKVCLdldHoHnAZ1
         0TzLfASpD6BnpnW5lvb9E4K5rM5mU9Cko2rgm8+uf0V+qwxiJPi2oamnTyrKtnb/Q9h3
         znfJayN8Nii8MZV3dXLV4R4ukrC/P7IhdKgh2fpT/bidgmEfwa8i3lb3TkJK5B3E9ghm
         cASA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        fh=doQS7xEFJdoe2TurQrMz22qkzPjOe8oZ0G78j22fe98=;
        b=U4xPybptbeCojfSobIQQt4eNF29+AJIZVeh5p6W2nnXtkcAK0+XMQAPT9hIvf7LInn
         o1aU2fkuWh/DpXOXPhk2BQ2qJNNswNnqNiIEM56KVN56ARcue9T1KjjPIdtkoZXs/HiV
         elu1b6oeQRZhK7Ht9XnA+7toM17B5z2rkC2zpqoEtK0YVK7xIg/mnHa66SI9B3l/AnJN
         6v5p/crB59PSny8XmCGtQldUUvUVBXOR0pMsaHa8y+vuaFYwTb3MOmAouHmBdDW5it1d
         mmEkWwW/ePnS5F8XT8xkIeZ/bD4Kn2SNnZu3bU8YPEVj1RwErPnHM7QVLOgPSYqU+IXb
         K4iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511647; x=1798116447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        b=Ns2y/51kSFfZPKhM9AciJbYYYLnZxi80SHH8OqhZ3yKmtah2VDdoHG54rP69lYfv/x
         IUkkiB2Uqk4xy9VILCAwJRSAFzChRPwVCRdb7PJfZgCvwzX59EI0L2yJlIMw/i+dre4s
         oDTPgkiJLlKuMTqfy5LY5bmBI9pH52QKHQNNEpaKeAsjKwU0H03xJrAvt2Tq3Shkd+Cx
         9lxzTDXe8/PVKbyPZKXntKJsL6CukB6JbtshYYaTfUb6ifsHK6ykBBvtvhJdSPViNCLe
         FyMIBhFtRpVPvIR0lMgEFEm4AhcxfNtSzUOtzizeXLMq3MSFtFFkjJxpYF4v8i8we4zo
         D23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511647; x=1798116447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        b=Ncl5QsN3INjpHZCZyB4F12THM48ZZ7QgqHBFen5K4UUeMg1FPHKhg6o+mcs805doM4
         BexSyTo0LhdpBr4WDVJhS9S0Iu4aHC+y4huEk0mDDEuil/qwxJPM9TBjMbqf/cSyo2UG
         TEvOI+QVhV01IEPGqEnzTFOCylTpjdYiWh1vN/21Vu8HMyWRKfS4t/8VQF9lQYGrO8OT
         hxUrZFzYP7EnQHVIpGUTTAgUjpy7JKDcj1VA2VLG32tJNShOFGkReIqgDPVfSuzlE049
         YYJZ/o5TM5yyKKbGtDMD6vrrKcw0wE4xSmr3vuq5IzDzn/DxHD+94LpD1ModNQ8nvlBs
         tt/A==
X-Forwarded-Encrypted: i=1; AL+hErGJtvW3E+w5kHxoJyHQKqTmND5swFnCJ0VSdgDEOny8Qg+ZegC9CHSh0py4P/+OMb7S89xwuc08bZ9ro3q9sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6DEoMGu1DJggSXAnewOFcPBEb7J4jL4OYSsHU2yzFIoGTtUr6
	GY9YI//F1yiR9NLFFN3UvEshWic/dBQTlTke5KzFQigYcOw1e5zNBPlX0Llsciz3sE9K43eEmtl
	d0rneHZEylEr2FLO5y/If0XxrvBW5Gub9/tH24p36kuiQdQ6IehluMOuKU+yYLwIv8CHfVNI97C
	aHGiYlkM5MxrcC+U6VjzF33Ur8pThueFdxnMNj3GNLSk14
X-Gm-Gg: AZFdTZccVtxk3nVUh3hVO3D9RCZe3w6Pllw8g2e6d9UBEipoiVJEYUzLEVb/Zeya874
	yix33K16znlcJgsPhjei+DhHaaNPtsv1luROcE9E3VHUOeRfTIRk9zl9XNWdIIn+80HZtWkp3od
	cijqWGx6J9B/pznRpfhVnU1c9AV7Tbe4Q7syG8Jdrm5JgzbN8tn0NB+NMBdX9WN3bl/hic
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b970238f93mr1182031a91.31.1797511646915;
        Thu, 17 Dec 2026 04:47:26 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id
 98e67ed59e1d1-3b970238f93mr1182007a91.31.1797511646387; Thu, 17 Dec 2026
 04:47:26 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7b9e84-57b2465e-6356-435e-8075-c5ce65944fb7-000000@email.amazonses.com>
In-Reply-To: <010001a27b7b9e84-57b2465e-6356-435e-8075-c5ce65944fb7-000000@email.amazonses.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:47:14 +0100
X-Gm-Features: Aa3M54o5lvokekLHwUSWeGwe9buc_mmsf6gtLc075FZ_AO4nWmI3-6tGBzYlaL8
Message-ID: <CAPx+jO9VCAmdRuVkfUq2j5bMEh4+rWNcgARaNYzOwwuhNLr4dw@mail.gmail.com>
Subject: Re: [PATCH rtw-next v4 04/11] mmc: sdio_ids: add SmartChip S9082C
 SDIO vendor and device IDs
To: Alex Novak <neur-alx@agentmail.to>
Cc: ulfh@kernel.org, pkshih@realtek.com, linux-mmc@vger.kernel.org,
        linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
        luka.gejak@linux.dev, christianshewitt@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: p_UZr5Ua3A-0BGbddcPtwzsTLO8vxpFp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX27HrzUD4fAFa
 n5IQRUkOflwuYgA+jUXP12NUD/RYJlaOnv/XCVTAADgTxOy/Au5iiC9HVByM+NQYBbdPLDLWuhF
 VmTgMMrHkBHqUKlq+g7mV9C7lrjSpwxNu85SO1tNI+FNOZcnBUU9PNl+sXr0Iogf+FWDKn1oTBc
 1SMj8spAYRI7JBhT6rxNnEW5yD5pWW96n5721t0UOi7/F4RAnyH9CYfFHdGSBTpQX8z9xQf6klr
 T0HzEwtHT8Y7wcKORVyTl7tsc8WfiOGEVHocVDOK5Z8Yz9T4IP1rPRvUAQhT4nqnBRWBiTsGKR6
 nt1pYJKTV59kfBg9MIYzQE1IRkjglBB9oKQwbNHgF5SW/2r07NyLTjZZPuQPP5EqKUzpMRt3dfG
 5QHkN+G15/MS3/4iJh6aS5tC2xFI3iI7wTwkvlFXWA6w68cnffuqKRMRcnlt+mQAYGNba7WDdiM
 qTAMOVsHp30+Hwm5djQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfXy062MWP2Bm4v
 A6yCuCbqUOA7BETxvGVRaT6tUamo2iFclxOtQRckteyIy4Iiq0/4cYtiYFb6hn+1yozX7bV6cIY
 96BauoHiCU++aSYZ1GYRRzDcQtO27BU=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23d9e0 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=xEmmu7_tKy1ro6ecDgIA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: p_UZr5Ua3A-0BGbddcPtwzsTLO8vxpFp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050

On Tue, Dec 15, 2026 at 9:53=E2=80=AFPM Alex Novak <neur-alx@agentmail.to> =
wrote:
>
> Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
> (0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
> rtw88_8189es driver.
>
> Signed-off-by: Alex Novak <neur-alx@agentmail.to>

Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  include/linux/mmc/sdio_ids.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..3a824dc934a2 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -154,6 +154,9 @@
>  #define SDIO_DEVICE_ID_RSI_9113                        0x9330
>  #define SDIO_DEVICE_ID_RSI_9116                        0x9116
>
> +#define SDIO_VENDOR_ID_SMARTCHIP               0x02e7
> +#define SDIO_DEVICE_ID_SMARTCHIP_S9082C                0x9082
> +
>  #define SDIO_VENDOR_ID_TI_WL1251               0x104c
>  #define SDIO_DEVICE_ID_TI_WL1251               0x9066
>
> --
> 2.56.1
>
