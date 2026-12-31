Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751749;
	b=tOI1xzyy0NCEfdoIwmlcEVS7gmQEeMRgXZI8WeocYZF5OHd3t8WDYgOYtKLuFqc14lt5
	 iOIP6Kb93+EjOCEXtw7IH27gKyjBGAIyqz3pTEOAS1EbMEQF22tPQsjJanzFjuMYru3Ja
	 4C+0EZLQ6Al2GfiEzb4Qq0mBqqIfIqvOScIhgnoXZReb6IwN9r+LcVbCMEHvk2ba7fA3D
	 Ot24/OcbZLi+2t+i3bD7h8Lr1V4sVU2MyGhc/N8ALmaxXASdumfs8BdR688P0ev0/oqK5
	 Ie7+ELQbDjP7OysOABk76JD9ZCOCuPaKIKMDUrsv2rsTZzdkETVRhv/rqe4fVX6gu9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XjfH7ITzQVy4lnbuTPtWx4B7A41rDSMjiVTtoUOVFgc=;
	b=vARLhwo9nq/4vXqdMSAAq6mW4swa4tUzdrlC4IVI3ifb6OnfWEZMiwEPE1jy0Ac0m8ss
	 C3NC3qIKpuL9LnaOBEIrwLIrYZOqujP/Z/rfS1jI2RxvPzfSNzOOFWCMqN7ecsp+Hd05+
	 yrMGeB8UnRrDrGgo8dTEzAAJi1/MRIRAzdI21/Tf0U/dSE84CFO1+S4GN55q5FuxE39px
	 sPr8I64mVZOQPwkxphbi4q/lCjbmJ4TJZnOnDDRos1VDstXGftBy9d7w4lf1PYSLE/keQ
	 +8XdFST4GApCtnizmSY7+VGTZbuGxxpvRgUioE/7OMn/4TitRoOOkP2Xs3cCMJZFMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=strathmore.edu;
	spf=pass smtp.mailfrom=strathmore.edu;
	dkim=pass header.d=strathmore.edu header.i=@strathmore.edu header.a=rsa-sha256 header.s=google header.b=hs8kyG46;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BD9606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 21:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=strathmore.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strathmore.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=strathmore.edu header.i=@strathmore.edu header.a=rsa-sha256 header.s=google header.b=hs8kyG46
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3800493b3a.2
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 13:15:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751748; cv=none;
        d=google.com; s=arc-20260327;
        b=oG0+NiwGqfWSX8MJlSYtC33vbIAsRheTh+G1CBXJaAoOTt4X0sG2TBT4gZfNnKMh8Q
         Hr540EgXIU49timjdgBNRgo+gsSBkaSJW4te9y2WsmC1okPF+Hmc4EcxRsX8SjRGTH/N
         nu7w28uYrSA94VoxDKc1qBU/HaAZHdhV8pY+eqBIfar3IK/eJTRuCGi7bho3fLWXSQB1
         hedU60NLevHoQ3MvGzwBMaZamM0K1ciSWOtndDlYsePRwNi3D6vT2IpVu61UJKnjodw7
         mbdOYijRZIuaTzGcV9064ux6u67cmcLnkwH68ES+3jHJ8NGgFaOUmDt41bnWSXC6q7m3
         JKhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XjfH7ITzQVy4lnbuTPtWx4B7A41rDSMjiVTtoUOVFgc=;
        fh=g4qIvl6/31HtnerxyVK37f4FNVcorEF6JuBH5wiMpis=;
        b=Fs0BXr/zqLupu5k3hOcVjJgZdScElQYnISTeGqup8WZMZ5lcoPVkO2SLxiM9a1B83U
         KW3QjMDoMHtdYCUNhOwqsfJyjHc5qdxC3hWDi/jXESQ09IScIcapoN2rpWPFClg7VSDD
         vLQIHnnLsrwW5o0ANAT4YV7soCS/zza7XBKU15rEXzAV6sOOKW3+GvAv246gQAHfTdOu
         zFqxMAj1P9HWJfn2/v3VZLI1mfk4hxYff1XG/IJ5Jx6Sge2/tjkhBS+UVVAdmmr2JImH
         IqA1nnPXzMd2tzFFls7OJy7TfBC7tGRcycl0Q0e7VixdGbYyM+FIJI+tw27ZtHI5eDje
         201A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=strathmore.edu; s=google; t=1798751748; x=1799356548; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjfH7ITzQVy4lnbuTPtWx4B7A41rDSMjiVTtoUOVFgc=;
        b=hs8kyG46ayNBpvXmpdmFptQ2XZ44WuuJSYmBgghJIinhWjsLHNTC3cws87o2uiaYYM
         dfIL3qCnQScwEzGre0BAbS3+DoxH6l7ve4ewTebiN1ZcQXuJ/oUjmc63roq5k7SbiHPx
         bbLEicoM9jMhRNbDnIRsLZsuygyFKzcFVidDg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751748; x=1799356548;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XjfH7ITzQVy4lnbuTPtWx4B7A41rDSMjiVTtoUOVFgc=;
        b=aeoXq/inpAkC9+BJmDDCbythm/XoHchxCuan2GpNtO07/qwci/M3fXNkc8sPPl3ISt
         TA+w3dBJ4/c0PHCo+gws3j7tooRqJvTNtcnnUQheQMEIlc5Aog9aLhtpClgm1bcmC2AF
         IeRt17LZel0Uq5HpjicCEJgv0DS8zYQHxdmifAGkydCwQqbb+G3mjTaCg6JMFwgcytyL
         NUKa75j/1gGQY9KaAnD//JUDPxdnmSe5/j+JDdvM5Ur1bKAQ8LHmzRJtuZXWnFGrWCEo
         nj1xbaibjMAlY06yesxTIeGo7/X36ujhRn84qPFenftxY7ENJ4tI8/1UdkhjvkKbwHUg
         LJOw==
