Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114902;
	b=2AMilhhlGM1xXdt4i9ePOWpX6mUVipd5HsG+7Dw36KEZTNl5ciPQQHT0AzHazn0iGhqA
	 HDSafy3A/NUuS9Yxp7Thulmp5bPfOHSZd5clQhi2imvuQyhRTFP0j/G2Of0YbzpWsdipW
	 HqsCG1bGWhA5wUdX/8VlY0dtQRmZM3wHsUcdxz90RLT5IZ3eLlNSSQeRqsO6HUhT2nReG
	 lWuyfvd/QWPva8lWQH/H+H7kh8fjcai3iIhdUVHwJkGpixVzg6sa2hhyPfy4jTBL0V+lL
	 Sw6eX6KHumQoHPVTYiQcmCpdx27bmcjYLQk9tkBk7H6SA+Gu2uyrVfjFxnqkUI00wsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
	b=YaIBlHxWtPbNvRJeL9ykDQv8KWjOfsEdCNLB/UabE//LIqbMLL0JdSqnwvrR7lr7Ofu4
	 4/LGwDFOxYBpOAaiYiA9fTDQz1DRpq7N3/8ZlphHxc3EZBzvwgb1JZc7zD7rK/YlSpeTp
	 3CHxm19P2Rlv9TshdVdoX5TgQ6iwyC6J1qcFIq0KxxkUXeCUx/btqWIgfwuAPFSTxGjph
	 IwQ/hgB8+V26FYDpcGohh7qVUmBK7DCRXJxdin7T4GfY/V9W27SyM6kdpIVNo8qOajPCg
	 xf4WDBHdMcYaEW3C4Yb6op0XqfM/4x5nXg0+4mbw6TTfT07zovNPa8QXlS7MEkMBndA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d3owaqYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SKPQODm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1AC606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d3owaqYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKPQODm/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14tnEh742294
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 08:48:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=; b=d3owaqYgl6ao4RQa
	Hqhf/SSF4Wd8nlBfUiRMBBmo5ZtNb/mmDukj9SinJZPuNZwEyvYBHxV7r0T76Ei9
	SrcOA7MjPuY5piZF1lRnGUoGf+ue4AeQqs+eYUKiS7/PkL4+atHkIbHzaZWON2xH
	q83r5cXOMohovYYVD7HWZQlK9Wp0b85/cneQwXy8fe14g8G4X2s7Z1NhmiL7HQ5u
	MqlO5UvemHyW2/+k5CCZ1LZhWtxDRbavgxgF+GONY4Iu+uygIsDsGnR/hRrhfDKH
	oceUHfACuXaWtqZWTZfcjijcAjyZ3O0W4Mhl5PxeJzVo3AWatX9vPhZy7CzStyPx
	FZbu0Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rvvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 08:48:20 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92114c39cadso208504266d6.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114900; cv=none;
        d=google.com; s=arc-20260327;
        b=RKIwl+uRDhOMy4Ca8oggcn8K2j9Y4YYvqk3zjmoe7IvWBGEODlWK3s51zrIyve21HE
         8jtsVUr+kyE/cG4Mueh8+LVtYnpypurbOxTo1pg/R4aztOaKli57F6C7XVyzbbK5z0iz
         cjzQic0Zaqa1SVqsMnDciZwzC0jucZtp3Y60gVUpluH0DFdpqgh9LzEamyFWOJEnaxUV
         5zVZWNzWEBUQ417VFal/VGrptfJs96NOUHEeEN2mBfKyLjIJ2JRfZGb45ar9k8dwSS/Y
         G23Ruzim5E91gIyyyZc10i2wcndnm90GVJkrOvcgOmQNq7emsmbLbAs3Y3x2cbcVNmC3
         fEZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        fh=g+9MI5wCebvxZAt40fCgGn4tdAfw9TboeTaC6HgSMPU=;
        b=oePezk1stEl2MfQhX5colPAHlIBuYT3ysVCe6/TNpsQWRynXgb1FNHTyx38Zefyr2r
         Ji9AA1J6NInHbV61GBVreqWCPps2afR0mNkOHZhl3tRyV2ylDk/qZvI+KTl5M7g0l4Ut
         mrNGJ912yQgosREo6tU7usW5UX/1FopDEPvpvGo0snz0zyBFgNNRnmpAP2MfW/PjYYL7
         8dKNeGILcrlLy4DA23eUsEfa4S8YK/roOPeVRK1YcUdsWr5OxtBzcFVnCmgqJvy8jTnR
         1yOp1EXTDcYhRxbITUjHe5EEu0WNj8ya0gXqis/5Zo1OSP6+daoAQs2h1U5LmToVpJhW
         IoMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114900; x=1796719700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        b=SKPQODm/hK5X3gt4a0dEqyUY/sxVV0YWLgKJlokKYTSqEZUyIuTB/DTDrCvPoYnVj6
         Cry20WCl8bMDx90/bWRi0hgcER+t2hLXubouHUA8pxVsNCLqE71AZ+5NSCGzKWOmKxn7
         3ClNKPUdxsN/KuyqT8NmCMaMFoU1zGkqOBzueqRKt16t0czOoGoROnOUDyR8paMHXkdC
         0PjuyXlgHrX863CtKo48HeznKKxqZS6AVQd8rs9ENYmtM1SQTI9Sck5cOjmfNS7rhUS7
         GnibJ2QFHMvhfx2NHiq1IoJWVxFfUkZ6Ive2faIx/uhWKcQbbr+SaYHbHCbLCf+50Jsn
         2Enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114900; x=1796719700;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        b=j4PmhB67vRy8xhMaxWIhJPaO/16F2DJfDL+aF1g51JCm2YVn1FX6blknd4KAYdIZbH
         UlhEOpxCJ2/jqr3U3avtaCaTfN65VBcvw+iuAULcroi+hyikiNmKL4AdQAVin8XLSnww
         pT/e8+Sgi/z4mvAOuFvWDuDCe1Zjpsu1QVS4UtXjlF87k0ghTr1Sk0FCjIosi9St3Y/F
         DjmLyPb1SHgo2efITXyLOl/D3NiVrHEx+ddZQPe/5rGD8qUJYgh6FnUGd/u4+1kJHkiA
         dclOnNq8l9orImmy54s9P7H9K13odXu2K9E+KrPALKUkYaNcIDTl1dlxJFroEZU61ait
         HkdA==
