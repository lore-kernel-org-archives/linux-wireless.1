Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495872;
	b=ywt0PXUVqByxf2XiJ6lLVIQbQDDO5fb18pyCBnFE+0lxQKKVzolerzcjIF6qqfY+KSFo
	 FZGtpz9qeMbkDa5lUcfgMBfc871vzsf5Km0fPyuyCIRwEzeS5dtQullXzblf1mktdnTEH
	 sf5oGXeNvN7UM84cbCKlHyHPVhKVMbGYgMQO05jfyJdVFzVWe9EhlAHNtnZtxlC9Yz24U
	 66ylqY217n337lx5emaTmQCUozAB5NBwfk789Vb5N5rMGRqzeDOMS8ZrDyKOq0y9QD5qk
	 Iff6xBWRdBSXMPIA4TltRhnmMRhqScx3yxKHvNJmYvfh9HMgFy+bSr5yncJGFk8BbOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
	b=uLiwhpRJ5OWp8vI6/yAqzm/nh2F10qNc0HDghNoIU/oKGi4Tzr5xT/Dw3l0LNQ83qMVD
	 73y2LFNDNwMTh80S4pz0fZlWlHX/8Z9mJzn9QqB5GxSA8zLfjDR2l9wn2bkKPJx8q70q1
	 T3Lr1KSJD97AG1yMuZ8Z2DkCcptKZpXo+0zgYfSQPfA5f7gb94xRlV8Yps4fiOD9d0Fhy
	 RYTO6hZevPDrZcLRdUH0bkzB3989yus+h7uxGfVcj86DBeEXr3GRlQjKTsMTpiEUJ1BDh
	 zvg3fH3/ul5I2CIzeTWgLZpWMi/VU+idf7+DcfSjtHKT5nDOdQ6M67LGWocbXH75sng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gQ+7lufN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAAA606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 22:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gQ+7lufN
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b90daf44d5so53687737b3.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495871; cv=none;
        d=google.com; s=arc-20260327;
        b=Uu/4+z1tFFouiPNaUnhn4BdI4wr8/M5aIRicsFihViiewFDeixreu+t0hrFmWOpFtw
         r8UB1uS4xmubHaXvD3jRuM9RgC241pFcXriJzL0Borz9Hb20/HOYB+CgycixTtdD9jxJ
         FX0z3JiHe3Q7spw40TY2XePhO30+W8LBK402kIODsPsQKxtYPklZDkWuyqqTFDvqKM7A
         gu/uM1/HjSMaLjr30KARXPpHHm3GNCKI6ARbBrRbLfYNiIPNPIszkrimGXQYK8edAsrS
         Q8WNQPC20+VpeH+90fwCb2oG+fwoSN7yqbK+DirTrPw2YLcskPqw+E9XG9ejzJU1vnTS
         r/ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        fh=ypCtQ4XK3sEsjm7g3k+/aVE713z4wru89DMwAZv5EKE=;
        b=CYgkZXloogL9p4ijeE45+0ABfQ8nGiHeR6SsW98jDRxAL5bakrvhr72Vqz/5XmqzD7
         3wWmzOptvj3aeblj3tYqHiY4PFYKpcguMKJS4HU2rLBBrnfKnUWtq+stLjiRNkGk41kE
         ovU/cJY3tUX9pTUe/6scZX6H2SdYayTT5n1ZfbImfh6zTK6C6V8dssuj+UjSn3rRYKJF
         cgW+w7MJlCuzS6lcTintTw7aPbkJ82doWfK2CcUIagY5sYhXUwhSpwbn1N5A69NZoGqO
         dbFYuRnj3+VmPynQrQe5x+Jpnq2vryefZWRY9IqzHIP//oAst1IQx0akd7PC8RbD2BQ8
         PqBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495871; x=1799100671; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        b=gQ+7lufNJCJb209HOVXJPjkiGhilQ6JFC+O91hUDdNz+LY3j0VEciD9rqvwtnCwcZz
         HpBeRunfsKOJkDvcxhUglNikOCSuawcJ/2+HA39URdnwwQ4nBGNx8s4r4elP17H6wuHh
         kb+HQcRsGD+yivtbWxKkCprUqUe+PxuR2/IjLd5OZIrh0p4gCMFOjQVHuhyNcnaPumhl
         XpvsuDHLvP7gL4ipcCu+9gzg6lrt9pVfCqXnX9q2DogdzUoTJW2NFC9keeFOm8VxR7Kh
         SpZHCZu2Fv80jhFQ/1MyieaS3On8w5TO9C1yh8aHc8bi9ImWK2mznxYdLsvvBTEf2q8B
         49bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495871; x=1799100671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        b=eUZ543K2bCIhrdhUUgZvRe4sLrl702fowKaxXrgyV/AkETJT38hj5oBvdex7fgP1yZ
         Y1Yhx2swoK6K/pVYp0YxPGVtQhaV3oCy80gss4nR3Jn3nikntvTqQnK7rVIKCd6VMf9o
         z/FqkOsyKudQriSjcmFwIPwWx6WtqhBv8cAiMwr1O7H9HIDooA+HKiNHngAspUevvlcj
         EdHVPmVBNQknpHD+fzPVGpTszJxTiLSU3GHsEurqX/rKsCuZQcQfHeK5PCpWrNRyBS9H
         9z0YgTPH43pW8F7D96AaScIcxWXib+jgpadRtw+jJE6qu+fnTXkdHcxE2d4mZp/rZ479
         RMUw==