X-Gm-Message-State: AB4q+uHMSuVkq+RKNcbB4HXnYZv53woWSd+e9Za//1ztH2hiXBQdKXPs
	IQfW7gVdvKoOpZT+PeJbxTPzszGa6Udm36YNFSJfdhsdxZ0N8KQ0fSp+ZB7iC2bmHMlINTDsoj7
	kYjPvCvNv7LDFDiLa0bsW5NAKB29QWm0dfn/sM08gIQOKFvGvpVOmN3z4wabOP3WLH9U/fFnUZT
	HRAPaKa7injv8zESGgu+AHHlFzvmjJZOK3H3rg+MtVI2pJAuJY
X-Gm-Gg: AZFdTZcAQ9AUgPD4axbcsO4aGnnYuRHM+x/RtB8q3/SEU3hZDi06veWEZkgk71pWjP4
	f+1Q5ZTcobVGh8MJ3r/0FoVPq095cUcAwTP5xWEUVzN9Wkr4I+yA74+8Bc7R4BiZkxCiRMKVviI
	jFYshwrmzuY0Q3dBob0wJoHg8zHLUbCcuiu4NG+DdLdXQM0lgFRyxscrkdtyE1AqcQRQTp6OKEQ
	7jKNx7IIUFYtB/fpLRTeNS6eDntt9YHAiktXh7+QEGSH3LKAU+SlojwFjJ49kn8t8gm7Hoo/HI6
	8HQcSq5m29zA2hLYSrfQWmOrL7TlKiXY2fY6krUk/vDjNHPKF8YlJC4ua42kiC9Mk9BoVHv/9sE
	YH4i4FWpmS0e7UEoI4rFF8So1uDNHwu2EDROmo5Cf3O7I/pWfTtCIKrxke07r9ALGb/LBx/fxuk
	w+3GimDzIKqhrUkw==
X-Received: by 2002:a17:90b:5866:b0:3bb:7551:85d7 with SMTP id
 98e67ed59e1d1-3bbbaed2b80mr21029374a91.9.1798751748520; Thu, 31 Dec 2026
 13:15:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Keane Mbae <keane.mbae@strathmore.edu>
