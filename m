Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044653;
	b=CojOcKih1t3mJ/jr/cB1e3PEYcdkZYx6FjPV/kBJsX4P4MoGlGwGcXTwwY/06rkCnS5O
	 ft2SgtQ5REv10vA9HCDPGh6qI11V/Ug7NQAKh8C7Q0flJqxWlqf/Hp1lXop6cT6X1MG03
	 tqk53TNT/9oxnHmLiuK6wVsirDrnqmjhr822yWZSB37nQ0FVVh5Vk3vHMndZvG+R0vzSu
	 0Vv7uXAacRDULH1Rk8dJz97emHShu29Y0Jr23MKsGmfg8FBlCkrYJvVKQ6qpRD3q0db4W
	 fb/XixsxOC+o6CQtTbMgQ9pMVEY6dAZSSro2h8AycBKagLXpEYMXBL4Tcmi1OJRGJvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
	b=qAhcLKY9ITDVEjuN6Ua5VupeeQHAv3RZjm8opR7g4uT+Pq5w/umoGxBOyd5khhitdt4/
	 emKWDDKm5iSO7uZxkAxwKv9cPrz/Ol9i5lu4HFkkYXlYYG2quFrO+Evnz0DdeTEsu5Bin
	 xxyBoGJ1BUDta1aiaQl9t1ocDRGFwqqpWAdF+BGhbgCcF1h78SGvN6OpaEWlndpb47SIc
	 Rovq5eBwDS78LWQ4yef+YD99Go1p9qVir728P55A+c1v9piWYx1SDwY91DWIaPQUmJSAC
	 +AcXJwhgxJ3Qk3BidJA/6MOKh9/vyQmYB8nXeyehVM8ShGucRmKRX7yciQ1feUFRNlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfKS5nrC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TRUfTP0Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AB8606A336
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AB8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfKS5nrC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TRUfTP0Z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD89We2348433
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:17:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=; b=nfKS5nrCxYcqGutp
	xeAW5il1IuuokrKA3uGY1CDM8aTn/Z4lVV7uUuprl/0nJFDPAnBrR4SgqhXnZoCO
	BvsRiSAMmb46cjatdWhRsaM1iiky/uTsOmoux75F7rBdlrm/nY0gHYNY7NvcPD3b
	tmRJvBbHrRMRIF4Yu409xTUYDCSuuTPGyVPgOxGFSeXRg7J4zh/hMaJWDvijFCu/
	KFzehvA3EFQa0SWAxyadBFiUFIFVqWLNaLWOx+4wfTC1ZRnaiiV4rusSDocMb+rD
	FX0WjgAUwgHjt9mVRCK4zVEcLnrjj/rm5DiMZaZFGJcrwKFST6ueECPLuN1aORIv
	8qwC7Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gpht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:17:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1781900285a.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:17:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796044651; cv=none;
        d=google.com; s=arc-20260327;
        b=H1EtKD8vKCVFOt8HtbRsmwhlJulB4vI39s9D7cJ63v8HA5pw2qZrl1ZAUk3oItqYvG
         P20LVVXS5hkIMyY4yfTH+04iPvg3IuGuoUqE9gXAjjZhSf3CSUUzBAz+Rp+8nqpiClJL
         AKEFZrgzRnLvc36AdeUhxe9m3fa/xqY0MMfTDwGBfGgYxPrjaS2CpxL03vpC5Fd+4aNn
         ejmvIq5w539lyEJaiV3ZFUDfyQZOI6ZYdtTJpfj85/2lB/6pso4xdLgtOS9kJSNO1gdC
         X8NRGvAkwE0J8lws7Tlmk6Iu0hCIWIg1NVZ9V5vuHIVpg0v3O3LeBYtQz6ngtCeSWc8S
         aGhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        fh=x7OD4WkBebP7iqKajSOy/YyI0cWbWT8gW+izift0l3k=;
        b=CD1lBdgHBSxe9y0Pc3eEQxhKyri/+s34ytw0Z6MxLRkrrU+X5CZbBq2LSyskj4tsvW
         NmjWD5YT0sGQam5BS7OLMHDyKkbhxhmZ9+ogw4nCJ0iP8py7Gdk6K1C9gLUb1YqGrkZw
         S16sNlqagH00XShRd3ktAJb34d32U1EwtYr0udPwwuYQNInRqRZW52F7GH4ToN8erLsH
         lJm3RIxzW8Fs6+zVcQyB7j7dK/uahjMzsBKwJmoj9EhikjPnwRvEL7FL40SY39blojX1
         syvC9MAWoLW2R4TuKg0Fb5Da4WrV2ljXdw9ozOTK23S+Rbg2eW6q9zSJGnaOsD0lLYH9
         mikg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044651; x=1796649451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        b=TRUfTP0ZQxQLtBGkPm3t+ZK84qkvHMOE7q9U/WsLvDBjtr+w+oB1mLfvt509Wa8mZs
         NV7dW+NBXKq63TMq2NXrljI6eHeBdHzwR7rNNLMvTZgi1Gy0CNBfEUYthVcusSYNUKOC
         /reMSViqPC0Ze3k2y1FYTyvGz2qI+bQR4aBWg1OsCQtbQYe+xYwVNUWqYbRtmjFYAeWH
         6fAykjgg0WiMcKEFEfkZ+ELkAGFlvMqDDvwD0/HRTcLyR2D7Ztyxtz/N242BvJ6JVq2+
         N1B+hzaxyMbSO07YhHo4Cgm486dvE6VFxQGXtbzhOWTQBwBVXDj/ZdBMIDmIK9sQ59Vx
         VjDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044651; x=1796649451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        b=awGrwg8F/p9CqCSwWnuMdUPv4szJ6EiySPxfb/l54hYnwaCsieDHpG0ds1Zi9Rh+tw
         /LRIRUlX0CUfriI+G0wwbc7ZeVmqMFJ0xqokRUPIn5KixUsj8o7gyGZPN/EBgZoYM/m+
         NddEZicMJbOesuI11siRoBWRV9Xc7Ncy7hpIn9wuDFMgpCQnsVQBn5xJ2UWRNLJ/UHji
         6QG4XbqfeJeOoPsWmjdphKR5G5cRhjRnZ2A97DNijkG8GNw80xCPXLTPNT3FxC5XIFzL
         GPeuyJ6H0d4NiaeAqnenPhnetX+BnhMSAsOX/rWbTN6L0TgVYeSDiWA1H08Hw4nKVNCB
         jOkw==
