Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420015;
	b=URvL9GtHibBG8WZm/appeJhDA9E8ECXMFtPcCAQOl95UPM07pdL608C9NpBYwy0Z8xHb
	 hI9C6Nv0CFJBh8bocrdykGaQrWXplkZ68Bi9w68QSLqbWlbxHhr2PbOFZgZ7V3e3JKs8X
	 nq5WJ+7VJ+LT/5DrL8+BGKq6h8uAMEROG9G8S+V2tcVjFa8QI9UQ7amEXrtykROOXapE6
	 bEi/Ee2pQMSRIx47kLzHBgCSkJNOixaBJy6uZhFUIl9Jfpl+W+hfFYontiM/lPjHgx1fC
	 4NGY3H8vWpcfJnuFtNZfHd/YFBhtNKq2u978EYrIr5/8enT2jhxvy1dfyHuokBbjsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
	b=EwBls5mXhbdYfwDBChvqWaTiAIwq0MbhmIwR/MBTtp36FEJvY+hd4WAj3fI6Q5eqOSfO
	 LEGJcXlsM5qjb0UBms9mV1dyMBcEUkMkMpJahhFlvOVmIfo/SToQvgD0+RC+yeQ3Q6ln0
	 lACHUmjsZru9BXli7jnmKCtjtbNP0L1nG252YueC0WIi4DEg9J9b0iKW7aRljzs0wvsdU
	 Znh5NfTmDXJffkLsPt6Sschd6jNPP+hwQRNCiWp+E8+vET4BPdu9F6Y9ZRCFwUpngQKjw
	 Xaad7nMCY7fDNDoXJTbnXaFFJnoaKmVpbvWscaTNAHfj83JmNtNcF3LjsTJr2EmdFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787EB606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-94b067cc4bdso235787485a.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:20:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420013; x=1798024813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=T66BVoXVJIDQ+On4UhJ/EYvyBL7jsb4C6N7TjsIbOvNhxjSRlzN8SnH2S2OUhGFkW9
         o/45maIdJ4QFnsCvpaBiyg/y4Frj0abf3/Qf1Fb29833wRHvjGJUfZFFHcXIXZt001Lz
         zGBGbUUcG3cdCS6ZIKP8YTPXbyKpm7fmGh8Z6+MDOaeWeFekdeKaR2NVIlKJMEjKHAGJ
         QcdU4RBHxLXW8U2ykZeFuiQFZpvPuY/bTbAFY6Dh7zip8OEeut3d8Q10oiPFEe1UZfq5
         HqXilVoE2oxt8SCYlyDWTjmtWg6ADkhAPlGeDPvUTXvuPX8WFIqsjwcoBqlq6qySfewj
         D1xA==
X-Gm-Message-State: AB4q+uELwmrKjgBPyg5lY7K6ludzZSdm8NRZu/iaKtdJ08y8psBbQH7Q
	3lQD2TV/FudnhZ6Y79L//JZZewlH78LQ+lE/GpBSaiJnbDiyVavO/QAs2EIuQwjJcV9YwXGlpPL
	8cXvvf9z4/tBbF4bIGAivtOrIEk4oyvNXsU0JuCVUIYrilzvPIiASJ7owOwq0Hata6LnfgEzC8o
	y6Vtoft4fmj2lxSmHFjRhkexbuyD2IARdVd8LDdxWnm6iYCimMEyD5DUFGJWxBeZyT368ZpyCdV
	6y94XPZ8d1RitRNKpRpCJUIReF0
X-Gm-Gg: AZFdTZfwuGV0D/p7rCKfS6w9ABrJeBcRPnDe1xLj59pEGgrJBnlVHrqUR+kaj7JgvDW
	v/nR+Mj2tXxBPNU7IIZxKRUu6/+PtIyhVuQF30i0N/2aZ9FrIHaaQlb8me3RdAEIVLF4S5kG32B
	V9LE0TC4Codqn/9tda5HMpy+EyJpmm9qjUzPisoIP+EWTwAJ7my3ocCpFVW7rakBbnAZY8DPfAC
	iPeKPcLGYPlTd8/leb5yuNkDk8jadOIia/i7O0Zx9WQLDDOzNGZ55Tm/kJWa3ttv3PRThDL+5Vo
	PfKaYXQijT7PuBYd/rmMyuK9R5+ISLnFBOW+hScHkkgrjFbItQHNcWnUUFqTzMXEfEtrirk2Wic
	oweA09nlqCm/0obkzMRRco4dpr7UcrYMpqDAFznkZz1GhHgNEBtEAKZMOqfeGF92Nh4ObWPwWNQ
	==
X-Received: by 2002:a05:620a:4002:b0:93e:d1d0:67f with SMTP id af79cd13be357-94d46d80bffmr417453285a.51.1797420013368;
        Wed, 16 Dec 2026 03:20:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94d3e26118csm7478385a.16.2026.12.16.03.20.13
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:20:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2714662eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420012; x=1798024812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=XUzA8WYGDJ+1KO2TwvY7qd3+BMG/AsdX/OlvmMdat9PI1MXRzXKlrDUC0GuAGP1fXj
         dPtg1TEBNUG3o+M/Nqx/QjEP8eyy4+QnWAZ8qka+29FXDPnzFGwwjlsCp+na0JoVE5Xh
         e1gSfnPJrAntv8LB7ryT59teodAw5UFtvlU5M=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423229eec.11.1797420012116;
        Wed, 16 Dec 2026 03:20:12 -0800 (PST)
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423182eec.11.1797420011321;
        Wed, 16 Dec 2026 03:20:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm13231396eec.8.2026.12.16.03.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:20:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: attach P2P before wiphy_register()
Date: Wed, 16 Dec 2026 12:20:06 +0100
Message-ID: <20261216112006.1978118-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
References: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 22:48:34 +0800, Yuanfu Xie wrote:
> Move brcmf_p2p_attach() in front of wiphy_register(), so that P2P is set
> up before the driver's ops become reachable through nl80211.  Because
> P2P is now attached at that point, the three failure paths after
> wiphy_register() (wiphy_register() itself, brcmf_setup_wiphybands() and
> brcmf_fweh_activate_events()) get a brcmf_p2p_detach() call, and a
> failure of brcmf_p2p_attach() goes to priv_out, since the wiphy is not
> registered yet.

[...]

> Fixes: 9f440b7bc786 ("brcmfmac: add peer-to-peer group discovery support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/broadcom/...cmfmac/cfg80211.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)

This is a long-standing race rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
