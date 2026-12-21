Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841406;
	b=4fJJXX403BI56k5T2HovV9/rnOr6iriuZh/752v12k3KdiZjEg8ymmBq8MUG5IW2pbI+
	 SRykolpM4AuT7Y0Gw1YpoW8Lquk6o5ckqTgc6Je0zk7OfWP2azXGN42D1FpnSGOwkfp0s
	 mdouNE9mClAsqCcCGypOahzzoaYMAa2ikJxw3KkB8qZE2D8lgD1JniN1HDOpD+5QA0KRM
	 jGF20fMommKZjk/W4xEzNkEk02nZXUF6b8ESQptyjhQaD1b/YQebBC71HomAUQgAVW+vG
	 Mr+XK1IUpMaoAJ38gnJvvUODKR16VXVtDYuYTw98SVDLl7mqQBoZIpFEC0eG6FA6y/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
	b=Nrh/MWTX9wF96kt4BCeSPc9XcMVErc6/r6cU6ff7Cyf2y+/LvpsM17d6dLc6U24nUjHF
	 eJ60V8YmMBvAbEFgCdKsBuUKE4Vz3/ZLHfPMiq3Gkos4AnjWH+BWdPqjLuuHGWBNY32ei
	 QmdStZNcbu/LYpwFPn/7cJJelvf26YWLSFZ/pXNNl6JG/kr+osaKU8mYRP4GVttHj4VYt
	 phoqZE9CbU11WCHFoTKbM5IbIGEphsDHMHinGTvWQsZilaEalHbxgyMelEKjc6YdxV5HP
	 sf8z8A4jjhnl3jDOAgJn8iVtrDtNP+d8k0ZKIKUxIHqcSsaZOP3fni3ht/M73S9b0Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfjmvZeg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZXWDyCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9300606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfjmvZeg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZXWDyCD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pT1K1385013
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:23:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=; b=WfjmvZegHulMFq7M
	PfhbQzZjEI+qs9fvQtfuWwMwr76cbX6ZoJYV/XKmiWw1AhFSqU0aikV0BPURbZRI
	cr1rCEshwM4BZPS5jVpcLhh3QJm8FUf5Rlo3g3uRuXM1kAnzbaAkDGLlENSP0gR4
	Wvu6pqB8zIgzZbL49yiwUM7RJGbz1eyUtD/mPt2LU/6dQrqJpl8EbdPiDup5tb10
	jY2cJrWaRBqfkQbi3i7zrGh1GnYxXFUJTID7/9Rc3fU2/ZbC4wV1Utx1W5/du9bV
	9LvQNOSCxcwqWcIlsfAbhve0n1i9itAsToV3QJAW/NuHamfOZeEmwQFezjDPxtE+
	gYqkUw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8n7jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:23:24 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so717568485a.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 00:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841404; cv=none;
        d=google.com; s=arc-20260327;
        b=r8tZ3oy8B1tcoNnZqdlydZDzHk3YhZHMO4CA/1T0AVZS0cJLiEuGUZ9s8S6pJH6zTz
         zH/FcdyPoUTJMywEJSXZd0qNMQ7j6PSeYMUZ8aViNgAcQ0djVV9Cx7+mszYN9eLFUvnI
         Y2jiDvJtot6fPtBj0JXe0fKpfWksgYgLay07iPoCImKxD4TiX/b5RvOKis+UI76V46kK
         LqKApd7P1f40j+zIx/1HM3z0Ut0phYvEAE2Y6raePFE0uxyM//0gAVJC6dLpOpre3a0S
         dcsm0XA0AMWDyBApyyZ0nj5SAsTwdlXttv2kIas/daGpkVgI9uYCP7xu3PVVB5uc+321
         w6eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        fh=IliyxTxNCvkQu9Ubj6hjXq4vTL9rEcRjqQP/rv2vNYk=;
        b=K/x6jk1K0PbZ1f5Hjk/bbeBKe0xTA6HJfJSP3uHQgbNmrfbs+8c7lK+bwusGIU1E/0
         hd3MnAB0zJy6RZKCwRU0Hp2DqsFvRA8zwLML+cTDQgCSA12rO3s1ICrczcqBouIZKV/o
         2nCmdWER9UD69rf7aQVS4VLTW9xYNJm6UlPKt94R2YpGvILYIpgnhqrnzrcVN546NWKm
         Wp6eA4YAw43H8DttUJkNi3iEbrDlIgMSNI9YPZ9y8RK1HmWC6WjlP2uuN7oOoxrwfnt1
         XebRwvCj1R4R3zLkShPpriMB2o0dhpLQ5VFcHT9vEOOYHI753yntoCkNIRIbnrfbERyq
         p1Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841404; x=1798446204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=jZXWDyCD+hcKiHNCJL3SBOvZrj1brQ2EWWUru3VZtxU1djL9tQNS8wtUTC4lDWCcdI
         oUl5rMTBm+LshTuyuv9vwAVdtR69axJ8+CWe2m0PTjJTggcIEHqyxTwRi0970yxkCB69
         7dKvhoslikUG0A5uUPJbED96KkrvcMsc/R/5POw2m+2uG0wCW2MeKnrMYgrEGb52DrVf
         J/F45QHifzO36W8mMLHRuWF5qS+PZezHkPX8FZINUZyxqHhxbXfP6D2yuJ/lsYjNHyk0
         jXTlr+CFnawhtbIuEB3iQFYf91e73a3zyWhYyL62rrBetk7x3IHXttNdVRg0bX+btBse
         1v9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841404; x=1798446204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=dBE1Lr9m+PDZhe0s/OaizttAFOgo+fBj5mRqr7kH/d9ERFoHZRBscTsiJYxi+0w9PA
         O0ViQXkxQopCgt/wvlMzc3aBLDSYb7L3ZVIbP4wvA8RKFlrAUZEEPxMhEKysw0OP/Swc
         z8aezYVVvmh2g8mpCuDlR0ugcm6T3X5TV+aRjqWgmQS9PO5I8S1v/svBEBtHgSmkrQNT
         tug6+S/GKt5ZLUdN2yfcmx0Lxs7BfOLNLiqvg7nnJfzgdomVF4/nu1yM8IB3Eu43GefI
         s4AFhohHn5eEol69aLz/KTUjOh7WoJqxm8ejSi3uT6QVt0fnUgvZr8r5mvXDusZQzJl1
         7L9g==
