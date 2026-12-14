Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252464;
	b=F75abzcZAFq/l7MrXfBOpguZnx5zCf/ThR7NR/S7ZMwkVvQwPejz83RqYgOoX41yu0ls
	 C62V2aNFY/FOdjvDBlCGRd39K3QZ3MuzYJp4XT/zdpgxxSk8fkD0FNjSJpfXg6RaD+MEh
	 WHQgocUk2UBM1QGc7b0j41QZvOXmaURyx/IzuwH9xZvKknUE7PWDtwOR6r3aJq7941cGW
	 oHZZN6gGyFRjijtL0JSkUKqDwytnDXz9NV6knyuQSxd+QqXDR4EgsPoG37qzvECjfqe57
	 8e4xFAQ9RiaePFC63xaTJbdDXKYYprG0t7n+p5wtUdYbYOXb6yiZ4JObiHtxfZwA/cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n4SkC1pLWKAUB/NSXGO64fFZFMysTcxzusxihtvM4I4=;
	b=Jx9fEe8eu0xmcsV8QORFYwm1U6yjGKShYtlIhgZMeRUIupeKrQ1XzJEwKBsGl+J4is7a
	 CR7K9z51hW/h2I511DQGBZeh7iBZdHqiR/uY3GaXA5pe5rqisl+45F57M0xrTW0J0DEmP
	 t/lF94PJWZd+efb71FS5mSS6lJ7Z1+bZk/ixgTs0kKeXsJZFDELDSmCGa9KTQ4BeRDW+g
	 H9Xl5/DPavYeDPwRobTHGyBm4Rox0iyHywP4ofq0qrf0zBszECSgoeU17ZD6nN8WyIiTj
	 Brz9dpSyi5FPL2Dyu1ena7aLcYkI+9joDB6KJDVP4mRe1QgUYYZ14dURUkYmd7AYY/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=ke1xmUO+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870A6606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 12:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=ke1xmUO+
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1903607e87.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 04:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252462; cv=none;
        d=google.com; s=arc-20260327;
        b=SUb0L85+HexHBRlPiCwdZPuQrKpsMZE/IuAv/85LM/zsArzBEWYIQq8QrpfSbvojUN
         1VWIPbLCR8qwmNgo2kiRaZb7SzZAxoB2vvnJ5v3UoUrIPRYxdTwt6aSvITvNaasJjfDb
         oD/bZ8qTedSRBjGHC3HN10oIGjt2qsbYpD/gR5qEm31BRNuK78nPDJboEhhn7B3YwG2J
         uywiZIvyPPSjpYXuJV6F2F/33kB05WhWHwyFKiu4TvSj9cTdVvtmYfiEZY0gTcEIhdhE
         0MMuRhzKaoeYkVLgzZxbp8tNm6ngvQ+fPSPu4SrT7BNFaF3StL0CA+wIKcCuW9i4pdRH
         +ajQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n4SkC1pLWKAUB/NSXGO64fFZFMysTcxzusxihtvM4I4=;
        fh=W3fNKdzu7XyGp0xzqSvJRTAGFxpxtNxSi0H+4IY1FRc=;
        b=nA5k6kjn6CFez9dYdLXc8yupiry9HW9qJSM/QfX7DNbUl0+B3aCBmwLeMMnpE02RMG
         4UQ8J9XXZ6Gp++9w2TT1DASwdH2HTcRyBvpClIKSAvbeHW0/XccSMCj4fz8zbyJBbVmZ
         hni37qAmf1sIy/4X+fLK1LOnU2JM3vLkJR0U/425l2qO+ydW12PvuGA1k5jUipUIHhPq
         1YjJNGmm3eg2N/MI2xIgIArx6gvwfh6SAEs6ipJ0ZcNiYGsHTfb1IlJzdhoMZTlFevQx
         u5LPNgBTI48CHdfnKiduJqvf8n4zkLLzqFQkj+Y5m3hDP76VceeQiiicITfjJr/T+BMw
         dWpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1797252462; x=1797857262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n4SkC1pLWKAUB/NSXGO64fFZFMysTcxzusxihtvM4I4=;
        b=ke1xmUO+oW3PexFqIzmZr8DLHrtCw8LxGEaempsAPFx6eDYlJPIUoL2CCEnr9X86cG
         5Gwetq7nKF2afYHyk93E1yYBKdohn8RrRYISA47JMYQpKx1FcjSC0SRIoJsLQmvPH6Ml
         CmVdklIua6IwTizXzNkrnHSZjeg15Wk7BNq6P3rx7YEgYOo9z01Ll03FMSgi9YojeDG4
         d29wKCIs+36KcHWV3oktBh/Ur4K3NSRlNmJqhlHGRDJLRkF8W8SQ82/3BnzKiLXbovkE
         C0Z9dRRzQA23IAe7HfnzG9BowiIudN7NYCZZT3f5jBTltAuiomTPqkChBU9csOS0aMHm
         vkqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252462; x=1797857262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n4SkC1pLWKAUB/NSXGO64fFZFMysTcxzusxihtvM4I4=;
        b=19EpOQoD+RhoxsN2GJkMuSnhiAkOG/ydrA5GhqXm8FNsHqOYKSyCnTTpCVYJ5SF9PG
         igY4EsJ1/aMIWIlcBVBRAy4mi1hl0mecCV9JtM+iVzQRX2CaJUnJPdpwWRPNE495YTkQ
         v+Aag61kkRbAUvFha4XTShz7KQWAAZJYckhpLiEdZWxo+4oXwlhg0MTcJzUy21vjN8v4
         1HD4dNx7xtsEGcAxCredm2cc6jSWpgEj8WPYjksC43M+KqTT27kqMOd4wRGhuAOa6EOB
         +BaI7BrDbbBbw5GcI1R+tvWlyFGUzsq4vA7LTbYGioe5FN3KF2jzbN4i/aWwUWmZyRdV
         RxQA==
