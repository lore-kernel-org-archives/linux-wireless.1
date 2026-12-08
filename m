Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796758677;
	b=07ixXk3eYEGuKjN9r9xcwnuNuYkiFQJVOk/8wKeFNBwJcQ4Bw72by0519OBYt+v339+v
	 pwSFo+rBQIXRjvcXuSis/FpHxXLSXGGamulMsfBw5v+ztJa3yc+1BXuQ59dW4FKwDLZdu
	 cbPQi5XYBorrbbfbk/YRI0lqFsB9NiF5n187P+41SYgSQtzZ1Q4PKQ7VjBdOZF2Q+Dn3I
	 KsrcXuCsWvS3CKisSD9kW6FX8aAziGj0sDW0OkM1PfsDLex5jvJHwMmqWSjZFKSA/CcIE
	 c28GIhLad6eAAvMYSQDL/aSoNaTALTLSrKya5R1AebponJpVYEbRBbZ5zc+krh44etg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
	b=3An+Vvwi/FRKxlwIhX052gutKa9C4Edlxn+DyJufVkyvzypdKhP2XJVDsPRkHk2/xPMT
	 XMIcrgEeZEfv18rkYGE9cZa60KPcyoMwqnvZqtoqmd6tePKdOB5kJMeP2bRuE7DMIcoXo
	 lVctyrubrQkWyZCt2LFOkZfMZyrkdodA+/fa/8fRy3gyIsYYZ6hChuMNWBvypAoLpMpkU
	 srcZ8stjEONSIgW/HnJZkVa3Xs5rtngYRBK3HZuvoa6n3ogN3e9a849yyGSTLDepw2bLn
	 s7OZNAxye1rOcM9E2cGj1uRWCCvBjMDNkIPXqelO9+isVMSt6/c+SGgb92mVGAFEYyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8uMnAAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZFPNdzl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EB1606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 19:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8uMnAAW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZFPNdzl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqXAS1005485
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 19:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=; b=B8uMnAAWG6b89qz8
	D3bbTgBp8SZl1NjuY5XHk8SxvXAeqWOnH1HaMmnEvywZ/zhLJjHkFJ8yr1VhCQo1
	69phffNLaczCstInBbs1UuxC3rlpEVrodxlh4moPFr0EE3HhPqHquaqdVEsglxmD
	vkJ3X9ZqOv7bwAA8N0EI5ds6dtsGTkfbrBbLhajiL5a71IU40+Zr8hIB/90YhWeM
	tmOj8QxU1JqsJfXcs+rsGXH5FJONBftWJDDS/k9NN+u4ZpWBLvNoknokcy49ywgb
	igodw8KvBOKG7DgaHacQJc5zJ0LgyzLrDLnsuG2KUaoWQb1Uh4ZdcncPcFHbW9KS
	FKxJeg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9heg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 19:37:55 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so246376d6.0
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 11:37:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796758675; cv=none;
        d=google.com; s=arc-20260327;
        b=EkXhjnUthM4GiDK9cwEJHhXoWKBn8ffRwb2epjyeONPVOw/YGZKWwRP9eIIpb9fZqP
         f9PoUBUp94zr/7YsmSWMEy9wpSLkWQLmHs317FS+guSCa3A3qREabiaS1NjqM9achng/
         wMFm9hut4obGX0UTMpIZdnfEJWa1GQhC7/Q+HXrhcbZqi0RPtk1rVfhw3/RONlt0I/WY
         ZT2yemQn3kA9yefAhXprlK/Wxb5A01LNU4qbZXGtC4/phoYUxhh8dKsOxa9Bqj8oO3tL
         dQxijRYbf2Bv84NmkvkJVqZWe9EkNbGd9Ok/QVq7H4qwnIhhc46oDRpABk0gnGlZahyz
         dDKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        fh=S91QpMIEKhdI6f/EE17V4XJYyyU4AXu3+5YC3T1/y9E=;
        b=kwRWo4XX52Wv/75l5rO3Hdp01TXHbAmn1OadohZapPGaGaQILx1wS6s/px7HGNlg0w
         Abq+9QVI+LQEYbuS9j/azt98cO1gJFXxyK8bs/3uGHCMiobhXCWPBaJ37i1/Qzp/Zg8n
         Tx53+y/liqMu6cCgMl3FIpcEHNzqz7ci6PnVGc+2SPv42GiBLAbj/1DATchBo1npiGYJ
         UENmgxRwf2vzy6V9QoW64rwuwz1EDe7yv9RPPkHFlfzg2bO181IbUY8wTqdF2+erdjwV
         HEElw8f45QDJsULJM3UgDOApLGBi0UJL3GPYwPYMl58Lz0WQhlCvyLOz/AUOYi5eEB0L
         48Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758675; x=1797363475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        b=PZFPNdzl0bLZtCCZUgoPM8eiV1wdGVpWn7pZkca3SDV9g/l/ZE6egzVZbyl/mWdblw
         /aUFNTkLe7YBwJpjRRGAf8E+TUJDf6vqAHvwvQ8gDFqlLCF5yghLSDv5ETSTs14MQ/pI
         o5QXHWY2gKn0n9IniR50cECgN2NrJVO2UcdzHHD/d9oiXa6hWxINPLfDZM88MIrapE4g
         NC7TVcS6u0JgXRr/0q6/y1nZt9Ct4KNChooPnHQtgvWFKxpkRhkLBK0xlTdiITzKqnGj
         Da6qUXwdiDfOtsjNrAAu9DS0A84qTxwd1pnhiq9mO5fpqcLqr7F/TWxv+TaIVOhM1c3D
         fTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758675; x=1797363475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        b=GCRBg4UEK/PDs+p80dmAQ34mGZV/TfaIJej69PSi8tv1yiCWjXSS0M49vwr3HmVm4O
         jqO9PzWsjDj1D3ROkcWypAjlW6LhkRAsz6J5BUYnzGMzwVTgRRxS2LNDFNre4rEWKcsY
         YSYkkPUt+eGtTOtNq8aw9X7h8oof01hX9eZx7KeNUWHmCq0bPvy2x+e2hIHWE1CMpPCE
         sAbVY1sCnIMzZLsf6NGrVtPlnj33vsxyV5MJFIlzZWms70khI76c3iYRkxUzNNRCLBiB
         D2GHHUluZqrP9Zy7Uo4aM6TIbd5NmYHS0mZGIFY/adaW/dA0LxNigIgnfBSDpi3K/wck
         cIYg==
