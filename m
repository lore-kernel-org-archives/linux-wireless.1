Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689435;
	b=cwT90YL/1lyzddoyoySHXXuVZsJdvBpDRAWnasEgW8WePStnu9wZwbnu09G9tV/v52G6
	 et6cfQHTJY4WL3KDzWMZ4fUXMHuCQKM2dvm5AdVhusIZUQuS63MGwg6wuMBpcpcJAcbRC
	 fE6uvwYmPxNN2rdjhn4RzmD2CqcLPvFYJQ7XYZslj+kpLLO9I6+GmmpbmI6/+RDjSaP+t
	 3iSakd0h0/B9RTtB3R6pS9rpqo1OcwKHo6ytUmf0ZAxqQdbvWafsXAa+MVxBbiviqdrPL
	 wvfppQNds0x6zkYGPeAtlEefpL8CAMhE2+VsHx4a5MjKMVmix7wvL9Y0QXnt5RgmUBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
	b=WpBWHYRAGmAY3/KOIjvQ7SoiYox/AdM96+8IdaSajkftaiLy1jFGd6pMiVt+8f62hGtI
	 Ys3wya3yEUY7wQjpSq67GfYDk8/W/jcXQAcDhRm/x40N21AoeHOZye0BaPg87HHjF9Omy
	 KWJ3hAKfD46otjWsqJWPdquzwrZXH1R7+p1opQk7dunDU25RdTfFUoZqK0HXNYZzbztFx
	 dJls8aFft0JLs5f95BqziiZygJjvwjVYBZpzNr57BkMuiYPnHFrkglPuhq25s8uFEs/HO
	 /ir3XWKj1QCHQj+isM23lZvU30FptH3IbqAtUxAnxXOxlif1t21L02cO1Ekr7BUcyUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM8cTEcs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6398C606A684
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6398C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM8cTEcs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so71111365e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 19:57:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798689434; cv=none;
        d=google.com; s=arc-20260327;
        b=Jkc5nN7wOGHYK1dEebzuvwwJKK9wHVSi02RCm/rjdAE2QWzSk2jWmyzEG0ce8keY2p
         JdSywXXR+8hIX/UYSMH60i1A2PgxOVEsl9oOVddyVwA65yJC1MwyshrSN8+AMX4F28Yy
         RuJsEThF2wCw95n2zEkqABClAtXs50RuwkWPmXVAudd7YDR3CriebJ+NhhdKmQSQ67mA
         1bvsxc4qPCdRpqIiv5Ys+lot7Amkw8b6jVSMp/MbQ4RrIGa5Mkj1pP6pV8cgl0af8MKc
         tE3/8KUa6m2lOl3h3Pnk0U3J61rYuWFYNutX1U8nwOCQhfpEMmZw0JQv3KO8S38SOJVO
         sK4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        fh=QCmoBtFE4P9+4RUnFRrVX5ZLJrK/lvkbxkSmCmy/AeU=;
        b=cbMCyo+xwSAk3VCRdM0mqd/OanZljNe9jpIo4iG9utkcCMc9Xcq2Un+qKvENTSWdEV
         s38e5HPV69dXeqTbTta02+6U4iiV2XvrY2oMAzS84smHIA1eME3KC+Fa5V4ciLX/RVCI
         XcsBp30GZ2PiwoarqX/AoUZ2Tp/qAeQwkRd1ypzW++z6I00piyN8I8bsZh2y0TJ4qVA3
         FnweoWFY8d6AZVO4zhvS3JuGeYPKBywk85naHO7noCz5+xCpy78h2rgEtmuFDygoHgVf
         Qwlz9uRWwoM5ipZQU5Fl43sMRbWx41AOM4j5BFb6/NNfQmVUzvFJXD17K9Z3Q2lcUhOq
         6Gew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798689434; x=1799294234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=SM8cTEcsp9a8g/+tR3dbYz+lsZQhLgpooOHPCcm9AEK5YMOsxIcalmHGCPdaSUL0sP
         jP5PjG905GrsnwLz4nq/RlI9QgN5UHiT9dbELJmnGypce6rbHkCfiGZ7THFZAQggi/4G
         N3P7Znlr5ZIavIAaHueaNZ51j5Z9LYa5Ks9rNODo/J2ZPePALh7Ge1KBCstv+ER9ZXYM
         jobgmX28EzWBMYqnvhdiI4Km8kQN/IsPLNghekPzGaqqd8SJRpG2VzA2jNjNXT1Ngn0A
         ftz017prMNysVXVgT+OAnm4MsIMK6nQJ277nldvledONDTWzxc1IDkiEM5gtoSlarBDX
         V2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689434; x=1799294234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCI7D1h2aNhkBVRE/bMVQgHl7uv4f3GrN8jgZpmOtrQ=;
        b=SuDdV6pV7OEqurLg1SBwDlwWBTUl+XD3vGNk0oqNbOflYpwVwJGXWm3ENGdT9bctj2
         VnNNRDtfgwuvcE7yW6hzMsnQSlHAgmqGkhLWEV7gwt1FprJo4duoXm4VO06FI7ErWUFy
         OsCdYRNLfyXrawle82aOIU+mH1z3cf/HAyA/zZn8g2rlbtEHVWIT/nOUYx4OuRlg0dfs
         ujMmYwJQeQbwgjkyPA7GzprDyLFb7zGsE5BqD5CSbiYb1cSII8ngLyMYbMhCU3BdwU3Q
         94hFlDW4pNfz+RDaJZODU2nVxCTdJsMDUTCMEFZnHpVXn64xCp25T5S4x9tanaJ0wX/c
         Whfw==
