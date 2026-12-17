Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797470592;
	b=psiAZDUVvvB2zTiWlj7Zv1NvkRv+hVpKj1djLSO+cke85t3/1tMn+0pYXWHbb9ZBEtKG
	 2eIKvNyuICLAByow/dqH0QsQzbokWrbeRDcudX+q92LZbandiHqBlUosjKqHkUsIxyCJc
	 RYVRNI2b+XkMVbMZoPIJHB3Sa4JGtzGlqwwY9PxuHqkpmzjsPgqicXxJWqSl1E0W+g5bq
	 u1VkWZBvTJN08E9hq4BsawFbU6e9/Bx3zokDZStKjkI20gZQXpVt1sbdNpiX/2t81oFUk
	 zUTPmSSpHZ9tzAPrbujvELRT4+dlExt6HAH8xcomohFCMGSJ/rIStjmhTDF77N2o1wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uxnXgzOZRzcv8lVATpr2ygkcqiG2/i1pILpD3Vm4gMA=;
	b=GpejK3LxbbENna4usiMIN2Hj1oQQJyn8QgiUc9jUYojhnlog5DEFpDYogmVrXDREUJbn
	 ILwUArkcIYocEBBSF8qSKNdo/WBdrFtsQ1Hp5zc2T9QO6gpGq9D2wf6Hp6O/kvZZ+K1gV
	 SExz4NTDL31mxWw/Yf4Pt88SXxuAs8iRvkkL0qaoccXpC6HmZmHDpYgIbKuhg+N64NFi/
	 TEc7jY3NVRV+6AKXf3YpsncfB8aP/DR0clEPYiWor+B+utbYGnX68G7HgiegIKlw8qNJC
	 I+JnMHykBkgMHguzcVuxep8BqylG9Hy3oiJ9KsYDn4By+nC8EtEAykIZf89qJHLu1HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1IEF5rB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6AA606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1IEF5rB
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d253bb28so1406286d6.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 17:23:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797470590; cv=none;
        d=google.com; s=arc-20260327;
        b=iVjYDt0HerLZknsYXyZrJ2aVdJWe/R8U7fBRTKcApAwXiXRahO0jcwHiHBj+Cd0uZe
         DUskGH5zZD0DKrrvS+/nPw+ou8L93EcIJbHEbHLDceABOySbbzNKw+4ZF2kfsgdbitMs
         TLJl5qeJ9aGy/6XVPo6psCGrDtXDtLww8KFcSB9GyS2ul2WRjgefUa1gbbImzFWtrrBj
         k3iQrVQUZ0NDMkrzRiwfvAlj3FzJeYjSJA6R94r7nFrmIoZhXRooaq5yEMm+QAzUsgRq
         CF4xzJ61Gp2Nsx1bzXysBfxW7gXsfT0fqOmZ+gQFmATlhoBylrEvvWvI2AQwGwN4ogGJ
         574A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uxnXgzOZRzcv8lVATpr2ygkcqiG2/i1pILpD3Vm4gMA=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=U1rvWBYnWZS+yv0XTFE7UQepMNm5KSCfnWBx3Qol/2KSJUVK0AfHbcjrqp7nrDsS04
         kqlxj2OobOGFGFU1cNlU6W7sj0e99set+caMNBfqROJYdHLsN7IBZY3gWY4jplhzLD49
         kRzPfncaW8FMltE3sQy+fenmi2kTlMoRn65dw10r4eMV67RVKelzVkPKifV6n8L4csks
         63QK1R+vzRu5XhDXgSOpf3UVZJQUbTupetYSvZLaYhekzz3i7QZMc4pWDubYPGLBBWSu
         MUfyYsl0Nw7sZD2HZbg9alxyDWohTJVCl5iXwjhO5h85gHFpZyLSEoQ48itqh0Ix79qC
         A8RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470590; x=1798075390; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxnXgzOZRzcv8lVATpr2ygkcqiG2/i1pILpD3Vm4gMA=;
        b=W1IEF5rBeaEE+pI7hsp0w34E0NJ/2VMh3U6NVYWDDjdbbVonr2lcWY8IWuuYaTb5vB
         4jm3YnK+nGG5f2PpnV1i21mx28cD7KfOz4HV3nqH/UuCfGlBCCaVipNPUdw7zgidC5C4
         doxRO8awS9brIp6M5Iis9gacDst780qTZGCD8AT037hXDsTOfhVVPYWPJXRCmx6Rfr00
         P/3in1Ix/RNhqAWPNXksVxqvSFUSSK8dpK1hlAK/IEBGvQ5OCsVXo++PBN4Im3LvUDHE
         Um/t2iwiyZVCxP3HX128uBK42Sd/DslokZyv/urnUP33aitzjIEJPxZHcykxgy264R69
         agHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470590; x=1798075390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uxnXgzOZRzcv8lVATpr2ygkcqiG2/i1pILpD3Vm4gMA=;
        b=ZhDAcScdHRw2X6PxMMpOVbFTODRUvpFg4nMd/mZCKOwNIoyN8abpOD6Cx9EIjiaiT1
         mrfLAuP9hU6rwwE7P+9XzJrU66yMddM9VsDs07wHRdyPTaPAZe+8xtXo15P3oVbn6rCc
         KliVUVZTdrNTFNwZYxddBTmNlfNcQf6yONH/vNzXM3fTxogGTmvchuHgTnHy5Ogf/S9U
         8zgFipZcHbQ2bR3ohQvuoWKOOxSYUfBUSrsoyUOpOC9A99/itylDG1N1/XjpvgfvXnkl
         jDeku7D5y+SL3mlRmyiN5qekNE8YVD5uE+gWocV6vwk5IjQwT9X39eNh9SsEv3+RHJRm
         6uyg==