X-Forwarded-Encrypted: i=1; AL+hErEP0DGBnw1ZjDyQDMDUEX5jqRlIwMj3f945nhdeMz6c5DovA79l+Uomm5om+oHEWcIrOXjyoavDa7tqtvuARQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ivENn/P4ugVL9fUc8LVnsEzZnvMc5Lf0nEZR1TZTTlJP94m9d
	BNYwoQ8MtsB+3NmM3CQ2+wnM497bOwD+Pif+EV1KTr6SqcATt1WM9wN0SYVhyiT68MfJIrr/r6n
	0hqFOxyukBvEvKMxQ/KJEu22YM6IXvOqAF6CzCLIx+g96XBwcsd8IHwb8Gl8oMqv5WqvKI9pwea
	Uu0ePUS9qIEmH58+OayLbNUAgjNI78T8qXO72F6VQVJHr4
X-Gm-Gg: AZFdTZcmGmFmp3PLuyvvoJGse+RXK1KyR8zwMghy6Ennn66pvZ/rfrrlCPdZ5oAG6xM
	GeyG83EW6q6Bt4eTTBgKHkme68hDAOU9UXP/ayK2FxzmNAb378uHZa7LWhiImWqkJM+zghQAk9i
	mR2vFj162gN0jGeCF4OztzywoSZJXmZcpd2BQArKaQzllwmq9SA+eW5EMfOss2dMnbxQ1554D0y
	NN1fE+b+VLSG9OnKP1nqNAyEeSLk/FKMEIwvmpzECSBeGCVaGv7as9w65QWETwN0PUm8JpjuhM=
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr109860985a.38.1796758674723;
        Tue, 08 Dec 2026 11:37:54 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id
 af79cd13be357-94ac2d4d0d3mr109855885a.38.1796758674126; Tue, 08 Dec 2026
 11:37:54 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 20:37:43 +0100
