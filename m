Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571433;
	b=ej5DAbfnNII+O3oU9EEgMRN8qPuohQfRycRBv8nVlEkbuN72Hoh30zvXcAPOOsomghKC
	 19ZGPnk4eRsjJKBlKx2H5HO5+3UOHqxvSBtUq9BueOHoUVBMecIUFmHBKWU9ZpLw9XuDj
	 vtZc83C3G/8jXTdSup/Ea32+sAEsF+YKet8YfnwzsKc420EIyOJqqMug2FUjpmNAH3rmc
	 E5QvgwJiyQwr3B71KJhNA4RxDmoD0bcY8sF1qzqLDdr3GDxJRBSloU7ApANrXYTiojjxu
	 VQBprlrixopEWT2Dlu2C4DLhDKz6sjzbkKXWzhYG2dUoHaBAFB1Mq2OJ7aDEurrYIpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
	b=G94pm6ECZNyWp9ZiNseK8eRjt8sLg0YjhvSR+nDWMsixtFlhDfliOrpESN046/3p1r1J
	 AKCEJZG3wR3MfZuvlTtFb3pJowml1Xh1B3ZGVUxynusLyP/ti7zDqXS+vgXbInHc6wfuc
	 T447HiMw7bw6OYmEYAuCZ6oC61wDRs8897olCt+QnVZYjJBnUWHIfzBU/r4yVJcWwgSo3
	 h6ROG2KVaTvqvj3tAMh3CursvcloqkhBTsgmLR1n2PdqBVXao1C0Ilj7JmQcbxqnxb7ce
	 PHFRUvk/CUWjVfT76v2sXQUyaVrZG0jAz7fbH41pHbKqpXE2XnpnkOJ6nVRpFyNZlrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B27606A68A
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B27606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de557d8be2so2108385a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571431; cv=none;
        d=google.com; s=arc-20260327;
        b=bclpuxcC201pnQY6JXyY2Z+SILKFxAV1GTCsaEQW+Ged2Ifzpnxz+we6QhDUYzJxNI
         BAmy1+0GDpIcO0lqAGoyRebKgDhkt/EZeMZVVHZx0NEuskLHKsQb3J4SiIaEM/Od1fOw
         sy4QDlFAodRP9L4TBiif8AgCUbBiSyRNpANHCyNWXGTbuuKXxPV1T5iuX75GngnDyk3y
         Xu34JFMNMt/IywdAh1MMaeZXUmIdUovJqROdV7JzSle0eANq1l969cpEjJubgGG3/8vK
         rYdbfzyoElVRwMU4lEFC4NcGTnzvWSqiCAgORJNyFKvBFRFCf06QV4O+KjKc8ZJ4gqxu
         BC2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        fh=h30NjHulkQKLeIMLJDV7/dqDY8pDXJU+sSPVbJB1BDQ=;
        b=jwmkrLEnh19OKuipxkXqxHiv61gCDUX1XPhTLOh4zSvlhAvO3O5K/FGRESiIvhBZMN
         LP5k06s9m5LvNwq0laWUcLCGdXmGR/VpngGdV7y1/iophvAZBgmZg9UhMPV59A4yeL/a
         TqB5eEG69JlBOh+z9Ek+CUonbbrYqyjJf97KSzX+1uthNnJIzkCyveWD8Y0VehiGCh/E
         WcHkxi+/ia5GkshFA1bxhd36RlxQEtO6VXXSRUoIg4RNv1+w/PC+raRxqp1P7Sf5bLGp
         SPESmERFroTrxvKed1oRY9csx35v5SzDiHJYTShSA4+2dxi+DMwqXPscQ/sV0kgPsN/5
         GQ0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571431; x=1799176231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=AQVg2D7qm6h9vKgXT1IC7Zs80U6S2GCSKZcPn7Q+2WHO3w61ulDorKqcbfvt7oT918
         QDjzAZgIkEYBgIuLAw7tOCisRjQwXBu6KoPqyNrLP6cLod5gOPnMAecSqDCff9EytMna
         j6DPVR3XIL8w7KT9yo/gI5TA3/7V24oNJ3xD+N1c/MQmAoWq2hMdAtzvG/GdzgKgB6n/
         Zip64wmvO4zWtYz3r/cJCbHXlgVdJrfrPXysbYUAEsVXAJs1RiYH27oBpuYOYjG2vn47
         l8lkIYaDqkHrN4eVyKa2ANsjQ7XkSPTtfrTHDgOn+c2XGzBUKlu+oLmm/CX3+BvBJcz7
         0NFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571431; x=1799176231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=CdA4jdby2TjqwmOBoQCdIP3fueAsgycbgoikhJf5iWZO1JuABC4CoQRm+0VsKydJPg
         S1zcwyI5eC9WuTNK8ZLmpBjyiCTyWf+hRQRQA1mE/+R46g/53eLSTS5YD5fVLL1mOoR0
         6n2KlZ8ypRIHKQ92x8zqQwldNiT2OS3WU4KOL3WOOQGUOCHghlunDhFyDIWx+K8FqrB8
         TJ8mhT0WMi9seFIVjazwMbYleNTWvfwVYiT2BEEu1B/tUFRLtPYfdn+Xof1GZLT8OxpL
         Jdsf+0h9TbPPsZDognmqdAPYHTmoKyJW1ye/gx4SAJsA7DbAajaDd1gHygmxB1qHMWt9
         IYTQ==
