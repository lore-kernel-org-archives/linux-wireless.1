Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259768;
	b=KY+WOpLSaDM4XLR6adfKLhCwc0UX6dX8wWrdN3FvKGQnDT8qX0lDFzXZHNOD18xqa8ee
	 lMhzeZLKFhelEryA22SeW7078uM/q7NS8RAugxEWSLOof/tjSJA2z7aR4K607vbHq1RV1
	 bFfg0wkPu5bTqD/UddpF1ULX2Fga6rQporF7O0Q3ZduCXZPhdbdPk1dxv/4heFXoAINPx
	 afvTSNgfHQrVYii5q98Bz0Mx0a1GnBdI6LNHw11eDVgTbjV5ivvNFzOzbdUivCgEDLn5t
	 j57VMBWQgTec+fxNVbqvYvQTWjnU209E6z6vxbq7wV7RIUakxYYXr4I9vLfiM6hkltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
	b=RDZeEkjcMT8V8uPNDwQl//aVHb2f0YHt8196SSLx+UqeaDTvjgv4Qjk89Qd2HKfgo5+r
	 IITiWErdF98iHexPkdmkjOEaXFxlWO1690muW/BXWmL44rx25DzUG+Gf6wzWXswrmLy+v
	 Yk8YMMUATlmvJSJKcGG0bIlakTzFv70/y+LSfUQps9L7y/fFQb1H5qiW3ZknG6NH64iro
	 jtygALpfsmGArDVizN88ETotEkwNMMnsRF6wM1V731q0xqFlmyV3SQMBVBz3Q1jNaKrMz
	 1YIYm2ZtSZUaf1Cf9Qn9PEiqtTzCOiAwwRVPEBJEwDjOUTJKoa+8NXkd8NR9TgErubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C9C60712D4
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C9C60712D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXOTVfvd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrXQ3671825
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=; b=FWWloCuxCWAw6+wx
	nNku2kbbfbcoA2pFLY5xZKv+VK6Pzjc0oBCzPs9fY8vDaKOx54OwpDOghYg16O4W
	IW1nY1lktgEibM7sNt+UIy90aS2lGYp5H8XzD4hxbU+2do4CrFuUzf9CoNuYD4jW
	XCuBeBSwRRUIt4aZupUVk1mpXGZlWSxoHf5YhEVA8i1/jtwiPEqQ4ZHLtOiEp+b8
	zAMtJQS7g/cUhtrHHDk9RJHq8tANQYplSvpqkq4ggHD2JYU4YO9Hsc7YzAJ/z/Q0
	YO1K7T4udydIQc5/IFVVnmZnKTDK4CEERvYvxVQPgmsXoOsflMkFfF8hyGrxnRmd
	iNPBOA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krtcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:27 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so6145928c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259766; x=1797864566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=dXOTVfvdDVeE6b5iEn6CGAD9mvJ+LhVGeFBYz/6fSeV5ZAvaIXI5+/yVseg3w+6X9i
         jnYSYaacTZCrsKnkkuxrGoxwuBJXCSfAbo1yVj90RynmauWDFqL/FknyOBdRqVuQoDVL
         7ET7sRwnh+gZq5MDMjS1tlzGHYF5VbcM8TAThFxaWruKiPuNB2ujPrwne1qdbYwjR3cp
         6zO0uyL0qh8C48Oj7Sj5+y7VnMfBHkoeFXDU9Erw2uNx3oBvFXPz4I9g69ZMvXF4mU5T
         cN2dbYpc/G8dxPqSEVb/qsyrS9KPJLjSmgQg6qDAg55VlnhriZIG4vs5wl+7WIITJcBJ
         avyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259766; x=1797864566;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=LKqQJbYl/bnTiOZnWQXYEiI+xIRSafqLS09+kCMM2mAiPgQU8ycYWmH56MFF65FCg/
         kpge6c8PVtjJ9cWP+xxW7pYI3Ta95oNtUV3riMC7s+X4zShmMsISAkXg82nsidvLQHLQ
         xXntRw5pj8eaaIWmGUU6WoZ3bMZy5Pr87InIpNn5CQxjZ08gDCHDniqNg/Bf+XU5wE50
         10fNmk5EWDpfUnzclmHRiykwkJX+phT91bniyc02OizdsYkcd3Ae487J4AeuG84C6QD+
         89kYlMPP5ii99hUYXXBJWHppKzGr5kfjXaYV5+hmapnEjALBirJ13Brjt8SHuBoqQBhO
         oKOA==