Date: Fri, 1 Jan 2027 00:15:37 +0300
X-Gm-Features: Aa3M54pH3daVBZuB6k6CHj-YFhqD2D3ML2Sbs_BpMkgexskRgYc55byG5XgEoDc
Message-ID: <CAGZM=9TQct-0oEUyrH=7ZSWk25=4nxSsnJd9V3=YW25pr54_Sw@mail.gmail.com>
Subject: [BUG] wifi: rtw89: 8852be: recurring firmware assertion (SER 0x4000)
 around hw scan, fw 0.29.29.19, frequent on 7.4
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000002b9940663f487bf"

--00000000000002b9940663f487bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

The firmware on my RTL8852BE keeps asserting, with a hardware scan in
progress when mac80211 restarts the device. It started after firmware
0.29.29.19 was installed and became much more frequent on kernel 7.4.

Hardware: HP 245 14 inch G10, BIOS F.16
Device: RTL8852BE [10ec:b852], subsystem [103c:88e3]
Kernel: 7.4.0-6-cachyos (distribution kernel, not vanilla)
Firmware: rtw8852b_fw-2.bin, 0.29.29.19 (b65396df)
          linux-firmware-realtek 20261224-3

Crashes across my last 40 boots (since 2026-11-02), by awake time:

  kernel firmware hours crashes
  7.2/7.3 0.29.29.18 619 0
  7.3 0.29.29.19 117 1
  7.4 0.29.29.19 36 5

I have not run 0.29.29.18 on 7.4, and I have not bisected.

The last four crashes, all on 7.4, share the same signature:

  FW EPC/RA =3D 0xb892e7f1
  R_AX_HALT_C2H =3D 0x30005a5a
  SER catches error: 0x4000

Each was followed by "ieee80211_restart_work called with hardware scan
in progress" and "rtw89_hw_scan_offload failed ret 1".

The other two crashes differ:

  7.4.0-3: HALT_C2H =3D 0x20000005, EPC/RA =3D 0xb892e0eb, SER 0x3000,
           followed by a failed scan (ret=3D-11)
  7.3.9: HALT_C2H =3D 0x10002020, EPC/RA =3D 0xb893758d, SER 0x5000,
           while an AP interface was being brought up

The 0xb892e7f1 assertion happened with the 0.29.29.19 file from
linux-firmware 20261124 and also with the one from 20261224, which I
understand went back to the older RF parameters.

I have no reliable way to trigger it. Those four crashes came between
1.4 and 14 hours of awake time after boot, two of them 30 minutes apart.

The log of the most recent crash is attached. Repeated register dumps,
"fw PC" lines, the module list and CPU registers are trimmed. The W
taint comes from the same warning earlier in that boot.

I can provide full logs and test patches or firmware.

I used an AI assistant to analyse the logs and draft this report.

Thanks

--=20






*Note: *All emails sent from Strathmore University are subject to=20
Strathmore=E2=80=99s Email Terms & Conditions. Please click here=20
<http://www.strathmore.edu/en/email-policy> to read the policy.*
*

*
*

"Visit our Facebook  <https://www.facebook.com/StrathmoreUniversity>Page=20
and Twitter  <https://twitter.com/StrathU>Account".


--00000000000002b9940663f487bf
Content-Type: text/plain; charset="US-ASCII"; name="rtw89-8852be-crash-log.txt"
Content-Disposition: attachment; filename="rtw89-8852be-crash-log.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_myc2c2s60>
X-Attachment-Id: f_myc2c2s60

