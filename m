Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149124;
	b=Rk9RKJvLrkGGc5LkLzAnQfySdB0mcoZP4K3rJJn79+Td8eDjaHTq6JjTFD9Th2tohTia
	 4bVLTFYY6CHDgtxsN3ktrDeEvFNlCNX3djMEqX2IZ+sv1COIS5nLIUvDFMGAszNj222YT
	 A1s/TwZx10m5ieK/8O4wIF1PGbSYLLpVyxyD3Fjp3h/lP3pHHQDjYDtf8pN5sjRwdjLuS
	 jK6BX6zymQ6Lp0R245TP3E5IDoqAL5zswNYXezVyYewHaCZWShZM8bziVz3SKjW38bCJq
	 Se8t64ABYOmKu8BAN7PkE/WtOK14Scpr2i/KomGCpmUd4utzKxEpBCdAGE5YQ5ffjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=;
	b=3XsxC8dw/nVJdDGYeKvKg4EKQ4zPnOePoBu1iLpSLT6K6Yb3NObepBhdf/3FNQCJscta
	 dCIv9JCgO/J9mPSdCYWLvkCAcUVODpVCYhg1VCgrKoxHMKsn7OR8fbNyY95yrk8c6vHJ1
	 6zp1zNdcwpcuIlPGC9DrcWetzJbjrsv+L0rJI5KDCqlCh5n5fdjiLN31IngIAOY3tup98
	 vOSlqyw09ovxY1zSHRpDO2InI/xBnQstgE1NVzE4exTluYyL7bH8gbroiTDvI2mc1LA3R
	 iWQFOcoMU9UY2/mWXB2Ew6PsAdQTnmiI411JYXph2nx9mCbeleNXtidx3yw/5u4jv6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oq8MYFgY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B3KxaiSL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824BF606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 18:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oq8MYFgY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B3KxaiSL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ICmpT1893179
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 18:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=; b=oq8MYFgY3nzqZzJm
	YN7aoULxdFrwOWifybbMjpfU+yh4FJ5DET3+0n8TgP7uKn1m8vD0brMF0S1Y0/Oz
	ZVrdYknzluwX4e432KXPqDnZiSWsTRprzAJxt3+YEftOVoSzjtMKuJt52JpRpf+Y
	WHeus5LwYEhE8PHYZio0hCN/Y5/XQoBI1HE4F0SGW7twePx4nSAmB6bxINJFewGc
	9EcAkgYBctZH0IA0IqO/Eq/BWuUJoXsCg7941HeRoUpQYhUsI/JeXRdbE79OJQ8z
	aQfqkFIhLvkkT1NppUW3UtbkKwK2HkRCL9vK6VrBr9nHPj9dMG4sH8KaVhljdDfK
	r58GzQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj012e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 18:18:43 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so13390532eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 10:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149123; x=1796753923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=;
        b=B3KxaiSLsMc8Ly6ogKG4isRVosURl/FJsG88Hx61gC9nSMk9CJUcf02bGNSRIX0ceX
         06ArdFjhP0chUmGiXTjNL8ttyG8+nYJZSe4K1dQmZREkSRY1vJ133p0W5ZnNZ6Syj73l
         o+kzdfy6HlMzLPtCj+zSYpFqjA/vISICB5kSjw/rR/bRgsEEm8V/1HaCvNM27nLOcR2g
         dzYEfXfSbwE87qHd3BNcs1v6iZ0AvT5ziPHMgiwWdQF5Kr3bLaFslFx3PBk5EMONcki7
         LGKs/FfNJrwRX/pmBk6PUHUHr+7XArs/40+EHKo8shttXeLbPDpAGZ9TLks3KZxljRSw
         eOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149123; x=1796753923;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=;
        b=mQ5PWGNTDdVwY2LurPeSEmxt27VzyGhu0TInYq5hrvu3NdeQxuVFeEYE453lW6r2n8
         gLYJsDoYzlfCmCWX2r4cxh8hSv5dxswttVNG9j4J5CBS3fJpVQxM5k6m8VeDSFO8OSfM
         jJS4XtHfoIp9P1aFm5nqTZa8USoSspYuDM1AH4N6KVcifQqur1kMp7Bl+S5HSdydAQH1
         4QLLJYJ5G3iQc40rg4GRFx7wXrV3oHbXyCnIx5fO0qeuxKBTBl4s7ke3F0PZJq9OANuC
         5kBe22ELPNwh8wPIuMd5QqkKADiBR+jdG+7P5leLx8uJ1M1IzvxGT2Alm9N8dB81Cz7D
         iGpQ==
