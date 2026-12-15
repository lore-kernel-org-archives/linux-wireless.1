Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331160;
	b=kcnS80Y/iuOhO+5eGbWgS9tAZ+rISmqwPpc3jRhytb+wfmNjSkXjpoBKCHNhNO6L9z6Q
	 pxmm0Xta6v3Jwm39pzScYlJlyyzQD142FmY4a5qm6gYUBmaP+sDPP8po/ilMjPNwqZZCy
	 GbFJVFdsLSWIWEjGygzCWlWTc4K8/ALG9K+tgnhhlCmN5VykANSxPf/ScHlrsfVLfVY+E
	 wl8YfnsyHzhPju/rLhH/oYK+kohZvCb1DSm2LqGhVDx+QKBC8hQFY7iVnAKB9Rmae1F7d
	 TCri5MmdZDPWg3IenovQnyrADClG1bPCvCKwjz9DUYmXxe4hEW7xnJaKKUoMZ1VOIkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
	b=c/Kd4oLbU7rMzsT3uAhuB7dzRoj8vtJoR3GHoH8MuwEIqcFE0LVn8d09wZdGYqGzKBWF
	 UJ+KVZId52YXgtId92tcKtQ9qDLoT9X973DLqJKhgSqO/lintxd/ICdQnDW0g0V6P4kjQ
	 W7syQIwjfbcGHHsiN7/eyGKvr1+LHFYUfn6TEWiXVlz6kHMmhS5XIklMA65dtz+UirIh2
	 +7iAA+spIeo6o8WAji5Uj7oC8cV+ObwbmG2uoGeLKKZQQL9Y1zQL4G2nkfvAxyssUUZzU
	 kXS7e5yJ73+Lp6GNj+iWUosLCk9QyUed9PqYQwZ3KtKWudnIzRugMvBlKhm1uDZUmDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJWCogIc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bgd/8BEe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574EA606A332
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJWCogIc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bgd/8BEe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nPik1749267
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=; b=jJWCogIcUxiwSiJO
	Fwdk+DyJB9xJhgQazgIW4P+ExkL9dYwHycgHyg4MFiuiBMwHbn/NovQ2qrXQvSlk
	SX2XAjsEh7OV3pMDpF+y7RIaZBZqZwwZynO8cEmVN4lAo1Cz7IixPMCysSHey0j9
	90WaPjo0rFKkFcpy39DCKNh0D2SiBVut+QgjHEu5R6PqsHXMAwYtWEMYL62p/mus
	vDXkNd5TkZ4DjBzhB8gJgF05IXMPQRzUazlfuJ70AB460ua3Za0yRK99+wrazjMz
	8xyd+NlIPe+CHctFraVGoGLv2DKE11RkDFClBQYDje8AJbpza0GX9s+huWm+a/Pr
	AjAVTQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1220-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:39:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so127493485a.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331159; cv=none;
        d=google.com; s=arc-20260327;
        b=C9z6Ko2O1TmwIvQVVl4HOKk6jeZ3YbL65IiH5ehphLQzJQA0FXp46w8G7nAkEud9i2
         tnj6nGryCRmaJgn2WTX2X3w+XAFbxzG8s4gjVsMM/jXFmdu+WxsI+s+/PxAsQgeoMqCP
         MUlwmf9/CN6gEnysWJTh2vBaDkhLCS/Xg+TGSSokPcodbs95J7udMfn1Xzq+0y+VMp7v
         zR80pGzR04YVTYz10hdLaDnz1IJfEs43r4RLAi9OBaAFJBnt0gK5tx8zBoME/A396pFu
         Me/JO/2HMJl1vCIg+/6XfCRbvtNj7h0muzY+8FXxnJ9S19oGBxVSvu1QKmSnnBHBsx6u
         8vtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        fh=Qgd8OfAuiqiTwgE221ITqpzPPiCP5ObQudOLtcOe/A0=;
        b=han3FNkJpmcwTx7kunr4t8ekM2FZ5zVJg/q6xFHfrhEVJHl4QhEbRSW6SQ8xNUrao9
         5EcdLMA5B1wtr4Ov2E9a+VDqwP4dk+m1akkuFedESzVSiY1eMUPnFAdBzulyaxLymz4T
         D5GRo2CGs2QifxnZvNridCTR+baEf437m5EYw4l58lvDrLZFEIiSdPKt7JeMnjIfQwiv
         U55sB407LXA310hGIm+K7gn3I7HyjbCaKND3BKLVwkAYoJT3CFWAdXPGNJJKcQMYk+tz
         DuG+N1toYC4cviiy4e2cPiKtE4O/mmGbvvliRDMxJeHx5Y9qMCD0/de6cryc9V5oVvGV
         QnAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331159; x=1797935959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        b=Bgd/8BEecFcCd2LiRuG0B0nikTIcwbeeU/g+fhjHrPxQQU6PBDOfqI6Jd5UV8ezl2L
         vOxqgoPa8vCFDG5jt6axaPCWyvUAMQ/2mIX0b0y69YkKccmhCkQKHxnoSbxPHhUCdozO
         FYlKPjBstm0S7PuN9AEGc0jJXdvqSE4fC/2ajeVj1OAlgG5etEb3DXMk2TX17cPmHCnw
         z0LvGhtd1P9Wbrsxgr/Uv913f5DC909I0+1u34GiRF9XSThTRnsAPcFDKuXb17uXVMWp
         Djqlpzt9Lba2nHCxFmMn2tpfO/PH8cZyRcBkI6Oy8G36iMb2nw2JJk45cYKUfUh3e6xq
         rUXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331159; x=1797935959;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        b=hBypWxLbX3rFBpmNMIEcuQzKthY3Lig4r29X88NGFRe3eD7AdDIcHSWydW76sQXWPk
         k0rI+rUKI9tAQcPDQ0Tx+xLZ02NiboaGsXky7JY28BLkXohpgxqMOjCwayWqM26prh+K
         d5waGS7sQqubIaaD4ZT5t7Lhm4j6g88DFpJC4wwfp7Iv/btJMJGBuMreioGKJCJu149j
         QYprZoWDiKy51cmfyeN5hy5dcyy+uVe7UDbqkZSeXBN5MaTRr6RMe0Isw8w6zvEnWXtk
         +0ygkt+QAPnwUPGVewk6sjJezcXNKOIxDL/Ma8FBE1AKli6ZXYkkf0TtbMG3AaCx8JVq
         TOSQ==
