Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706575;
	b=zvQGFKXfFjWl8uxEQ1RYMqvcCe8yKnqDaMAy8LZtjirRU0PeehkfvKdhSKrg0JxrckKn
	 biyqdBukjM297jlr87I7G1F2em/B7Gt8UtKS94KdFCfr2KpqSFKK/muenKwIbZvZ/jJhQ
	 Iu/ulKe92ge1RcGuaQKecD3AGdorckCVq2TKHR88p6O3iFY0s7dgUtBhQO7AROk+jFDkB
	 o/GptV0pMnalrCrwGDsS2VrEWqHNUrenpHMUHx1UqlqlnHsCD2m5tajnrfMoe42YXZm/r
	 OFRoOIEb7VN2JzLNV5g+7Bar2mYcj0dxk7ZNW0Oi5VgOoUvxZoApeyot9o3HmYgcD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706575;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=agSzDkkx/aNFDlAOC7ah/zdEYcZmd1y5//SiIxq6kw4=;
	b=iTmPKkM4xbTpcqym4kiwmeEoj4BZKOsT9rI5SohromH1uIdvT44wGqSXYferjjeLos2p
	 ng06Miu9j60OkgLp2j7A7+s/q2KbHJ/3D0ydvMg0nta5artOU+g/eaI6AUlAZel9bLpsm
	 nkmqkAru8qkvxZBE6PUUCU+qBD6yMnmvNm0bZgpm3IHGvdgygDFD56OkIB7k8H5XIhU17
	 t8k3C4hfPMkBpD6ti2kXQQ3na1TbskFS0v+9ZdgP1pvT9E7LMNzphfLDugG9gAxbV3m4P
	 TiGZAoKODQl4dM8TzTmJ+gCtxHsvX5fDWNGU73jW1Q9nLjry+u24+nHaDvElKOSG9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VXbjM3XY;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3D2606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VXbjM3XY
DKIM2-Signature:  i=1; m=1; t=1798706566;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:pSoXGtWV2kNaO1z3di3qhxWk6flH
   EpF0VoLL8/n1SPZ7pCDKaM9q2u9/fjddLc7oonfG+OXIEBpOHZTRw0O581mSc5iV858eOvmfnqy
   1jt5f8kbnHybuF6Dap18qkePWqkuCqI989lPMdHKyWlIG4r8NuAZpK1/l6BzANg1LiCQOSrAFxD
   N+MVYmM3ShQfYcVoG1AAI0SBSbeIfRiOHCHR/yR1sn23QDlvgVDusQtE4hxv4dh+zlem1rKLW4K
   mSzD75aXng9QkQtXsVm6d1ZBRnRa9Z1yoc9d05NYC5iolMDKdvths0EOAUUaNAV6kmNZmYOSIOd
   VDm+/27AGAMVRw==;
Message-Instance:  m=1;
 h=sha256:
   rMyGcEPfVJ/nMzUPj7onrCEqQwGpr70EXMgajkoBD2g=:
   agSzDkkx/aNFDlAOC7ah/zdEYcZmd1y5//SiIxq6kw4=,
  sha512:
   4hC/LNY2MD3OdGrZzHDaqsWPGG0Z1f0Pq7PoEhbnIyDmeNvioHETail2xz3lxdcJoK+lWbO+jeN3fJPwT4tFnA==:
   2hWrOlecOKHqxDgLpf+PnFwBfnwMNBQ03YEVdpkgbtpCRwLW8/Smr0wcH/mJKpJVOABWdpljdI001VD689O6ug==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798706546; x=1799311346; i=michael.bentlage@web.de;
	bh=agSzDkkx/aNFDlAOC7ah/zdEYcZmd1y5//SiIxq6kw4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=VXbjM3XY41FjmqKFQfqEUytFEeAPapTz9Mlqel+lY8+YDOQyqBgw4skjj7dmwyh1
	 K3cREIa8IUWg1eLbpHQJz8348ihNUBDT00QUYYlsHN2a6V/yU7BqHRrTL9KxuYDgq
	 KDNiIAnaKNovmC2QxV7gZTDjfWVM81+0YVofzsg71C5IYYB0PTT3Gkaoq2b9ybk0g
	 Bhxh+10XLN4zeOTvat0NyWRQMwl1PDGsXdVyaMvYAg6ABp9Y1sXZAFLrzh9DtpbBw
	 3SNHIkctBWkxv8ooxAWRxtKU31rUMvfN5Klo4wstwvRvsz0K43ywRziQfNY2QxAW8
	 R7JnI/Ps8A+kXa+Tfg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MDMv4-1xYls41WRa-00Fo8R; Thu, 31
 Dec 2026 09:42:26 +0100