X-Forwarded-Encrypted: i=1; AL+hErEDL9c0+07XIksa14ALGjpaEx5ahkwya9St8D02oe5lhtmmVex2iQv3sd05uvvlMsF92/RbqQI3S05BGqfuKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ErNTavKqAErsMgYzoZU2XoChF/WWtGaFPDPbmorx5AYJVwPN8
	mISUisGdU1MYm1S9eF+rgHtECZW80tYziIZKlfUNsYDGCXu8+QKA/If4YfMYqriWJrLDs3BdvnQ
	dB/FBatPiGlXxAXLwLpd44oSDa4H0E1l2IQ8J0a13DS9DD+i+Y+twVf4CC6ySgp8EmrMZ4zsUUF
	DUE6RmmdrDoinEneo+TKnj8nuSG8MgtzA9IyE84gozdyTc7i/FR045KHQ=
X-Gm-Gg: AZFdTZfzcpc+aT7t7tz8/Xx0pyYNe49C2dvFUZlYH9onvNZ1kUGbpx9kVdC4cHcgqUB
	RFyAMZLevU8GJ9h35zU4dL44248XCXCTyzwASftVrrAG2pRAPy8Eu9gP4niM/2Waa1TH1oJcCMd
	t+M9X73irwPt/oGIk7faPwXX3kqTYtT3sPdQcMXyfB6vvYjm0Lfby2GXDe4e5DfhgPX2bs40Bus
	g72exuH4zyW8ac+5j9YXXEFU2dazV9R0HsK2n2biE4lTcuvGegYcunldH52Y+niNBIB1ock5EO0
X-Received: by 2002:a05:620a:3188:b0:93f:2ab9:729e with SMTP id af79cd13be357-949ba9c6ceamr6228031985a.21.1796044650962;
        Mon, 30 Nov 2026 05:17:30 -0800 (PST)
X-Received: by 2002:a05:620a:3188:b0:93f:2ab9:729e with SMTP id
 af79cd13be357-949ba9c6ceamr6228026285a.21.1796044650417; Mon, 30 Nov 2026
 05:17:30 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:17:19 +0100
X-Gm-Features: Aa3M54o_WMhwtOHTNSUhZbqIBMXL787PezSGS4MfdH2whoq2N8dWISf9sAtSV9I
Message-ID: <CAFEp6-300iBgFAuwbaxBw54TUJYEBcRJCEsFxCHJL5xGCPHgAQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
To: orelmz@gmail.com
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, "Claude Opus 5.5" <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfX3KOxWPt3Kpcc
 FrD1uLrCKdfwWW7SebHVnKpFGrwmJEtrl9vkkyD/DHNF81pf1j7JaRB8qBebI1od5jBZbyGcJFf
 TtegwJGxyEluTPnBZ5RH3X47QEuMyo0=
