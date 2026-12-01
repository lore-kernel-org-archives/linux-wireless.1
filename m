Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110715;
	b=vePlRCNOAnig1xf5dlMcVQqUjM1ANNv2emiENJDKSjt4ZN7AuV29t0BfVIzd29frP+gc
	 e0QmVtjW8dx5i6fCkrr6Ea8SxV57RRvo4nlMUGCZzYW30CZmQMUNzZpaANE4CwDbbTiXl
	 fTmj7OhuQsbguDRT9gpz5MogOPnd8Vqej9bXnef3ogCV/VuI9vLh/yDLZDkoOqFg4gch4
	 NqnyfOWQn3/yfkSemQdiCf/vspKfmUOXmr5k9cJ8gI+dgpRoMBKEv+BHuCtaBb6zQyu5B
	 +bocu2vivmmQgeqhSLfq7qYOHVjwA5MLvEecvlL9S3mRVRadJrNjXcqFg2iMLsVVPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110715;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	b=vBJMovb8QMvFshgfAdD+JG6lYpR4iS+f2Ju2PinlsbSz/HYrfiJc+iYHTvXQYUwW9yoJ
	 Hyg6DcS4FsThmncwA2yjSPEgR3bgB3kmD3wlRO1fkwDA1/mLNxJRbn+kwW+fv+Ho0gsCa
	 icQ9nqZXhXHCOe9d0cjYWVn4KuYIZYOYVf0p3wc6ysak45DHrUpYBP/ZqZ5hJaZ4/vwV+
	 IMrrBCHTOShtMLvfplFW19iovFVOUS3ptDNCa7VpALeeq8JJLdeYU9STY83m5rhMCPIXl
	 BzJ03o4RgT3sXy7B7TdvLYGfdr3bqT7moz5ZDUL5gehKXGA1/qtWtk3TXnAN4uXvdFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59296606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78B81F00898
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110714;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KGLyG7eXb42VGBITTFFc7zU+G0nkHm9itVeSWi44mXEqo+tlj4AgfnyzVNC+769CN
	 9yngdXr15iT+A0vEkJCn6rveDyeIS2li5FckKGFuQ9a/X732CYX3gumhEA5EPp/ebD
	 +ar6yxcGp2G5nkHoLga5NdRJ0Q8vM6HDPMXcq00M0g8seAlsCOKSzcG8bELHAYJIBi
	 4ZnSyDtHovuD20PGlotZiz+769tLRqoCDTkhg2+tNFlQYZG68DRH11FCefGOSbfxYv
	 TLV3MhUCqC5rozG1JvvTw93mGAXo+bOXfuGhoXv9IsHG3o5PpTTSscJ/NnlPL9FzFw
	 nug9tLQ8sufVw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae417eb235so96666211fa.3
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 23:38:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKkcXBEcMr6UEgYeKOfpYFHtrpRdkQ5/qHVpaIcCcm0yrUl5gJsMaOnVcSCyncOCBs9/ZC2xBdGlmtH9izvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4DTaxXmrWak2I4+d2xo6EdTCin6H7zqIj6nCwUMQOy9D9rNFB
	jgCdfpgB88+yqb/bDybkjyUzXADFlbOPnMcYmW7B+kFbhFAyosAQH3bVBdndyR1ETMo3tDf1TX1
	sCc4HkLVHTmUBJynB4iXHgaIeAMWXpHw=
X-Received: by 2002:a05:6512:6d0:b0:5c1:5bcc:befc with SMTP id
 2adb3069b0e04-5c1bc7fb293mr10185441e87.38.1796110713459; Mon, 30 Nov 2026
 23:38:33 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 08:38:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
X-Gm-Features: Aa3M54qa-AWtLDGEa4QPAed8cOSMM2SgLMAczszMs8OaKpNRLNixPHNclOyYa5A
Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple
 board type strings
To: arina.kharlamova@mbzuai.ac.ae
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>, Hector Martin <marcan@marcan.st>, 
	=?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, Kalle Valo <kvalo@kernel.org>, 
	linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:56=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> brcmf_pcie_prepare_fw_request() builds the Apple board type strings with
> devm_kasprintf() on the PCI device. The function runs at probe, on every
> bus reset (firmware crash recovery or a write to the debugfs "reset"
> file) and on every resume that has to re-probe the chip.
> Each call adds up to five more strings to the devres list of the PCI
> device, and they are only freed when the driver is unbound.
>
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection fo=
r Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The patch looks good, makes the kernel a better place so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
