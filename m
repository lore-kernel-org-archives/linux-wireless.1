Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013350;
	b=MgObu2o1shKLVlgOmfqycqvUZaLYIshu9kg4XM2kgDYIvqJAhE76tkFnV3MZztaaey3g
	 XWdI0RssutnqYVXQg1Eqy/XcvZP6i9rHA08JVbU5YchW7pV22OnrcvHnA16NNzONf8NZb
	 h2L89mS+uQ3EqEDYaDhcwzNYe8Tomra3kPd4PyRmnjZQQr6wtmN89zSZJ8jkiOKxhggKH
	 sD6jzJXjiYYcIGr97eM63Iqn1YE9ZUJIA0QDNAKjuIDCrLux4dI1pPlW7rMN0nsbuNQ5U
	 OBLIQ9IC0N9nye3Y9C6GdjEhG9YLKG7PhKj/IzE9vp/YXt6W/7dYbX3Z1Wc83CF3PLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013350;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=H2hPu2CiHqAF94c04Ux0fG1AVv1fLCKZXrldI2zOszg=;
	b=MKQFVUnPwaj/VtbFrqJdxgSNxhx3It/d+oKeDDUMQAudsvpSHOSRNF11bxisRwb5cM+L
	 mbNp/hRUU5QRTHiKzwcSnO9EmgDA4i/o+11wCcFKhRSejulkhSdAhiymUeqeDL7NLjHwI
	 QkXJfkI/F99NFPIi6rtXVvkGaQZLiGnKnPDk5AO63OR87s97yA0Ccjijis32EHU+MqcJg
	 7iT3ATMnapeeb86QLTowmKZyC2jWOifciVZ5JQMSiPyGP0UIUATIXRONHFtvVDyjFjkGD
	 LogVFxppwoAIlEIj3KHm/JZWQjXqMFfrOidBiJVv1tnPzL6FMdNKR8EuBzGyoEVEVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=EGgWebNy;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4BE606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=EGgWebNy
DKIM2-Signature:  i=1; m=1; t=1798013341;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:GCkxdDRPbEW5RhjMaeE3+ncJJCHV
   mMeQGQRnUfAcaibMtofbTn6s1nQg8VaPCyvJgrWt9Os+gJfODtqMJ565qbp4lHtd1HlcXsyLCtw
   9o54X0qkxBRshFWTnEJE35U8q8R9sTIZTrPuwvKFvHLCZk4roQN47/e2jPhnJfy4NuxnbcQdhUn
   nVpOxbaFFALsJdWSkAN+1aoTocabEYOiJb0JoF7X/unhjfTbbjWVyvmra0t7PdxuY0sHRVthTRw
   xrQMGJDqPKVJapHJGBH689NZVY7N+WG+G1g8hzdFmJwFXQM6TvVQOjZS8yUERw5rPNUfBsUKrJ2
   xCoAjxoFGW/aOg==;
Message-Instance:  m=1;
 h=sha256:
   5bKUWMeO8sH/7XjBaZ2pD6ZzZ0f15sKAl97ZqEkqVz0=:
   H2hPu2CiHqAF94c04Ux0fG1AVv1fLCKZXrldI2zOszg=,
  sha512:
   3+zIUFStaj8mXchF7OVAo9SwxNAZu8Sti/zHj+LaGcyLXPJwsjo3CV7teRUklz74zzlk0NcOcQtoXtygtWcuLg==:
   lAy/JM+zPkOxcAMWteJchmFNETc1sFUDX6gOxhW7IQXgAeFcUKmm9QpMtNDpTpgAPezyhiV9vv20iUHFnIfBug==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798013315; x=1798618115; i=michael.bentlage@web.de;
	bh=H2hPu2CiHqAF94c04Ux0fG1AVv1fLCKZXrldI2zOszg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=EGgWebNyNv4WzcAZpXEtKyqGVKfHg/skYwQox+w9l7mThma4/TwWGMF+Xn+j22vO
	 D4lSqX945nABO+pEvZUCGX2ut5lJ7x0f+Fv2IsjbuDephyZnzwqGUNDrbtDLaT8WP
	 GwJ/NCO1O44V0fpyCa2SaFeb5mWktQQt3QIq19thNFEAkGKSeyZZX1foovhYhNnCs
	 viqhaRMP9rRFXJAfeclgZ2MmPhqBZA0bnpxIOEY5Uxdd9IQtAfcQGnw85aor/hnCl
	 tM/LpKXIVo8KN0sbo5d8/CxiRaSKqhx6D+8zUsDwGcYbk19aWB5WeI+N9v2qWPUpL
	 f86pxPffVFPCFAyXkg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Ma0Tu-1xuhhH1tAq-00V3Dc; Wed, 23
 Dec 2026 09:08:35 +0100
Message-ID: <0dab841f-82d8-439f-98f2-a882137955a0@web.de>
Date: Wed, 23 Dec 2026 09:08:34 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Timlee <timlee@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <646e44b1181a4733bbeae96281e65e78@realtek.com>
 <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
 <1a5224f2eae442f280b71fab84dabb5a@realtek.com>
 <80e6b0a2-716b-4f19-bdca-31972251ca36@web.de>
 <def95e0983694aabb404497e4c1f031f@realtek.com>
 <4e19bcbddaf54fb897ea5169780a8a2f@realtek.com>
