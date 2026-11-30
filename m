Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029380;
	b=AsHXVC4U/nDL6BRwUsnjwfXYyrHvt2v/vCYZYv1MT9f2xlYpyE6TRvx5ArGNHEwXI7ot
	 Eq+2tQZVG7dfYcltAVdk6IJL4Me/Ehqr0EmMHrbnaNPys11U7xyEDhIZ1ZyPokZXRSeSe
	 NN7tbgMDo9W5GeNT9qTWSQueL+dHRJ3dK6AGuS/PJvJFfUwj516X6xLoS3JnIyJRWPVZb
	 66DdaD3GchZwo1ZlQDaWGANmeX6J+TC6XU/hvDd5TBEdMTKgZ6VC1fyU0swp7VhMuErOQ
	 rYwOvRd5Az0Dxy9xTCUT0S3UeG3i20sd49sIIYkywp3PuTL/t905nQdzshOh8KZ8BWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
	b=IoHKrnGxz5k8VFg4+FoJVG1Nh/PWtrL7yNVLRwwgD3dJJzVFHn9cus/Xn5GA50TzCJs2
	 35kN8x/RHjLpwdwPiZ8v2H1dUJ+Ll4bn6x8Bo81SrzJH+kFH/3YKbtl0iDRzOyu/Lkynr
	 fWlL55pcvk7XWBOaczfjL6/ZBl1KFltDt5QPY+mX+XDN9Y+OGvbu+mDyAbub55MKw7T1C
	 /oZ/NcifZguN3O/PmRtOTMKsghrxFD6KnaY8qFhTxpT6qre2cBzqtNlcr3xdsj0Az9/Ex
	 +sIWcD+g6vhdbf/9/nWOeI6J3+5JdA6q8VR4AExaNjVuWMxyznoNqM2+D85DGjTR89A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlY70Imb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cha//M7e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EB7606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EB7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlY70Imb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cha//M7e
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gbis1298989
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=; b=SlY70ImbYTBt+GoP
	+Q/o6SK370cg6K/rklRMIYR5v002H9g/V2xXpiJzq+jonuhQrJO0rzLVFRxMYPGk
	TRgxjEkRdfqsC/2ZwmPbT9NvWisPkiZzREXGP6Zj/ZldUOMLw7yPG/6x6jdo6QvI
	z3NVkOEDb+kCuOxq5w473u5CUuCjn0clKBGuwKfMKMbTGiuUW6rH66eB2wmGDhGe
	MNKz8Rchyw7PZnkiYYcrX7zSW6fTPF0yj8lauUOLcYLnJ/n76GiG4y+D0yZWw1yy
	WRuV7zJhANgZv7+D3huFLK7RXsxG2j2qlOtzFuSguhUQ0QvGWpiKZdEIfERoqckj
	XKX1lg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dh3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:02:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fcso62813885a.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029377; cv=none;
        d=google.com; s=arc-20260327;
        b=V3+sBxmIfSaah+A2w9c1qzE+x2/KCtscnuI6Lp5BZj4B5pZiNX1/nYoiSF/QnXfiMt
         dnF7Ekmhk+kELZxn4jvntX0VaN6VwBwb8J6VKwmuklCGWsOqPomXC47nNQ7qq372jCXR
         cwiLaUZJ3L/mVAE3Nxa3N4C3mWeyTsninpLwvcGb73b6uwMs48CXDHwwqpzCT9JdG6oW
         wESsL3L9yNuwVLjyRyEiqGBSUU4I7bphu2UKEnkHfpr6OmvaQFnJsNe+re1w982oqU/L
         CwQl21ryKtSMghxh0PcrAJTM0ij611cRzg9memq9BfDnkSFoMTnVNQnQHlMbsIqKPbIU
         N57Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        fh=B8JW2sHrB8ijbASTtepFELxJ5ooFzJy0LZkGFN5CfkE=;
        b=ZQ4k5gPECJlYhdmYr+2EQohHLEeaaT/4g/eWXtJni+NPYvghmoK5d7TVBcsquxRrBj
         dbTBLU9nMZshOw6nH2203CqlamLf/8O5U+V+XYz7salVXvAIPU2mXjOy6S8EBhbtDnND
         KaZxJQlYvReOBLOTIhbOdZTIX2do1cIRRgmdOn/dEX6K7GgCPdmVzjhdXVt7r9U18Shh
         awES+SKn4o3utKfRmIiZODOEeivb9Oi9x7RKbVNKubtc8uuAxXb7GCwoCqIUmlfnD2Wf
         kNrU1mf/H41kgXMdg2Xu7Eglzb+kXNLJwfVfXrHyeM2FVJP2uzCkQLNMLoOsjcc5GmoE
         DsEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029377; x=1796634177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        b=cha//M7elFou1JeKe0mAgFTw3mueq1mcerhW4JrvERX8fAUCD6Z7qtSXlMf9DWt+zQ
         5cRnGUBE7kS+fMIOqjhfCy71WVKjaupEMdHSz1MGR0Pzk1t+vDEBen+2hbQkuiT78PwK
         OyTqSd2i3IQBSgWS8keAp+WLBsrRjEq4iASSHFMzPXrbpMrNo2S5GlKhwYBDQyuzXzer
         xPJLyI1RN/ZQ/V4nVJ1UzRa4wx6lqXU7tmi/6lq8HPMoiO8HPLP4rqe0boY+GdE9wwyu
         k89miUrdyOS/44+qNw+OW5rZYZGoeV7c9k/eDnDkytIBkcHltUletHH+AzKu/WvKydT4
         LwaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029377; x=1796634177;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        b=abYZ6U6cpUNbSyrRnttz2U7QdyZhZ0znYKgEn7J1HJEm2Bl3ulQhUOFJJVrLxxLta3
         NbydWyBVmRXrIAJNvrc+6Np4oxtXJZLJf/u4xPFH8mO6X8HVw0LwWUh4Qkc1uo7GkyE9
         7JgUoUeuYvYAJky6ynYYi9cg5oVSk47hxhDfbGh27JeCT8UVG70u6dO2U9djh1ESKPHt
         N2ZdY/V3bv3846RaF0Rz3/z3EwZcov/zFcB6sJ1Y0IsrhxdClj7R2WH32exZo46H8H07
         up7JOuvMBJtS4x3DsXi28RL2UW42yCFN1/tWNXEWOhq/va5Foyfwpc9P+GR9eKLdL4TB
         erjA==
