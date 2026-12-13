Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797134705;
	b=g7aKYAt1dfugRYy32iNJG80lnFt4vRv2KuyIFCP35H8Js6pe2ujiDxCBnp0mO5ovGILK
	 eSDbuVpjxbjedpT+oGPmEnQMG+Mbj38GodTuigS+0C/Dij5H1gLNFEg99Wp9HsQDtoi6j
	 lt65O6Cddgmxp5wVjzob1wHSHEh/BDaz7Y0stET5i+Tkh6jregfG0cTCBSCDA+SBjoPpV
	 4ktFbF8McoxqqwBu5568s3dg/mD4Nr7lhr/kVsci+OXm+GnYEfHdZ0XmIRjUfbpJFws2A
	 OSJK2RtdTrwasg9i8HgudTk6Ya0r98/Xo2yvDLLMEPP+3Uq/bj2e9mXogRGFLvQVmHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KZSR/rfEJMGuIo+aTt99rfn+Lf1gOyAmUMS46Ufr2qY=;
	b=YZifYcgs2oH5v1XUxTg0TFPRRX3c2lQU2lIwc0YSgghdoIiNiTe5G0I7sWC1O1yT9MJ0
	 97flckbwb2jXLNTc6VWPQ59sYYI4PYOL8c4yvv3FiHSLiSwFX8RCrZvXPll4j4ivGm68J
	 51ROpyXot4W9OXC1K7e0nidaefR6cJIqnM4JkFnRUV2+GzrkYbjMxIfZREtZR/k7Xx/Vp
	 q6wxTJJnJhUQnm94C2vy6QtzZrpG6Dp72iljotHxttdiGF8kkv6G6Rrk46gXjefnYavoX
	 FH0yyrkbRNvP1dQTjh6pxCrQ+ONHzSGNN+TqkfG2z1qurM9Z/045tnqNy3DM83rajyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="VdQ0cby/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2805B606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 04:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2805B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=VdQ0cby/
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1549702a12.2
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797134704; cv=none;
        d=google.com; s=arc-20260327;
        b=QXC54RCWsIIjQJqj69nshgAPcs2Z0xtI9QrM3d/ZJyRxK/hnGJCSCPlQ/XRh6m5z7Y
         5+a+YpGX3549+ZpZKYMsICtUggu6PclHSFO0BmXQ2aQ/oj2dzjBRUvHbtNI1UehYZh+X
         KnhBTq/XJ4LtPh5p4az7lRADeWK/iDplWNrNjKx967VbdMNJB5o0iMeM33Lf4+jlWXqJ
         fWneAzbusfDVdI8PhmIZ4hEBq7DctV4QfD8jFh8wRVVouqe2lCSgam5esv9SdGXT1h8W
         BIfytPOiTkgTci/4mZWFHBN3M0JwAa17wMh2TEbgrjRB5nFVVPrGVEz0pBMKiKgXSwAl
         3OOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KZSR/rfEJMGuIo+aTt99rfn+Lf1gOyAmUMS46Ufr2qY=;
        fh=RPOOVjoBikjNaYQyjP/jzcV/RwEaSf46Ru5LT4KV64s=;
        b=fJ6BJm5Qf7eXHFuVYtqyd7jQT80ddLpIkNqcpyM+5W99lpfWFDaC8feqnNZJ3SPoxI
         Emf6ug1MgKFJc9AGs4AFh9eGKwQheoQA2Fr6ftmwhvkDJUrr6ubPl70blB5V2+KQRNUD
         Zc/Bt0w10ttr2nqIrJcd1B3PFwgfEUXR50iGgyiBkFoCICfdURFhAcRvGHUHcxFu9ajc
         zcT6XMbnKE5376vvaQ6OrDaZ3DdvLkjn7a9+33fgnqE2rUsUl96sNt0QBxiYI9e/mGTc
         LqoYt+Brdm0mOGnTjzwncYwtDhYdO2BL6WgpdJupmvrSIOq73VQeFG+4Rd5FU+ybKEg/
         36EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797134704; x=1797739504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KZSR/rfEJMGuIo+aTt99rfn+Lf1gOyAmUMS46Ufr2qY=;
        b=VdQ0cby/enzW6h7wrEtV2lNpUfhhmN8/81kaW/K5ZqvHIdVENxPTnkjHEE7RLo6fMf
         fHCfTsRs133A6NtWJMkASdkqDDU7xSBu4k7alo9cV0yqeGL4+Lb7OvoqsnHw2lzHZpCv
         HcLEMPUTPYYpf/BMtu237RG37De1et3QuX0OwFhw8G9GX/wsJPbvwxQQNtiw5jJV7Poq
         xTw+dSaKGQ5r5ToG0u3un9aGFWtGbyHlns3LwrHy4gz5IHNGbojIZ4DXvVws4Ti8CP8v
         pzOj/hLXpx7rP6dEwmEIHcbNXWuWGuYOPUtmtsT9XKFGk0N3inVqMqWncUdMzxK/lzZt
         erbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134704; x=1797739504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZSR/rfEJMGuIo+aTt99rfn+Lf1gOyAmUMS46Ufr2qY=;
        b=mcU6ZN3JLPQ0gUKzAP459BK9lGl2lL3j0OGv28dR57Im/WSPG4zd/l81bb9DEOvLel
         No3Hg6m5UODGqde9DeS5GoVVC0DJxCk4fdlc2ttTv3Eq7d6OjAt0qQD3HrVx5ng05x6C
         ayvTgeroZ85YPuH5JnbFBLZHdsha1NyiFcv8onXR4kk9+nlxKPAgTgtmHG3FYHZsGmBC
         0p13fpTouoqYUfjQcPl1wyq5Gkg9qfwuJYTextY3SWZREtpn4btZW2iliNLWYaWR4a6u
         FFWHZztbgP8Ze9DjYDQM3CPnioJ+U8YUhJ1Q1pm8Fj26mOmleS80qWXlb7zd5ED3edGL
         Lcog==
