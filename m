Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796683648;
	b=uUZtgcCXtN1RX5dFkeGA7ft4mZyWmwYig9UmiCQblUD5IEawEw2VJ3yX1Jes9HLeR+G4
	 li18G10d9IuFlLdrrCjLbCfwJof7Afljea9WvWLrsb9+ZfEObsaxRzlJRj9lIPJYbdKCx
	 ePWMHOZhqSrouGEZR3eucVMWsTP7ZNu3JS+HmpkgqVsP5fB8q8dnRcJSaQx7dTK6h+boF
	 CIGcX3xYjh85MVjloTqmmVfD68ju0OnE9T3apE7yQTilDNwlzljH5vA6dS3CMHVxis2N4
	 hhPVmYim5coE6AqGhP6syMc9xxYCyCfp7EXkSnATWewf6cMMjDud+AhnoscnsB+BjfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
	b=TqUnSGEGsV5fZqOhuvyZ/7PR2pnyaACjniYnV45bUQGodcHSXPWU0UV0bNqnA/gxrQMr
	 kKVC3aZOzdpt5H260R/0zTHcQGzl6pDcHxzcxEtZRDgn+SkswsEkxJ6UQqbR9wVDqQWIT
	 5ZHjB4M0enDib7nssa8zNMCwzgN2qXp6gs2biZDobYrlTi0SjC6h1uzZ3AOcrGtvYSdfX
	 Vzoz4IIY01zk438KBhEmt17Lpceug0wN/pSiqzdgP+sRg+VaSd+jk1Q00kWzKYmWNL/4n
	 OjF5xkOZJHy6hjRMuKDfCAGyOqivAFKhb+boRihD/CZ8f4Ggqorl2oFqSvZ46QjfwtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8GExhpu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AA3606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8GExhpu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5518352a12.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 14:47:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796683647; cv=none;
        d=google.com; s=arc-20260327;
        b=bJqxfkwu5CvqKgz80pwu1RtlU9zFAvJSdLfCtjODmz+5rP4GsY2gjGzB2sjz4y2UeW
         ANRckDGeozenewztJOW1nRV5ezxBWiYHGB4WCU0Yw3YXk2VhSB4sMnUvSPvl92mcQoO7
         FAM62BfGA6C52q155XddmChUsiF1o7nd6sudjYAAbMtj3k/D/REZt+Ki2Ja1d5Ijuo4B
         BLT0Wy3y69Q/ji8Do0wl5DkuNovuu/i96k+Y9JOZiNIGu/dDvf6MWDLwMNX1nteZmvZL
         WZfgk3gQ9ZDQsdrX3Z6Fx8MBKbPIYZwS/0S4Nh5UZ3RPUgHlogcpy5ui1EErlSW5vSaG
         wu4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        fh=wrz9pmuQDIaLgcrwptE/0kCOfqnRxO/0KgGDmDgM1kk=;
        b=BabT+6PmtPcGP1MoXeG2SVutA16sLDu4Q7s/sCaIXdkLVqJwthD4cPo9rsgd7i65oz
         v/LggNo/42SORut/kymx6ykCubY6+q1PoT+P2+84+CttFnAx6uhfmGKa8K3fKPnyY5Pu
         aIpR5bK9gKf9a3H2hl7QJG9GSsgUm900yGgY494i5kazkcvpBT/Y3rcDXWQwgS/do8dr
         aL/pDZuNMywhyN883S+EiXqOAbwDrmqrIefwS46E1YLzdrPGmEBIutx+0cMR16fKDUGv
         OZ9kLwrtI6LqpMplXO06NOJbDDdVuLlvxJE7YvIM1Az5s2FqCrsu7JxY0F26tz/WilSa
         WcAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683647; x=1797288447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        b=C8GExhpuzGNuuN3jsUmRmzr8V0UiN7J9FXMDodwGyctiRX9oEamGEV8lu88GBx7MLW
         6lZwpEYfBpGV5exAf2Di5Uw+ycfwalr2Pb/l2HngrV7A/dt0vWAmucp3od24jHpOx0ts
         oYbpoEsa1U/YsUPbklFYPDqhgmD1CMQP1SRypzw0pxZdhz/30GOrPSCHBujHE3uUOCPi
         To3JhmNvD/6EV0g61Fh+9vke7Xr7UvPdb4FxoZUP5AG0906IXba0kHbdFmeYQ9jzsCtS
         yXS2qAYm8bPB3jGSYUmVEiYYuq416WLh/+/vLdPfk0JOPUFsbcTfmVaxShhnJ8tkzvYZ
         YSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683647; x=1797288447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        b=cpnH/KSlkaHfDFlYdxMj4KkvcLw4/iMlxsoKY6z/oRM/WEo9hIdDZTQ3BebVlpxsCd
         GapUSZt2TNp8p89VXKjJ5C9y5F7v0j943pUjv/eynXrXtt2FZElYPnl/YSGUpXRhUwxx
         XrfVsJHktlIBFo8x8BvZq8pSR+/kIVnjNXCYNpMfjfbCUqFG1STPPyxd0d/fA3DhX2sJ
         8DJ8Y8kswon1REvFbzojilnlERNinQ8DRjQP6kgRzrIDXXyiys4C0G+yOhgCog67J+uV
         wU/odWJcfoOvuuXaGIAaQikJf/oh/0UHC5/uQPm81crBwDQtPpL7fE80r3Zmb6zsVGyk
         R8GQ==
