Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255596;
	b=F5nwJcXLa002btM3Y/MReazq4XF0rdq5UqJgO7EnFa8rLmFYzSpOJjSnNa+wWOy1z1VT
	 mOPpjxU3yVAX8ZL55RR3hp7JDU+GdYCM7wgxBXo9mT0RDOj5ZgW/2DIbAH7Dam5GpodFR
	 RTH1BItOgxEyYOIeI2BGaFPeQzIOKZKdRzW4vpS38FY+3tZpeJEu5/OnMXatVG4B7TjlO
	 XeJp8QS/KZ7vUVEt7SDnLTfE0pOk6ZKLy3/GyBYhmuH5uDGl5j7auQ5UrOd4LeXeX+re9
	 WGV9bZ2evt8J1iTEDxym7vh/+I1gQAQAQZxCtRPjr3hDrd2iDNWBJ9NJwONwaC1zTNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
	b=fLW/31mMfxpyN9CZsD9HK2COZyPWMDs0YkE0ZJauMwvMCsQf/8SikyJf2bWz+g7gvLvr
	 Ty5GIgHX/5DpWe/ddK0f1rdHg8+bmI5PXyOolnsOmD7QG/Pa4wAv2+G/jCuktNEavO5Us
	 sYYfpz52Werye7UOuZvM0czlAk/vivE1Ke/iuTywAVaQg839zcTVQz2vRAHGYvNxEP5dG
	 pgOu+7CjAKbGdzlUtDpEntzoviKtkxI4c4HSGFjoA0MBe2m2CvAFoFoYG6I5R0GE3eVUZ
	 a68690/nCn9lcE6byxmftXJ+tBWlMhzqvVhqI8FnWlwSjRmajZqzeEqSpqR5jcvnziQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODOuVryu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC9606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 23:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODOuVryu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso106771765e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 15:53:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255594; cv=none;
        d=google.com; s=arc-20260327;
        b=iiaXNejmi34/JdabNH4N68holPt8E2u6drto71a/tXY0LY6oKayEqRMfrYppSOFtVf
         +nqXiREldRuPtVRe/S9f2ikrvCx8JgKgYJhsv0XVzviynRM3MxisIenUgxs3fNWluk0b
         J4vlZv7lKf6Ii/zlmOx/Bk3tXgf1IRz7hThKWa+4VIX9PzTKDFT1hOXoMrq3yWW48wm0
         tKcd0dHuqA3/X4j2ipNOnwHiK2LuWuAvqtPx/CUsu+o3wyGWgz4CauINyKXUuA/M8iGS
         IMHIcdJ25gyBUR9Xj6kRQPurDMFbYQDTF1cVe2u4ru8zuI0sl0JD7xmnfzMmY9WGIx0m
         TGSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        fh=C5B/1P/bpHWadLYxxRfnSKJtI4iHX2uocl7jhl9PeDs=;
        b=WfO+RuTtFpEcSQ4BlT67W9b7qbmnsIPql+9An/OBAzjSYjd+FM9Ze24bIHxdxcW7aw
         Lr/izT31qXummFLGkEdq5cE6omwXWOkCIj6plnHkVuj+OzbvHUyFtsIGEti4MtMCd17X
         ANfgbs3P4iF2sO9d1IieHnhoFLLJZPwQhFcSBPF2yxUGU3WDt/dsmOMzbMInE6P/BOIW
         lqaqKpwFvauo8d8iUu/lrOvthK8Q2AFz6FsnGB1SCMIude+AaQQfXzw+8vSTL3R17PHy
         mIuye+do9u1vPqMJqKeJFgJkZTcBVzvse7C0lBSs3WlQ0miSc+wh5QUieFQKjJ4ent3p
         o1Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255594; x=1796860394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=ODOuVryu64EzzZAWcB4u63scnhXbhNL3FVBJiBi16JQOIOL2RhrgxQf1z879SgvjUE
         CtCodw2/0kJfJA5R3r5IjFMofwdQAS+b2HsAONrol/s28nLZZWQNssiH7NXuHlvyN242
         hsh/mS56mewrWzkuoF7Qkk0gSjEhlDq5vF5ZNBuMuiquOUfPfPBlzZJe3oRz16mlIyLy
         wWYQIpDdu8fupNbIC5W62M3qfDkFLlJaf0nm20CDKqydvxt+LbRkO/DZCdu7Ok7Bznu7
         M0TgQ+pzOydeqM+ldm9FVOsf8rVQ0dXu7cSpvhjNZjYhftbxqKGOilY0mciPt0VvN2um
         q73Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255594; x=1796860394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=EdGWj1CupWc9stZrK5vHeNnB4CQxAoCIFN/3IHGEw/Z6csGygjbo9Gw9MEZJD96GsS
         ou04jniWqEq8T7lmPZf4AFz7xAcrSqq6YyRJfoCTON6VvzSlpKntDtPmfKJ4g29sOL/I
         Nr82CGp5TziZ/KCQsJ6M861CdzLY3ZM9pAFeht09xiDA9eMGz1xAby+N2LT1FIHXz9KC
         TULqKCYkzu41xuRH2sUWU+QLQl0DOoBfM/GzGrvt4eUbgcX/Bhdgs899HCy8hTvtCz9h
         3r0rvevJWQZrhRhXpElpLRfjadaRFQ8vOME6V6nM5dbM7dq+6kXWIvaqI328OZkQ2uFJ
         lImw==
