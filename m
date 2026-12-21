Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848423;
	b=KXjqZuKUuFX594Ow15EE5U9XPgcLNTefJUWOkEV00Ao3UaH0DTiTMUdiQaKbqh2KFqrd
	 qg/rIatwst6Ndhrm05VFlgL1BEl9TppX6L4R4ph6i16OoFfeDNfMIy4avC6QuXQM1RPVn
	 dyfjZLow5m/zTmAe9asRkKm4hhOw+ZmB9eFqSFuv6uETs8E5nROVmt16GzE+9Yphdukql
	 fqY7Qz+uy2J8agzx1pbz/F9mE00XkJgfJNiIKGa8ht1YDlaK1oLBnZ8Pj7RVh7DHBgjmA
	 xQc7E5xrhLlpxyrQqxNTIODLklHVYCG/4FPiNQs16mPCLuBRNRqIGIU3XyIRJcebmhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
	b=rE78MxO+3VpEoOAe+syXVcsUa3uC4PZTcu90DuTI4sofPMdxM972xg4Zyab8OahJ4MpK
	 U1FCSzdDL+VBpQWSzqdHtAL05fHZ2W/EamdRRAXbWj7QSKrUoRXyevagMpeupO83qH2kA
	 vU2hYC5LGbwAbiVPqbtSKMY8owxxMI7sKmveUB1hkKXKNHc8tmD8gh6Oq0WiH42Et0ZhH
	 pvDNqJvA1oc6ONlm19QAqTeoTiG9DqlZwiRkyPhYCVA184U5bPLzV+I9f2E5lUIUAjvBi
	 VXH1gR83fe86tkCDl7cD92N1Vt++5RTz2yA3yp9+Fo4OM5t+kDHhxqbFlq0qLJO5XXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UC9FuMJV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZ6UPkki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F875606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 10:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F875606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UC9FuMJV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZ6UPkki
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9niiT1059067
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 10:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=; b=UC9FuMJVs/4rpAMa
	TijNPg0Yjp9eR+kAHC+ZuPMeQiejC16Sr3YFYcsyqP0YDhdYjjfISm2Zkxv/Ynwo
	MDPFT2Dv62+xlov5bGbapl0KohO/Nyne9e/UDjd5qGrmL3/fqny4YItDoUcInXFf
	xB3FGqBWjL72FqX+HOzYNJl6FX7vP3t16QiM6qR/elkaeK0f7f7s1FLbBHCZDnYC
	VP7DKzdvgTFZSupdGsCzxMtQEsFwst+sbwQhHMBGvIOP+40aY5cuC/FkrylyCLRj
	scu8KJdS/wjCRN1kJHb0KXGNRwm9aMS2lyWfCrtBci4HpafFxmlZ3GXhcKRKTise
	AMsb0Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8bnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 10:20:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95302c86b9aso246597185a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848422; cv=none;
        d=google.com; s=arc-20260327;
        b=PTyfZ7ukUAI0TXCS4P/YjxuxReSjsmp2PUNExehrIyX/6eFRcXc/pJPrB4LdflYvG7
         PUHd80Fc9mDRd9Cy82W1+7q0YsztBYCTuCu1Nk08kabwVgzABRHgS6oEuChrx5W4CBu9
         OVsg6j7GyQ+6Ay8J0M6sxWQNMdh4HcNqOowzhV+DEN4uivQz/ksxzV3DhDtJPo199Tv3
         O9Umn9Fq0EdHnTeS0PxoUJmxFSyYDbeMMIRZPXBMgreQ8pN+/Os5BTyO9pDXSPfg4hBI
         xb1LyDKpF3V+z/xOX9SYevEVFltszVCoqfQew2WNOSrfzSHNJVyNVVaE5wJO34TvwZdu
         DmsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        fh=eHRDLmAe7GRbWXZkaVXocFVM9nquGv2bfNA040bC9Ek=;
        b=JmhFsQfkBa5zWt6dvr49Yl3kUknO+dVdyIA7GIxt1zSMM/Qy1zcd+/DxDfWsp6Ulj6
         bawc/ohp8F8IwsbNzCyoYpoqT6x2T1tmJ9t/6KJz1XkVZco9tthfG7QZWVxHjrub7uGW
         K/cZLlIOCOvBRZyPI1Ylzy7H9mjCWyZh+i5n8eZbNXeqo7n/qoRxhd8Gjgj/1xANsbWm
         xoQfjwzTsJ4tNqgP06cuIi6EN6i48E+1wT0imfG+MHx0vhq5AveZdAXocGvz3XEvgdAI
         PUcPr3Fbyv+RYeRdm9Vcm/oFTZtBL60hevtZfj7ctcVjmHN2UauX0HtJEW7BAVyrUKyZ
         z7Lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848422; x=1798453222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        b=eZ6UPkkiXluJV3OUbZCLbC2pQaZyFjuxmvJv9lT9ndtfrUHCo6hwwMRjO9MvGqlJC7
         tF1AXb6czIn1/vguC9dyiV9yeYlaclhK7AsWFYt1WuKXCCVJPDfCOp90UFU0xW30sWpt
         T3lISSRloiLHra4JP3L7bvCuXI+m80WKm1rNJAp9bRNhpYrO2hyTtLW7O0U1mvFRgLDW
         gzAROtfUz7+E7mE08jo4JvIdH8oXj1S6kkMuwhqsEFHi51OefNkILL28HpsKhXdq31yF
         A/zdfqlRE6RijyY1y/UMGBE2+BVIj/ACCv2e4e1wjvUxEtRBY6kAZF7btPkxdXMQVEtS
         c67Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848422; x=1798453222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        b=q+K0OCbTALKRhGTylH5H23qG55dvjiF9gHd4JIVckVzkp1nbLYMzkFgKNasrWFQWe+
         62hGE1RjZlht2ND54srcadRgMi+4itaeaWawVW8vp9nL9FI12THHstAcxXVzKHSR0yNf
         aIxwsznwwvGN5kawYKrVt5Yi5B5uBqT/Vo4Szt0yBDjVky9bFzFf97qBM3YYvG+umX/W
         PezPk+pbP3RyOgpuZ8suuVr54QvtQWWyl+PglEmE79HVKLqVE7QxYXPWIfX5BiLGRF/L
         wObxYdeaASYqgmifE1/2tVHa62NTIiMY6ukznBWj9fGB6eIYf1ujPiqr+0GE3JwDsWfX
         zmdg==