X-Forwarded-Encrypted: i=1; AL+hErH4Fm2C08vZVJMmib/prKj7mRtjV8myEGseS7Geilliycn7q5FOdUwJblXyOXCXVNdjlzlxGEPuKpNwOdZ1Aw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fSsDs3eDDGM34hCIrOpvFojNSAjV+pxZg00aZ07cd/6XuGZ2p
	vR5a4QqtlKCYDseajGz+OBr+otAs65REikaN44x7bvkuxY7z8xe7h9zIOiWYSIiQrfC22+Rf2RF
	vnZhn0XZjnUwWfMfErFejl2DeM/eFvOsG5Yk7zmH54AolDcQz/BNE5bJ+99h+RVFdFt1hvRjP/s
	ZbXYbHRaaH/hfHwBJYaMxTKLKGW+CPjlqLNz8rBgdwOwOE
X-Gm-Gg: AZFdTZddj6sv7UUcMJYxBFHxcz+TcbY+4aMTtN36TNm5b9avWQtQifkrb6NEaeCIQr8
	V7ou+2D9lOALnZevRJRtyAXwhQcABOte4VzMjF+gVH1CRBzRQdWH4xcqfW9Te+Xs/WODQr5F2ve
	+UULS0I8NaeYtSrpjuhGN/9MXBFyGYycSNOldgqiIE3AqimAmKf5FtXFI/Z6Z+5dW4CfoFWJB46
	E1mpNAcDAdK4OVK+WBtfIgXGx3DJpau+qBDVfxCL36WHObjwo+B8Ao+3Fxoxi1xpk4toJs3ACZn
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr5904543285a.44.1796029377367;
        Mon, 30 Nov 2026 01:02:57 -0800 (PST)
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id
 af79cd13be357-949ba9b802cmr5904538785a.44.1796029376797; Mon, 30 Nov 2026
 01:02:56 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-4-vlwwwwww@gmail.com>
