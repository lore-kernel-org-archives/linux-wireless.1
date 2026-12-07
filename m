Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657046;
	b=SNNkjIHqGSJEiNPnQOGNaFYyjVoxQAjiWUo4GwpYDsO2gox4XMP/GEkav5NjkoItXsKp
	 FFSq5bSoYRJwZ+t6PvxHu0XbQ00m5PI11SOMlCtC8HvT7zrSHGn3DsJ6m6ls+ymDLSXXZ
	 KOTLuf9GizLuTnbxBc0dzyi7B4l+3dGXEK61aQUlzJHrSRhQErD+yCO5LYOKMBUkIDlHT
	 HCdYCQNR8VXAfi+/eTePDbRw25y6xw/pCmCSEdpKea5h/EdxVaGL6XfTJqDowVdK4Atth
	 3rboeh8WkhC2mfL6D6ZGuas46zdgIw9VnBmpQzWkwroFdC76sj0+ueJTWCZJLgcYi5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=;
	b=uRKqWThI/9tLiBad5tYL5HtrSGys++BRjMaiHfN93QsQemYH2BHjxFBkGwhfMoMNuH1p
	 vvm9dDs3ovo6GNjSl5Pf3l3WENq548asLnHPmSad+Y13inpMCRieH2x44epjXiKXMGAtF
	 ZBuXEAQdarM4qOJaW90L2Aw8loc9vsdo5AT6K2Tm2w+aAFH74e+YJBlQmMThgSYBYrZDm
	 oJwT+C/3GiI2KVsJDcvc1HLI71Pbz/l2GIOLgndooujgTcKjhKPPMaXWTJnuPVwauKG2B
	 zR8mqsfdcgs9xtrvESVLlWYFsJWJ16w8i6g/zRXlFEfXQgIZv5xFPeuU+44kL1PI62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtTu9cCY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE5JgWIk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BA1606A336
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 15:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BA1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtTu9cCY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE5JgWIk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsIH52889346
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 15:24:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=; b=BtTu9cCYMX5j5D3H
	fjRCKykWkj/yYMyjZU8+lbwFuXnYI0MEl4RQQY4zAPccSjj6GRt1EOiaBDGO9LVu
	bZpdB1DJEFH5RLxaJfErLv4Tj7cRbpuU7mjgiErn8y0UpJnLx27OZWYBH2PC85tZ
	8m2vFNyh4aX2uEAXpI3h3FgZzBMsCkOkwoGkC0mQz2h+FvBjvfP7FREwGIH4kYxh
	D1vtspGHxs9HZxqfFGKY/Yp8pFVY8kHoxH2yJtzncrBYiGeKlrugGRoFeG2C90fY
	dpPaU7MN1UsLNQgomknkL7LZLtiboGIvpAZns9H0m8CSHIhHOpoFnR0tQjU+udy7
	RO/S4g==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf410fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 15:24:05 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so3010274c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 07:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657044; x=1797261844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=;
        b=gE5JgWIkei//KNyBPshje5hn1h8Z0cWDKFEtLW+FgRKWcIxCZ6WIe7gTnkR6BmdHIi
         S29iYbpin4oNWYv10m3UD5S9f9JyxB8SuL58Wc+5AyRnlF7cp5BNfTIOhcCMu30jd/J7
         Nf/uld8+Dciy59dFpN1DHEW9kF1NwyovU/VYa6ErVFD1JckL7AAqNV7AQxbldjYN6MIc
         z/iyP4aVd+fFsPLqtBtlnzHGjglNqEn95St8q5to74A5T6TcFeA9LYSD0aq7atBMroZV
         B6ectj86ppiYJR8XZEA9QR9j5kpDjWUPq8g71m9rvlbA5wQZDfYkdo+JCsx0mcoeOtJv
         fu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657044; x=1797261844;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=;
        b=Rp20/EgPRZ2pi22QzyxE4pMB8ie9PI49mHgBI5eGSMtdEdd2X7KTKxuF0zuqjVIxt4
         ScZg3EvLIytWGpIGfucTLNT9LJQWLeHZ51PlntRW2WwHpHegd+uCvI69L5674I2vmW03
         u5EnFcWPj/DeOrAlenl/4suhjlkoH95cwWe0tOaWRU9VlUjiISJi/4FMjJ+6QR2qb1jz
         Blkdo3PyZ/TLdX+xUj9UFUw36YtGVfowLDscL9+QPIvKdvCUF2A73EuVbNTeS///B++K
         oHIkBXJ5+SHSpBqq5hcTNd9/LGvZXCeOqsnpIGbrKPhH6379ITXzaSveQi2mt/r8NGCv
         dd2Q==
