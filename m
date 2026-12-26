Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289064;
	b=dRMwn6rQ2/yhaQ8byd8ePaV+SCxgVKR2hsUtQBMsfQOPb42VOebyIB0AyP4AcoBGu06/
	 azNp12gzIgsHxgTfHZq70P99DHmNGjD/OvIc3NKmEHOrqiRjKcF2OCP42n3Y+cpqkIRG6
	 V9SQWGuYzrzZk3Hw/n0l3jy0tJIF76AOpm3Hs17M99oMjFSPOroUppyKdG48GjwJq2xjK
	 IyhGT2igox4TMDtTUYWUE390NGl4FICRJflbJqs7q68Soq9fHwP6ksueatKgJ+AMSeczB
	 ID06DXUhrxVC5h4ZSPh2GF0rOFTLD0jq/GzcBeumCCtbwjbAIjtaYlCtOUUQu9LvnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289064;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2nAtcfxN1dQjgt1jJje1rvv5OLl8lo38vZS1ZaNVOAI=;
	b=obohS/hJEKAssSSivPmFkVFb7ERNZv6r93SnDoH4nPxPYfXKbI8utDJ5uc6N8NgteatR
	 y3OqVrcxLU0uchNbpG61kw1PD3A9R2WChVtKRGMsQM7uzlSyiJ1xERbAEKkan704BdW/z
	 b0wymWtO5Ge/JSTuLVPkQOhYn8ssQ4e5qYbLMoCvmZxe0n1ZcP7Kp3XjbrM8joYHAg5FK
	 /khvfRzja6lu7uOgIvGeQaQb4T9vhKmWo1TLVmH0BAAbfpjh9og8/WhjXCJBGdBhIGuPY
	 CCIybT5ELg/CLwlmhu2c//FxGZLBlX4hbNLyC5xhyt6H1TT6FUP7Gp4J4J/9f8PVj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=m+y8e3kU;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809C1606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=m+y8e3kU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798289060; x=1798548260;
	bh=2nAtcfxN1dQjgt1jJje1rvv5OLl8lo38vZS1ZaNVOAI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=m+y8e3kUDUdKzZndPP0yVnnYcP0g08MYD5BbY7Qvdhw7WVGm/QrVMWJEPkHEPehLI
	 MAlp5yyfRo7wnYRnfpvTvbf12JFEIvhEpehGuSiWwOkClm/s67RndPHTIDR9n64Cnu
	 F4mMiRGbVv7s8BBoFb9YUWGEHE5a/BhyOaLcHMeWAdx8s+gv+a5tpU4GKii11CpdyS
	 J0AxQ8+KhJqkczSVEc5zbf+qoBUsiR2a3UcI9hgbqbIg1y9+5xjGOm1cHQwnc30TH8
	 YBBw4nkIdDRf2HfAZKj5G+n+JVhFmZ+2Lg4eCv81YW6ZY4+BJVRNFoKhGtfYv/gTg9
	 voKu0pGJSg1HQ==
Date: Sat, 26 Dec 2026 12:44:15 +0000
To: "yyh94306@gmail.com" <yyh94306@gmail.com>, "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>, "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>
From: John <therealgraysky@proton.me>
Cc: "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>, "sean.wang@mediatek.com" <sean.wang@mediatek.com>, "allen.ye@mediatek.com" <allen.ye@mediatek.com>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH mt76] wifi: mt76: mt7996: disable forced preamble puncturing when unpunctured
Message-ID: <Y6mlVxa4J4lxQ7QyTEJKzd1IQzz4ESebb4k9bQlP1I2D84F1BAAM9TrY-0pvBgzKv0IE_5E8590EquX6RmsbepW57I25NrCrcVpfLXiEV04=@proton.me>
Feedback-ID: 47473199:user:proton
X-Pm-Message-ID: a955813592ffeb4ee243d8083b32c3ca96f5e5b9
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi - This is a reply to the patch below. I was not subscribed when it was p=
osted, so this may not thread correctly:

https://lore.kernel.org/linux-wireless/20261225092940.3729598-1-yyh94306@gm=
ail.com/

I tested it on an LTC Velo7 Max (MT7988A + MT7996), the device from the
original report [1], on 6 GHz channel 37, EHT160, with DL OFDMA left
enabled and no puncturing configured.

Without the patch, heavy downlink load on multiple 6 GHz clients
collapsed the rate of every station on the radio to MCS 0-2, from
seconds to about 15 minutes in. In my firmware log captures, the
collapse started right at a full-width two-user record (type 9, payload
bytes 02 ff).

With the patch, under the same kind of load from three clients:

  boot 1: 41 min,  9 such records, no collapse
  boot 2: 44 min, 35 such records, no collapse
  boot 3: 81 min, 27 such records, no collapse

Downlink with the patch (iperf3 -R):

  one client at a time:  above 1.5 Gbit/s
  two clients at once:   986 + 751 Mbit/s

Before the patch, a client dropped to 150-300 Mbit/s and stayed there.

I have not tested switching between punctured and unpunctured operation.

[1] https://github.com/openwrt/mt76/issues/1204

Tested-by: John Audia <therealgraysky@proton.me>
