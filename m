Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231034;
	b=00TTLlHXTW9Wev0Hbw73p2QZ87uB2dwpXZ3NGrcpMhLYInUGSHia4sGl9QNdcXKOenky
	 Xh0uhlgo57HsJ//F+rWKTTuyt2/AkbMYxH6kgYSMh1n1BEbC+VoInWVWH97r4J+lkl7Zp
	 BCoEuFgoo2OBZyL6Wtnk0nZzx0PG5mxt4aoQrzOU0qAc3KtvlPzBk8YjVSJuBxanP9sDD
	 +YdrCvlqJ5uywxlNBHUej+AQDvYLlRtOYAksvbO732aTF9d8oojNfuEQ+vke0R/k8hmsD
	 PHx57qcO+cF54S+nqNYK8APSDmwbJFfTANv8BEey8VxU++J0JNQx/LsA2CCbGrLYhjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231034;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=V/tMAzcJmu8K+XGyEXkOO4+y/1X+PPaiqo71LPs1JuQ=;
	b=YFkeWbG+oW5RjRi8TO2tqlXxkrC4gYKCVie3e/t7UxVBIUgBzE8Qc1U0iKQA7MqsFF9s
	 0eYQ+fU8nBQe09gEcklpsTNG5zW6s0zQEOUCKUFbNwxM/TjZOLByFTMwDaufsXIm3BO/Q
	 UbQEmCbjQh+aYD4Pk2YyLJQ3hfua+Mw/RCzy8ylJ7fKiHJwKatYqr9RzNCn1GxsUOh6h4
	 6mw/QzcDu8hNYiGNdrt80+/p4Jg6l6ewJl7pvhaBX1bOora+CajrUNMzl2sexApSb57o/
	 Ni3miaIeVsSzXWzZrfes5TsJDVLTPJC8PPFcwafwZRAx24tTUIlqQdxf44qjcDlB4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw6Hug5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDE9606A327
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw6Hug5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648131F01565
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231033;
	bh=V/tMAzcJmu8K+XGyEXkOO4+y/1X+PPaiqo71LPs1JuQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Hw6Hug5FRDnJfqLH9fpeRtfW8PX4Ga8/efLFPPQzFsRfII/HIAwPQIUMn7CCFu2wf
	 /PADGOMVSJKCHVNhW+6c81ciAOVV4WtgMgPQd78FEZPBPjwVQoOlbrW/ZVnVPSvtT2
	 7vnOhyBU5EzC8l2ABBfvu6kWh1q3fpyJhK3Tn5tyKSaOA+UAgiHXP3WwFspCsiMvXZ
	 yuC/yPwk8voecrNR8afR4pZn/rnZubqi41zFovTsauAe9abJBFKz8yUD2G1SRydkdZ
	 LHBbv05hfDNnaM8ZhT6GkbEU0NWdJEzHqVJVnAgmrmMO4fGppjlLfkJfeoiuZeHSI0
	 GOs83D7KqaNtw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so31156341fa.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 22:50:33 -0800 (PST)
X-Gm-Message-State: AB4q+uGnpNxLyordeAKIJ7JYGE+NEoSgd+UUKy7u6SmKjKEJ3HVodXyS
	keDdR7kLXcSnjuHreqWjhVprCdWAzitwnkpdTQuA+hREd1NXIEntJz0MVT/7M+M3LPqQmAsNLsr
	Dl8dBBpp08rYX+EX7XsNJD210TM0Arqs=
X-Received: by 2002:a05:651c:2114:b0:3b0:1749:a49b with SMTP id
 38308e7fff4ca-3b4597a2bcamr16257381fa.8.1797231031841; Sun, 13 Dec 2026
 22:50:31 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b360a27f945ce367d27ef477a3174bcebca9d7e.camel@hotmail.com>
In-Reply-To: <6b360a27f945ce367d27ef477a3174bcebca9d7e.camel@hotmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 14:50:19 +0800
X-Gmail-Original-Message-ID: <CAGb2v66NkvwnR0HeAJUc=SWQ5EiEi3+SzDo72y1VVrhgtZLu1g@mail.gmail.com>
X-Gm-Features: Aa3M54pUKxyzocUNcb08ppjL6JQvz70kKtvIZDekEJcLQl2XoFfpEBYaaq14i4Q
Message-ID: <CAGb2v66NkvwnR0HeAJUc=SWQ5EiEi3+SzDo72y1VVrhgtZLu1g@mail.gmail.com>
Subject: Re: wireless-regdb: Update regulatory rules for Pakistan (PK) on 5GHz
To: Iconium 21 <iconium21@hotmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"wireless-regdb@lists.infradead.org" <wireless-regdb@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Nov 7, 2026 at 8:34=E2=80=AFPM Iconium 21 <iconium21@hotmail.com> w=
rote:
>
> It has come to my attention that wireless-regdb is using references
> from 2024 for Pakistan (PK), causing huge congestion at the 5GHz band.
> It has not been updated to the later 2025 framework for SRDs and other
> IoT devices. Please allow the following ranges for 5GHz WLAN band:
> 5.150=E2=80=905.350GHz (<=3D200mW)
> 5.470=E2=80=905.725GHz (<=3D200mW)
> 5.725=E2=80=905.875GHz (<=3D1000mW)

But the SRD framework doesn't say it supersedes the WLAN framework. It
just carried over the frequency and power limit tables from the 2022
version. And it has a lower power limit for 2.4 GHz compared to the
WLAN one.

Please ask the PTA for reconciliation of the two frameworks. Otherwise we
don't know which to follow.

And I also suggest asking which DFS region is required.


ChenYu

> Source:
> https://www.pta.gov.pk/assets/media/2025-12-18-Revised-IoT-and-SRD-Framew=
ork-18-Dec-2025.pdf
> As pta.gov.pk is often blocked for non-pakistani users, i'm also
> providing an attachment
>
>
> --
>  <iconium21@hotmail.com>