X-Proofpoint-ORIG-GUID: jSVgjeyRnFYdgM6MVmp17dj2kHTMKxIK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfX3l82dXHRu/nY
 kjsIPw0Qx3frZ+VvpzFSeUmcwMhc2ejOjb+ZRTUSMR0CRl0ii7BqvFOtlEOD08XBL0J9U9zgV7l
 1fLx6PhM6/CNPyao0T3Rmb5OdBmwmqVEXvEntzBRtCsRCpiiw/RGBU2HiXMbHIzmpmkKmI+fdiJ
 uFwEpITJb9raIqSvC/ZBprI9tydpKlnSujXRPxJ0E0mUXFVLJpWS3Djrizq0rj5EW2bFdfcMGOa
 8O3Y8WKC+3E8GBHnYuaTiVvmKCEEpmm6wRhfcp1pfe4QXsFT2LtsuOdBP2ARlHOWRFygHWLibQA
 MqCozREaHovf5twLD8REZs8gTJFBHzuiZcPkrdVdpry1BgSK28p74Lmw0+bAZM44Iun4bDk77kD
 /G73pi7FIvKxEoaSV0bkY8tqrv9u2xhM0OcdrGSIdyLXLBNxKpzPwid+P4nwhe49j7yiq+dGRBW
 2bdzQFJfFe76FNla/Gw==
X-Proofpoint-GUID: jSVgjeyRnFYdgM6MVmp17dj2kHTMKxIK
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d776b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6gl_cCoBAAAA:8
 a=EUspDBNiAAAA:8 a=GllRVeD-5v2iYusv2HoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Bor9z-CvbNo2M6AZn8_k:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300052

On Sat, Nov 28, 2026 at 9:30=E2=80=AFPM Orel Fichman via B4 Relay
<devnull+orelmz.gmail.com@kernel.org> wrote:
>
> From: Orel Fichman <orelmz@gmail.com>
>
> On WCN3990 with firmware WLAN.HL.1.0.1 (SDM630, Nokia 6.1), every
> disconnect crashes the WLAN firmware, which takes the modem down with
> it:
>
>   qcom-q6v5-mss 4080000.remoteproc: fatal error received: err_qdi.c:459:E=
X:wlan_process:1:WLAN RT:3082:PC=3Db00c9af4
>
> ath10k_bss_disassoc() resets the TXBF vdev param after
> ath10k_wmi_vdev_down(), and this firmware does not cope with TXBF being
> changed on a vdev that is down. Reset it first and only then bring the
> vdev down. A failed reset no longer skips the rest of the teardown.
>
> The crash was tracked down and the fix written with the help of Claude,
> an AI assistant, in an interactive debugging session on the device.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.1.0.1.c2-00717-QCAHLSWMTPLZ-1
>
> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Orel Fichman <orelmz@gmail.com>

This looks reasonable to me:

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Tested by disconnecting/reconnecting and toggling the radio repeatedly:
> the firmware crashed on every disconnect before this change and never
> after it.
> Only tested on WCN3990; on other chips this just moves an existing vdev p=
aram update ahead of vdev down.
> ---
>  drivers/net/wireless/ath/ath10k/mac.c | 15 ++++++++-------
>  1 file changed, 8 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 8e604697d..fe9e7c20f 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -3198,6 +3198,14 @@ static void ath10k_bss_disassoc(struct ieee80211_h=
w *hw,
>         ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i disassoc bssid %pM\n"=
,
>                    arvif->vdev_id, arvif->bssid);
>
> +       /* Some firmware (e.g. WCN3990 WLAN.HL.1.0.1) crashes if TXBF is
> +        * changed on a vdev that is down, so reset it first.
> +        */
> +       ret =3D ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> +       if (ret)
> +               ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n"=
,
> +                           arvif->vdev_id, ret);
> +
>         ret =3D ath10k_wmi_vdev_down(ar, arvif->vdev_id);
>         if (ret)
>                 ath10k_warn(ar, "failed to down vdev %i: %d\n",
> @@ -3205,13 +3213,6 @@ static void ath10k_bss_disassoc(struct ieee80211_h=
w *hw,
>
>         arvif->def_wep_key_idx =3D -1;
>
> -       ret =3D ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> -       if (ret) {
> -               ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n"=
,
> -                           arvif->vdev_id, ret);
> -               return;
> -       }
> -
>         arvif->is_up =3D false;
>
>         ath10k_mac_txpower_recalc(ar);
>
> ---
> base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
> change-id: 20261128-ath10k-txbf-disassoc-e2dd51ea42cd
>
> Best regards,
> --
> Orel Fichman <orelmz@gmail.com>
>
>