WyA2OTYyLjkyOTA1Ml0gcnR3ODlfODg1MmJlIDAwMDA6MDE6MDAuMDogRlcgc3RhdHVzID0gMHhi
NjAwMTI0MApbIDY5NjIuOTI5OTc0XSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBGVyBCQURB
RERSID0gMHgwClsgNjk2Mi45MzA0OTJdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IEZXIEVQ
Qy9SQSA9IDB4Yjg5MmU3ZjEKWyA2OTYyLjkzMDg5Ml0gcnR3ODlfODg1MmJlIDAwMDA6MDE6MDAu
MDogRlcgTUlTQyA9IDB4Yjg5OGFmNjAKWyA2OTYyLjkzMTMzMl0gcnR3ODlfODg1MmJlIDAwMDA6
MDE6MDAuMDogUl9BWF9IQUxUX0MySCA9IDB4MzAwMDVhNWEKWyA2OTYyLjkzMTgxMl0gcnR3ODlf
ODg1MmJlIDAwMDA6MDE6MDAuMDogUl9BWF9IQUxUX0MySF9DVFJMID0gMHgxClsgNjk2Mi45MzIz
NDNdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IFJfQVhfSEFMVF9IMkMgPSAweDAKWyA2OTYy
LjkzMjgwOF0gcnR3ODlfODg1MmJlIDAwMDA6MDE6MDAuMDogUl9BWF9IQUxUX0gyQ19DVFJMID0g
MHgwClsgNjk2Mi45MzMzNjJdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IFJfQVhfU0VSX0RC
R19JTkZPID0gMHhmMDAwMDAwMQpbIDY5NjIuOTQxMTMxXSBydHc4OV84ODUyYmUgMDAwMDowMTow
MC4wOiBTRVIgY2F0Y2hlcyBlcnJvcjogMHg0MDAwClsuLi5dClsgNjk2Mi45NjY2OTldIHJ0dzg5
Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IC0tLT4KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZXJyPTB4NTAwMApbIDY5NjIuOTY3MjQyXSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBS
X0FYX1NFUl9EQkdfSU5GTyA9MHhmMDAwMDAwMQpbIDY5NjIuOTY3Njk2XSBydHc4OV84ODUyYmUg
MDAwMDowMTowMC4wOiBSX0FYX1NFUl9EQkdfSU5GTyA9MHhmMDAwMDAwMQpbIDY5NjIuOTY4MTYz
XSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBEQkcgQ291bnRlciAxIChSX0FYX0RSVl9GV19I
U0tfNCk9MHhkZWFkYmVlZgpbIDY5NjIuOTY4NjAyXSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4w
OiBEQkcgQ291bnRlciAyIChSX0FYX0RSVl9GV19IU0tfNSk9MHhkZWFkYmVlZgpbIDY5NjIuOTY5
MTg1XSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBSX0FYX0RNQUNfRVJSX0lTUj0weDAwMDAw
MDAwClsgNjk2Mi45Njk5NTBdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IFJfQVhfRE1BQ19F
UlJfSU1SPTB4ZmZmZmZmZmYKWyA2OTYyLjk3MDU4MF0gcnR3ODlfODg1MmJlIDAwMDA6MDE6MDAu
MDogUl9BWF9DTUFDX0VSUl9JU1IgWzBdPTB4MDAwMDAwMDAKWyA2OTYyLjk3MTE0MV0gcnR3ODlf
ODg1MmJlIDAwMDA6MDE6MDAuMDogUl9BWF9DTUFDX0ZVTkNfRU4gWzBdPTB4ZjAwMDAwM2YKWyA2
OTYyLjk3MTYwMF0gcnR3ODlfODg1MmJlIDAwMDA6MDE6MDAuMDogUl9BWF9DS19FTiBbMF09MHhm
ZmZmZmZmZgpbIDY5NjIuOTcyMTAyXSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBSX0FYX0NN
QUNfRVJSX0lNUiBbMF09MHhmZmZmZmZmZgpbIDY5NjIuOTcyNTUzXSBydHc4OV84ODUyYmUgMDAw
MDowMTowMC4wOiBbQ01BQ10gOiBDTUFDMSBub3QgZW5hYmxlZApbIDY5NjIuOTczMDE1XSBydHc4
OV84ODUyYmUgMDAwMDowMTowMC4wOiBSX0FYX1JQUV9SWEJEX0lEWCA9MHgwMDhjMDA4YwpbIDY5
NjIuOTczNTA3XSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBSX0FYX0RCR19FUlJfRkxBRz0w
eDAwMDAwMDAwClsgNjk2Mi45NzM5NTRdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IFJfQVhf
TEJDX1dBVENIRE9HPTB4MDAwMDAwODEKWyA2OTYyLjk3NDQzMV0gcnR3ODlfODg1MmJlIDAwMDA6
MDE6MDAuMDogPC0tLQpbIDY5NjIuOTc0OTQzXSBydHc4OV84ODUyYmUgMDAwMDowMTowMC4wOiBT
RVIgY2F0Y2hlcyBlcnJvcjogMHg1MDAwClsgNjk2Mi45NzU1ODldIHJ0dzg5Xzg4NTJiZSAwMDAw
OjAxOjAwLjA6IEZXIGJhY2t0cmFjZSBpbnZhbGlkIHNpemU6IDB4MApbIDY5NjMuMTU2MDU1XSBp
ZWVlODAyMTEgcGh5MDogSGFyZHdhcmUgcmVzdGFydCB3YXMgcmVxdWVzdGVkClsgNjk2My4xNTY3
MjZdIC0tLS0tLS0tLS0tLVsgY3V0IGhlcmUgXS0tLS0tLS0tLS0tLQpbIDY5NjMuMTU2Nzc4XSBp
ZWVlODAyMTFfcmVzdGFydF93b3JrIGNhbGxlZCB3aXRoIGhhcmR3YXJlIHNjYW4gaW4gcHJvZ3Jl
c3MKWyA2OTYzLjE1NjgxMV0gV0FSTklORzogbmV0L21hYzgwMjExL21haW4uYzo0ODkgYXQgaWVl
ZTgwMjExX3Jlc3RhcnRfd29yaysweDEyZC8weDE0MCBbbWFjODAyMTFdLCBDUFUjOToga3dvcmtl
ci85OjIvODk1MjAKWyA2OTYzLjE1NzExM10gQ1BVOiA5IFVJRDogMCBQSUQ6IDg5NTIwIENvbW06
IGt3b3JrZXIvOToyIFRhaW50ZWQ6IEcgICAgICAgIFcgICAgICAgICAgIDcuNC4wLTYtY2FjaHlv
cyAjMSBQUkVFTVBUKGZ1bGwpClsgNjk2My4xNTcxNjFdIFRhaW50ZWQ6IFtXXT1XQVJOClsgNjk2
My4xNTcxODFdIEhhcmR3YXJlIG5hbWU6IEhQIEhQIDI0NSAxNCBpbmNoIEcxMCBOb3RlYm9vayBQ
Qy84QkE0LCBCSU9TIEYuMTYgMDUvMDkvMjAyNQpbIDY5NjMuMTU3MjE5XSBXb3JrcXVldWU6IGV2
ZW50c19mcmVlemFibGUgaWVlZTgwMjExX3Jlc3RhcnRfd29yayBbbWFjODAyMTFdClsgNjk2My4x
NTc2OTddIENhbGwgVHJhY2U6ClsgNjk2My4xNTc3MzJdICA8VEFTSz4KWyA2OTYzLjE1Nzc2MF0g
IHByb2Nlc3Nfc2NoZWR1bGVkX3dvcmtzKzB4NWY5LzB4OTYwClsgNjk2My4xNTc3OTVdICB3b3Jr
ZXJfdGhyZWFkKzB4MTkxLzB4NDUwClsgNjk2My4xNTc4MjRdICA/IF9fcGZ4X3dvcmtlcl90aHJl
YWQrMHgxMC8weDEwClsgNjk2My4xNTc4NDNdICBrdGhyZWFkKzB4MTAwLzB4MTMwClsgNjk2My4x
NTc4ODBdICA/IF9fcGZ4X2t0aHJlYWQrMHgxMC8weDEwClsgNjk2My4xNTc5MDddICByZXRfZnJv
bV9mb3JrKzB4MzMzLzB4YTMwClsgNjk2My4xNTc5NDRdICA/IF9fcGZ4X2t0aHJlYWQrMHgxMC8w
eDEwClsgNjk2My4xNTc5ODBdICByZXRfZnJvbV9mb3JrX2FzbSsweDFhLzB4MzAKWyA2OTYzLjE1
ODAxOV0gIDwvVEFTSz4KWyA2OTYzLjE1ODA1N10gLS0tWyBlbmQgdHJhY2UgMDAwMDAwMDAwMDAw
MDAwMCBdLS0tClsgNjk2My4xNTgwOTJdIHJ0dzg5Xzg4NTJiZSAwMDAwOjAxOjAwLjA6IHJ0dzg5
X2h3X3NjYW5fb2ZmbG9hZCBmYWlsZWQgcmV0IDEK
--00000000000002b9940663f487bf--