Content-Language: en-US
From: Michael Bentlage <Michael.Bentlage@web.de>
In-Reply-To: <4e19bcbddaf54fb897ea5169780a8a2f@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:tlF05OC20p9JqaebSb8ShuRf5BXMozsopocHd+42e8T3+lE2oGu
 EM8bFd4xeEWguhj/sdU9KZ1+VGgDiXUHgiLdN7gj12TQEbfA8dqqqv3p2J1AxvrL23WMbXm
 cG7P1WVhPaapxhpVrp0m2q41zs119fA58WyWzppurNP7CQHzAGPRGGWpgMmQXJICbVdmXZZ
 GA9TCI8V2vMkP0F6A41rQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Tmw4Ik9Joko=;Vi+0ve4LZHTX2vuQzP9An2o1DXD
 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

Ping-Ke Shih <pkshih@realtek.com> wrote:
 > > I found it needs some changes in driver side, please test RFT [1].
 > >
 > > Since current driver can't support 0.29.29.19 with radio 0x40,
 > > I'd change 0.29.29.19 to rtw8852b_fw-3.bin (from -2 to -3) in
 > > linux-firmware.
 > >
 > > [1]=20
https://lore.kernel.org/linux-wireless/20261223020326.20692-1-pkshih@realt=
ek.com/T/#u
 >
 > Another plan is to rollback parameters including RF radio. Please
 > test attached firmware with clean driver (no any patch) to see
 > if it can also work to you.

I tested both, and both work for me.

Setup: kernel 7.3.9-zen1, 5 GHz AP on channel 44, VHT80, SAE, signal
about -67 to -75 dBm, power save off, driver reloaded for every attempt.

1) Rollback firmware with clean driver (in-tree, no patch)

 =C2=A0 =C2=A0firmware=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0result
 =C2=A0 =C2=A00.29.29.19 rollback=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 4/4 connected
 =C2=A0 =C2=A00.29.29.19 from linux-firmware=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00/2 connected
 =C2=A0 =C2=A00.29.29.18=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02/2 connected
 =C2=A0 =C2=A00.29.29.19 02-bb (your first set)=C2=A0 =C2=A0 =C2=A0 2/2 co=
nnected

The rollback file was loaded as expected: firmware 0.29.29.19
(b65396df), BB 28, radio A 32, NCTL 0a, TXPWR 43, PWR_TRK 32,
REGD 00 49 00 33.

2) RFT driver patch

I applied the patch to the rtw89 sources of 7.3.9-zen1. Only the enum in
core.h needed a manual change, because the last entries differ from
rtw-next.

 =C2=A0 =C2=A0driver=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 firmware=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0result
 =C2=A0 =C2=A0patched=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.19 f=
rom linux-firmware=C2=A0 =C2=A04/4 connected
 =C2=A0 =C2=A0patched=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.18=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A02/2 connected
 =C2=A0 =C2=A0patched=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.19 r=
ollback=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2/2 connected
 =C2=A0 =C2=A0in-tree=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.19 f=
rom linux-firmware=C2=A0 =C2=A00/2 connected
 =C2=A0 =C2=A0same build,=C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.19 from linux-=
firmware=C2=A0 =C2=A00/2 connected
 =C2=A0 =C2=A0 =C2=A0without patch

The debug log shows _tssi_alimentk_v1 with 0.29.29.19 and
_tssi_alimentk_v0 with 0.29.29.18.

One observation: the patched driver also uses the v1 flow with the
rollback firmware, as both files have version 0.29.29.19. So the old RF
parameters (radio A 32) run with the new TSSI alignment. It connected
here (2/2), but I can't judge whether this combination is fine.

Throughput with iperf3, mean of 2 runs each, down/up in Mbit/s:

 =C2=A0 =C2=A0driver=C2=A0 =C2=A0 firmware=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 5 GHz=C2=A0 =C2=A0 =C2=A0 =C2=A0 2.4 GHz
 =C2=A0 =C2=A0patched=C2=A0 =C2=A00.29.29.19=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 152 / 120=C2=A0 =C2=A0 33 / 52
 =C2=A0 =C2=A0patched=C2=A0 =C2=A00.29.29.18=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 150 / 98=C2=A0 =C2=A0 =C2=A0-
 =C2=A0 =C2=A0in-tree=C2=A0 =C2=A00.29.29.19 rollback=C2=A0 =C2=A0 =C2=A01=
50 / 89=C2=A0 =C2=A0 =C2=A030 / 59

With only 2 runs each, I would not read much into the differences. There
were no rtw89 errors in the kernel log.

For the RFT patch (tested on 7.3.9 as described above):

Tested-by: Michael Bentlage <Michael.Bentlage@web.de>

One correction to my mail with the radio A bisect: the AP was on
channel 36 during that run, not on channel 52. So 0.29.29.19 has failed
here on channels 36, 44 and 52.

Thank you very much for taking the time to look into my issue, and for
the quick fix!

Michael

