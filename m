Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761516;
	b=HdkiaOnVBIkcZtvu0GraddaN0BA7d8i6O8rVHjEm/FF4o3WcOv5ZeZa/xIIpJKza1oq/
	 UeWSqQvRy0On1xkqIwORpHWL3S4pGu6XjxSXbVz/v0QuLBzYq0xscmjxp3jPtPj6vPKvf
	 LImP5Fyt6bx0rdGg2flZ8qZSSesg3wWIy05dRxNjIILMCwYudivVBNpF0bJ0KLI+4i1Im
	 6VJT3fxt6I4kHy+YCovqQfmzhUTWC08R8bzAfkvHoLiVIsWBTHD7V/egGQgqiwCcuMX19
	 DsnrgClvjk5ol5ZTyT9NNasBs0kY9ioqNj9vizYWWsbWs1FUXM3wBt3GwbtC1Mii/ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761516;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Tk71enX4oZh2feJwQMqSvlAJvhmK3gKKZzMS/Kkw/fA=;
	b=ynucZlZr3faju2/5t1MVJrtCj0vNI7I+c8PqfdR6hDoSrGneT+YKKtIf6vXhTmWCiGQG
	 oWjzffuRzywNWsT2R9J6T/Xi1YHQxrzts4bS879AeHhMGO4hi9WLEhQxRRmMDs6ypSR0H
	 0S2cGzpIu1THiRzEMA5jyQ+g/jX53stzN3Pmgp+2sj8+ohHICQI5O2s2+wv22i4T+5Zn9
	 1ex4fYqArqomabl1GFmyWh991KeMcP3MlZeqJjGCD6fQKtMKEhf8JH3HBo5I4TOsPReYt
	 9RQ/3hgUPBAMk0CzH73aP6zZxCnILXQVF/mG//A6QwE0XRF3/bZUebj8cRG726adGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fpD78bFU;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B797E606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B797E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fpD78bFU
DKIM2-Signature:  i=1; m=1; t=1797761513;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:U5blHrbqAmV1jGZ3DAEBeO1yMsGD
   crkqigVD+h4W6JCGWN0AawL6I3DLKZ5hX2zJ32FK8MfnhtuDKpJc2N0joAJsmiEdzilUImjz5DE
   vxO1SL70GzteoiXDsYJ1PvPVi8shYAi3Hmy8uAJpq6EuNlER7/yw2DyE5CKZkrsWoSPNCWNx9qd
   QdOp0qjxbFqe/N8ke5uiGOurjBQoOuHBUyPcMTKQ1IH+SKQRMhJYMq49C+rquzKTKHVGLkW/kg1
   AILchWAiLKgwuhCm7sj6QPTiTTxJuL/QObUppdylwuN2NCAm1KeVVGlYLalswHArsxstyw/Z2lK
   /UjpV+B092TWmw==;
Message-Instance:  m=1;
 h=sha256:
   xo01K05NYQOGSMYJ0P4VO5b23pKq+VSp3HbGR8JsmzY=:
   Tk71enX4oZh2feJwQMqSvlAJvhmK3gKKZzMS/Kkw/fA=,
  sha512:
   XqZbhROrUTpnMAvQMJPZLBZQl9TcxqhpSr8MSEqYWdroxJiaBaMOBv0hIVd/s+ComYXvjm8jG51BJhrN/j0PFQ==:
   pGjTNhYTBl4HB/9w//+/Y6Dko6CJ0Fm2kyWxSqEbHcP9v/v3pf3KR7EpLBy3XP3C0l2dSmpfJHyvDgAuNViRdA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797761504; x=1798366304; i=michael.bentlage@web.de;
	bh=Tk71enX4oZh2feJwQMqSvlAJvhmK3gKKZzMS/Kkw/fA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=fpD78bFUUIYOreRCPLHFSxgwF/CkfAhrIzXdLJw3Vgj+iP2SlrsNjvG+GtFY83hu
	 4TlJz/OMqcw6Nfq2P/CTBD3eEirIScUYk0zqWj2oFjwJQU3TEu0QHHibyO+o/AQ9a
	 cYi9HN0audaS7UnctHbSQCDeS9wv5asG+ywV25Ws2/A8QRyLIu8iQoF9ziYEVyxJL
	 4Ze4o4zRwctlBrRMcmlXMuxFhWSfyzQgF2eVhC9IK2vFCT23oX5R79JYQCqELNyvl
	 K9ResgINe23/6Xxa3zu/XWxvaHN1m3TsRfAdAWVFo02iP/HM+6c8QLPBqtpsgUnB+
	 QAXNCJTaZ5E8RMLomQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mkmzr-1y5ik31vv5-00mf2I; Sun, 20
 Dec 2026 11:11:44 +0100
Message-ID: <787516e7-3355-4366-9a87-02109c073fb5@web.de>
Date: Sun, 20 Dec 2026 11:11:43 +0100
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
From: Michael Bentlage <Michael.Bentlage@web.de>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Chin-Yen Lee <timlee@realtek.com>, linux-wireless@vger.kernel.org
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <92f1228e-2bfe-4eda-a702-d8bd4b003326@web.de>
Content-Language: en-US
In-Reply-To: <92f1228e-2bfe-4eda-a702-d8bd4b003326@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:oZ5UlfIqC2kSAGcmuTErEZQFHRoZGv1bcVEh0MM76I8UynzbWXB
 7nxiXKux03fccInc60a6a9KWp5rOFUPc3BEJmuBh0qeFOaBYFp2AK6GrWN/7TZkLLu7yp7T
 6CKGcJ0JYSCSf2z6xxXoltH3Obmo8uibtsYoJwVSv2teotUvaH9uOIUUI+77tSrxwkWrb6n
 2p5swBMOw1Jw9Ai0rqLug==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:78ELHJwdg9s=;ShCSHmSWxn07a0wnaeYIl39Ks3b
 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
 9Tc=

On 20/12/2026 10:47, Michael Bentlage wrote:
 > [...] so this may depend on signal strength.
 > I have not tested that yet.

I have tested it now, and it does depend on signal strength. All with
0.29.29.19, kernel 7.3.9, channel 52, power save off:

 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 weak signal=C2=A0 =C2=A0 =C2=A0 =C2=A0next to the AP
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 (-77 to -79 dBm)=C2=A0 (about -40 dBm)
 =C2=A0 VHT80=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A00 of 2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2 of 2
 =C2=A0 disable_vht=3D1 (HT40)=C2=A0 =C2=A0 1 of 2=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 2 of 2

At the weak spot, all failures were authentication timeouts (no
response after 3 tries). 0.29.29.18 connects reliably at the same spot
with VHT80, even at -79 dBm.

So to reproduce this, please test at a low signal level. Close to the
AP, 0.29.29.19 works fine here, with TX rates up to 780 Mbit/s.

Thanks,
Michael Bentlage