X-Gm-Message-State: AB4q+uGwPfJymHlhvQmxXhEgf7fccNfrhJElMFCXEJHTH2JFf86Y42y4
	CkjY9WjNquqWvoFH8gyOnsPkeHd95ODW4hKtte7+pNTpIHmiOgjO/MpwxSF6Pqz8yu+Oz9tSqJF
	Gc1PIcABMadS7AA5xi74b7X71LkXT/fo=
X-Gm-Gg: AZFdTZeYKeGatS41AwNwJTCvwyze9caywm6nCr+xAr2Vf0Z8sCKvoVwFzJrChh2NOhz
	9fG7h7WmUNHXvIQQ9JMbEANolK3hLjfOdZAqhuCU1VGwPlrOh6L7VPu1k3GA93bJR6Al8VVooRE
	Mpsrhy8fqe6K1MF/xcXqu5FJGPzfQSbiwzBAb4KFftZVTK7oVpCPTGFB7x2+wbgWFP7dqLaYWX2
	4w6EpGx2nGgkxiiu7R5TRxyCkRtJcOYfKi78p9r6PzxGd+x/zwvShpUlVb5S9j6MMOlXD75APtx
	SOWUKegQes6+XHdkVpzN+9+ChLJKoCdDNGo2TZs5LAzriJqcGcMZrFpbSW+hRT1Z29Lo3L/Wsi5
	K2sp1JpqCd9VitYKP97WxYuYNw5r++zJRv2qXWdxszYbIXztUFm3Rewod61NAj+bqwsgaTTfmsc
	LSkiRxBcn4xeM/9MQ2Bto+RdEUAolSsmpeuuUkG0dnYHHalSO75hxSRBJ9c2elv9H1cBpNn0blr
	XP6F/V5gxiaHWGt7dxRDFY=
X-Received: by 2002:a05:6214:252e:b0:923:d42d:b778 with SMTP id
 6a1803df08f44-92453373a53mr6383296d6.35.1797470590178; Wed, 16 Dec 2026
 17:23:10 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALr+1TCgy1EfxY_NJXdrN9vZv5Af3VxAagph7dsz0tQCZ7geCw@mail.gmail.com>
 <312a910bef984d4c99d049015d8c9107@realtek.com>