In-Reply-To: <20261128233157.966718-4-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:02:45 +0100
X-Gm-Features: Aa3M54pHGdgIdHr0SCK0NFKrqZgPn5TAjR4sb5y7GyyBQS_6ID9TWBhu5y92qKI
Message-ID: <CAFEp6-3-PeP3w9yviKR58OjyyQ9_OnwJfWRwqkoAkG48VRLUKg@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/3] wifi: wcn36xx: enable MFP (802.11w) support
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: oxtqfdPO1I_i_s-fkcZ-mEBueV0G6GAu
X-Proofpoint-GUID: oxtqfdPO1I_i_s-fkcZ-mEBueV0G6GAu
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d3bc3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=V69l8er_4oUL9CStHoAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXxaDBYnqf2Z6v
 3yitBAVXMzb5CSR6DBkEZBRKeBS1q8G6hQXe+9LWQocAmpwc4diAFOUfS2qzP2bxKjSLf6ZoVnB
 NJJLQeDiNF1SbPPICD2l5FV9zL6yYwA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX549QSTnqjNwd
 qSkFczPRgd5s/JAHondVIslzt1UvvcCvtIF2nzztUJiFWXp5X5Fev67DgLr+SAh1s572Di6WlTm
 iS13bGK5OmbedxbR9w3vEpcBiryb2dk8OlozEMZVqy40M7n7sSHtUm5Ged5S95vdgSMhOI2/sKM
 nZziNVmtJeEi7hbHRnPCpwsJmbWrXk84ifih90Tb0UjcpyiSJyc0a7Q7G0OHgc2Z4wxpObwVIHw
 07eidT2Q8uYEs/14VL22GSqSYBTrLBmomfYuroc35sCo+25kLnXn8JQ5FFMC6D/pzPkXmEgX6CV
 1UNhN0/FKlWXForLcA4+SgTRW3TaSvnV9RaWDWfyJ+Bg/IHAsuqESAZG3SAo9EH7x/lwG/0InC7
 fVq+5CT15l52IzTiUsSTRyePsExGBMxOkgVz1yXYvvNIPEKsFnzgjDp10jxV3M8qFho24Q+NMt8
 dkyQFU4GpgQsQyF3XWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On Sun, Nov 29, 2026 at 12:32=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> wcn36xx does not currently advertise IEEE80211_HW_MFP_CAPABLE or BIP
