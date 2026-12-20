Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759417;
	b=guSaGNA3z6Vaiz6ObFemFticJ+Q6mZK1h40s+UDsWvThOz6PB8rUj9WVZyKVBrboZUhz
	 2xuuRF9yDNlXmmg44cgsTSXjuRyMmKuy0dl1nEg2ohZJDvPiRE01dfz51trDcsjmEucsp
	 K/fbn8+HU2e4BnaEPISR+zrUuJQoVI3sEylekvhjxqWUV0icoM4iO8A5xaTYhQFf5bJcB
	 JIp/iGMH6fba21iqXSmlLp3AMYBMR32D0s3aYiLlLDF6gutJotIbhFp02E2vJ0ltVcxSP
	 mUrOhpz/1B75j6R46ORWaS0IXGiAL4yaCrJVypwgkkpov9IHbQUUQaulLHaSd2tkC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759417;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=g541ESwLHtldzgpZaI0SScBDGzLVkE2x4pZewu7NpSI=;
	b=tXW+bmYetTT0nU42eM0BUSwStOs+++6VMepOuLktcPshygoFlMUb5kE0WacQDQ5X7eO/
	 1b+zsOKQlVqJyRnG27oMk8/KSXKoCHuY4+U6OjTs7eVff3AvUaMX2IqazesTZ+C/axYKO
	 /qLUHyP5Y/BdGFgtdjaMC68b/gE90Y6j4AjqF6DNuVWJOlQdPxKznOc9bfGh+1KNvjfyT
	 23Hq0Cl4NTkRYUfAez2HHb8ym8wvQq5RSzi8jtcl2OXOB8fVbolXCXGaJGbiKPZG1JIAm
	 wzPYQxF3lH1/e4eu38lPUAPsDAlSj7RxMJKWfgjvkpkOYVnMwklkGRq2MnhbTvmvdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=nizck69V;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE376606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=nizck69V
DKIM2-Signature:  i=1; m=1; t=1797759407;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:Vzp0HQT0zzKW/uZDOKQkOH0yePTB
   YWsLbZlcZ1GWfZyMoAwC3ENYRym8nEc0zfgK7aKVQ4pRp7cYbpuyqFDMdfIH6ut5YBghgsxbvV6
   Inqih+HRa0aQZNyithVJbRjS0Wci1+O7uhdCUpRzGQ39hpBC2bxEozwmiDbPiH/vw+XxsTTVY7q
   o/uTkmi8maf/oiEZo8eDeR1geNSSKKwHe6RfCweYLPdeymXKyf3nZkIYpBlo4gjAxoUu+YAlK6s
   wRAWz4ils3WD8Cw+GS3eJ9KJc0xpXow4tRjjUQDtTrOvtGMj++GMLVZ3Ff2HKwFL5G8IFdk8ci+
   UO3BIFrw7wzsag==;
Message-Instance:  m=1;
 h=sha256:
   KTmQfuIVRXizE/fGelyf7/xwReDohauZQ8J77+6eDak=:
   g541ESwLHtldzgpZaI0SScBDGzLVkE2x4pZewu7NpSI=,
  sha512:
   VKMpBTU9aMDglz+FI/kTrW/hEEh4dxPEpHhuW1c4pntzX1s0rgiFyVVKXN7nb4JKWbehbyJ1cpYJ/y3JkrK3tA==:
   GsObrVjBiyMXVLI3BdOgF6j5C3tF/uWz8tkqeLF8m5GGuIsCGwfFLyTb3wh/gSndNSJ86vWGKLp/YVjbAKxwmg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797759407; x=1798364207; i=michael.bentlage@web.de;
	bh=g541ESwLHtldzgpZaI0SScBDGzLVkE2x4pZewu7NpSI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Cc:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=nizck69VNkW8H+QB1BhsZ+HpOS65V4HZUj/nOo+zGXkYrEf25fCKg9Vww+ES8jvd
	 M0nddk7CMfBbdSIh+gEK+I7+nVxg900U8sRw1cHAHCmrWC9FWGA1Lv0wEJgNiKcZb
	 Qil/DO17Hlf81+cGIBKxLIJE46XDnYJmF29AWBaxWQ1Q02EjxSmtAG5mRgHsm9Dt9
	 1qQtkjfiDdZwnVXYwCQ+SmSFfg2wl4Ik87ywo1jrOGYmlCJw3BYK9G/7ma70gCZHj
	 YMNu4q+AuSvpYL2sNJaMXkr1RWvWAQAReyjgOG0+8juR1y5FO8TH2I45cHAir/1NF
	 FJTUWpFH7L80FInRWA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mmhjm-1y3nRp21NW-00p8Be; Sun, 20
 Dec 2026 10:36:47 +0100