X-Gm-Message-State: APuU4Z992Rr/N62FkoOpJTkXkIyUrHcJiJLaa6+7adj/pxmDdnm70Rdb
	6psY1WtE692YpWnqCRj1o4DjBPSZO10Cu/vmfZoM1t6P13B6NZuSK/nSI5gh1J83kTDwO/wvFSY
	994/S/e/0UzGrppD3tXgI3o3J/4dWXzEwha386+TYONoQlh8zn8lkLcXJJqGVIE+1KXVbvw==
X-Gm-Gg: AZFdTZchlpJ7laTzPFtYUUaHXv1aIfe8bQO4zxFgVwe7RJue6vuRvDGfcyXcxO6KdLY
	AFwaI1R4zfS5XFwhRlLbK/C6hUlI+PoC2D7vIbInJSoR9veJDvDj02qRqyNPFfwoJzPQZnWVcH5
	vdvNdcPHYhn+9OUKKK7e+1L+c38e7JRXISS6BYYVrToX5TDSee/Bc7NqnLMqksa555Swq7qkK+M
	PRhNLz+U5PgEWhtSgxzmYtvHH88ulNTGMW+6sNhEyuaT85AcnQ7cxRnN74ZalrogYFTg1GB4tNi
	d8nxp/JuxbR1fDJSTs0BDXY2iG3p3AvjL81mT2J4XYKTDUsgcfEULUN/fUS8pcTyhjGRf7c8G3A
	/Uif3dbpIMfl/yH1jK9tW3rD2ez1DO8oAXr36f6GqDYKPpGWpnzggoX9HEzxOFucBX6NhsJRQ/9
	/a1N+z0orEEdYG9JGVVw==
X-Received: by 2002:a05:693c:6010:b0:382:105f:e7e with SMTP id 5a478bee46e88-3857170e441mr44271965eec.36.1796149122702;
        Tue, 01 Dec 2026 10:18:42 -0800 (PST)
X-Received: by 2002:a05:693c:6010:b0:382:105f:e7e with SMTP id 5a478bee46e88-3857170e441mr44271930eec.36.1796149122045;
        Tue, 01 Dec 2026 10:18:42 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm118260538eec.14.2026.12.01.10.18.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:18:41 -0800 (PST)
Message-ID: <fe142d02-5414-443e-9c9b-9e37361d3d10@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:18:40 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on
 disassoc
To: orelmz@gmail.com, Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        "Claude Opus 5.5" <noreply@anthropic.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0f0f83 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6gl_cCoBAAAA:8 a=8wIXE_pR3Rf9qozzn2YA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=Bor9z-CvbNo2M6AZn8_k:22
X-Proofpoint-GUID: Mg3nh9WUQRQuz3NH4quth8adU6gcB7lj
X-Proofpoint-ORIG-GUID: Mg3nh9WUQRQuz3NH4quth8adU6gcB7lj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfXwggi3TYhE4er
 jS55kbBr8HGR4rlv+aSlY5hql82SbgDMTc15yjy4jTnRll6ttqdOVlKieW5aKSEmR4mMZgCXo1Q
 KBYDAEQKPFktjGz8tSIUIMHS1CGQqrc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX0h+81KG0Pdc3
 Q4LWB4qScNs0ZhN4kMRTe+ieKOnoMQ3JDs7zYkGNaD+PGO9ueETLCLn+SAHHTzK15bZe5fNyaeo
 Ja8gK9UQxzL4y2UaIYxG1ghuTXvJNQDQL/2l4k9zZjapAUBGLcmWxaonS8vnutuLjdJGZN4urje
 hSubv9fee7SDiUqwj36o8uoa4NvJjLdTGad/DGTp7IPZ4bSSZ+nbrb3vc9iWiTU2ala6vK/vRpC
 Ucr5aTfPgSgETLBlrJx3N42TzfGAFpVWHrLboe9zwtf/cifCJU9NvDdVQYmD3urTPmJ2D60t23X
 ZoAj4h72BHawhDP8Nf9ZhwHeaLY6AqFfMmxOam4Pmh9agiXQgIL+hw2JKJ3p7RKHYLK/n4TH7rY
 t8MRwdWmwdS50YPiLsxMFUR7jkcUnpTkgSMThtaB5GmuVei9khvPXRF/1VeMeoE0VRf7OVOiDrk
 TEce1a2wEAip8cwI1gQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010072