X-Forwarded-Encrypted: i=1; AL+hErH61zOzBGG7+bZP8bhIdV+m3X1dTVomONGDeZtbm7HWvJYAz0+kWlMoxNAzmms2NJqsLXz3mCwuLM/8lrRkAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFf3N107Dne2sfRtaacjdTfnSOrKXe6C0THYQx5zkCuizEk4lo4
	ynYGhy39u1JTnD7BlVXiZwZ2uWiZWCxOEsIy0PQgLwJ0MF/IA0/5LWSckApJyfkM1NrjHgAynUv
	Y5yHu8mCMjnOhnahXAhAmWRGx3ZYgnguC2VPXYF12HxwnPVt0Kgb+lV1rd8Tbl/RyFu258m5Q46
	ZB8zCNhDas1M0y+XN4k3M7xoLSINQXU3WboMP694OAOSi3rNuV9LnM6p4=
X-Gm-Gg: AZFdTZcuTKqSQ4VXWz5n76S5IgeOkGbde9WYe2lHOjcLVGxTNNNvv4wqJ0/w47ZOjUW
	++388gRJG6EOZaDdIKmk9kGg4l9BHRXjYAg0fuXJlIlfP0+50u3FVPTcqPMvqZ3UXEojw3NSF7b
	E00/BhSCqETlCijiIsmt0A4twchXw8al3Onw4YY8RykCyYxSbBBSSsm+WuJU1w/C0lGjqso1iKw
	ksU0hvxIFkv3YKxFF2f/6UfzJ/WdChb2bJFeCzbiFrYiY9rLWTNamVRWumUypxELg7lT8VS07e/
	TVEXvz2fMIAZM/OH46f6lr4jfuhoCDqs/CvwV5Y=