Message-ID: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
Date: Sun, 20 Dec 2026 10:36:47 +0100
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
Content-Language: en-US
To: Ping-Ke Shih <pkshih@realtek.com>
From: Michael Bentlage <Michael.Bentlage@web.de>
Subject: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
Cc: Chin-Yen Lee <timlee@realtek.com>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:D1lHKfkJXb/iQ7GQoq9jrIKSrNP7eI35AvByKUYUlOA757MI2F/
 UREBnTIX0MsY0cl4YBrG7yDp4/IbEbu6RchjLtIo+qBK2/G+Ab20G6Zl61gF40yxl8A5++P
 ccdhcjJzenugPinSSoCiYgDmDuqtulVMDrmQNvK22oAQMVLXg3k1dWXmeSrdevbPlThP4p0
 PoJKjFAE+JLTUrLQ2UfMQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kykvuI0aKuk=;b1fOePtZjcEPRQbxP4zpQrT6lDp
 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

Hi,

since linux-firmware 20261124 updated rtw89/rtw8852b_fw-2.bin to
v0.29.29.19 (commit c8cfb34c0579 "rtw89: 8852b: update fw to
v0.29.29.19"), my RTL8852BE can no longer connect to a 5 GHz AP.
2.4 GHz still works with the same firmware. Going back to v0.29.29.18
fixes it every time.

Reception works, but frames sent by the station are mostly not acked.
In one test, all 22 logged transmissions of EAPOL-Key message 2/4 were
reported with ack=3D0. Neither disabling power save nor blocking
Bluetooth helps.

Hardware / software
=2D------------------
 =C2=A0 RTL8852BE [10ec:b852], subsystem Lenovo [17aa:b853]
 =C2=A0 CID: 0, CV: 1, AID: 0, ACV: 1, RFE: 1
 =C2=A0 Kernel: 7.3.6-zen1, 7.3.7-zen1 and 7.3.9-zen1 (Arch linux-zen)
 =C2=A0 wpa_supplicant + NetworkManager, SAE (WPA2/WPA3 transition AP)
 =C2=A0 AP: 5 GHz, VHT80. Seen on channels 36, 44 and 52.

Results
=2D------
 =C2=A0 Run A: 2026-12-06, fw .19, kernel 7.3.7, ch 44, PS on,=C2=A0 BT on
 =C2=A0 Run B: 2026-12-06, fw .18, kernel 7.3.7, ch 44, PS on,=C2=A0 BT on
 =C2=A0 Run C: 2026-12-20, fw .19, kernel 7.3.9, ch 52, PS off, BT on
 =C2=A0 Run D: 2026-12-20, fw .19, kernel 7.3.9, ch 52, PS off, BT blocked
 =C2=A0 (BT on =3D not blocked by rfkill)

 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0A (.=
19)=C2=A0 =C2=A0 =C2=A0 B (.18)=C2=A0 =C2=A0C (.19)=C2=A0 =C2=A0 =C2=A0 D =
(.19)
 =C2=A0 signal (dBm)=C2=A0 =C2=A0 =C2=A0-77=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 -79=C2=A0 =C2=A0 =C2=A0 =C2=A0-74 to -76=C2=A0 =C2=A0-74 to -76
 =C2=A0 attempts=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02/2 failed=C2=A0 =C2=A01=
/1 ok=C2=A0 =C2=A0 2/2 failed=C2=A0 =C2=A02/2 failed
 =C2=A0 time per try=C2=A0 =C2=A0 =C2=A0~26 s=C2=A0 =C2=A0 =C2=A0 =C2=A0 1=
.4 s=C2=A0 =C2=A0 =C2=A060 s (max)=C2=A0 =C2=A0~25 s
 =C2=A0 auth timeouts=C2=A0 =C2=A0 5=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 4
 =C2=A0 assoc timeouts=C2=A0 =C2=A01=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 2
 =C2=A0 associated=C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 1=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A09=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 0
 =C2=A0 EAPOL 2/4 acked=C2=A0 not reached=C2=A0 1 of 1=C2=A0 =C2=A0 0 of 2=
2=C2=A0 =C2=A0 =C2=A0 not reached
 =C2=A0 SER/c2h/LPS err=C2=A0 none=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0none=
=C2=A0 =C2=A0 =C2=A0 none=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0none

All 9 associations in run C were dropped by the AP after about 4 s with
reason 2. In run D, the same happened twice in the seconds before the
test script started.

A and B were done minutes apart with the laptop in the same spot. The
signal was slightly weaker in the good run.

After run C and again after run D, I reloaded the driver with 0.29.29.18
(same kernel, AP and channel, no reboot, BT on). Both times it connected
at the first attempt.

At the end of run D, still with 0.29.29.19 and BT blocked, the card
connected to the same AP on 2.4 GHz at the first attempt, and EAPOL 2/4
was acked. So the problem seems limited to 5 GHz.

In runs C and D, "iw dev wlo1 get power_save" reported "off", but the
rtw89_core parameter disable_ps_mode was still N.

Firmware elements as logged by rtw89:

 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00.29.29.18=C2=A0 =
=C2=A0 =C2=A00.29.29.19
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(9e3d777f)=C2=A0 =
=C2=A0 =C2=A0(b65396df)
 =C2=A0 BB=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000 28 00 00=C2=A0 =C2=
=A0 00 31 00 00
 =C2=A0 NCTL=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000 0a 00 00=C2=A0 =C2=A0 00 =
0b 00 00
 =C2=A0 PWR_TRK=C2=A0 =C2=A0 =C2=A0 00 32 00 00=C2=A0 =C2=A0 00 44 00 00
 =C2=A0 radio A=C2=A0 =C2=A0 =C2=A0 00 32 00 00=C2=A0 =C2=A0 00 44 00 00
 =C2=A0 TXPWR=C2=A0 =C2=A0 =C2=A0 =C2=A0 00 43 00 00=C2=A0 =C2=A0 00 44 00=
 00
 =C2=A0 REGD=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000 49 00 33=C2=A0 =C2=A0 00 =
49 00 33=C2=A0 (unchanged)

Logs (shortened, AP address removed)
=2D-----------------------------------
(1) Run C, fw .19: message 1/4 arrives, 2/4 is never acked

09:59:37.967 kernel: wlo1: authenticated
09:59:37.975 kernel: wlo1: RX AssocResp (status=3D0 aid=3D4)
09:59:38.082 kernel: wlo1: associated
09:59:38.083 wpa: RX message 1 of 4-Way Handshake
09:59:38.083 wpa: Sending EAPOL-Key 2/4
09:59:38.105 wpa: Control port TX status (ack=3D0)
09:59:38.998 wpa: RX message 1 of 4-Way Handshake
09:59:38.998 wpa: Sending EAPOL-Key 2/4
09:59:39.022 wpa: Control port TX status (ack=3D0)
 =C2=A0 [same again at 09:59:40 and 09:59:41]
09:59:42.020 kernel: wlo1: disassociated
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(Reason: 2=3DPREV_AUTH_NO=
T_VALID)

(2) Run B, fw .18: same step works

14:02:30.140 kernel: wlo1: associated
14:02:30.141 wpa: RX message 1 of 4-Way Handshake
14:02:30.141 wpa: Sending EAPOL-Key 2/4
14:02:30.151 wpa: Control port TX status (ack=3D1)
14:02:30.154 wpa: RX message 3 of 4-Way Handshake
14:02:30.154 wpa: Sending EAPOL-Key 4/4
14:02:30.192 wpa: Key negotiation completed

(3) Run A, fw .19: fails earlier. The AP answers the SAE commit, but
 =C2=A0 =C2=A0 the confirm gets no response

13:55:17.678 kernel: wlo1: send auth (try 1/3)
13:55:17.759 wpa: SME: Authentication response: auth_type=3D3
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0auth_transaction=3D1 stat=
us_code=3D0
13:55:17.761 kernel: wlo1: send auth (try 1/3)
13:55:17.777 kernel: wlo1: send auth (try 2/3)
13:55:17.794 kernel: wlo1: send auth (try 3/3)
13:55:17.811 kernel: wlo1: authentication timed out

Other reports
=2D------------
- TX stopping on RTL8852BE, also with 0.29.29.19, but on 2.4 GHz on an
 =C2=A0 established link after a bandwidth change. It looks like a differe=
nt
 =C2=A0 problem to me, and I never see "timed out to flush pci txch":
 =C2=A0 https://marc.info/?l=3Dlinux-wireless&m=3D179649971042320
- A user of the out-of-tree driver for the RTL8852BE-VS reports that
 =C2=A0 with 0.29.29.19 the card associates, but the WPA handshake never
 =C2=A0 completes:
 =C2=A0 https://github.com/fatih-gh/rtl8852be-vs-fix

I have not tested 7.4-rc or rtw-next yet. I'm happy to test firmware or
driver patches. Full debug logs are available on request.

Thanks,
Michael Bentlage