X-Gm-Message-State: APuU4Z9IfQqXrQYgR7jetSGgEHTSWnyzMSauYTaszz6XIdqyRKNprLD6
	yIAld4ggrWId7dyj6JidyilXSJmHJLc7B0Ovs9imKm+TNiubHnjsj0Y5FXF2jVSVXolbKGGD+fm
	ve1p/bzS9wsDUFenK+t5+ES4GDs5CbHc=
X-Gm-Gg: AZFdTZeZQYqryqIA/TJc3b/oy3qE6BIB14bqHNAxhHNTGEjzwsPT1W0PEQ4Iga4kXgj
	VkC+hW/qpD9GvhICehIh0NNFZ5aFcrBTGMMsqFpR7xtmdoojIjDTHcBl2Xo7chrW7iHrC+ylPAw
	yaNKivvbUC1lFyvUIIdQU+256i2vyy+CPRU+Sb33viHS+SygBqTXyczlWiNzTxLUNULGbGeMSp3
	ODEduUQ30ygZpNtmU/5s0JYVhP3TqvW/Gq6UDU+o6SYaO29QTCweHqUACDtyTth0nxz6L/EQqpy
	Hs8hHzq35sx3jbORfZISLKa26ylLSaXkv9CmtAZ4ylNKOK6zgBvoOAAm5wfFF9Rm9Yk0NfLHVOq
	4aean69hsskGg5BOQ6AU8PGkSP56hbwdhtGtlfNs1Uwch6CJv6gNyqv+vDG/AAWH9Gu39VMo=
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr804706945e9.32.1796255593900; Wed, 02 Dec 2026
 15:53:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261014005553.71803-1-nikitash.mariiaw@gmail.com> <20261117133150.817227-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261117133150.817227-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 2 Dec 2026 15:53:02 -0800
X-Gm-Features: Aa3M54qU-kSut8QIKHqmiKqzO6LooqyVmecYG3WG_F2vrkmqmzu7G_PDT71MWww
Message-ID: <CAPDEY+XFAJMNRp6fK-ED1w8E826QyhWBrscbG95xbikiPU20oQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org, 
	morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	codemender-patching+linux@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

Thanks for the feedback!

On Tue, Nov 17, 2026 at 5:31=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 13 Oct 2026 17:55:52 -0700, Mariia Nikitash <nikitash.mariiaw@gma=
il.com> wrote:
> > From: Bill Wendling <morbo@google.com>
> >
> > brcmf_fw_alloc_request() constructs firmware file paths by chaining
> > strscpy() and multiple strlcat() calls for the module parameter path,
> > separator, base name, and extension.
> >
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
> >
> > Link: https://github.com/KSPP/linux/issues/370 [1]
> > Cc: codemender-patching+linux@google.com
> > Assisted-by: LLM
>
> Is this Cc: line necessary? Can you clarify its purpose? No need to clari=
fy
> in the commit message. Just an email response will do.

I'm shepherding this patch from Bill's larger strlcat() removal series
[1], and the Cc tag was inherited from his original submission. I'll
drop it in v2.

>
> The Assisted-by: tag shows this change was produced with an LLM. Please
> follow the guidelines in Documentation/process/generated-content.rst so
> it is clear what was tool generated and what tool and/or LLM was used.

The initial implementation was developed with the assistance of
Google's CodeMender agent. I added Assisted-by tag in accordance with
the guidelines at the time of submission. I'll drop the obsolete tag
and clarify the tooling assistance in the v2 changelog.

>
> [...]
>
> >       for (j =3D 0; j < n_fwnames; j++) {
> > -             fwreq->items[j].path =3D fwnames[j].path;
> > -             fwnames[j].path[0] =3D '\0';
> >               /* check if firmware path is provided by module parameter=
 */
> >               if (brcmf_mp_global.firmware_path[0] !=3D '\0') {
> > -                     strscpy(fwnames[j].path, mp_path,
> > -                             BRCMF_FW_NAME_LEN);
> > -
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s%s%s",
> > +                              mp_path, (end =3D=3D '/') ? "" : "/",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> > +             } else {
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> >               }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
>
> Please address Kees' comment and collapse this into a single snprintf().
> Note mp_path points to the firmware_path array so it can never be NULL; a=
n
> empty mp_path simply prints nothing, so something like the following woul=
d do:
>
>         snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
>                  (mp_path_len && end !=3D '/') ? "/" : "",
>                  mapping_table[i].fw_base, fwnames[j].extension);


Thanks, Kees and Arend! I'll consolidate the two snprintf() as
suggested while preserving the empty firmware path behavior.


>
> Regards,
> Arend


Best,
Mariia
[1] https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/