X-Forwarded-Encrypted: i=1; AL+hErEv7jJrKyIRwJ+QpuZpdOSYw4IJQ0u9X8aMLWmC9Rz69aHwtKWUTVXjcYaAmjGTu5hq5+aJhMSb/T0n2N2XDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8lFCK/6cqjPkBAtBzcoGCWO6ndMcczdErk/FTnVXhc5QtREOOA
	wxzbSIBkUgifC5A/W6JZiV5XxEuoGMkGHYLahLTrdtwx+ZAP8MiQsIzAsfsIxiYKaf8Far51Ur2
	9pBOPQIsT64jk0e8aleUVuva0QfI4OW1Jdo060Q9aFxEVyCGvKJ/vnxC3yt5k582zHVJzBM4s16
	f7pm86pjMgea8CMA9Wg9o1qT+C2/WVbz/M1qjkfNV5G226
X-Gm-Gg: AZFdTZcOjsan4xV+lAakkWauSYaIY0y1rE40SiFEpcsupO6Vp0OUceoGPMbZw87F8yg
	UzgTmtBVA5R3FIrDS5BzmgN5zFMlYkIE97WnUa6NjitFiTGGkvAy6mCI7tIyf9861DUERP9QMsw
	JVPzTNXlIojqJV7O5ZJNqJcIZJYhJf0PDQ3ewAcVmV/02S9/DFntEOtn/c7NMBXepolhq4Lf1MV
	q5MDGH+2eHgvHffHo3Ld36EzbgXT0pBiQ5Py9nn/Qw2gOiDYcOwQMI3mtBUG10PsyVCjmnh+xBp