X-Forwarded-Encrypted: i=1; AL+hErE7RiL4OLOwMvXIb7J/gEHgN/UAqDMKRYzwCKgfxCNenQr/qVOfOtOvIaRN+TjVi3ui2hRWXguRQ+87LBjBXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+ftaDMrwjxDnG5y2OTH39pWh5GVwP5jfOHVVZQkgghaqpLcy
	+6a0qsXKaMnZaq9vSCIYk7f2X5RDyS6XRn09AKwPKCf9bIbpxGDcr3bJWNPJ8oY1Fp79HS5ruOM
	wMe6+cGn8FepZ7q2HmJp3E4PHV+qc+lo84JATeJ82NzvearUzDNVoq86jhr4swjbmc0d39u2jwo
	1V56icE4Sg2aX7NTdJAH+ENbPzOP+42B/W2zvRvbfmU4gC
X-Gm-Gg: AZFdTZcsQOBFYEZgfxMn+up6MONXTi+2+MXWdSNUOex23q5/U8kA6CO/Q51y7tpTNPq
	cIgUwbQ0m+rVVZR46Hb/wx0CC3isF+PjpnZnUWx4HAP0rTD4F8gMrdgrzCncaDJzIYazcT0sVs4
	b2tp6hfUodMTffUOG2A1quUkYrYxnO4k0lP38ytWarpDBB4/MYqUSset0T/aEXHsPHBV6CDgu9Q
	mWRQpsZuZKe2soUmrQowG2IOM95rxrkWghYwLU/XYKaYHWNO+NS0L8882DtfDosmoP3BTIkiyNH
	A70zLhKHg0WmClAFGFaKkNQb3OHjhTlD65vHXXQ=