X-Forwarded-Encrypted: i=1; AL+hErEDY2+CqmD+zBoevylsE5AWCna/XTnhF1tanf8fGWLvYv1rs21PioNF9ZwoTWbBLPbuvfSl1eNmZowVSOLd3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+3VVyrbmk1vNDRdlu1J/4o82QFj3n2UDDeWtqUTBwgDPVFB0n
	yDn8smVYsmIEUlk4wPCfYixr0XfczLo5/WXE+qfhJXY+8bAGFVYRaDIE0gBK/YGpgZKCGEQMNaL
	vEfbDAiBabhWmD9jNTl8dryoIkO1CDMM=
X-Gm-Gg: AZFdTZfgae6CF1LJwmbVJu04QIrUVJk38FNEt+7VcMZp3Ngz2a5o13YLTv0VdLSiD0t
	qFEiP2yl2g29LULfjNIL9PeFiLWvAAZt+378ruwy/riKXkmnR6IZ8dGq2wF20LwD5iAoqt3kT3d
	PqgsTjML2q0YpNd11DmRfstBh6dnl0dWbJhZw4jgem10ldKRR0b8/tlWRZLwdgHXrc8UdPiuwfp
	f49D5QkVoMcgxW2kHHczWBfyCiR6B7AQTdIKY6Ps8WbuVn/xpDjiHLH+4LVPSwIdFerHIRzvNND
	YjcNJbNGa9cImwnqljVZztl5A+ceRo4Azd93p//ZuHgObw9iKvg/B8UaaAq0p4h8ZvMjaVJ2+sc
	bl2PRxvj0wteLY7f6y+IH+dqfY83xMUs7D5ajYf8z0q9b2nsEFw==
X-Received: by 2002:a05:6402:c9e5:b0:6ba:1f45:324b with SMTP id
 4fb4d7f45d1cf-6bcc1f45817mr5495704a12.40.1796683646516; Mon, 07 Dec 2026
 14:47:26 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204233611.3062683-1-gutoohk@gmail.com> <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev>
 <2d97d45420c745268ecf7cfa9e5134f0@realtek.com> <179655146360.146859.3058429763273768275@linux.dev>
In-Reply-To: <179655146360.146859.3058429763273768275@linux.dev>
From: Augusto Carneiro <gutoohk@gmail.com>
Date: Mon, 7 Dec 2026 19:47:14 -0300
X-Gm-Features: Aa3M54rMWHlc6J_bg2vabg6f_dkQbTRTcSDeYVyhwNEkkLbC-Evf4lJT8iiVK6g
Message-ID: <CAJU9-AodOEGp+h36ZfO0=qkd8Q8wH4GLUy7EgnMTG4J-+RyjKA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, Ping-Ke,

Thanks for the reviews.

On Sun, Dec 6, 2026 at 7:04 AM Luka Gejak <luka.gejak@linux.dev> wrote:
> Augusto, could you check the board name on your laptop?
>
>         cat /sys/class/dmi/id/board_name

It's 881B as well.

On the ASPM question, I compared on 7.2.11 without the quirk:

 - default settings: about 288 "failed to leave lps state" messages
   per hour (about 19,000 in 24 hours)
 - only rtw88_core.disable_lps_deep=3Dy, ASPM left enabled: none in
   60 minutes of active use

I was on a video call for most of that hour. I didn't hear the
dropouts I had before, but I did still hear some minor audio
artifacts. They got worse when I switched window manager workspaces,
so they look CPU/scheduling related rather than Wi-Fi related.

So the ASPM bit doesn't seem needed. I'll send a v2 that disables only
deep LPS and also matches DMI_BOARD_NAME "881B".

Best regards,
Augusto


On Sun, Dec 6, 2026 at 7:04=E2=80=AFAM Luka Gejak <luka.gejak@linux.dev> wr=
ote:
>
> Hi Ping-Ke,
>
> On December 6, 2026 2:36:34 AM GMT+00:00, Ping-Ke Shih
> <pkshih@realtek.com> wrote:
>
> > I don't lean to list SKU or not, but the same product with different SK=
U
> > might be existing the same problem. For normal users, I guess they don'=
t
> > have data to know about this.
>
> I agree a SKU match could miss other affected machines. The product
> name appears on 881C [1] as well as on 881B, where Fedora has a report
> of a deep LPS exit timeout [2].
>
> Augusto, could you check the board name on your laptop?
>
>         cat /sys/class/dmi/id/board_name
>
> If yours is also 881B, I think we can add DMI_BOARD_NAME to the product
> match and cover other SKUs using that board.
>
> [1] https://browser.geekbench.com/v6/cpu/2934971
> [2] https://retrace.fedoraproject.org/faf/reports/1296215/
>
> Best regards,
> Luka Gejak