X-Forwarded-Encrypted: i=1; AL+hErEeMvdsiGEbJJ2RCdHyT7XfqISQauy/HGUsm5M6atuYHHI5uA6wh97ZGRG+p2uCWCJX8MeqyXWommGZZMKMCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmlREhQ5Vp/SvJs0N7T6lqgRhoT8n0BrUNCQE9IH8MJKGx4U28
	ZauKYMXhgGMRc2BJDLjgyhdfLd1BaUKZ3C7sUTlvZOJxJpz3wgAucJLgvd4/cycMNIq5Ttd+M4e
	1lMItfIBgAmotDKOy771FhEZz3ZVZ5lyRYEcXqbze9tNOYIsBNl3FHw==
X-Gm-Gg: AZFdTZf3KzId41PrBidtDuy8E6YR/n1O+zmZoA6iT6ET60nrgIOMjD/nap3LacaSUAC
	Ib503qm1YdkrqH0BBxSMLOH7hRh6Yzu4beJUjJ3nB/qMCxK+qA32C8wyo/lyrIdhwVD7n5vBnGl
	XZZsbpMLMOnD9J65mHYAHhptAgBVN5T8Sr8tvWs4921dv4dtmkfZESiskuzBPyj1ueTshmO49Jh
	Jpr7Uzj66MpNzv2DmmAx3eTjlgBMq3XBg/hBPnxEQcLVSBUTjRw0Yk/2/pHvw9pnEgyHbRoYCPe
	OgDXVNz7aTHdlEB9gYDdTSaACeiSjaDWugf2PHKa10oZes9weZzz55jToDpYYK08OA7vhJoA0N6
	n8LNTtOsYrmlHL6i/P8qnOvReAu/yjNIJyYqoOGxBIAKqBH3NFVXZVydGTNP4dkwIzVQh5g==
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b8ea01c434mr1779440a91.43.1797134704363; Sat, 12 Dec 2026
 20:05:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212080444.1256687-1-pointerliu@126.com>
In-Reply-To: <20261212080444.1256687-1-pointerliu@126.com>
From: Xiang Mei <xmei5@asu.edu>
Date: Sat, 12 Dec 2026 21:04:54 -0700
X-Gm-Features: Aa3M54r_87OQOYNWAKMoxXBS78F2GZw_tFtRieZ5jE6OxWYsLxD3Tu4odACI8MQ
Message-ID: <CAPpSM+TT6m7SZUKYH7=yLC4uxP7k-zrnDjY6SbOtm2+um0HfPQ@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: mac80211: unshare cloned skb before
 writing mesh header in fast xmit
To: Zizhen Liu <pointerliu@126.com>
Cc: Johannes Berg <johannes@sipsolutions.net>, Felix Fietkau <nbd@nbd.name>, 
	Lachlan Hodges <lachlan.hodges@morsemicro.com>, Vahagn Vardanian <vahagn@redrays.io>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:05=E2=80=AFAM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> When encapsulating a frame in ieee80211_mesh_xmit_fast(), the linear
> Ethernet header and headroom should be private and writable before
> pushing and writing the 802.11s mesh and RFC 1042 headers.
>
> Currently, ieee80211_mesh_xmit_fast() only calls skb_share_check(), which
> leaves skb->head shared when the skb has already been cloned (for example
> during bridge flooding to sibling ports or AF_PACKET outgoing capture).
> It then calls skb_push() and memcpy() in place, overwriting the original
> 12-byte Ethernet destination and source MAC addresses in the shared
> linear buffer before __ieee80211_xmit_fast() runs ieee80211_skb_resize().
> As a result, sibling clones forwarded to other bridge ports or delivered
> to packet taps receive frames whose Ethernet MAC header has been replaced
> by the 802.11s mesh and LLC/SNAP header bytes.
>
> Call skb_ensure_writable(skb, ETH_HLEN) after skb_share_check() so shared
> linear buffers are unshared while preserving zero-copy handling for
> headerless clones whose header space is already writable.
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU with mac80211_hwsim
> on mainline v7.4-rc6.
>
> Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")
> Cc: stable@vger.kernel.org
> ---
> NOTE: Add your Signed-off-by: Zizhen Liu <pointerliu@126.com> above the
> '---' separator and delete these NOTE lines before sending.

It seems you are not following the NOTE generated by your agent. Please rea=
d
https://docs.kernel.org/process/submitting-patches.html#
Also please understand your patch (including the comment) before you send i=
t.

Thanks,
Xiang
>
>  net/mac80211/mesh.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> index 8f8814125375..01d75b760d81 100644
> --- a/net/mac80211/mesh.c
> +++ b/net/mac80211/mesh.c
> @@ -800,6 +800,11 @@ bool ieee80211_mesh_xmit_fast(struct ieee80211_sub_i=
f_data *sdata,
>         if (!skb)
>                 return true;
>
> +       if (skb_ensure_writable(skb, ETH_HLEN)) {
> +               kfree_skb(skb);
> +               return true;
> +       }
> +
>         skb_set_queue_mapping(skb, ieee80211_select_queue(sdata, sta, skb=
));
>
>         meshhdr =3D (struct ieee80211s_hdr *)entry->hdr;
> --
> 2.43.0
>
