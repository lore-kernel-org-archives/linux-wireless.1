Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974044;
	b=ogiuXpcOvLxmY8wpgjAL+Z/OfgGqcPKoDARVczbJF/yjDBQCDAD17Y82nehpt1WElmMk
	 DflOBnWSME/o2kbX3hBkUDnnIAiWkX8v43zzOhBNcfCa1LVOOuCasmnBVEQ6VrbqzWotl
	 5yMx3TcPJvtvnRujC/iFwGSJptXsjy/547nWM2fwUB59yZWu5kS/I9pQ3B5Yl+mitp3be
	 u+B/91XSJL9XW5YAAFbaKiWeh2V2rSPlixJf1pV4nCeLkF1+tfKJfiYqAoGcwRaXZzPBO
	 kMn8PwjtUYmvpL+HheGBhQUIerbsFK8+rT6x+1wgTDhTNpzb37CIAM+J+ggkZhSbL8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
	b=eZUY80gIp6c3yaC9R7nzyjmBImQhg5cHR/VD4J7HiGy6m+X/7CVJzFYPpS9ruV9DZoQS
	 2O5tfRVExQd3EafAHupJGwuMMZq90k4R0XOwoEwCwpa0KZA2j5uCnZXbjW4+NtiJz7q4P
	 4lWkD6EOJODobctU93OGpQpjzN40YHo5wZMn3MrjLtySSVGCXcSmH5fiuly0Obu2LDbBd
	 +Gc/X0PXj+JQCvN13BShRpS86KygHwxnZFGU6X3HsL/EKEzkoAd4RPDBlmMNvSaN4n6bR
	 dsnpTkbtiT3eMAi8hbe+5T/22jiyzxm7OfE4Xa6SAaX3B9E4z2wuo2jFBUQ+VmNSdGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28642606A327
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 17:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28642606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so4956835a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 09:40:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795974042; cv=none;
        d=google.com; s=arc-20260327;
        b=PP59lM/0zbJ4qG1awO2iP23K0Z32oPdutRydaOYgnxIktptjQfQZKeH6ZObPDy+acL
         0tFTta+uPS5ua+JfMLed5HznyHa7XP/1qopafL1f/OFul/7X+uNMdbZcV4MQfE+fIJca
         8HRcLmvfJ/AgQBgkvVDRgCf24IZgZwE+lFiXEVz8xcee+0ZvzYuybn21f28XwGMwl7at
         zSxf8lDfQFbNpX/avD55BcqLnbPnaOJLp4lxNu0trpONg/dt/tJoze4vrj7JoQbOOJP6
         JTAV/vupX3s+YuF7j8glDteERv48dxdeoJLooblL6hfrN/jIfiRZRtR3Snfl2+1eYgRT
         /OGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        fh=s0pewyexBscJ9y4/Y9i9b9CHlYros3H6H2rBzV1P5mk=;
        b=JS4rStj+KGs0q0nwhJfhSie+WOaRmr9KNyMvlTke++J2CcYPmK4TEwPG6CEh/qTE1I
         qf9PrVZZcK2SDb/lB6rhe0teyULGscD4MSlbkYqcePWAUoCe2myKVcMtIo6f7azu7/fy
         KTOwAcYfLjWFyPnwkbs6qtaKHWmwnxnUge2R1TbqhnIgBn+5CrdsCN/f47URwpm44kJK
         a/zM+NN+kfZ9oimWElUPT7va0nfeqDh8J/anK/FQdNVYlttoSzab9s5RpbBimZEtUseT
         QZaIGAEsh90tzMvy/HQk4ox4oNNAsRPa9ISYvYbtqVrEMHcwxnsASrgBJSDaPlH5wXyI
         d2ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974042; x=1796578842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=hTt1uvnjRnJ1pZLFfc+gL5lvRp4Ab1quikjbLWGVt97LE+w8c/luwjh+YSuTbwfBZH
         LhOCXo6k3coiv9iv1Jpee4ojeHLgGBFSvpzK3g/jIlTtyPzxb3KILDOd8jhcL0bTEyCS
         wo4SeVAHQFF0Q+dbQaOOZryV6ljC4TegPNEdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974042; x=1796578842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=dkI3CfuRLL5zcPM7nVtO+mIHg2wumAKIlW76Oi1uRR4hUUy3nBxDX3wrSwL4j/JoSo
         A/xYETx7v0IQ2iQ8VV02IGyvY2dhFuE1aP86HUp95yXGxkYdQ6uUO1DinytJwRgmb83Q
         8/xZoPIGTyDP1giC+2kDWxcEML/HoQxYFzUw0uKR2ggRUCcJk9rRVjay3hsOevoihEBJ
         qBPBjYlOVSaofvzKq9IzyMtoBEGl9FsL+LX5/0gwJ0Nox4khM0YyDdYT3WVHKY3ZWZTH
         +9pEg4VGfbmJz7Jl6WiQjZzlkdg4709J9vzqnnvfMey2CDh1XBIxo5dnFTlzzhSnjWF8
         Ou9w==
X-Gm-Message-State: APuU4Z8x+iBHj4hz0f7heGWRgh0GNeg2QrVajlCXEo3FRpaWUuPuQ3cw
	fE0DQR6lJelkAee86pDlXBpYfzAGBRQQFK3BmtJtZEteB39OXq72+WCt0nI2DlOqXVyJ5f8nzJ1
	hiKLxUr4gCw3wmQlkYZozq4d7G4aNMcNgVranJQAVeA==