X-Gm-Message-State: APuU4Z99Zi4rxOHuvAGffood3dsZoqLhz5cQjTOe8ewze6A/hYLbhJco
	hqM+K0K1gXvd0hSfxKNtXM6Vq/0Wz9DkoqmXqaXZxuOJ6Rkvx5GypNBP8gxCntZyqFZNM5VQi2X
	DeBizmYITD2ENI7MrtdTSYq/gkfxvdaMPdmB3BIEPtVWFKNfeDvM3ToiRn9sE05sPr828LNyce3
	G8Wg==
X-Gm-Gg: AZFdTZe0v5wq9QQ5O/nmGppg2+8UTaikpZtkXBI5KCH11C1EKo2vAkvC19A4fn8oRYz
	+6ef57dTzqakm3t/gm+4BQRJZ+659nRj+zVzUtk+REooqa+xdzTfs6nnxTW1s8sR5dEy1eD9VZX
	+vgvleBsUbIevRMJNWKJ58myiA9Jn64zpyp7HiKcsZnDEYpOjLUH4x/9kG34hkeNAarljEpXz1p
	bJEk4Q2NdJr4WnKKmxPLfCPx6Kp9W3BHyEtn84g2l2M411/qJwIAJBx4TgeNutq746TtJ2a21EH
	C6H2JRHPW7Ekb55gUlYHda/QGF9v3emKEL/TnY4kGckbl6My9csAOExOgZT4VyUp+XpIn416DVn
	4wl41HB9+GUhD/E4nglIAwV06WUil28YGPfD4Gl+cphj0dz4aFUafXUxVHC0tKiHY7RniYEj94l
	i5J6o+kPjnLpjSA6ZmzqMu4P9+Awk=
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr10196324c88.25.1796657044158;
        Mon, 07 Dec 2026 07:24:04 -0800 (PST)
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr10196287c88.25.1796657043327;
        Mon, 07 Dec 2026 07:24:03 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm36570845c88.9.2026.12.07.07.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:24:02 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the
 HAL object
Message-Id: <179665704258.2137848.15232052770332211735.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:24:02 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: eZWFf7-iZoIwLqs70Kb-Zfj-DiIhAcsP
X-Proofpoint-GUID: eZWFf7-iZoIwLqs70Kb-Zfj-DiIhAcsP
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16cf95 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=w7FdJDglYFwi-1TkrEAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX8v+q4wLUq8Cn
 CqKRD9hzProbwYkGDFrOAJtNsUNbt0kFxqsNrDXp8o880WTlosDi9KZIp17RcQolKngsPwHwsFV
 TxUwrSpa5xxFUS6O04hfwDPh9N9a5JQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzs/so6+40yjr
 xp0LZ4pUKn4euJ3b6Zx7LJ2eCyMpCvFUsyqDRGD+NURiq0Fppj1uBpLz53JdhxXV6q+XhoylFlT
 geRES+EyF2/PzgdShENMSESMzCICv2F1+2CsHJ1DHQ5+2fiMBvy/dZlyzOX5oetQeIKBj0be08y
 oAtJI1eic52aELLGtiy2aV7ua21bnNhaL4puP0Uqt8M8ArbwVI5jIZj5sOpjGGX2GBYREbUPeVp
 xENjDq6WSue9BYSYlAplizLsEzdSMooqwYyIszNxf84Mx8U0qu5ar4Ft9hbZVipE3gW21DWXAXU
 lwyoewrNcEcolRsJImsCldRkc5/2tSupaNLHI5bym62rPdruWalDCxy2dcvFiTj+JUva7T7kqdX
 nQ+CwPH8NzxZmomIuMtiQf4WVUpGvAcVBgORLWC8saAqlJG/H8qzXTkuJjX+W6EWFWSUK7SDoXf
 Z9CdoweY8La046CnhXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051


On Thu, 03 Dec 2026 08:36:01 +0530, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: Avoid using dev inside the HAL object
      commit: 5a8133e555325daad4cb4638887a5dc55e9e7ed8

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