X-Forwarded-Encrypted: i=1; AL+hErGfl4LoONhlDW1i3azCoKH+iDb7bqVuWzrPlcimzi8HjSAVlyKxZejcpd6QcsFAVEBwmaanqh7vJehHEQMENw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Dyvx5+oNX8z/W9rSUidzRfsNYyaDsIPL2ZOtPzSJxJXF3RKr
	PZI78hGgtwIATCjOz+gyYlJaJX1ejbjocZtPxZ5Qm5B/K2AFxbrgUTZnVviQcY2lQ6HPnE4kBiG
	cD8CiVDbbBdKhk1oXueJVFYw7Oyg20h0JMFhgNLgg
X-Gm-Gg: AZFdTZdCTyjodAdYUwhpvee+iLvNHDIl+qLcet8vLxfyLGhDbc996JFx6fJTEebrKM1
	EU3i0nIO4OsBYV/1Qi/1Mr4qasRlWxVkPMaH1DnQFTcy2BdtRfL5bXDwidPZqIlRqHrcyTiXPnp
	/B9jp+07YGWMwOagR1vAKCF5xPbxy+gL3uDiwz1hYOV5Wb779aRWV8o9s/nlrNEcP1XNvYRLgYC
	zt28HurQJgVQJ3qMqM/WVX6EJTaEXQmTm0flXJ/2tFnvCssZKwQB4kBv34wn9VRepu15Ep7c6H3
	hPglE6inoVYWsoZonxH53lXQs4xKMJvoYWZDKhkL41XpfOrDridMeiw7rZ+HOt62dHoMT+LTRjc
	rdn+nLeOhmZYVuuTfZvNgcGcLkNoZ6tikzYwLFHfxzFtzBejxzvigbRJtC0YcUXrp3/osg/Ssoe
	fo/TbkGR1IcmRMT0ZPKEw2pivZhF3K0vNsqMD5IdvEYwDr9+FeaMw0PLIaPWO+exHxkFDa4IGas
	f8S0YHrG6fniBnGxkSPOxIr1uAe9QSVzf3kB6AgtbF4qwmbWaEoBNMDxk/9I3JWUkRbBR14yfCd
	nC/P+tybsaYSjXio53Z8KkfhM27srcPhuA43HlSNFNw1pyC7i9p2XvpHXkeedYJmX+OfLplitM3
	vytcqh/pB/agvMfdBnt3JTyWOvhzOj2uJL1NdZkGmSa8j1/I2ss/lYA==
X-Received: by 2002:a05:690c:11:b0:8b5:104f:a613 with SMTP id
 00721157ae682-8b919308fcfmr61487127b3.65.1798495871335; Mon, 28 Dec 2026
 14:11:11 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798465182.git.julius@bairaktaris.de> <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de>
 <5ad8421609574dbc307a713a24839e484fa0e6eb.camel@sipsolutions.net>
In-Reply-To: <5ad8421609574dbc307a713a24839e484fa0e6eb.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:10:35 +0100
X-Gm-Features: Aa3M54pbjvNIJblMkFNQDC1r7TgJLV54FcaweQaAFPff4xS8wItBcpaw79-7dOM
Message-ID: <CAC1t37LQYryaxwS16ht2FryfTt9dJHNiKVHosXbwroo=SzD=gQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 2/2] wifi: mac80211: fix debugfs
 use-after-free after interface removal
To: johannes@sipsolutions.net
Cc: benjamin.berg@intel.com, miriam.rachel.korenblit@intel.com, 
	greearb@candelatech.com, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 2026-12-28 at 22:17 +0100, Johannes Berg wrote:
> I'm not convinced poking into the details like that is a good idea.
>
> Maybe we need (another) lifetime review of the whole thing.

The alternative is to remove only the driver's files, which is all the
recreate is for.

Julius


Am Mo., 28. Dez. 2026 um 22:17 Uhr schrieb Johannes Berg
<johannes@sipsolutions.net>:
>
> On Mon, 2026-12-28 at 14:39 +0100, Julius Bairaktaris wrote:
> >  void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
> >  {
> > +     struct ieee80211_link_data *link;
> > +     struct link_sta_info *link_sta;
> > +     struct sta_info *sta;
> > +
> >       if (!sdata->vif.debugfs_dir)
> >               return;
> >
> > +     /* these are all below vif.debugfs_dir */
> > +     sdata->deflink.debugfs_dir = NULL;
> > +     for_each_link_data(sdata, link)
> > +             link->debugfs_dir = NULL;
> > +
> > +     list_for_each_entry(sta, &sdata->local->sta_list, list) {
> > +             /* it doesn't follow a station that moves to a VLAN */
> > +             if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
> > +                 sta->debugfs_dir->d_parent != sdata->debugfs.subdir_stations)
> > +                     continue;
>
> I'm not convinced poking into the details like that is a good idea.
>
> Maybe we need (another) lifetime review of the whole thing.
>
> pw-bot: cr