In-Reply-To: <312a910bef984d4c99d049015d8c9107@realtek.com>
From: Rahil Panchmatia <panchmatiarahil@gmail.com>
Date: Thu, 17 Dec 2026 01:22:57 +0000
X-Gm-Features: Aa3M54q7MOTlOz0w-u6L10aYawD-ZYSRrtR36Gr8ZFHCVcVma0KCWyK5okbhJr4
Message-ID: <CALr+1TC-mkiWgrLfJ8+VkGuxzoNZXnyFrNk4xDYp=Y7ULD_OZQ@mail.gmail.com>
Subject: Re: wifi: rtw89: NULL pointer dereference in rtw89_ops_tx when
 injecting on a monitor interface (RTL8852CE)
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

Thanks, that patch matches my trace. However, it doesn't fully cover
my use case.

With that fix, injected frames get dropped whenever a station
interface is up at the same time. Could rtw89 send them anyway, as
long as the monitor interface is on the same channel as the station? I
believe mt76 handles this case by falling back to a global wcid when
there's no vif.

I'm writing a userspace AWDL implementation, similar to OWL, so Linux
machines can exchange files with Apple devices over AirDrop. For that
to be usable day to day, the card has to inject while staying
connected to the home network. Otherwise every transfer cuts the
user's internet. The RTL8852CE ships built into a lot of desktop
boards and laptops, so supporting this would let many people use AWDL
tools without buying a second adapter. Tools like OWL would benefit
too.

I can test patches on my 8852CE whenever you have something, and
report back quickly. If the firmware can't do it, that's useful to
know as well, because then I'll be forced to plan around a separate
adapter.

Thanks,
Rahil Panchmatia

On Thu, 17 Dec 2026 at 00:47, Ping-Ke Shih <pkshih@realtek.com> wrote:
>
> Rahil Panchmatia <panchmatiarahil@gmail.com> wrote:
> > Hardware name: Gigabyte Technology Co., Ltd. Z790 GAMING X AX/Z790
> > GAMING X AX, BIOS F18b 11/09/2026
> > RIP: 0010:rtw89_ops_tx+0x3e/0x100 [rtw89_core]
> > Code: d3 48 89 f0 49 89 fe 65 48 8b 0d 25 f6 fe ce 48 89 4c 24 08 4c
> > 8b 7f 60 48 8b 72 40 48 8b 10 8b 43 28 c7 44 24 04 00 00 00 00 <80> be
> > 90 0a 00 00 01 75 56 a9 00 00 00 02 0f 94 c0 48 85 d2 0f 95
> > RSP: 0018:ffffcc0b6a713848 EFLAGS: 00010286
> > RAX: 000000004001009d RBX: ffff8b060453a700 RCX: bee5496a79b09f00
> > RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffff8b058f300a20
> > CR2: 0000000000000a90
> > Call Trace:
> >  <TASK>
> >  ieee80211_tx_frags+0x216/0x310 [mac80211]
> >  __ieee80211_tx+0x9e/0x100 [mac80211]
> >  ieee80211_tx+0x11f/0x190 [mac80211]
> >  ieee80211_monitor_start_xmit+0x2af/0x340 [mac80211]
> >  __dev_queue_xmit+0x900/0x9c0
> >  packet_sendmsg+0x175c/0x18e0
> >  sock_write_iter+0x158/0x1c0
> >  __x64_sys_write+0x251/0x470
> >  do_syscall_64+0x93/0x390
> >  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> >  </TASK>
> > Kernel panic - not syncing: Fatal exception in interrupt
> >
> > RSI is NULL and the faulting load is at offset 0xa90 from it, so it
> > looks like the vif (or something hanging off it) is NULL for frames
> > coming from the monitor interface.
>
> I think [1] landing on v7.4 can fix it.
>
> [1] https://lore.kernel.org/all/20261119080328.391-2-owner@ph4ntom-rev.uz/
>
>
>
