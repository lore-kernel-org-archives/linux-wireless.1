Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344422;
	b=bc8k2lsbkeq8XlTxvXAAkVt2+uYFLPpd5ycF2wZBiUgkXFLjuzejddpFH/xkoQgrzsnE
	 yrh+Kmo+9VBjtc6SvOquAozQ/Qgm5bHD2DvHWoUkIEOfQpN5X2zMy7+IlwYW1x0CxCqVi
	 aX4vo0DNMk9ts6qy/MMecDoP1t6efygNeshId98A2b/opePup4pQ3U4PJY5NH6LaWuHLJ
	 6iE+T7UGl18B7wbcsj+/7p68z/akl0UACRJ+DDRVSqBq/iTtJmPVCyNt3/5sblEbF3R8/
	 5YyadLZ62j2mqfRdIENKfKHRtSIFn+DoZAv+qZM63ZdH48ueO2TOOFVlQpRrhMt276Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
	b=em7RZFby44wUoIgJYHPG21v+DGfFaKPE8bSp7rWym2dGk8J96ToBWkzSUeR1EG2FFzUo
	 HU2ox9Pi6WNku5POltic+Nl2AdzqB4c8FKO8KHJMdm5L0SYF5cSNs2boniskPFYLa0jOo
	 /QgCBLpSH9fUcSQ9zQ9ryuwwbCIcWS6ocJiJXB09wRmzW1OYjUEwr11GI49oKra8xAhR/
	 osmbYmAiAL9+zoYmo2rOuUd3mj0bTeLXLplONO7m8z74R1su5UyM+e7WJjBVRsMduEy/a
	 JNHA3Pa2wnF3PdAIC7hMgoDWumUaPgXASi42C9uxQ2Kw/p/XrUNXQSI0eBdyngc6YDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJelh8bC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B358hy0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B95606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJelh8bC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B358hy0y
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1W77351429
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:20:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=; b=bJelh8bCO9qW0uxq
	jP2BMPFlNGZgcKhPKyK66ISzGAbVuDQc7e/i3aqbjfk3pjYOUiI2o/neOOfCRTCP
	Z+kIPMzNdvC+kMWugXt9DT0suTqVgF6x75YJa3OSLvn+V18fsmfXnJ4zQF0BTmZV
	ddChGcqxWCHFbbORgqIFzZMg26NzDKfsR43loBFTbDk5Ax0FOgObpQ4fRrvQCSUf
	0dJ30xhjddV+ZzijxrquDxiWp+esiCrqhYVsPxlKNg2hNbP97oAdWuJG1WeN1n/+
	x8esivOIfjmNLlpg9iNzcaNSC3QyMJgqoD2+u/bhMGWvNR7VnqYryIhp2743Y4Gk
	moIP/w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gusmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:20:21 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d6121736so19148466d6.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344420; cv=none;
        d=google.com; s=arc-20260327;
        b=JEkNAUKmptqZOk6Kt0qNR8/sNLsEDjwylTXZxDlIp8HVjy032ph4l0hDXiVwubtKaJ
         A3J6VfQjGBOAINdi0vheutbMDsE2AkZpSibP6Jc3y19DPBLOJ7N9fxdDCdZz3kTdQjdb
         oLSzusSDDLpEhrF0Q+LxFZpXE7gTiJ1unHkhqfVGIev63J74wHcFNAPN0XYn38bdIzY9
         8A9dcYHgOV9WpdRdaYt1e3kEBbCk6ttywWZJ6d9YnG+0lJvU2REtW6jsxYgTvpDAcdr1
         UVGa22WTykPqhzH0jWXaMTnm+gu7/+wepLJeGXh4VMlcd8q8xx9gssqCldC9JLPkR12r
         rrPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        fh=2ooncX9ryMwakuNXqkoJ1cNjs6KtLxgJeQPgimRY33U=;
        b=ViXS1Woi/h/C9tFKLguMUf6tSovHhFiALfoRBWDxwDzRx0FYD96pZ+KdX2tLCjFwbr
         NX43OWCnrENW59N12bgja1k0WrE76BnCV1SoZOUKRzkh3EZByXc/iKV4yzX7ePhnF1sU
         qeiBbokW/GXiS6pMwOT15itO3fkrxiw9IrobQcnQ9GDPVqJSt2rugM13VfNwcm/QBwHY
         YbJan0BMRFnxBuZTnA3/mmRDWIU13uSgd/sRSGtHFtGZIHU34BmuF09MsegpqJWnjmlq
         cwSeLM3F57GIuHCMjEpS7EYN80jh07UZz+HT3ytVm9hd9l+cXkMGfgzgeTxgof0NrFWL
         ki2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344420; x=1797949220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=B358hy0ygbnf+viIIi/cbLCQgwszQSawXtHschoGygaSIMeJi/BKc41vLUv+OP4AQ5
         yhFfmkYBWRkaU6DoYTeKpB57ZvQDo4c80Zm67azjeF7tkJcGhHGrSrhkQwC/dZMYUEGT
         k/oKOSu+H2RAXd/ehT2Led3OxthF2kgsEFKUJL1YOOqF+fVO9n12yHigoqUUtSTVFjwF
         UTgLGinonC2555SZL0YyLuPMlcvhBfyxY24hHRV5xEXSXz4nO665mWZTkERDxp/gtBZH
         ZnqjD/7WeLPVEqQLqV5awXjmm9iiLpuA4l8EB2wl7MsSZBVW9WdtGBmSxScO3md3R5i8
         RKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344420; x=1797949220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=tm9qZZMYFPsvxgKOytDi51w5m5QMj2tCXhth/CZZhFE5eprsCpuS/AMCfoxyzK3jEM
         JZwqrT+E+563s+3el0V2lAhDs48QOoZkX+Fse8srU97iHVDF338XCcIgUH7EPbDJxhkY
         HEDQCNwfIhKRteth06p7dwrNyq1x6tN6F4Rtq1eXSPsmZXjU0KPabcLVBbthRsjXlfX3
         RmWyMg121vhpQe46MWbOdHnqGh2X7RWo9ptVUA087lGFfZl3NFWmca3/WgnLUPbB0lOT
         co2eZ+iCpyjEgfVtmydd2HuWhe41DtrtrmA3iRCelndpPTyr2KPURzsh0XYOVVLOIXyE
         cqyQ==
