Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729534;
	b=3iwjE+Sk90ibc1/q8FrbKZywCxbm232HO1X2iZpAViN5oxWsgo6QVrqffGKne75/HzzA
	 nfSBfbNj6/O/4vRs7SWIlSNAPACa1bSc594JnQlO5aRwRFhqqbe9Rq0Deq3RbIIHUtHQJ
	 MqQ1ynf+RhQHm4F2xAqDG0PzKlo/x/U+BRSXHL17eXbtdHsFDWVqqaefkiIVfWlZKVG9f
	 uL2gVNAVQWYFHVhR03JGpTrMm+3SDL9ck0JX4C6L89VhhljSsOfY17WNkCOIW95+pHfQG
	 ODxMpBDAIyTwyOov96Fde6HLfgDR75NT7IoiQVtuRjSEPXl8KCYwZW98gMBf4BEfa4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
	b=FntZdD0ZUZkEvuQSprW1pS52osl3IVpjfgV3ox902Muxk4PHKYkkwt+YAR+MZMxh3kPZ
	 mTfA6IdbEfdI0BYeFJD0Zaa83Tl2uMoRVQiMITtgm9cPQyk3+xrQsWYH2sGDUjfPnvb+u
	 658hR/cxhlguWQOeCdmXbaLxHTe1/XsC8vlVe8MrXpBOzamaxR2W6qkXaYRHNCsLvqCNi
	 AytogS5czNR3lixGcMY3MdXPhwAZQtzJJo2kRhnRyjhUcviVcx81SEIA034UPE8ymVA/W
	 bN9YE6+oXFKfLOIm83Oei5xtNguSi3pmM5CBF1sSOk/5oUX2sO3k7erlaTJq9cO5EuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D5F606A334
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 11:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D5F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1284478a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 03:32:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729532; cv=none;
        d=google.com; s=arc-20260327;
        b=oS4+pIO5+8VBUmgpHZY2GbdZz9zVaPn7C9+vsrL6OUp8uEWrUwraKbY2ST+JNSIzlK
         1T4AJsrYe/KM6X6d2W7oUTsG73BqVH4AN5vpTvp9HTqSZ+vAbqWna389f97rn4VJp+Jg
         EA+lbi7sAwp3L1J+NI2KJexQQD7gyFOOm8S3gTmw4whsmzNp4exXtVn8z6A/BtsF9/HL
         R9/OSPfw+/3FfHfZ00xqV79ktWB+sj+lnKY9j3gx9fPLU3Yj0qbpbNQ984/3m3NtdVsh
         iX/CwYHWV57t6dq0JYZL9EKJ1aqvjrRuXDsMX0KRBTQE6Fu7UTH+hqJ0kkqSXEfZfxon
         jEAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        fh=9gIjHgcP047izAWTt9YB3LoSCpswUCKRWPph01eh0eA=;
        b=H/Dkx9zhlzVBqpxc8WdDaSAfi/+EVGx3nzEussiyJ35/f5z/T9a6icrEXqCEkERoYE
         84N+KDjuccHy0Hjyg5TUovEHvC5193dxIZuyvS9y9Bh1yXKlfItuvTzuZ2aeJXt66WSG
         ZNaSU09rDSSz6qxqcEpCSfqRgwgBFiG36cL0I3flNLNCLLa3FMcHEDsqx7zN6d0Tt+MB
         0nVmA5uaCvaFeuxFW2OeZt4njsnccmftCoVFoWVV/hwXm9q2GFSFNrQ/1pNXwav0zzYi
         REoBwpShy+PjG7rw8NsxHHIvHKUTH+EMnqAwuAYAEGQsRAdiNWC/Uy+p17783R8EzYxU
         poQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729532; x=1797334332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=E49hwmFh2Jy4bMPvuk73b6I96Aa09AZu2xYVFlbqmtte0TEb+MkES/6HYIWiaBAMrl
         kEkyHkVSA2Rldw6PZYrYhzU+BQqRV5YGrtEklyPSdqQ9gkIhsadzokd9JViC3GIc6ri2
         +Q5sycAgxrV7hv4Hg50fRlWIT4rmB/MHc8Jqc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729532; x=1797334332;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=qmY68yd8DEanPcSlboHMWK0RHHIGtHornq3HTYS5q8uxcDMTjTPjXm3b51S3Gn8oyM
         0OJGt8V0o+rTJTTdkYLu8/7aFj3g602nI7XVOP8tp0CK6xLafWlIMdJbc9/HUTr0xMnY
         mk34IXvg5+C4wyA0v4jhxH7xmnJ3Q1vIlFJOUjOtCsL9jb9jXiLLNFBybFLR9gQGEmIT
         YZKIUUSv7+VxZ+cR9y8sxLiKyraP7hV8Cld/aF/cXEfPc5hwNCEH2tCoPIIp/08yJPA+
         kj5bmVrPqFYo64SKSF2/OuSnPKgqHOWCAudc1qqRDxZld1wGWlUYsHpS9PTZEfQJholJ
         074A==