X-Received: by 2002:a05:620a:2941:b0:949:7bb1:ac5d with SMTP id af79cd13be357-951dde97ea0mr1259962285a.38.1797848421574;
        Mon, 21 Dec 2026 02:20:21 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:949:7bb1:ac5d with SMTP id
 af79cd13be357-951dde97ea0mr1259958985a.38.1797848421109; Mon, 21 Dec 2026
 02:20:21 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-2-tomaspaukrt@email.cz>
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:09 +0100
X-Gm-Features: Aa3M54oJCCuTbRBG0xAmb9N009HzNOGZaL_VzOXIolmB4Hia1nzQyvc5D958GN8
Message-ID: <CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation
 on WMI event
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, a.bondar@8devices.com, felix@kaechele.ca,
        david@ixit.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX02yjoMTq3MaR
 kgxfE6vtgPdnJasbOsv+KZPYVRGzpcjd9Nz/KHDxFPox9SMgi4bC5qIXUJOy1xsjAUMKXT1ZrWZ
 bvEq+pU31OwwNRp2qZim5z/DvHeXPbY=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28fd66 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=htAdOrBty9NNaBBOsKgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: SjtH2WkSVP41U9qUfe74IaFHgrCc3h8S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8SANwwCBiYPw
 AVeeH6CPfBNu5YlwSDeZagtlvsxX1GOZOL1NGOU+EfKNetx72+Dt8O2g6TtTTkGHiotwOrD8OwM
 hJCU6oXZekDmZWRPeF3hIRJoIEwvqc/Jvgflzl42hPPD4uBGPK39BwJsRAAqKOgGxMnlqdRjUv0
 zhLUMII/rfwo0CkXjaUz4Un3si/Rn0akHV5I68t2IzFjT9UYFMy9HBcGSnElvzsVVRsjzaRMSB1
 K6QzaM9ZWI88TCrgoNlADS8MhoK8gh+OXaZKuERJDISpuqMTfRTzDW2tuZF6DXVmrGnN9GREb1p
 xmYeC6Voj1fpwrvDoCmxnPwcyZQX7J5/HT+upn+EQmnYK4ZmFOeATo99Ve0KUC1wEWJJHM6BymZ
 QvM3j5uiDQ/EjJf+wTADTSJlVM+Cd620SkmdlN576ULiWJC11zwkRPDL2Kb4wiA/j3IpYEoUK4v
 nsNwz+MDe/zKF7gOS5Q==
X-Proofpoint-ORIG-GUID: SjtH2WkSVP41U9qUfe74IaFHgrCc3h8S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

Hi Tomas,

On Tue, Dec 15, 2026 at 9:49=E2=80=AFPM Tomas Paukrt <tomaspaukrt@email.cz>=
 wrote:
>
> Key installation waits for the HTT security indication, but some
> firmware sends it late or not at all. QCA9377-7 (USB) sends it for a
> group key up to 5 seconds after the installation and never for a
> pairwise key deletion, so the wait times out and the station gets
> disconnected:
>
>   usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -11=
0
>   wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)
>
> QCA9379-3 (SDIO) shows the same issue on group rekeying.
>
> WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a millisecond for
> every key installation and deletion, so complete the wait on this event.
> Once the firmware is known to send it, stop completing the wait on the
> HTT security indication, so that a late indication cannot end the wait
> for the next key. Firmware without this event is not affected.

Is there any reason not to move the completion entirely to this event?
Or are we being cautious here because some firmware/hardware might not
generate it?

>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/core.h   | 1 +
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 3 ++-
>  drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
>  3 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..1d325b4e4203 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1154,6 +1154,7 @@ struct ath10k {
>         u8 cfg_rx_chainmask;
>
>         struct completion install_key_done;
> +       bool install_key_wmi;

Can make the naming a bit more clear like: has_wmi_key_complete.

>
>         int last_wmi_vdev_start_status;
>         struct completion vdev_setup_done;
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wirel=
ess/ath/ath10k/htt_rx.c
> index ab2d373b4750..72dc3d928168 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -4180,7 +4180,8 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, =
struct sk_buff *skb)
>                           __le16_to_cpu(ev->peer_id),
>                           !!(ev->flags & HTT_SECURITY_IS_UNICAST),
>                           MS(ev->flags, HTT_SECURITY_TYPE));
> -               complete(&ar->install_key_done);

Add a short comment explaining that this preserves the legacy behavior
of completing the key installation here when the firmware does not
support the dedicated completion event.

> +               if (!READ_ONCE(ar->install_key_wmi))
> +                       complete(&ar->install_key_done);
>                 break;
>         }
>         case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index 67be6e8171cd..3192647e8816 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(st=
ruct ath10k *ar,
>                                                 struct sk_buff *skb)
>  {
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVE=
NTID\n");
> +
> +       /* the HTT security indication may come late or not at all */
> +       WRITE_ONCE(ar->install_key_wmi, true);
> +       complete(&ar->install_key_done);
>  }
>
>  void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff =
*skb)
> --
> 2.43.0
>

Regards,
Loic
