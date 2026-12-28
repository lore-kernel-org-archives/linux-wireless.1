Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495570;
	b=WelVsXlafDLOABYIBA/2Ti0lwTN7q8oyL0EDnlNX5la8USOZMvsXsHzB1nOyXcvXDebe
	 /07rpr8e0YInxnrrx7p73Bgl4ntg6VYNzStfSoMJxedZvZmDqYidE1E3Mt+anTnLWKcQj
	 fIELfVaUif2LrYXkoIpmMH81ppusTFq8Ej4Dc5ZMYdP6+1BGcBy099D7sL1FGbU1kjs4M
	 uc1V/ID7QCV2Wq+Ia36uhSG1Xd7AdpW+l9LjkQ/z3+CpLzelYpeo49BU8hletghRPyZ1H
	 ySoP+R8UCRdE/FgwT2miLJ+eerxISG5NrledfJfwm0sIcgv8RG/r8bjzK14FoZ6OQOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q5rY454DqGg5LeR8DJy0srmwlEw5Ub9RIompte03Hh4=;
	b=AaUV+VfTL+Y/3rMgy2P0i8EZ1kDSowg1U7VwyCXYuysGEd6O4B62UcN23MSRKJKv9cME
	 TMoqKKyPbOsHf36h7BdxNyyWzq9l0ToZ6q/MtKhmjX5ysdVh/wTglKcwYMlkijTp72uq/
	 EOqkIbTotaIR+7yWpWq12p2A84j3zasR1FF0c6+RHgUz4KDs+6d98wvkOBk8i/ZSk2bTd
	 oMvucO+yXiDXUwwTuL5W1oB5sJtTALU3zOLcSmkJLVV3BUEbnLxVW07T4DMhtu585/Oxo
	 tlYKAvZ7HvjUByrPVJJVCKGL2xglsxrNAwjJNg6521ANB4LpKNg9rl/7ZS161musGIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ao9jgdtj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604D6606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 22:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ao9jgdtj
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso12580586eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:06:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495569; cv=none;
        d=google.com; s=arc-20260327;
        b=dloo39fAYbNOKGNpbT1yVwRxzncTr7oPtvL/9DoqXnY4dqkXXGCMGzZpvKUasvNRlk
         HnvJEipEm9VQq9aJOFpPWP/1Oa4m3/uqUfaMdK2htcxEOAdgHRpWCIeI7sxFeE585cNA
         aZdp8aeyF6Mma4tbAjgzd47mnQjbHiy4L1+CC5TRHp9HZFyjQ6N8E/lqyJtqU33AtGtW
         rsV8vMujd7NDfXl0yhuJTMqMOqXQG2xrL1YpUbTE/ZQC1LanBaEiEiCZbhp0IEkr8Duu
         UA9zbu/S9S3hP9gt+eZaSEAFatvjRXRrLeThIGKk8QUNuKEzWR9my1yOSjFUuZ2JrQ1M
         PHcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q5rY454DqGg5LeR8DJy0srmwlEw5Ub9RIompte03Hh4=;
        fh=kiH9BsJ+TyHZ/0f9lp96S1R8k/374lMiI4doNuDXH6k=;
        b=AzrXKUDHb3y2OCGjDDbJu0vvHHVmjODRjIqBX1O6NxMH0jadAEhKF1kkw/22fMn3sk
         bVhf4MAsn3zqystkbBLeBkMHL7cZjAHXI1cq1QFcTKA/H1RwHaomHJzUC3KKMVVbaGJ4
         EFYPBEmEP9RLdHIs2Dsl4iVVV24MPDdVYgxpW9/F/fDVRSaWbI8aOVnWn9cS+vZzbMD7
         NWyE7gX2yOIeiLzAdeatF3M52YbulJLwBpXhd4vALNQ5VUSf6ZtRkCl+P1ZmjUpngjEf
         FezzqkKHo/7qVEfqjx0z/2Mml1vRCx35ynkE432YUqs4DhSZgcEYrdRn8ZaCWIKHSOyT
         6JhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798495569; x=1799100369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5rY454DqGg5LeR8DJy0srmwlEw5Ub9RIompte03Hh4=;
        b=ao9jgdtjVZspQ1k7v3+X+2Y+E8WWZSORHhoZIGz720yyzMbcdMRoaXAytZuPhzD/YT
         tZzeGPNSN31KaZcc396M5AOR7K86GaoEiHpvKebPo4I/NnsvCSqmG+8VPFs20rxQMER4
         0kqq7EqX7Dft59ELmnoPixi+0/42RRcPQEzmaaqg/dad/JVCwHHBnk3VgnCTcbi65JQl
         X4i2v8SieWPkitliqH5Hl/3+HT2i7qdwWvYOqBkg4wntkDyCcLL9QDFbsV1SG1TYGFGc
         FAdFlnQ3PvkuO0qvo4EXub9IKQSy9srYymylCbrS6WN+L1DrO+rbQ3DNUWGbnysFRGDL
         L5bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495569; x=1799100369;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5rY454DqGg5LeR8DJy0srmwlEw5Ub9RIompte03Hh4=;
        b=rtSspmux+P5nk5oAOH3vgrROiNePqhsHWsSh1V1Z74SMjf8l+b3HkYZeh5XRuRck7z
         70fIazocuKgT9QRAG5NAojF33TuvvGJV4ub7QDdyvdFXWeyDFFBkZTC2IGGjEQYjeWW1
         nRYLHhrGwMiyzuSa5u+n/EV6gSNCFgWXcu211MsC4w2fdZ99XayzZkXDhXWKuBsqlF3L
         yXn044xrBoDdC4d6K/0qvmoDvGjop09va++fnjc+YKSazJT0vuq5CFiIpBwa5IpmRFkC
         Fc2JUqOnrf643JC4zninesBgqiU0UIRrkPzyU/pW5Rp7VcBMNsVWzACBLPEsuhtW4ihS
         u0Dg==