X-Forwarded-Encrypted: i=1; AL+hErFEKabIDqTf9bL/dNOkyY5Z3je6XFoaLQkgCDE1OMhcIzwoP0PbuRc5HP4n8S6ZD0924anMIwI3Y3IuCdEkPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFD1qRnDWXs3w+/UNhRc1c/BpNv+EoOt2ijBorcwRNSMi8XKmE
	4t+C32d9laTqiSOjhGIa4DzAoLIERUl7Lw9+B9qGhRfSLek+cF7PpAT5v6tLEOw1bTfCQiQMYHg
	VbCmVOpUPdxQ3XBkEcDpNvXidIKJ/ddop14a746qe3Q==
X-Gm-Gg: AZFdTZfQ4k1sGqF4dhKjzIj48Y0CnygV30X+V23SJkfkXP7YV/DzCeY0LaSOJG6o4r7
	7hu2CT95O7NVg/cju0/kwXG9UBaSMe77dA/OYwn5OOfoq13zsA60gWxDq0hPE93HrxDqgwGHl/x
	wXpRIR/COp7vLj39RhfOAzg+LankD7mW9CKESjZWuKuuIgbd5FvzOVJDeToLecu+2NLpGcim7vj
	hpyLVsyAU4LyOjXoFu3gp5ygLwldRshiQ+hbimeUFUZbiQEyreunPlbqkUfBngugvX2IvY7pftz
	VNIqYw9AHO7rqNyrfJDQ+ZCVoNBUDroqyJFY7P99LgQ7h796GtTTEDOrWYqvCxW2hWfpop8Lywv
	JU5gctHEiDiFQ0PGVroDiOeJ5hss2X8dpAMYrqQjVzxY7p+cfHO5rBbpiqQcQqMEneG2LMl+HUS
	wzeix2EDc4g2M7M8Feb+7RBGwj8qIFvKXHbL9ebI4mNXsBtBdaj7ROkcl3gbFzuDrtXcWiHu53I
	bcj8g==
X-Received: by 2002:a05:6402:4590:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6bcc1f2a981mr7326714a12.16.1796729532323; Tue, 08 Dec 2026
 03:32:12 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129171732.1877563-1-piyus@iiitd.ac.in> <179605927904.3146.1761227326662245564@kernel.org>
In-Reply-To: <179605927904.3146.1761227326662245564@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 17:02:00 +0530
X-Gm-Features: Aa3M54oKCzj6AqJ600JSWK0DnpqhO3pugb0qMl36wiNJ5jZWs3iMR97tCcp6AK0
Message-ID: <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
To: netdev-bot+sashiko@kernel.org
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	stable@vger.kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, we somehow missed this email.

> Do the two helpers still use the same boundary when the split position
> is 256 or more?

No.  The u8 offset in mesh_add_vendor_ies() wraps and the RSN IE is
copied twice even without a vendor element, as you describe.  With
your 511-byte layout v2 still writes past the beacon here, and so does
the reproducer from our original report, which takes the same route.

> Could the u8 truncation itself be removed instead?

Yes.  v3 makes ifmsh->ie_len and the lengths in both helpers size_t
and drops the clamp, so it no longer depends on the separately posted
"wifi: mac80211: store the mesh IE blob's length without truncating
it":

https://lore.kernel.org/all/20261208112510.4039322-1-piyus@iiitd.ac.in/

Best,
Piyus