X-Forwarded-Encrypted: i=1; AL+hErE103nnzBDGhoK7cANDbrY4EeMd5WrsifXPCF7M7n1q1eCwmGGGBWXHl5WXRsL+9jdhdmdLcm45Vxfb/LHHiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEo90jzY12zoTu4t6mMzvSH5fgk3FrIaSpCEFZW1fIjldHe2YzP
	3IJjKE+PoC/9+YLf1QF20uGHIkx4JiU11ig5Ay6laPrmZ5/aqdxox9XIjnygFdcuR4trB/40tgb
	4ZKlHRDLVJ63pJu2vqVlgyTmK58IK9Mc=
X-Gm-Gg: AZFdTZf45KmbDH3fDTZ8tW5GDABbDG45b127UsYRNEIX7yCVAskQFi+0BlR2p0ap9/V
	XV1ZOXG5muYFEGcYnx7KkzBPXymo4dLx4Fs3Yyog2Q2VIecTosgsC4lfuwbLLCtttIbiYT8KSgw
	EgmaW2TeEgzsOu+xVCFtL0W6paKp/zpX16F+WkcRicFqLdvP7P8QvUPJw+9phr/QpLBHdy0E6Rj
	S3dq8FHEcdX4DNgiqsGZX1GZ/YsDtCAqttOYNgvfIDJmO0hEj9lgRCTQ5tMWT/gg5L3O4jWS1yI
	SgbrSoZjK7i3swOomthkwVkltmh9vRdGggfPbZV1pbeecuiuedJ5GDKDKm27V/S6INDuNeDbvei
	ZrTTvM8IjdA4MLHuPpKY4BXv9wGsk2PAmY/3urso5Q2uLkz1/o/FwtBeq9aUClBN6IzVxZIRY4j
	WufgyqFSDoc0sMCw==
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6d2fcc616c2mr11380792a12.2.1798571430931; Tue, 29 Dec 2026
 11:10:30 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
 <azJrwjyrIkxkaK5I@gmail.com>
In-Reply-To: <azJrwjyrIkxkaK5I@gmail.com>
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:19 +0100
X-Gm-Features: Aa3M54oR5SJK0qfUdf9kSfGO8csrvrbPZqz_J8X63T0GZ4g_4WTAbKxAeh0i1go
Message-ID: <CAKy8djQSiYUQHZBS+NLn8M-Z8WpR9pH9TMKsDE9a1ZGRFZQsaQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: Gris Ge <cnfourt@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gris,

Thanks so much for the feedback!

I checked the Ubuntu nvidia kernel again. The patch does not look
landed yet. Noble is still on linux-nvidia-7.0, latest in updates is
7.0.0-1028.29~24.04.1, and the changelog does not mention
e238cb144718. There is no linux-nvidia-7.1 package, so the stable
backport to 7.1+ will not reach this Spark by itself.

Cheers!

Vincent

On Mon, Dec 28, 2026 at 3:01=E2=80=AFPM Gris Ge <cnfourt@gmail.com> wrote:
>
> On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
> >
> > Adding one more data point, this time on aarch64.
> >   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1=
-Ubuntu
> >   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/1=
2/2026
> >   Workqueue: phy0 mt7925_csa_work [mt7925_common]
> >
> > Vincent
>
> Hi Vincent,
>
> The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
> introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
> backported wifi patches from 7.1+.
>
> Anyway, nbd has my patch merged into his/her branch:
> https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83=
d78ae5e8f
>
> So I would assume it is on its track to upstream. And the linux-stable ro=
bot
> will backport to 7.1+ as stated in commit message.
>
> --
> Gris Ge