X-Forwarded-Encrypted: i=1; AL+hErGin+kfjKGucAPxKGM1Xs1eMCulUCzeTZEa0kELZOvrxA02EIi4xICbPf0+TglfeiBAUEzkIBIehy5/VADVZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYLC/q+epFck6pfDS3LMKlIaNwCG4KhFQcV7pC9ofjIM+gCIiL
	cNQV/LtZuZS1GREwMuHjS90Rui/R62NFbQbdMvox9kJ6e0GP2V1ZOq53ElHHWQZ0aHsw6moaodD
	mDwI7r69K1LbD/z8a8gucakpt/R9tmBFbD/HVzz4ZEg==
X-Gm-Gg: AZFdTZf9BpXdPXdEzvIkVJcu//tnYsSbj/vyEIoocfzm7ygtLyLJMP0JtCx0Yid9ZaC
	jVmquSb5ofBeQdeJOSVut7y2cHIj3Aa0BX8ouOK4MC8Fv37IaruHePtmwNyLm5lw/HexOP9r+0/
	y4hj4SqDD+5dsahcMMVVQX7NflTcLpYdjUXWtVJiwijoUi4VpxVgWthGzD8f9KHp5iac5+Cknbh
	g4qiFcNR7AHprn1rmNV0rhiB+12ZqiFoS5NYyJYe7djofTypKGPl0W15tfCw/R1wWD4U7xRZlOf
	f+XqAVWruWlp1tkXcOQDBcd1++3vy11dOWLGjZu+mZEz807C9q1+GCsTcu3JTkBJAmuwDK9YhkQ
	ZUzeGPJSuJOg9zq3vvF8ws/qtk7rxp/aKE8+PSSAgi5d1XOTYLb6UhEjA5bVzQLU1etlKGIgS
X-Received: by 2002:a05:6512:3984:b0:5c3:9909:3b88 with SMTP id
 2adb3069b0e04-5c515f69d0cmr1418603e87.39.1797252461660; Mon, 14 Dec 2026
 04:47:41 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130084613.30895-1-viktor.korsnes@remarkable.no>
 <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com> <CANveJi0F1+oWWknN6x7aWPcqs4EossouLZhZJ7GNm6+ybbLpKw@mail.gmail.com>
 <20261212165042.151673-1-jeff.chen_1@oss.nxp.com>
In-Reply-To: <20261212165042.151673-1-jeff.chen_1@oss.nxp.com>
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
Date: Mon, 14 Dec 2026 13:47:29 +0100
X-Gm-Features: Aa3M54oT2ellQPD3Jk_Lw4Cnxp5WKBhjFtms3w2rDcSwjAWaoOY6eYXA--e2eMs
Message-ID: <CANveJi12f+XCdyCJFz16a9xC7c5VK1Vz8owwcFjQwB4S04A=Ww@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
To: jeff.chen_1@oss.nxp.com
Cc: Jeff Chen <jeff.chen_1@nxp.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 5:51=E2=80=AFPM <jeff.chen_1@oss.nxp.com> wrote:
>
> From: Jeff Chen <jeff.chen_1@nxp.com>
>
> Hi Viktor,
>
> Thanks for the patch.
>
> nxpwifi doesn't use module parameters, and we don't want to introduce
> any. Could you use testmode commands (MFG_START/MFG_STOP) to switch
> the firmware mode at runtime, similar to ath10k's
> ATH10K_TM_CMD_UTF_START?
>
> These commands could set the mode and call if_ops.card_reset(),
> allowing nxpwifi_reinit_sw() to load the appropriate firmware. The
> rest of your patch can stay, and your shim only needs to send
> MFG_START before labtool starts.
>
> I've tested this on IW612 SDIO with your labtool shim, and it works.
> The SDIO card reset currently deadlocks, though. I'll send a fix, so
> please base v2 on it.
>
> Thanks,
> Jeff
>

Hi Jeff,

Thanks for testing!

I prototyped the runtime MFG_START/MFG_STOP testmode interface using
if_ops.card_reset() on our downstream tree (which schedules the reset
work on the system workqueue) and tested the full normal <-> MFG
round-trip with labtool on IW611 SDIO. Both switching into MFG firmware
and restoring normal firmware on exit seem to work cleanly.

I'll rebase and send v2 once your fix lands.

Happy to test it as well, if that would be helpful.

Thanks,
Viktor