> cipher suites, which prevents connecting to networks requiring 802.11w
> Management Frame Protection (MFP), including WPA3-SAE, OWE, and
> WPA2-PSK-SHA256 with MFPR (cfg80211 rejects IGTK installation with
> -EINVAL).
>
> Enable MFP using mac80211 software crypto for protected management
> frames while keeping data frames on the hardware DPU, following the
> same pattern as ath9k, ath5k, carl9170, and rtl8xxxu:
> - Advertise IEEE80211_HW_MFP_CAPABLE and the four BIP cipher suites
>   (AES-CMAC, BIP-CMAC-256, BIP-GMAC-128, BIP-GMAC-256) in
>   wcn36xx_init_ieee80211().
> - Return -EOPNOTSUPP without logging an error for BIP ciphers in
>   wcn36xx_set_key() so mac80211 installs them as software keys.
> - Set IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys during SET_KEY so
>   mac80211 encrypts unicast robust management frames in software,
>   matching wcn36xx_set_tx_mgmt() which always sets bd->dpu_ne =3D 1.
>
> Note that WCN36XX_TXBD_SSN_FILL_DPU_NON_QOS in wcn36xx_set_tx_mgmt()
> does not invalidate CCMP or BIP MICs, since the 802.11 sequence number
> is masked out of CCMP AAD and excluded from BIP AAD. Using software
> crypto for low-rate management frames works uniformly across WCN36xx
> firmware versions and supports all four BIP ciphers.
>
> Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
> CNSS-PR-2-0-1-c8-00048) across Open, OWE, WPA2-PSK-TKIP,
> WPA2-PSK-CCMP, WPA2-PSK-SHA256 with MFPR, WPA2/WPA3-Transition (both
> PSK and SAE), and WPA3-SAE/SAE-EXT-KEY networks, including encrypted
> TX/RX Deauth and AddBA Action frames as well as broadcast BIP Deauth.
>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/wcn36xx/main.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wirele=
ss/ath/wcn36xx/main.c
> index f7e0a4aa8..f31a55f4e 100644
> --- a/drivers/net/wireless/ath/wcn36xx/main.c
> +++ b/drivers/net/wireless/ath/wcn36xx/main.c
> @@ -530,6 +530,13 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, =
enum set_key_cmd cmd,
>         case WLAN_CIPHER_SUITE_TKIP:
>                 vif_priv->encrypt_type =3D WCN36XX_HAL_ED_TKIP;
>                 break;
> +       case WLAN_CIPHER_SUITE_AES_CMAC:
> +       case WLAN_CIPHER_SUITE_BIP_CMAC_256:
> +       case WLAN_CIPHER_SUITE_BIP_GMAC_128:
> +       case WLAN_CIPHER_SUITE_BIP_GMAC_256:
> +               /* Handled in software by mac80211 */
> +               ret =3D -EOPNOTSUPP;
> +               goto out;
>         default:
>                 wcn36xx_err("Unsupported key type 0x%x\n",
>                               key_conf->cipher);
> @@ -539,6 +546,8 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, e=
num set_key_cmd cmd,
>
>         switch (cmd) {
>         case SET_KEY:
> +               if (key_conf->cipher =3D=3D WLAN_CIPHER_SUITE_CCMP)
> +                       key_conf->flags |=3D IEEE80211_KEY_FLAG_SW_MGMT_T=
X;
>                 if (WCN36XX_HAL_ED_TKIP =3D=3D vif_priv->encrypt_type) {
>                         /*
>                          * Supplicant is sending key in the wrong order:
> @@ -1447,6 +1456,10 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *=
wcn)
>                 WLAN_CIPHER_SUITE_WEP104,
>                 WLAN_CIPHER_SUITE_TKIP,
>                 WLAN_CIPHER_SUITE_CCMP,
> +               WLAN_CIPHER_SUITE_AES_CMAC,
> +               WLAN_CIPHER_SUITE_BIP_CMAC_256,
> +               WLAN_CIPHER_SUITE_BIP_GMAC_128,
> +               WLAN_CIPHER_SUITE_BIP_GMAC_256,
>         };
>
>         ieee80211_hw_set(wcn->hw, TIMING_BEACON_ONLY);
> @@ -1456,6 +1469,7 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *w=
cn)
>         ieee80211_hw_set(wcn->hw, HAS_RATE_CONTROL);
>         ieee80211_hw_set(wcn->hw, SINGLE_SCAN_ON_ALL_BANDS);
>         ieee80211_hw_set(wcn->hw, REPORTS_TX_ACK_STATUS);
> +       ieee80211_hw_set(wcn->hw, MFP_CAPABLE);
>
>         wcn->hw->wiphy->interface_modes =3D BIT(NL80211_IFTYPE_STATION) |
>                 BIT(NL80211_IFTYPE_AP) |
> --
> 2.43.0
>
