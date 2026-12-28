Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798494996;
	b=u2snb9/AO2iiAPEPGkL0ZScO5sPK7QatLL5upd+OLGU2Uquu7yJ9pDywjMHn7hwfTdl3
	 Xq0fdFtg4fvm/7VLIIKuQ0+3AuizTPcJwHGwd3t/mgy4oQmWb56if66cCnWS6XcgmyU90
	 feBql9zjTFfTf9Hg3/KZsA7b82F+jLZZ45rEYn/9jtC1q2VjOJokXkNdKN55S4mcbF5LF
	 bIyruq4sE6yzbAZo4pvA8/xABRvFnbQTnsHOte9+m5MidRijZFCFm/sKxonLF9hP5Uhhc
	 wgrxAqyYK242dXxO1mBbysaIH8FCuzRsP2lbK7cLLcJZ5yH1HqjhzqfelZSPNzRuKrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GI5dCou3+gCFbLDeAmPwFOBTnPliBrUfCqjnJoh2Rys=;
	b=HDOI4VqXJwQ7+yzl+xsbpdqUedCbMwKDM1fZMWiq6IFZuJYdSO8g4fGLNMg9Z1Zi0oO4
	 5LbbvQAj1+DMbveVIdhHHs82nGbMm1VdJv64kVBcfKmQPGBJV9agp6O8Iy0H4AfpF5srL
	 UGOGUt2VLw5H+ta0bxBWH7purgG9nrQwxu3x8hk86p6gai3hRQ2LLyfySg4ODl2dJPcOP
	 /5xLnbNzl8u6OVoyYWQ8xv5BuEWkxnIkh04lXO3voGg4YMRVFVoFBs4faeIHSO4Ev9ziC
	 3vUEkzKjL7MlyhYDk28JXGd8hRx5qp4kZ8pplO2fFYFT74mGSucj92gZ/z97sNY8sgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nz+RYrZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3EF606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nz+RYrZ7
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so6809544c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798494995; cv=none;
        d=google.com; s=arc-20260327;
        b=cBH5H/sg8p7chg4oDoKvhPMa81/abMtsVDDnpAljIwktaEaP45k8F1zlwjej+4IiYW
         oBZm7jAo4DSD8JePPrGEZfDkCWmvyqxF/oxeB1SMkJ1tdSQwReDk9oxnbdmgH/uOHdSG
         CjD9KfSUzj8AyGcnPSDVJWtB8BrarNPIDWVRaMqUT9RJ09asWzLobx7gxMaVRZI+oHL4
         1Iv23eiSBDaQvdZ/WtVkQ13debHeeE6MF3O3bEN16qUU0Yxussa++dBvkd3fGok3R1SR
         mIJPxUvGfawdRoUbIzuQHtfz710s/zykCKM9pMjYH+SFU0aWopevLvGmJuk3FKnqTnwr
         YSRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GI5dCou3+gCFbLDeAmPwFOBTnPliBrUfCqjnJoh2Rys=;
        fh=kiH9BsJ+TyHZ/0f9lp96S1R8k/374lMiI4doNuDXH6k=;
        b=ij9sPvO1q14gPyN1cqCqR54NlsIv7VkfiKBl29L1p3w5TI34EFv6jluLts6MVQ2nL6
         Oi5+I8Lh+adOeVwE/tOOslx6Fy+wf8T5n68r7D9Tuz+l/J2H+DOHzCZHtgVVOWvq6PtF
         ZCTQ3jjjeZ6lLeBpRpAVCRtE7NsRCfYn5c0/5KMJQIDbx3z2j7Lp3QXlPNhNMfE9s4/z
         W5b/nbDmADQAjZFMCXMbluW3DQmYOtAlrSsu0qXfr/Mb/lSrzK9wYQlqRsrGgJu7EwHX
         KbX6IRaelzlLDhBmY57dJku0fsuNJ69969MWBAfn1ClaBudYUN3AF+ZJe/NFClgmd0bW
         Iy1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798494995; x=1799099795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GI5dCou3+gCFbLDeAmPwFOBTnPliBrUfCqjnJoh2Rys=;
        b=nz+RYrZ70NHzj9y6Nd6KhfY/aX8+xSLYeTNFOwpGzN36mrHc0062VH1DRnfxfzxuMi
         /HKo6v+wEvAEXVvlWj+Oa1kTqVhzSaxD6PHHtgDWM21MczOX+flzZRUUTqEkU1WtDi1I
         lLsXIh4+zWC7HOZ82QRPJ/zdxMCVm00QrHERf/Y7LNiUk9pk2MT+KCIKgYPjeIyNa6nB
         HKewd/A5E/VKf0lxtBa1uCdML8G11Aj05hmAkEAnUth8RnFLwY4F68kPRBAUWibyxQMd
         TBt5leOlW4xI1x4DzzaukIzWwyTJeV6vZzieehxLrYXeLHW3qINJ2Ji3ALKazJtDH5Ur
         YOGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494995; x=1799099795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GI5dCou3+gCFbLDeAmPwFOBTnPliBrUfCqjnJoh2Rys=;
        b=yBAeytNxsjQiwXNpqKwc9k9jGAKF10GjAqWpqY0dmNU6GihFNGM1k8BqaCL0OU+NBj
         xcrrCs2urW5t1lvBd30IDzW2KW+AnQ7VlW5UEzBE+sRiPgl8a+jcsdQRkQ2s0WeFpOEt
         iXyh76grb7rFxh0jiNRpE4O+8OwfbTo158yJF0SfzsoCzwp8/yiTnTtXAte/05kteRWS
         IU8Z8X+Bx73dW1zsFzWUpQUZVLOt38EhjqlWovoRR3qQN9C/zYZRuzz6DE3AgJNZ9lve
         JxPjEqvN8bOLZfW9LbyOdi4ormov0OCWjQDrmkh3c7Gp59mvCBvQLCikZph6qhQDnTzO
         FLaA==