X-Gm-Features: Aa3M54qeETAcHT2HaARgiMaEuSV1vj9ajOXPlPK0SbBDgN1Jqq1yRfCUxG_aUak
Message-ID: <CAFEp6-3iyxr8w2aY90o_kLwS=5nq=5YkTnLosW1C9L7p9WaWaQ@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every
 firmware restart
To: Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org,
        Linus Torvalds <torvalds@linux-foundation.org>,
        Felix Fietkau <nbd@nbd.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MSBTYWx0ZWRfX7nJJBKjPT7wW
 2HldhrcossWfSQv9/K8bU0fZgvbyN9Cf3f8+bt9rXOuckijbY3Bq1G/UQfD9TBwWCE5a7xB+cvj
 GnE3IzW2IMstz+Dtg/+0yfi0iLAwVTPFAGZdWZKT/kIpIEgso5POxSHPuZchuRyCe9AM4sNPq4J
 XEHyNzMMZ0T8ObLFN1rCyNPydfXA4twHrqz20D5rpvYjuIQV7RlshQDniBPrksiMAjS26uhYM54
 tk3nHKRHqjFa4Gczl3oDf1IY2Hb7ueGL/OV/Q8JZzbICghMYRGkdE29cOgxzhth0Vc+5D7Nfz3V
 zlXYe/csaKRlWXi3hPwtNVueYj8zV2m6NUqa0xpfsfw1zgjK9MAZVJ6TCJvC9rl93m/w6DxZ8kO
 1jEvRGDtDja1B4V0xpLPdzf81Gye0TwAMQ4ClasW3ygWO3WIE2PR3ftKZRxCMgyF3ToYAjLPIVn
 ybJ+bSuDkAthP++1lDw==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b185c93 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=Z4Rwk6OoAAAA:8 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=j__1CL7zAAAA:8 a=EUspDBNiAAAA:8 a=4Z97TOY0fPTAvG7S1G8A:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=HkZW87K1Qel5hWWM3VKY:22
 a=Io99mceB8cF6H2aLTP7N:22
X-Proofpoint-GUID: mpXsro37R3KhL_TV1hO1vqg3fwkil0WW
X-Proofpoint-ORIG-GUID: mpXsro37R3KhL_TV1hO1vqg3fwkil0WW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MSBTYWx0ZWRfXyrQtmYKuQ8ec
 wvYrnpxygsAuudxZMR9d3Kt9rNJRB5dkw4okRldKkAzedAbHPKc9p5pgCS/iCyvQanrZU34zk9n
 6qk8cTisHAdJfpYZTC7n0jNY+hy2QSM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080071