X-Forwarded-Encrypted: i=1; AL+hErHwErg3vAFVBZ5uR1MDbrpZTVZvseEmlPMY7rwfw6gAnJxXKNxINBMOUZshXS2CWNFWc9tZYb4LbtAlMfVBDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoz4LQmIPKBDpklIcw1aDfOWYrxN3eZhA4hNBtc1lSe8SZS6pR
	SblJvzEOFv6Mt0yv0+/APz0q3YA6uVJwdEJSg8Hq4Hol+FNA3EXaCSTPCpAx8sYEh0W+Mcqq9+l
	Q+XHnj8XCIqD2BEykABWxGUgKYjf9CEc4KMedNHCM/u8iz6p59USX5bKQ/rzfULx+4b12fpduAf
	ASz1xjUf24wCskhf2cCPeIqlr36p5LRmSQEY2mjgCG/r0l
X-Gm-Gg: AZFdTZcphJigpUTjR690Wf6PeWIMWxSemmJfeEs/UnIDx3wUREpfubRHfSOpWbBdTRx
	1/sTLurHyHMinKro45A/QpT5rvPfCp+EC17Ij+WoyJqwSbJcyOgC/4HS+GaMPSdNWlVN+8gC5qg
	4qGHztVoDB36d+NrxR0bTY8xFp97G+N9R0LiitaMBKv400V0x4UVJE9pH3ilQda8Y1v18M8tA3C
	ZIBM/epl4YeHxQOQKfhZqan1CabYTv2Jt3/rFYkt7+mSjC1s1E4rUZZFL5xsZxcrBLxlJoCeC2f
	pXjEODmUcXRf9CowOnxCH/pZw17HvooTeG10kuQ=
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id af79cd13be357-94cae915370mr441288085a.26.1797344420244;
        Tue, 15 Dec 2026 06:20:20 -0800 (PST)
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id
 af79cd13be357-94cae915370mr441280285a.26.1797344419622; Tue, 15 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-4-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-4-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:20:06 +0100