Message-ID: <93d7b158-b724-4205-befb-9b4218998201@web.de>
Date: Thu, 31 Dec 2026 09:42:25 +0100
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
Subject: Re: [BUG] rtw89: 8852b: 5 GHz TX power drops ~8 dB after every scan
 until driver reload
To: Ping-Ke Shih <pkshih@realtek.com>,
 "kornel11051986@gmail.com" <kornel11051986@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <e946d888-7ebc-4c4f-8855-441782108491@gmail.com>
 <d47b565a-9c13-479c-aff5-f8121c2c8ddd@web.de>
 <0fbe5dafdb2e4909a2caaed754e272af@realtek.com>
Content-Language: en-US
From: Michael Bentlage <Michael.Bentlage@web.de>
In-Reply-To: <0fbe5dafdb2e4909a2caaed754e272af@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FRDpyLsJKqMhd72Sg5+is6QOj5MuORxhOdIGwE2GnF0h0XiT8Jx
 ZdVjgMx22V3PXvQxYFUdkWFdIxfZCI9Iyz/ySu4EAM8LDHGRBU9sHIzPxkybosBjMU7Ytsu
 gLeIO+4l6tZ03KSi5nXbhyZPwRNQtBHWZkC3lGeqh2dm4kPpe7ohSz4a0qXFK94rT4D52WS
 gSM+Rp8etHiiDvvn4EZZA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VRuL3XsvrQo=;sAtgYEsjiqcdd/w8gkhfSSQJQ3+
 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

Hi Ping-Ke,

the patch fixes the issue here.

Same setup as before (RTL8852BE [10ec:b852], RFE 1, CV 1, fw 0.29.29.19
rollback), now on kernel 7.3.11-zen1, channel 44, 80 MHz, signal around
-76 dBm. Both drivers were built from the same source, with and without
your patch. Driver reloaded before each run, BSSID locked, iperf3 TCP
upload (4 parallel streams, 8 seconds, excluding 2 seconds of warm-up):

run=C2=A0 driver=C2=A0 =C2=A0 =C2=A0scans=C2=A0 txagc_offset after=C2=A0 =
=C2=A0 upload before -> after
1=C2=A0 =C2=A0 unpatched=C2=A0 1=C2=A0 =C2=A0 =C2=A0 -64 / -64, constant=
=C2=A0 =C2=A0106 -> 5 Mbit/s
2=C2=A0 =C2=A0 patched=C2=A0 =C2=A0 1=C2=A0 =C2=A0 =C2=A0 varies=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 106 -> 105 Mbit/s
3=C2=A0 =C2=A0 patched=C2=A0 =C2=A0 3=C2=A0 =C2=A0 =C2=A0 varies=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 105 -> 105 Mbit/s
4=C2=A0 =C2=A0 unpatched=C2=A0 1=C2=A0 =C2=A0 =C2=A0 -64 / -64, constant=
=C2=A0 =C2=A0104 -> 5 Mbit/s

With the patch, txagc_offset keeps tracking on both paths after the
scan, and I saw no rtw89 errors in the kernel log.

One thing I noticed while reading the patch: in the SCAN_END branch of
rtw8852b_tssi_default_txagc(), the last OFT_EN write goes to
R_P0_TSSI_TRK / B_P0_TSSI_OFT_EN again. Should that be R_P1_TSSI_TRK /
B_P1_TSSI_OFT_EN? Both paths appeared to track normally in my tests
with the patch as posted.

Tested-by: Michael Bentlage <Michael.Bentlage@web.de>

Thanks for the quick fix!

Michael