X-Gm-Gg: AZFdTZf1BjQKryoahgVCGiBTrH+lY8Cg3V2SP1YiMCZQ7jJb1ZTD1za9DAGCK7NlLsj
	Mo6u7WveLgJYKEO8pgmg/VfxGXE40DBgPFtcFhEKr/CA6UhiZx3WJ+jGF0mNSbyvYwy2ewOq2VJ
	DrHW1al0a7Lu4i1sIbScQ7ztI2UFZMhCRPOlRdXLy1Ur5ef0sn3l/NfvUsYyGaczzKbaJIlqS5c
	C18sMGZpFsQEldsJRr3Ujw6wnWoGwn2mzZ1z9PfFy9tGYEfCipJI6MhQWZ4m712mYQMfKvq7FQx
	HCYuCQe706r8SVm0qyT6jLyKCF2yFHQvS2YZBIAap5qhWyDM1QUS2Et6NNnlvgQyTmK4xqnEqFW
	BiZmGTRM4Yd2+jJ4JPJT6CkPi8zUkvW6ExLDL0kxQzbXoY3FU93uAJVUmW9m3wtBXAeEfIoFkZA
	p6q1vYXVsIoPtkxb1PbRcriWBfi1vLD7Qu7So1dp8qERQ6n6vQjZM8PdU=
X-Received: by 2002:aa7:d94a:0:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ba37e874dcmr17141505a12.26.1795974042422; Sun, 29 Nov 2026
 09:40:42 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124003526.78471-1-piyus@iiitd.ac.in> <20261124003526.78471-2-piyus@iiitd.ac.in>
 <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
In-Reply-To: <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 29 Nov 2026 23:10:32 +0530
X-Gm-Features: Aa3M54qxn3bBLYEHAMHXf21pSJAt-pwUYdMenrkhNTAbF94rdNp7QwVCcPeHZas
Message-ID: <CADq=QSwzYDiqmrnVtFAT791p0EfsYXaFv4CvcDNyudbMR7f2Og@mail.gmail.com>
Subject: Re: [PATCH wireless 1/2] wifi: mac80211: do not copy the mesh RSN IE
 twice into the beacon
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

Sorry for the delay. We have submitted another patch by condensing the
commit message and the comments. The link to the patch is as follows:
https://lore.kernel.org/all/20261129171732.1877563-1-piyus@iiitd.ac.in/

Please let us know if this is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani


On Tue, Nov 24, 2026 at 7:32=E2=80=AFPM Johannes Berg <johannes@sipsolution=
s.net> wrote:
>
> On Tue, 2026-11-24 at 06:05 +0530, Piyus Kedia wrote:
> > ieee80211_mesh_build_beacon() budgets the user's extra IE blob once:
> >
> >       tail_len =3D ... +
> >                  ifmsh->ie_len;
> >
> >       bcn =3D kzalloc(sizeof(*bcn) + head_len + tail_len, GFP_KERNEL);
> >
> > but two of the builders that fill the tail draw from that blob.
> > mesh_add_vendor_ies() emits everything from the first vendor IE to the
> > end of it:
> >
> >       offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> >
> >       if (offset < ifmsh->ie_len) {
> >               len =3D ifmsh->ie_len - offset;
> >               data =3D ifmsh->ie + offset;
> >               ...
> >               skb_put_data(skb, data, len);
> >
> > while mesh_add_rsn_ie() searches the whole blob:
> >
> >       data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> >
> > A blob that begins with a vendor IE therefore has its RSN IE emitted
> > twice - once inside the verbatim vendor range, once on its own - and th=
e
> > tail copy runs past the allocation:
> >
> >   BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon+0xe3f
> >   Write of size 479 at addr ffff88805ca1887b by task syz-executor
> >    __asan_memcpy
> >    ieee80211_mesh_build_beacon          net/mac80211/mesh.c:1110
> >    ieee80211_start_mesh                 net/mac80211/mesh.c:1187
> >    ieee80211_join_mesh                  net/mac80211/cfg.c:3330
> >    rdev_join_mesh
> >    __cfg80211_join_mesh                 net/wireless/mesh.c:214
> >    nl80211_join_mesh                    net/wireless/nl80211.c:15399
> >
> > One NL80211_CMD_JOIN_MESH carrying such an NL80211_ATTR_IE is enough.
> >
> > Confine the RSN search to the non-vendor part of the blob, so the two
> > builders cover disjoint ranges and their total cannot exceed the single
> > ifmsh->ie_len the beacon was sized with.  The blob reaches us having pa=
ssed
> > validate_ie_attr(), which walks the element chain and requires it to en=
d
> > exactly at the end of the attribute, so the split returns an element
> > boundary that is not past ifmsh->ie_len.
> >
> > An RSN IE placed behind a vendor IE is still emitted, as part of that
> > verbatim vendor range; nothing that a well-formed configuration sends i=
s
> > dropped.
> >
> > How this was found: by AI-driven fuzzing built on top of syzkaller.  It=
s
> > analysis was checked by hand against the code, the fault was reproduced=
 on
> > net.git main under KASAN, and the patched kernel is clean on the same
> > reproducer with ordinary secure-mesh beacons unaffected.
> >
>
> Please write a better commit message. This is *mostly* just stating the
> obvious, as LLMs always do.
>
> johannes