X-Forwarded-Encrypted: i=1; AL+hErF9f3AX4nFSPKrEHIuAWvqNO+6jn5WJhopFvEnTtEKA7+DawivmdRktyE+vEb3Ew3Zy0dYOmiVNS0MpPCmkeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjpR2a2Rq91O3HLTjp6dqOTWcg8XMdJUZaGhtq8os3W+8v1WJu
	WnJPv2e1+ZFzQvRyLETPUsDOQdZbiPcrZGtFSwJdw5o79xJm2gja1ybibR16IH1iGaeJrnXs3cQ
	umd3OwAPWD3Y+taUwa4OpRomqnYf5/o7YlhfzorrZlS46DchLr8TPoYTB7nLHjgwB8fS1i1U1wF
	tVodqEw6oB4Oi+ZTYETi8/zl0SKsLuBvdPbPPy081Ao+DF7fFwJYWr
X-Gm-Gg: AZFdTZeQ4W8quMka+rWaqTxe9fooNrSE5be6hfME2F96OnKMAuzfpuN9ac2oP7Kssri
	/fDuYSO4Sg5XoQMkRmxeavmyjWYBfsJfWhmb7llbrRnNuMTuzOzCI9UarS/58zmXIoFkIMZjlQu
	QuZYy/P8QS8LakikWkZoZGTX0KeHJOZbXBpKAnVLHaGFtJTczWX90RCMv+mZjmM6vqqVUN5j20b
	U7+xkm/YeZI4/Hqw3iiBRkY0qaACF+IhDGRa4W7m2W9+TbamSOnaCmRBJKwFhAobgjHiAL7sFjG
	HimlomTwblyNJjRetPt+viSrSC+X2tjTLfR+kE4=
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id af79cd13be357-951dd5b7034mr1234644485a.50.1797841404081;
        Mon, 21 Dec 2026 00:23:24 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-951dd5b7034mr1234641785a.50.1797841403659; Mon, 21 Dec 2026
 00:23:23 -0800 (PST)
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
Date: Mon, 21 Dec 2026 09:23:12 +0100
X-Gm-Features: Aa3M54rlH8pTU1h314XouOpKCbqbyy7lUcUmRYy9g8c5WvtNv579u0TQo0BNPyQ
Message-ID: <CAFEp6-0AznE+TQDbeSikisqdx2WeKGjKqW8ZfcmNOoM5XWFL5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: G0zlpyjbRFx_7oemGr7TfBhohMuhcc3P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX5p/bkmYBsKrO
 avhu9x8iihIteJ07DH+pqFq2jLKu4ALK9bbKhTrJCxa+bqeJievvWeT5AXU4/Wzz9AhwGzsRYkQ
 2MUPtz3D401p9ujGEXE9r7kqYY9NhRk=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28e1fc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=VuIZg8p9lIojdXLxNgoA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: G0zlpyjbRFx_7oemGr7TfBhohMuhcc3P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX9hC5fAViAVuJ
 5Ut839FlW+C1nXQ5dM29daIHr4oYCJPh4I0oksVXMsGbbZk+/qiizhpnz3fn7Y4a2FxFgE1FIFg
 zU6Vd9NJtEHRmKZMIGoBJzZX2fQSQtjCEILYHJRKZmKoa9vJcvl7g0ayJYgUt812OM8Uh1L8i9+
 Ityd0TPYRmOcxXGz7rgV++BJ9ctewZHy8wXXJkURwnbMLpjacCrMp4SDhkwq+vawewd1Xpl6ejJ
 lwypqdRRw+LFj++Rd6meYfQTMRfuAOs85lA7VjPXTWWSWA/hFmSvUg8eSuiELo/52QiCZ7VZLEJ
 Z3n+BnDpmbor1AtDqwMk28JWmpgTnshepNLLPpnbDiZqCh49cf6sZXEOWwDmrEN7Jo7No+ryoAp
 Dwjs8mE4J1ZZLMfqg7zSCCy6zEoDpHmk229i+Sn67SdlP4eZIMyXOeUV/1TD7huT9Th3CRixhcx
 LYsHMdCgmJobFhSTM4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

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

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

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