X-Received: by 2002:a05:620a:4724:b0:949:6ece:8af9 with SMTP id af79cd13be357-949ba9a0212mr6936317785a.34.1796114899781;
        Tue, 01 Dec 2026 00:48:19 -0800 (PST)
X-Received: by 2002:a05:620a:4724:b0:949:6ece:8af9 with SMTP id
 af79cd13be357-949ba9a0212mr6936314785a.34.1796114899326; Tue, 01 Dec 2026
 00:48:19 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com>
 <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com> <20261130225341.303658-1-vlwwwwww@gmail.com>
In-Reply-To: <20261130225341.303658-1-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:48:07 +0100
X-Gm-Features: Aa3M54rhVO283lwhcOXHkIxIyqeEpI3L_DngAYy-EXSwt06PN6WBYWas7luyxRQ
Message-ID: <CAFEp6-0iaupdXr6hiDEqTHfErkYfkfYV4-s_au-rRz7si9q9dw@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only
 on encrypted data frames
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX0jyGM2+lFgXI
 4CzImQOgpKftt44aIamIfaUvQ4dvpgBURzZvD+aXt+IvYLrtlxUJ8wpuus3zIaLcZCuIK4BCMkG
 7hHs/okLYwLeNNhN6lAEaxjOuXH0Qu5HY/lvZS7QcbblFQT2g3XiF3cwRcURcnecvjdUIww5Y/K
 HiHR4KsfEW/Bc4Z58DcQfx19gMlQ+K9wiwMar1UPIIhtFMv2gsMDo8r8po22hfgkIdrdHROAX9S
 mC2DlojCRwTCbnfP1F3W/oh58bu1nl6ojbjvHtRw0GCr1B/UF4Qe9cecZdYF2If6Ugi0BscXee4
 tDQBIaXSgkRW8pC/McOdqQnPiMeUD4yW8Cr4Jnz9NTXMVneOn+fFsnHYct+zVtD9t83Iao7p2em
 fCY5pmDxxpkeiVNfxJJneznLMwBVs2OTqTQsnROPjSPPGtMKmjhcaSacqs9U5iC95S9wrwLPbKa
 bTveZY2y1v3FXQpXpjA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e89d4 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=aVKMm3tELMWbN-zltkYA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX9bBx3iAvqI5p
 7FHtEnr68AJGFKYB8wkfkjXbL360fertFWSt5xFxbOHUIt76LyUct6PB+zh/XxHhKc93B3b47LE
 VMqm2GqwHkgEIG7+pJTwWvXKLzyGtDU=
X-Proofpoint-GUID: wXWeZksl5hZpRAcwFXLvOYrrFRHhYDO0
X-Proofpoint-ORIG-GUID: wXWeZksl5hZpRAcwFXLvOYrrFRHhYDO0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

Hi Vladimir,

On Mon, Nov 30, 2026 at 11:53=E2=80=AFPM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> Hi Loic,
>
> On Mon, Nov 30, 2026 at 09:59:58AM +0100, Loic Poulain wrote:
> > Does this cause any user-visible issues, such as connection problems?
> > Should we consider it for stable, with a Fixes tag.
>
> Without MFP (patch 3/3), it does not cause visible connection problems
> on standard WPA2-PSK/Open networks -- 4-way handshake EAPOL frames still
> pass through even when falsely marked RX_FLAG_DECRYPTED.
>
> However, it is a real security issue on current kernels: because
> RX_FLAG_DECRYPTED is always set, mac80211 skips the plaintext checks in
> ieee80211_drop_unencrypted() and ieee80211_drop_unencrypted_mgmt() even
> when a key is installed, so injected unencrypted data (or unprotected
> dual-action management) frames would not be dropped. Once MFP is enabled
> in patch 3/3, it also breaks software decryption of robust management
> frames.
>
> So yes, it seems worth backporting to stable with:
> Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN36=
80 hardware")
> Cc: stable@vger.kernel.org
>
> Would you prefer that I add those tags to patch 1/3 in v2 of this
> ath-next series, or send patch 1/3 separately targeting ath-current?

Adding the tags to 1/3 in v2 is fine.

Thanks,
Loic