X-Forwarded-Encrypted: i=1; AL+hErE7Oo7CbG5XF+yH02XtdcuqiAhvkxDq+IiKFrIcM0EnBK29ss4PmLiiyLKpAIfFDcQQkHzA6N0RvioE+fe9GQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGunpOUN029XzyuHBUBZUH2/FTSeWYpLecrAqkXzsaNcrZey4MK
	OOAIq71SVHNQK4ZobH691vjDhSRo9vt6WRIfbGgCjbF3oXAIJB7axx1nyReYgZhCQCOha/mA9RC
	1Qyds/iEKD0ZHxzDG1pgapplan1IPVco=
X-Gm-Gg: AZFdTZcf3Y/w5RokiaxlLCB2Bf/t3TXeUi/UcsQ/CNwsxXT29qEO+/wn1UrJc1JgX5w
	T5XTRp9/LKTmxXKgOLO1/KWKPLr4LTlx6DFk8m6BgwDOUqfhlJ7/xgXqhpO660ipBlihrJjrQTD
	dPubOE5ZvZJtKao3cNGBvQkx45Dz2Ywcg8dduH0xjlz9BsQOKpbzJolXaWg2iKC3LPab7HkfHSD
	5oVe2E4yh2kP1u8JiOQ6/+FFhgjYCmjAax77O9XFD/rtoe6soAuWx13eqyWUPmTbd/jAoWNFHNb
	fGKLIBtvJSBzeW83NIWjrWzWYEC9Ur0cD5zOzxpwF/3t+d2jNzDyueBCvqIOZ5ipeZOZmPbR80S
	tiJoo7w2c04Pz1AhMm2gzGe6FeHS9dSZ2nUmPriFTHgPMqBDz5INHyX2Qi9ryDDSeNSW1ScpPom
	s1PgSAsJv8dwcXysyc
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdcf891513mr276722445e9.7.1798689433539; Wed, 30 Dec 2026
 19:57:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com> <ay0T78UUXkb-ddjF@devuan>
In-Reply-To: <ay0T78UUXkb-ddjF@devuan>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 30 Dec 2026 19:57:02 -0800
X-Gm-Features: Aa3M54qpXruJDnoAZ1S22-81x7S-eIutV9n8PpbFx9JNr5vGgXj2aXtuAkQLNRM
Message-ID: <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, 
	justinstitt@google.com, pkshih@realtek.com, alx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alejandro,

On Thu, Dec 24, 2026 at 4:47=E2=80=AFAM Alejandro Colomar
<alx+linux-hardening@kernel.org> wrote:
>
> Hi Mariia,
>
> > Date: 2026-12-24 00:03:14-0800
> > From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
> >
> > From: Bill Wendling <morbo@google.com>
> >
> [...]
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > -             }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> > +             snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", =
mp_path,
> > +                      (mp_path_len && end !=3D '/') ? "/" : "",
>
> I find positive logic slightly easier to follow on average than negative,
> and I think in this case it'd improve the code.  How about this?
>
>                         (mp_path_len && end =3D=3D '/') ? "" : "/",
>

Thanks for the suggestion! I think it would change the behavior when
mp_path_len is zero, as it would insert a leading '/' even when no
alternative firmware path is provided.
An equivalent alternative would be:

                          (!mp_path_len || end =3D=3D '/') ? "" : "/"

However, since Arend confirmed in the v2 review that the
implementation is equivalent to the original code, I think we could
keep the current expression.

> Sorry for not having seen this in v2!
>
>
> Have a lovely day!
> Alex


Happy holidays!

Best,
Mariia

>
> > +                      mapping_table[i].fw_base, fwnames[j].extension);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
> >
> >
> > base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> > --
> > 2.43.0
> >
> >
>
> --
> <https://www.alejandro-colomar.es>