On Tue, Dec 8, 2026 at 7:17=E2=80=AFPM Chaitanya Tata <chaitanya.mgit@gmail=
.com> wrote:
>
> From: Chaitanya Tata <chaitanya@dotstarsystems.com>
>
> The firmware assigns the 802.11 sequence numbers of the data frames a
> station sends and, outside raw mode, their CCMP/GCMP packet numbers.
> Both start over when the firmware restarts, but the AP still has the
> old values. Its block-ack reorder window drops the frames as out of
> date and its replay check drops them as replays, so the station looks
> connected while no data gets through until it reconnects or the
> pairwise key is rekeyed.
>
> Commit 2c3fc50591ff ("ath10k: Trigger sta disconnect on hardware
> restart") works around this by disconnecting station vdevs after a
> restart, but only on hardware with hw_restart_disconnect set: WCN3990,
> and since commit 13781efe819f ("ath10: set 'hw_restart_disconnect' for
> qca6174 hw3.2") QCA6174 hw3.2. Nothing about the problem is specific
> to those chips, and the PN reset has been confirmed as the cause in the
> discussion of the latter.
>
> Disconnect station vdevs after every successful restart and remove the
> hw_params flag. Other vdev types, AP included, are not affected.
>
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Link: https://lore.kernel.org/all/gmail-patch-mxdgikns.j83zarqvktvr@linux=
-foundation.org/
> Signed-off-by: Chaitanya Tata <chaitanya@dotstarsystems.com>.

The patch/explanation makes sense to me

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Compile-tested only (x86_64, W=3D1); I don't have ath10k hardware. The
> behaviour on WCN3990 and QCA6174 hw3.2 is unchanged. The problem and
> the AP side (mac80211 reorder window, replay check, block-ack
> renegotiation) are reproduced on mac80211_hwsim here:
> https://github.com/dotstar-systems/wifi-fw-restart-repro
>
> Based on ath-next, which doesn't have 13781efe819f yet. With it, the
> QCA6174 hw3.2 hunk in core.c removes "=3D true" instead of "=3D false".
>
>  drivers/net/wireless/ath/ath10k/core.c | 17 -----------------
>  drivers/net/wireless/ath/ath10k/hw.h   |  2 --
>  drivers/net/wireless/ath/ath10k/mac.c  | 13 ++++++++-----
>  3 files changed, 8 insertions(+), 24 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 2010790459a3..2a7ca7109c8b 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -100,7 +100,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -141,7 +140,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -183,7 +181,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -220,7 +217,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .bmi_large_size_download =3D true,
>                 .supports_peer_stats_info =3D true,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -261,7 +257,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -302,7 +297,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -343,7 +337,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -388,7 +381,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .tx_stats_over_pktlog =3D false,
>                 .supports_peer_stats_info =3D true,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D true,
> @@ -435,7 +427,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -488,7 +479,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -539,7 +529,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -580,7 +569,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -623,7 +611,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -665,7 +652,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -699,7 +685,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .uart_pin_workaround =3D true,
>                 .credit_size_workaround =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -747,7 +732,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -784,7 +768,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D true,
>                 .use_fw_tx_credits =3D false,
>                 .delay_unmap_buffer =3D true,
>                 .mcast_frame_registration =3D false,
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index cd468b24bd33..91adb8bcdfa5 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -630,8 +630,6 @@ struct ath10k_hw_params {
>
>         bool dynamic_sar_support;
>
> -       bool hw_restart_disconnect;
> -
>         bool use_fw_tx_credits;
>
>         bool delay_unmap_buffer;
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 249d12216983..9501aa15fcea 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -8173,11 +8173,14 @@ static void ath10k_reconfig_complete(struct ieee8=
0211_hw *hw,
>                 atomic_set(&ar->fail_cont_count, 0);
>                 atomic_set(&ar->pending_recovery, 0);
>
> -               if (ar->hw_params.hw_restart_disconnect) {
> -                       list_for_each_entry(arvif, &ar->arvifs, list) {
> -                               if (arvif->is_up && arvif->vdev_type =3D=
=3D WMI_VDEV_TYPE_STA)
> -                                       ieee80211_hw_restart_disconnect(a=
rvif->vif);
> -                               }
> +               /* The firmware sets the sequence numbers and, outside ra=
w
> +                * mode, the PN of the data frames it sends, and both sta=
rt
> +                * over when it restarts. The AP then drops those frames =
as
> +                * old or replayed, so make every connected station recon=
nect.
> +                */
> +               list_for_each_entry(arvif, &ar->arvifs, list) {
> +                       if (arvif->is_up && arvif->vdev_type =3D=3D WMI_V=
DEV_TYPE_STA)
> +                               ieee80211_hw_restart_disconnect(arvif->vi=
f);
>                 }
>         }
>
> --
> 2.43.0
>
