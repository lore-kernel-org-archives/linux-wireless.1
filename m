Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343990;
	b=Tv+vJabSbKO/7r6y9DAdfFrv8cNWVd3I9xJi6m0lxIlW9wMgSMJC7x6B0rfardZpA7jr
	 VcMYcQzhZWG0cRt4O8d+ABKaftnQn1qHxKl8oMRL2sB7WmNH7fQ8uiwEm359f8BRfHn/z
	 57Mj62Hoc5YdyyL6jhVjm+34zoPJWCk6JZiYOf5VSEY8F9mvDKZ1NmGklBuYJBY5cNQ5z
	 S2siaEvQ22JhlHDrP1Pcvv1JKkPlHwK/6fQjwxiHfuwxMsbYuRFSRVIau1EAWih7/Kq8o
	 ZMRtqJBNnIX+bVUfHBxsl2HYb8iw5jxEBpacebgnS3w7GeE3Jk5l5y9IZoFfs10TJMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
	b=W1WqCjT3vl+Hd6Od5+c5M9I92pck7+rHbDsk4EX8PSfRFddc6WzQpElX2Kp8LP9oOg3N
	 djdqlo5h7XRvAZAYz+ERFoJjUglFh9MdI04pH9lGOOEiiRriHsJaM5+PwENBKxexxBj8m
	 yLo4XLJEYlv02BW2RVS6inSbvCwlsHoC2opmEmBx2iGw7ULxV/U0ER9BsFpsRMqjR6Oan
	 rD1TYCTt8yBXsGGrLCX4JDv1/afFUXEGKukJwJrd/nTaFkc1T+95MiUxnjHL0fIFBa9/L
	 0IIVnf95XJTCsQqy2ANe3XHXn/qyS25rrTtKwDwQiAUcyOS6isehlOo/AmOGlz2GtfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iackbfgt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JK898ELh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A812606A32F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A812606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iackbfgt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JK898ELh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WLH351446
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=; b=iackbfgtjDQNxyOG
	Y/7h2SWX/5zMbtHq/rYReewwTOrP/FG9j+fpbbKdVJOY0Cl5lJq/vW93BE4lEtvO
	RZL+BMw60AFggNewg4DlmI/lrCouxIPpL4ejJ0BczMASEKiue3mrxjPV8qdE6jYo
	c+fdZhSisvd7UoA7WPLjw2q+svpPXycaM7EYQBGSDn4rnICBipENFq8ezZQWjOV+
	wyjAuiSxmDc4bYGCcxAwgxYPpXkilVqgvVR3WTC15iwtCyZIa9xhKMcOMq22657x
	Es/0Yos0/y+FeNooMnT9Fk9+oUYuj36EHzye1GimzUd58c3aMoVbncFn5QovXf8H
	6sahgQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gurqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:13:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so180052485a.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343987; cv=none;
        d=google.com; s=arc-20260327;
        b=bc37viG/hKvU8O3OaeiZeqNpnc26qehQgTk4yaO0beBx//GoLIX3lyM1D9I7au1/EX
         lbgCuhzYXWx5Zq4cX5LAi/3I1rImwR1mPob/mbJSfj3nivLNielyxVoBjuBgKdhRbnqc
         xcK9GKPMTrEf1whd+8sxLFrhtU9CQ8+tIQhQHftNu5laaj3X3NdbQRNIKjoMFwf9twlL
         9jiIltiiDZRx3UDW4ZfLFBU3iniBffh84KpjZTcJIINhDbz4XLYVxZIenWzUzUPXtbBx
         Obm43FEKqtwHALIa4rbT2BzHybBAkgfft8jfi69+dJfQCZEyoM9DnyVTmG+Gv7pWyAo/
         ZaLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        fh=Tw37lg1FTEhrIsDIV2GB++5NnQS95FBHSDkaaNt8Ocg=;
        b=cfaSsS+7U018j2JmcmBeDsFm+LWxvhJb29FFTmOBdQF0KNONJowIUi5grglctGJWmG
         zgvHVmLcKD1Obl1szB3VFzT56runefVK92MtIxVUEck17l9mFkTxNU3ry2dy8ppo7Iuj
         ATbQxXPKaB52rdqKwfbQU1dY3HWu1aQv3IuzS1g7/iSjQHwGMuN+a8/JkPm36PoyxVrd
         LAWK4HQmTBwe8nv39tw+wEPHLs0vuhoFVd6A+ygmWYoKqKADNRQR+tznfs5qiHxQz4NA
         mS/XuIBV5tMiPc+gppnWcbhhj8FD8XK1BL89Ncoi610ucFv66zxoIohRQS283bhet6K3
         fb1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343987; x=1797948787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=JK898ELhMzqEqMF41zOVlVDil0zp4idlMUvNVVEZEjf5rOvH9MkHmEE3P2TDRpQhQ9
         fWjIN8Mobouzxha//GaH7ibBTvp0aB8O+xHZo5MTdYK44Q43wQxrGkiopBrnR+jn2Ffb
         wm1RuCUmqrqXWK0FMiHpMPBoxss6iN+j7i0X2o87fXixgiinwlr3N+GkBFinWyF+d2yy
         y5qfslTy/yP0MxDIgM6DxfnjPn1E90xBAdRPdKY+qXb+KnsnBqLfIP83mRzBJUoNx/WK
         kBg6c+PK14JVLn8rWZcMmeO+sCt3mYiae6+LE6fGQCtLAgh/ueoOII2cFWc3l3F+kZZz
         g/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343987; x=1797948787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=CixsyD+BGwbpmqOXETK2knMNjFKkm4bCHlRMXXILOvaq+x6LTFit6MHQQj2rc2cmve
         si/YlizmsOWG4933M8Fos6Jtm+x0TdKualTYXFvkMwY4fqtcF/hLWhGs3BPXSlWd0kyP
         zh5mZq4nZuvoTvLssGHJrYloxBJhn94FA0TED6se73Yp9wIY2skZWICrb1NfyWIK3FwX
         AETYPRSsRYZriSLVtc25iN05x6IBhWzWdcdSlTJ2NbK7R5loLldeNRqQGlN5fVreFOn+
         ZwGqb/ta7KSjbHwUH9zTHTlZJXXbRRmNWJMgUMHPxiFyQDgQalmAWZljIDZKVv0pFXeW
         wekw==