On 11/28/2026 12:30 PM, Orel Fichman via B4 Relay wrote:
> From: Orel Fichman <orelmz@gmail.com>
> 
> On WCN3990 with firmware WLAN.HL.1.0.1 (SDM630, Nokia 6.1), every
> disconnect crashes the WLAN firmware, which takes the modem down with
> it:
> 
>   qcom-q6v5-mss 4080000.remoteproc: fatal error received: err_qdi.c:459:EX:wlan_process:1:WLAN RT:3082:PC=b00c9af4
> 
> ath10k_bss_disassoc() resets the TXBF vdev param after
> ath10k_wmi_vdev_down(), and this firmware does not cope with TXBF being
> changed on a vdev that is down. Reset it first and only then bring the
> vdev down. A failed reset no longer skips the rest of the teardown.
> 
> The crash was tracked down and the fix written with the help of Claude,
> an AI assistant, in an interactive debugging session on the device.

I've dropped this statement in my 'pending' branch. Current consensus seems to
be that LLM mentions should be confined to cover letters or below the cut.

> 
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.1.0.1.c2-00717-QCAHLSWMTPLZ-1
> 
> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>

not a linux kernel tag, also dropped

> Signed-off-by: Orel Fichman <orelmz@gmail.com>

I've added
Fixes: 139e170da98a ("ath10k: add TxBF support")

> ---
> Tested by disconnecting/reconnecting and toggling the radio repeatedly:
> the firmware crashed on every disconnect before this change and never
> after it.
> Only tested on WCN3990; on other chips this just moves an existing vdev param update ahead of vdev down.
> ---
>  drivers/net/wireless/ath/ath10k/mac.c | 15 ++++++++-------
>  1 file changed, 8 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
> index 8e604697d..fe9e7c20f 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -3198,6 +3198,14 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
>  	ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i disassoc bssid %pM\n",
>  		   arvif->vdev_id, arvif->bssid);
>  
> +	/* Some firmware (e.g. WCN3990 WLAN.HL.1.0.1) crashes if TXBF is
> +	 * changed on a vdev that is down, so reset it first.
> +	 */

I also dropped the comment. If the original code didn't need it, it doesn't
need it now. The entire driver is full of code that must be ordered in a
particular way, and calling this out, especially in this manner, just adds
noise instead of signal.

> +	ret = ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> +	if (ret)
> +		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
> +			    arvif->vdev_id, ret);
> +
>  	ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
>  	if (ret)
>  		ath10k_warn(ar, "failed to down vdev %i: %d\n",
> @@ -3205,13 +3213,6 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
>  
>  	arvif->def_wep_key_idx = -1;
>  
> -	ret = ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> -	if (ret) {
> -		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
> -			    arvif->vdev_id, ret);
> -		return;
> -	}
> -
>  	arvif->is_up = false;
>  
>  	ath10k_mac_txpower_recalc(ar);
> 
> ---
> base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
> change-id: 20261128-ath10k-txbf-disassoc-e2dd51ea42cd
> 
> Best regards,
> --  
> Orel Fichman <orelmz@gmail.com>

Pending patch can be reviewed here:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=86a490d73d8d299be3aece112eeade894d1d7914

Note it has a link to the original patch e-mail thread so all the stuff I cut
can still be referenced via the link.