X-Received: by 2002:a05:620a:7116:b0:93e:6068:7e8d with SMTP id af79cd13be357-94b00135617mr1735783685a.10.1797331158666;
        Tue, 15 Dec 2026 02:39:18 -0800 (PST)
X-Received: by 2002:a05:620a:7116:b0:93e:6068:7e8d with SMTP id
 af79cd13be357-94b00135617mr1735781685a.10.1797331158224; Tue, 15 Dec 2026
 02:39:18 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-2-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-2-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:39:07 +0100
X-Gm-Features: Aa3M54pMq9IxUU_eUgwCEvI_cLih_hVff1gD_luh5J02xpfrY5p18mfpNcuEABc
Message-ID: <CAFEp6-0TUWO0=ryqu2r7bC8nGY0e4qA1g99WJY-C8L67nh1wEw@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/6] wifi: ath10k: usb: fix group key installation
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXypGq7PtU+cY6
 3YdIiGDdRjemz+8bup7YxzDR21MQB5Fx9TuMRbNioRUc7EzcmnAESEWV0bjYl5ePXn9ictyrRUw
 wZJ3aY58B1edLG4utnPLwRWWHNB9zUE=
X-Proofpoint-GUID: ygIpiTLjYN6izheyv5GAwHzZfdsrZare
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2118d7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=etE_Ejn8C2s88I5G_8cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX9zTEplG7/8oh
 hoTZHNeo0cnJ6YITchvCUUoK2BDSkP00FGgYeXHppIFk9WAeGukSXaTNmSaK6oD9L4phoqytX7f
 GSMl/npiTkzBdh1NkvkYy4dPTw8BliZJF7I0a4kfAiv35mHWPRt9XrVDwLHufesEljFkik/CgPk
 kPcAJJdFhF1hGwDjx0krI9ojzjymbsESOdugJjSbBb6OA7FWUH1iDlbovMBmxMdFUXBzDHAHZ7I
 pfRWSXVx7PxyquZXr/PQruDlIgTZ1t3YOmR5Os4dKdF9feGmVzVZXaZYZ3DKETze3KQBwLjsrah
 QazPI01MGDpETliuYeufE51DzO/INxW3apHR5wSL129RHK1GCyPCnLV6AYZa31xf/Z0RW2DiFhK
 Nc5UJ5YBOYiWBb7tULfkyGy9HnmDbko8kwTymoLtoS3Q2/JHwTecI0+gbLOGFaY7V5/rBr2fU+6
 OljRwqFQVd2r/qXTi8Q==
X-Proofpoint-ORIG-GUID: ygIpiTLjYN6izheyv5GAwHzZfdsrZare
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

Hi Tomas,

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> ath10k_install_key() waits for install_key_done, which is completed by
> the HTT security indication. The firmware of QCA9377 USB devices sends
> this indication for pairwise keys only, so the installation of a group
> key times out after 3 seconds and a station cannot connect to a
> protected network:
>
>   usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -11=
0
>   wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)
>
> The firmware does send WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID for every
> key, so complete the key installation on this event for USB devices.
> The other buses are not changed.

So given the discussion, is your plan to send a new bus agnostic
version of this patch?

Regards,
Loic

>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/wmi.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index e57588c19c80..7d43a23017aa 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(st=
ruct ath10k *ar,
>                                                 struct sk_buff *skb)
>  {
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVE=
NTID\n");
> +
> +       /* the USB firmware sends no HTT security indication for group ke=
ys */
> +       if (ar->hif.bus =3D=3D ATH10K_BUS_USB)
> +               complete(&ar->install_key_done);
>  }
>
>  void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff =
*skb)
> --
> 2.43.0
>
>