X-Gm-Features: Aa3M54ry6ZJ1suuba2dqwLSAK41IVlJgRQOIhni_7s6G8rPX2olCg8_Lv_WWkTo
Message-ID: <CAFEp6-1+OAsTMesu_EUXfqBHjzZG3wUvktqfPCVwVHEwuFiGog@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXzGMSmHVtaZeN
 3Cp6uw+xBwLd3pW4jQsl4Q/Z6a37LVB2I6jLfXbVjnpYh4hVyCuSeCS4XPz9BQsZEOMlpCkIGz0
 Ub/e3Dkb/fKIs78ga7YzYpKOZaQVoCM=
X-Proofpoint-ORIG-GUID: M4G2zw2zON0c3Ldtu7Latq3EF-vhMsbB
X-Proofpoint-GUID: M4G2zw2zON0c3Ldtu7Latq3EF-vhMsbB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXwmCz2eZIl1eB
 jcTiPT7P2unBOW0vGtKWhhaiX4m+SepAH6BCcVDyq+y0l1ZXKOatJkMY594zqTvR+tJ2fIx5YCj
 oiFmd3owDMyidc9LAxzmDA0B3FeFTlz0zmwberXWBSSEPwkLxIYPwymOdXGg10xfdYsURwNZ25f
 Nl1FMOC+K4tHm2mmYmqjafKIHXZ/k4WXFFG4Fcgut5IpB858NRIacszRktlkRdYpWN2d1vHuI4x
 7SWx6muTfESVc8T/+X8Aq3Lwo4IRg8Z8nikk0KwevdbCYq3ISIEUUgIA732QVJm6zGr+SoiD9j5
 D07pV3vPB9HKWUD6fxB1rwTzRlBLcOvyvACjSjegNlTjjPm9doBc34XYUTYmN46hZsDx7Oddg7m
 MOxFJ+WRVxDaO0AKnKtY7wq7S5A8a1NdeuJuPnc9iJcWphzvNox0shqr9XcCc3sJS4X6i4emjNn
 BSywG6HNtzvT8pbD9LQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b214ca5 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=IwHb7meqg8fBAX_03v4A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056

Hi Michael,

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k does not report a WoW wakeup to the PM core, so the wakeup
> source of the device never counts it, and user space cannot tell a
> network wakeup from other resumes. Plasma's powerdevil, for example,
> checks the wakeup_count of each wakeup source after resume. It keeps
> the display off after a network wakeup and turns it on otherwise.
>
> Call pm_wakeup_event() when the firmware reports a wake reason other
> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
> another reason. iwlwifi does the same since commit 06ae2ad413d2
> ("iwlwifi: mvm: report wakeup for wowlan").
>
> Report it before completing wow.wakeup_completed. Once the resume path
> continues, the system resume can finish and stop counting wakeup
> events before the report.
>
> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
> wakeups, and powerdevil keeps the display off for them.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>
> ---
> v3: unchanged
> v2: report the wakeup before complete(), also on the parse error path
>
>  drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index eca6bb189577..e12fdd5aabc8 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath1=
0k *ar, struct sk_buff *skb)
>         struct wmi_wow_ev_arg ev =3D {};
>         int ret;
>
> -       complete(&ar->wow.wakeup_completed);
> -
>         ret =3D ath10k_wmi_pull_wow_event(ar, skb, &ev);
>         if (ret) {
>                 ath10k_warn(ar, "failed to parse wow wakeup event: %d\n",=
 ret);
> -               return;
> +               goto out;
>         }
>
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>                    ev.wake_reason, wow_reason(ev.wake_reason));
> +
> +       /* UNSPECIFIED: the host resumed for another reason. Report befor=
e
> +        * the completion, so the system resume cannot finish first.
> +        */
> +       if (ev.wake_reason !=3D WOW_REASON_UNSPECIFIED)
> +               pm_wakeup_event(ar->dev, 0);

Do we also get this kind of wakeup event when resuming from the host
side? In that case, the wakeup is likely triggered by the device event
IRQ. So even if the device doesn't report a specific wakeup reason,
this IRQ is probably the underlying cause of the resume?

> +
> +out:
> +       complete(&ar->wow.wakeup_completed);
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> --
> 2.43.0
>