X-Forwarded-Encrypted: i=1; AL+hErFQnKmuKGmU5Lx2Ta645ka/nplR3SPpRc/4MzXoFJWy2DZYrxjXsk5TzsgpuJapny3TOUOJ1c8LZSer8Q4w0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEU1Y8O0cTOH3xaRKc9JvHEjL0/SQ+mm8avyXpd2Tkmq/CtvdWW
	d6wRdsn1OnblUPcSu1pSBicbZt6Kzjv0uQtAMo+UFL1VlCLtCkpNHBJUqNMKfFD+EvKKehKmkKH
	9rTdxd/DJhBY6ey1GFbhyPgV2PYkzfj35ESlIAWaZSRq3QXD03pTF0iWP1Pg2vrfaPNkDYdzabw
	INUBM+Df9ksjEITgwHTTJin7GXNufkmQtvq//tUZUUvSTlE0euwKwu9fg=
X-Gm-Gg: AZFdTZf1V5h9WKgwdSy0OTjdYQL5cRI2y+Q0FLiacW/auct2UmtEdHaI+KLtcJ6OEGu
	sajWEKawGwXcwyRXlcNUm2kO1A7MLev+uXss2eMRCzKdRqyw5lUi7YU6VIZhS8r/xna5DaD/tze
	Wd6+yVv1jfnNmGjg12SxcYLUOdvt83ICiatuUox8wVW1APyaBD4vkhzSq+lLjsIaE3/9HdCnWZK
	MzChcHOENTfJ2TySvs3iIdplg8KfcZzs1EVDyXZPa3BZfWYP2DIpNrLM55d0LD3O9+v4/p2APrz
	zSNXbAHTSMmCIl4EU5TEVUWj0ukOOpJOuU5WGMI=
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id af79cd13be357-94ca1941069mr869411185a.23.1797343987282;
        Tue, 15 Dec 2026 06:13:07 -0800 (PST)
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id
 af79cd13be357-94ca1941069mr869403185a.23.1797343986640; Tue, 15 Dec 2026
 06:13:06 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-2-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-2-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:12:55 +0100
X-Gm-Features: Aa3M54pCBZYe9lOuJcE-eKWUZseOKOvq2soXw1v7RKz8KG5PbopuQ_8r3VolOdA
Message-ID: <CAFEp6-24gwDEDZCNvkyZ62d7L1i96Va8hcTQjREby7wGkVEbmw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] wifi: ath10k: add WoW wake reasons 28 to 38
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXwLtFU9UxWkSi
 GhhgVA/KOrHdZAXI3RDkBQ7F4QQJZwppHeDU0zH4+NztM7VBqmPa7DhG70mMfqsw04hKlwppA+Z
 Vhw7z3+cufgzYSskrAZHLsh25WvgKa4=