X-Gm-Message-State: AB4q+uF34bKJ0bmOs3+CdHHYxv2ZeHQRw6A2yeY0Ii1DDcDefVbfz1Nx
	uPbb4bCDK0c/dNSjtE7myfAZ/pYFVIvECTGlpe90if3UHwY1tapSbSti/fRQil64xC+xLA8mIXg
	eL561EfWjldArvKHAfvsHqah2nQlbRL0=
X-Gm-Gg: AZFdTZeVHWLJ0iSwYuBYJX+QqOPWweyELmrSnrsLlbxId5SpiZ/tHYUFlphsV9WnKMB
	cumDj+NlwydmEmr4bPpp1qeNp94ZE0bn3Db2TT+/ClMt7zfwItwNtsFMc8ZB+LOxcgCWxgHJ240
	7wcjpuNiA82Qig9BOs41c3EfdNmLYrWBg08yac3zhtaWlPO7QY8qa0psZWyHn4P+nqapI61nJyY
	zZ7rxt7AliJwE+n+fWb6pbUl18Dw+UsUDCosHWwEmM8HeXEiO8YmDQglYklMnHRe0/xJkue2Aye
	xr/M2JD6hVOKuiECN8e/oEP2Y2G891r6eZMpX2WUSZ6pXOwTqk3iRGWzPknBNBvTQkqeWiKDtzm
	LJ7muMGS9dQbaO14ourUNFgkSd/hVyZrHKFQ+eMz8SBQ8yuSkQ+fvT6UlSG08xddfrzcBg8gPu0
	Yw+TnQoPgbX3nH
X-Received: by 2002:a05:7301:d813:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38b2554105bmr20900116eec.28.1798494995293; Mon, 28 Dec 2026
 13:56:35 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226201711.584-1-oldium.pro@gmail.com> <a9293bb116f38c29c94417850b1bb8fc5adc53d7.camel@sipsolutions.net>
In-Reply-To: <a9293bb116f38c29c94417850b1bb8fc5adc53d7.camel@sipsolutions.net>
From: =?UTF-8?B?T2xkxZlpY2ggSmVkbGnEjWth?= <oldium.pro@gmail.com>
Date: Mon, 28 Dec 2026 22:55:58 +0100
X-Gm-Features: Aa3M54oGNALbwI9JV69QUyhPOCdf4Nt04uTxvBRWuwPfJ-VmLnh-dvnjCoYfirQ
Message-ID: <CALdrqORfHu3YHLM-8oOyrG3jEc6yH7ambkRhsmEYjyS-e_ezMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: cfg80211: honour user and country
 element hints in DFS checks
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

I felt it needed to be part of the description to make it clear what I
am doing, including the test results. LLM assisted me, I have read the
text several times and made adjustments. Sorry if that feels like too
much LLM, but it was fully human-driven and human-controlled. I really
do not know which level of detail is necessary for you, but for me
that was just fine. I am using this patch in my OpenWrt router and it
works just fine. If you need anything to be changed, simplified,
please let me know.

If you want next time to just say that the regulatory domain during
CAC result evaluation is wrong and here is the fix for it, I can do
it, sure :-) But I wanted to be transparent on what I am doing, the
before/after effects instead of endless emails. You have all the
necessary details in the description, I have verified and corrected it
multiple times - including what is my exact problem (CZ/ETSI
regulatory domain, but kernel acts as being US/FCC), the fix for it,
effects on what was not working and what is working and so on. Also
specifics on the driver flags like strict, custom and self-managed,
which really change how it is usually evaluated and explain why I made
the change.

Cheers
Old=C5=99ich.

po 28. 12. 2026 v 18:43 odes=C3=ADlatel Johannes Berg
<johannes@sipsolutions.net> napsal:
>
> On Sat, 2026-12-26 at 21:17 +0100, Old=C5=99ich Jedli=C4=8Dka wrote:
> > The flags REGULATORY_WIPHY_SELF_MANAGED, REGULATORY_STRICT_REG and
> > REGULATORY_CUSTOM_REG keep the limits of the driver's regulatory domain=
 in
> > force. If a driver sets none of these flags, a user or country element =
hint
> > ends these limits: the channels of the wiphy then follow the global
> > regdomain.
>
> Too much LLM bla bla in the commit message and comments.
>
> pw-bot: cr