X-Gm-Message-State: AB4q+uGytn3oqUiAwIIz1XlEPaAiZA/HZYP54ue040SoBcq6j2dUxJ2N
	ClXYh8L1t9WLTfPqwuyzCPlx1qVL7b5AgxM8MTGbfHR8qtxS5KCHvdXzssWP+Jo0lqNVDHf9m/Z
	g1F6DNXq1mPqRzgb17oj06rJ5OvjJtyQ=
X-Gm-Gg: AZFdTZd/JkhXfdE2jOIhSV+sU0GCNqaXvuPz+f8USIjDRk0wZODjxwNvFLm8KHukRAk
	eZ/INUvM7vS4kBBRRtOI5ZNxHzPmtA9CMs0zvdLTR1xLXy4OQf8Hq4hNjgyr8ZB/DjBpYzHOYQs
	tTELq7wJPvwe3ppOmG4Yl3EKsmfKg1DRprHiMaMkUPqydg83GpK9Q9qN+tzDIajh+Ny2QH8ATXe
	lFDWLZuuOvbgpgk2SGFGP4Q4nETB49LGlJE4u0VrYSz4I4bIfhazDg1ivRAq3DVLqHhHo5yISbi
	ncf1Dh9dE6Jozh/NqFPZL12rIHRtlxIs84fMBNUpcVrKCbEOt6XaXFiEl0/vv4t0sX9fzIIumUg
	fAssQLxX8Uztjq5hzkhpRgwt7+Ehd5P5RzM1Eiy+wobQAdL2f8169RDfd/OunTpdQLKV/NX8nUv
	ZV5rVfvb6OYkbvtErEj9FxTo36CNMkJnZORw==
X-Received: by 2002:a05:7301:578e:b0:389:aca9:1cb8 with SMTP id
 5a478bee46e88-38b278395a5mr28431108eec.28.1798495569236; Mon, 28 Dec 2026
 14:06:09 -0800 (PST)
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
 <CALdrqORfHu3YHLM-8oOyrG3jEc6yH7ambkRhsmEYjyS-e_ezMQ@mail.gmail.com>
In-Reply-To: <CALdrqORfHu3YHLM-8oOyrG3jEc6yH7ambkRhsmEYjyS-e_ezMQ@mail.gmail.com>
From: =?UTF-8?B?T2xkxZlpY2ggSmVkbGnEjWth?= <oldium.pro@gmail.com>
Date: Mon, 28 Dec 2026 23:05:32 +0100
X-Gm-Features: Aa3M54p69nZGXsn9MegvhjaNOQmle4airt-7so6Y3iGqeRXlCeVk7BwI1lRdj2s
Message-ID: <CALdrqOQWNmrhD_bDLdAnMsno9CxL64c=kxyvqS9BNdXm6DWxrg@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: cfg80211: honour user and country
 element hints in DFS checks
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

po 28. 12. 2026 v 22:55 odes=C3=ADlatel Old=C5=99ich Jedli=C4=8Dka
<oldium.pro@gmail.com> napsal:
>
> Hi Johannes,
>
> I felt it needed to be part of the description to make it clear what I
> am doing, including the test results. LLM assisted me, I have read the
> text several times and made adjustments. Sorry if that feels like too
> much LLM, but it was fully human-driven and human-controlled. I really
> do not know which level of detail is necessary for you, but for me
> that was just fine. I am using this patch in my OpenWrt router and it
> works just fine. If you need anything to be changed, simplified,
> please let me know.
>
> If you want next time to just say that the regulatory domain during
> CAC result evaluation is wrong and here is the fix for it, I can do
> it, sure :-) But I wanted to be transparent on what I am doing, the
> before/after effects instead of endless emails. You have all the
> necessary details in the description, I have verified and corrected it
> multiple times - including what is my exact problem (CZ/ETSI
> regulatory domain, but kernel acts as being US/FCC), the fix for it,
> effects on what was not working and what is working and so on. Also
> specifics on the driver flags like strict, custom and self-managed,
> which really change how it is usually evaluated and explain why I made
> the change.
>
> Cheers
> Old=C5=99ich.
>
> po 28. 12. 2026 v 18:43 odes=C3=ADlatel Johannes Berg
> <johannes@sipsolutions.net> napsal:
> >
> > On Sat, 2026-12-26 at 21:17 +0100, Old=C5=99ich Jedli=C4=8Dka wrote:
> > > The flags REGULATORY_WIPHY_SELF_MANAGED, REGULATORY_STRICT_REG and
> > > REGULATORY_CUSTOM_REG keep the limits of the driver's regulatory doma=
in in
> > > force. If a driver sets none of these flags, a user or country elemen=
t hint
> > > ends these limits: the channels of the wiphy then follow the global
> > > regdomain.
> >
> > Too much LLM bla bla in the commit message and comments.
> >
> > pw-bot: cr

Sorry for top-posting, it has been a really long time since I was
sending patches to kernel - it was in 2009.

Cheers
Oldrich.