X-Proofpoint-ORIG-GUID: mU9r6DnG7zFErgVgwyfSTDEgI8aHCQfc
X-Proofpoint-GUID: mU9r6DnG7zFErgVgwyfSTDEgI8aHCQfc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXzaIfsw4OUyuR
 y30yLP585JZQTegDhYvOdeLGqiKVFhVlIv+PgzBapM4VUTsy9aYJt5tzPWNF2SYrgD+yJ85RZW6
 gLHQ5J6o48kDGT9T1gNvxObYvXAzFiSXym+1ySapcr7DE5f4K2B4eHZJHuKWqAgSaqvhY7T8tNY
 Sao0fOrppMb7e1Ff9adFF3LsJ2vLk1Yc8Ckbpm4+8e81axXqDE5d7Lvyux1CE79dtychn0m3DiP
 CPmYvrtyJrZv3LdQyRDdTUxKo+2mRgSpLsNxvGkkLGmyz3NEQMXfu1zkx1t4io+39R+DhBXlIx5
 Y8qbMRnR2SNGAhVQFI9sf8uFlk8VBXv9suLrEARFTemZz1cXmAzJWhvcEw+VQESh9p6vbEWGAIs
 9RJL98sfKxZ2k3VCfBCG5+ObnbEvqrjpqXtkXITcWymLdrdpHUmWo5oSfOaUCvxj00AtAGk01oW
 coauCD+PZVcGBksllpg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b214af4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=ICYLl7Pk4l7hwN0V23EA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k's WoW wake reason enum stops at 27,
> WOW_REASON_CLIENT_KICKOUT_EVENT. WCN3990 firmware also reports higher
> reasons, for example 38 (WOW_REASON_ACTION_FRAME_RECV in Qualcomm's
> fw-api), and the debug log then shows "wow wakeup host reason (null)".
>
> Add reasons 28 to 38 with their fw-api names, and also print the
> reason number, so a reason without a name is still visible.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/wmi.c |  4 ++--
>  drivers/net/wireless/ath/ath10k/wmi.h | 22 ++++++++++++++++++++++
>  2 files changed, 24 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index e57588c19c80..eca6bb189577 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4673,8 +4673,8 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k=
 *ar, struct sk_buff *skb)
>                 return;
>         }
>
> -       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %s\n",
> -                  wow_reason(ev.wake_reason));
> +       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
> +                  ev.wake_reason, wow_reason(ev.wake_reason));
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless=
/ath/ath10k/wmi.h
> index 7f50a1de6b97..b59ec3728f13 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.h
> +++ b/drivers/net/wireless/ath/ath10k/wmi.h
> @@ -7060,6 +7060,17 @@ enum wmi_wow_wake_reason {
>         WOW_REASON_DFS_PHYERR_RADADR_EVENT,
>         WOW_REASON_BEACON_RECV,
>         WOW_REASON_CLIENT_KICKOUT_EVENT,
> +       WOW_REASON_NAN_EVENT,
> +       WOW_REASON_EXTSCAN,
> +       WOW_REASON_RSSI_BREACH_EVENT,
> +       WOW_REASON_IOAC_REV_KA_FAIL_EVENT,
> +       WOW_REASON_IOAC_SOCK_EVENT,
> +       WOW_REASON_NLO_SCAN_COMPLETE,
> +       WOW_REASON_PACKET_FILTER_MATCH,
> +       WOW_REASON_ASSOC_RES_RECV,
> +       WOW_REASON_REASSOC_REQ_RECV,
> +       WOW_REASON_REASSOC_RES_RECV,
> +       WOW_REASON_ACTION_FRAME_RECV,
>         WOW_REASON_DEBUG_TEST =3D 0xFF,
>  };
>
> @@ -7095,6 +7106,17 @@ static inline const char *wow_reason(enum wmi_wow_=
wake_reason reason)
>         C2S(WOW_REASON_DFS_PHYERR_RADADR_EVENT);
>         C2S(WOW_REASON_BEACON_RECV);
>         C2S(WOW_REASON_CLIENT_KICKOUT_EVENT);
> +       C2S(WOW_REASON_NAN_EVENT);
> +       C2S(WOW_REASON_EXTSCAN);
> +       C2S(WOW_REASON_RSSI_BREACH_EVENT);
> +       C2S(WOW_REASON_IOAC_REV_KA_FAIL_EVENT);
> +       C2S(WOW_REASON_IOAC_SOCK_EVENT);
> +       C2S(WOW_REASON_NLO_SCAN_COMPLETE);
> +       C2S(WOW_REASON_PACKET_FILTER_MATCH);
> +       C2S(WOW_REASON_ASSOC_RES_RECV);
> +       C2S(WOW_REASON_REASSOC_REQ_RECV);
> +       C2S(WOW_REASON_REASSOC_RES_RECV);
> +       C2S(WOW_REASON_ACTION_FRAME_RECV);
>         C2S(WOW_REASON_DEBUG_TEST);
>         default:
>                 return NULL;
> --
> 2.43.0
>