X-Forwarded-Encrypted: i=1; AL+hErGaQ+VuwOmuH7hhBZbJ3EdF/Wfq7fgCg/OpnZ2k9ZYN+CnVC3w7aYD0yNUzgA/eDzYIygwaBdXyFyAgmpBk0A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/s7eBLcaJshgfh1laaJEdC6hnEahJnbkL17DrdWfThEYDxNYjt
	l6y5F7MAVglp5yKkY1mnYyIxxN+mtohk6NPMw3/iWUBVky4dzs/aFbj5SdlDg5cucWVmYr3NuJ2
	uHh77wCTjJ2uozFla9TKplyy5VYyNRmYs5nDv1ZriTPNCjI1KHsOH6+EIuRDp9KR3GPBEbg==
X-Gm-Gg: AZFdTZfoelYztkkRYoBJngD6yKSMfhLErC2gVYRKuR7Hzn3b583w5tNNTcI0L0hj0Hw
	3gD2mLLDZgppHYk7OrDeXftY9KXuYEzn1CTzIdLkpDsSd+wbVKx/wgQG7kfVruO9Elpd+Zq7CWK
	TEJiqxsMN6nVkCo03COJIz5/hmBOXnjXB6v5krEdV6eF7ezNeVBPaLSb2glgdAKn2EK0Hao4e67
	Kc7Y4Qc9BsUkCjIpGvacKw88+e4yXdFyw7Fdui0MdZudGUkB4YfZ1D3tqEkOEG1B0wJPwUxh4bJ
	pFRROGFznDus8BVET5btYeYv2Jbrwqum5DQxafzqcVv9xcrcNNfqNWiZQeW/6omqXPO0wFr9jGk
	UOVKIHyWoJviJmSvnjCfbCA4PiEoDk2gW+/JY+hlMZwhjiW3b2ipat2MUWUjLiW3aNcmdw5onFI
	1pwkFBwGc9AyE4suOVXIRdG7r13aa6/wKKpbS8/w==
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640214c88.21.1797259766169;
        Mon, 14 Dec 2026 06:49:26 -0800 (PST)
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640183c88.21.1797259765508;
        Mon, 14 Dec 2026 06:49:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:24 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Vitor Soares <ivitro@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
Message-Id: <179725976356.517218.2068397706152894208.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:23 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXwpIQj8t+qaK8
 vL9CAt26cvdp/66t88oCGEMih57r5mWaK+tyQhR0gZ3lOS7XdoY87/ekU40ONXj1Bm8A0qsW8Mp
 lcv+/KGmhhn+VEVXXsAnrJxWxch+2Duo3cW3U+K+IgXo6O1400VdoM/FllnlAe2gUgSQdyHaZEc
 DT2tLj2LEg1ERIbWElkiNhK3RlzmqeGnORbFuRj7rsLnTQV5E82xIkQ3Je3FLHKNzmOPtn4ly4V
 YQ9RaE6p7XRGppRz7GJ4YXK6hLYEjXpxtdPaHW4rRNj2YE48H/FyR87maNX4MGoPwLqlsGoXzQE
 MMntNKNzXdXyJQHOMj/qF4EYG1+y7kMfuarwygFfo+hCRmyvotN3dCliX0AzcaB5yi6h66nJd9g
 GOaTqOpxbgB+9zRpsb40BlbP5nIpTQyKPKoemxqymQfhBWhcRIc0Y+H+KyAqs0AlHKPItVtMRuq
 KTUl6uvt5N0fXqmx1hQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2001f7 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=QzkqsynPb1MxUPNJpdAA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: z59i8vvSSNolugWjsKsZufZvals7ZWtx
X-Proofpoint-ORIG-GUID: z59i8vvSSNolugWjsKsZufZvals7ZWtx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXyA2Ov1FWVI4/
 tdOgIkIS4r9xnIV/Lvn/wBek6hONZbkCAs+C3fAiwFKJA3lNI2IzRfRZDTZ9/JEcYR7aql+2ul0
 YqfD2aRZwJefa469fQIIsRnri5VkXk8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Thu, 26 Nov 2026 17:53:23 +0000, Vitor Soares wrote:
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: report TX status for broadcast and multicast frames
      commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

