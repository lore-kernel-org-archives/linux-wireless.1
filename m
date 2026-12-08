Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752483;
	b=5JzBWxYRElwKOYS228dvlNKxrw6BP86gb+etNqzptWrIyqqUPydFIa8Z1RFVoIne6kyn
	 nvcr78vP7FDuCGaIbP5f1N8UXqZqOBdA4J7VUQDTsoc2yAnFXi5tz0+GKp0i0/5djEeyS
	 HiLmca/NJQ+zQZFcJsM4XUQ+T5VWBgAZmCUep/KJLM4Q7GL3O9tY16DssgdY2vvna606I
	 3uVGjo4YX++H8aNUqBq83o0azoZGcOjURQAJVvqbkG+PbaQaVBW3mMnYn0jy/DeTeipQ0
	 vaEsueVCGvD5et7SsyRIhxESJfdUlpL2fvr3Ce3rR0Q385YQe3XDwM9iat+g7XI29tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752483;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWb8VNfXnLsSydZnF9ciHsU8PHEBipWdx5F404WNBiE=;
	b=G8aum0fnRCIlbQ0CgAlYRJ1hqVRPt4wgR79MRLK4WDMf+EYUYkW8hKTyJnnr9CZYD0nq
	 FqOK/4/V0M/Va82RK23wFFfuGeWoSdJTNHI9nl8GquU/mCgXi6RME6A3LzWuuVlxroQyV
	 soL8mC2Wb03OhMb/bk0rMt30p7whQAI+5fhPa92qBsDRhh7vYv81d9GKeD0xkv3vMSG7m
	 0CzAGGwz5yEzKu+aVvAtbkD6gppUTeAhkxqc/5oQsY9rzIpos0xFIRlibwNN6cQTRkek7
	 GmJkPDsN32tTe/ZfF69gZAkMp8yMqjFckOHQ/vHJtewxr/UW2NF7tfahXtkLdBGubtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WG5+tVoM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784CE606A339
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 17:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784CE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WG5+tVoM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796752480;
	bh=LWb8VNfXnLsSydZnF9ciHsU8PHEBipWdx5F404WNBiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WG5+tVoMxZyI0kbL5B7NW1PZa8J3o/ctpWiECkIBkaIFsAxh41dVmpD61e2dT4f0Q
	 NPuP0WgZiNJkObYVzV03AVwm/ad/EgCa8C1yWra5ftsU5xu9bDbiqm8Yiif22VIsTu
	 degr2Jzbe+p2xm3VyGOry7iBJEwygDml9XwELp0Zg6I6OX0FewkPGpsSPmCqn/3TyZ
	 +AH9ypyDdc0z7lqMygyJgfiou2aNsAgeiVAjQJup29qZ7VcQ1u3V9/GYoMCBylmCTC
	 NxarJW3iPEm9l8FEhEOCiK8sKaLf64O3fkzqIJKWhWlFYTc1+i7figjwHP02L0M0y+
	 5MnSL02WKD33g==
Received: from hermes-devbox.localdomain (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 73F9F17E11E0;
	Tue, 08 Dec 2026 18:54:40 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bob Beckett <bob.beckett@collabora.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Bernie Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"matthew.leach@collabora.com" <matthew.leach@collabora.com>,
	"kernel@collabora.com" <kernel@collabora.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave crypto to mac80211
Date: Tue,  8 Dec 2026 17:54:16 +0000
Message-ID: <20261208175418.1256749-3-bob.beckett@collabora.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <2f87b62e747e4d478511152841f99fb9@realtek.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com> <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com> <2f87b62e747e4d478511152841f99fb9@realtek.com>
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

Hi Ping-Ke,

On Fri, Dec 04, 2026 at 07:42:21AM +0000, Ping-Ke Shih wrote:
> Robert Beckett <bob.beckett@collabora.com> wrote:
> > +module_param_named(sw_crypto, rtw_sw_crypto, bool, 0644);
>
> The module parameter is deprecated and discouraged API. Please avoid this.
> For debug purpose, adding a debugfs entry might be a possible way.

Thanks for looking. I understand the general preference, but I'd like to
make the case for keeping this one as a module parameter.

It isn't meant as a debug knob. It is a workaround for users whose
device gets the MIC verdict wrong. With a deliberately wrong key
installed, the RTL8822CE still reported a few percent of the MPDUs deep
into long A-MPDUs (from about the 3rd-7th MPDU on) as decrypted without
error. Patches 1 and 2 keep such frames from poisoning the replay
counter, but they can only judge the CCMP header: a frame with a
plausible PN and a corrupted payload is still passed up as valid. Having
mac80211 check every MIC closes that, at about a third of a core at
600 Mbit/s on the Deck, with no throughput loss.

The users who need it would set it in modprobe.d, and many distributions
build without debugfs or don't mount it, so a debugfs entry would not be
available to most of them. There is also precedent in Realtek's own
drivers: rtlwifi has swenc in rtl8188ee, rtl8192ce, rtl8192cu and
others, and iwlwifi (swcrypto), ath5k/ath9k (nohwcrypt), b43, p54 and
rt2x00 have the same switch.

In v2 it is read-only after load (0444), as Luka asked, so it is the
same as rtlwifi's swenc. If you'd still rather not take it, I can drop
patch 3 and resend the first two on their own.

Bob