On Mon, Nov 30, 2026 at 10:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Low] The Signed-off-by chain does not show what role Kapil Vaswani
>   played.
>
> Pre-existing issues:
> - [Medium] The uAPI policy and the internal field width disagree.
>
> --
>
> wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
>
> This patch limits the RSN element search in mesh_add_rsn_ie() to the part
> of the mesh IE blob before the first vendor IE. The goal is that
> mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the same
> RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
> truncated u8 ie_len can end in the middle of an element.
>
> Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.=
in/
>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> [Severity: Low]
> This isn't a bug, but the From: author is Piyus Kedia, the first
> Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.
>
> Documentation/process/submitting-patches.rst says co-authors get a
> Co-developed-by: tag, followed right away by their Signed-off-by:. It als=
o
> says the SOB order should follow the patch's history.
>
> Is a Co-developed-by: tag missing here, or should the SOB order change?
>
> > diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> > index 8f88141253758..3e1a3273801be 100644
> > --- a/net/mac80211/mesh.c
> > +++ b/net/mac80211/mesh.c
> > @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_d=
ata *sdata,
> >  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buf=
f *skb)
> >  {
> >       struct ieee80211_if_mesh *ifmsh =3D &sdata->u.mesh;
> > +     size_t prefix;
> >       u8 len =3D 0;
> >       const u8 *data;
> >
> >       if (!ifmsh->ie || !ifmsh->ie_len)
> >               return 0;
> >
> > +     /*
> > +      * Only search before the first vendor IE: mesh_add_vendor_ies()
> > +      * copies everything from that point onward verbatim, so an RSN I=
E
> > +      * after a vendor IE would otherwise be emitted twice and overrun
> > +      * the beacon allocation.
> > +      *
> > +      * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
> > +      * overshoot if a truncated ifmsh->ie_len ends mid-element.
> > +      */
>
> [Severity: Medium]
> This is a pre-existing issue, but the truncation this comment mentions
> seems to come from a mismatch between the uAPI policy and the field width=
.
>
> mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
> IEEE80211_MAX_DATA_LEN (2304) bytes:
>
>         [NL80211_MESH_SETUP_IE] =3D
>                 NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
>                                        IEEE80211_MAX_DATA_LEN),
>
> copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
> then stores the size_t length in the u8 ifmsh->ie_len without a range
> check:
>
>         ifmsh->ie_len =3D setup->ie_len;
>         ifmsh->ie =3D new_ie;
>
> So any IE blob of 256 bytes or more is cut down modulo 256 without any
> error, and the cut can land inside an element.
>
> Would beacons and peering frames then carry a partial or malformed
> element? When the length is an exact multiple of 256, would they carry no
> IEs at all?
>
> > +     prefix =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> > +     prefix =3D min_t(size_t, prefix, ifmsh->ie_len);
> > +
> >       /* find RSN IE */
> > -     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> > +     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
>
> [Severity: High]
> Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
> exists only here. mesh_add_vendor_ies() still stores the same split resul=
t
> in a u8:
>
> net/mac80211/mesh.c:mesh_add_vendor_ies() {
>         u8 offset, len;
>         ...
>         /* fast-forward to vendor IEs */
>         offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
>
>         if (offset < ifmsh->ie_len) {
>                 len =3D ifmsh->ie_len - offset;
>                 data =3D ifmsh->ie + offset;
>         ...
> }
>
> Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
> prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
> modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.
>
> As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
> three elements:
>
> - an RSN element with 252 bytes of data at offset 0
> - an element with 0 bytes of data at offset 254
> - an element with 253 bytes of data at offset 256
>
> The call chain then goes like this:
>
> copy_mesh_setup()
>     ifmsh->ie_len =3D 511 & 0xff =3D 255 (full 511-byte buffer kept)
>
> ieee80211_ie_split_vendor(ie, 255, 0)
>     walks 0 -> 254 -> 256, returns 256
>
> mesh_add_rsn_ie()
>     prefix =3D min(256, 255) =3D 255
>     finds the 254-byte RSN at offset 0 and emits it
>
> mesh_add_vendor_ies()
>     offset =3D (u8)256 =3D 0
>     0 < 255, so all 255 bytes are copied again, RSN included
>
> That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only one
> ifmsh->ie_len in tail_len to cover both helpers.
>
> The skb_tailroom() checks look at the scratch skb, not at the beacon_data
> allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
> those checks pass, and the final copy writes past beacon_data:
>
> ieee80211_mesh_build_beacon()
>         bcn->tail_len =3D skb->len;
>         memcpy(bcn->tail, skb->data, bcn->tail_len);
>
> Can this still overflow beacon_data the same way as the KASAN report in
> the commit message? mesh_plink_frame_tx() uses the same two helpers. Woul=
d
> it also still emit a duplicate RSN IE in peering frames?
>
> The commit message and the new comment both say the two helpers cover
> disjoint ranges:
>
>   Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
>   the two helpers cover disjoint ranges
>
> That doesn't seem to hold for this input. Any of these might close the
> gap:
>
> - compute the offset in mesh_add_vendor_ies() the same way (size_t with
>   the same clamp, or a shared helper)
> - reject setup->ie_len above 255 in copy_mesh_setup()
> - widen ifmsh->ie_len
>
> Would one of them make sense?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261129171732.1877563-1-piyus%40iiitd.ac.in
