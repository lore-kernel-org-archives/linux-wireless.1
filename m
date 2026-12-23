Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015575;
	b=C8mkgOVH0wreUurWaCqgW7oxIAGriSNzxB7uwKUPBvAjARCdmDfsTDAv39DoMp0TyaMO
	 7A9L6EPEW3y0wTBO298retl6vTx+hzqmU2B0poEuOzXsS2ZOS2DfMNo9SQrLdmkxZxzOP
	 29tVbWHqSChsapOpasrzLkrSk6DqrBR3F18nfj9u/ed2tbmhm1kN7pUoWTFiUdvzN3314
	 OjKZ7GNsuhCe5aIx0QzEKT/WGC+laWkhc2dOitvbaOt57zfdwhBIItbbnO408ZjkTvPjP
	 umAr1sPKoIxvAgNh6V+gd2kwZk6h4mBqGe7TVnuIUfq2tzAiRqpEYzMGUQMMGwQUsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015575;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=/NKHssjXm6dl138CQvmtrKxglRdFbZGSVL2OnlPqdKU=;
	b=NZux6x7zGFUt4OOEmQaBD+jFS7kkJOAlNY4ErRwt8RZajpQ3LdqcVaZVH+mtS8VRqrXj
	 ytNOIJXqzTSojX6WX26zo1y9CDuhkqvI7cMv5T1Kb0sAfoeAY8JXnPnJX+Dcxkox9Mayp
	 993L4oPrTDHiY3mlsIbZi1EFc/wj+zNQaopWKt9ZB9AF+VUyDyrBrMbfXWXeYaEfustLL
	 UEdM9CX/Z/GpGQi/rPQIx9RrGJaQb/Tj2KTlu+Exen5qjj8mnfE7ItTCNhPszWO5e0Ntg
	 wFOwQhzswcQDejUpGwAmjaIlmAgXmdnifJoj53eNsEey8ljuJjIYJ93ufM/mcPSs3/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=tKsrvCDA;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E1A606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=tKsrvCDA
DKIM2-Signature:  i=1; m=1; t=1798015572;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:VigGfBCUA4Xd8ODkBWqP5O2swC8i
   lPi/AycqExHoVdOlT0ODKPuvgxUMP0GSzP3RpYR7Ic7xyvJQRTlfhMhAWGOl0mAL5KuSL01RYOk
   MKoVJjm+pcvbWlsAdPKarTY+mSxgc2tG2RVuUylzjy2/p129bfOOjWjAlOKXrTWLCpe5ZdWDvG2
   PW8Xkdvnbw+/qBMzNiwB++FS9N7LY4587bt+xBl4UrBVycKfTtRh3LOsE4RzTZl3+8uxnbBpE2A
   XNVtwO0NDYYDxcFTxz5nz3pgVxKzfvgDOGeEcgFsh6O9nT+M7bNQJ7KT1EYfHielVA635rVYtm0
   b9UplFm/DnB+Nw==;
Message-Instance:  m=1;
 h=sha256:
   gL09powd2lSFuI3ZanUboL7DjsvRtPcEJKIEUfyYHsA=:
   /NKHssjXm6dl138CQvmtrKxglRdFbZGSVL2OnlPqdKU=,
  sha512:
   2HhGMU1d91CyBdskAfxIlt3+76YMSX2ZnEJJNp006xns1VqvOniG4PW9L46ESGil48G2gzrKWY7jjcUThrPMcA==:
   9CpS4sxVLJduHrPEDj3gPJuwhPaoL8WQnHufCBMYuTNQz4+smDwTc0j1WJkO1wAKFsYJ+OsECye7jCkG+a3aXQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798015572; x=1798620372; i=michael.bentlage@web.de;
	bh=/NKHssjXm6dl138CQvmtrKxglRdFbZGSVL2OnlPqdKU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=tKsrvCDAUwz38UhZQtbIIXGbmstyGvvHdIBexI9jUxLWVGLScQpnQq4Dna93XR/Y
	 CDGBhZl0yRYvU97oQN6DzS/d/9QB2g/SdjoZZx1xJlOWyxOeASItr3HI/+7xT/Hfb
	 /DXgDAJM1cRZtqFxBxGNBFAX1Z0xJVQu+mgEhMh+X+qPd6r8PkLSzK8CkzVweUv/E
	 hHHCTzeZSrcW/VlXOKbuJNNyuWwgWlrIjvoAMsdXo8E33pPyHgQxuYwak/meC8YYB
	 S+EG+gmt7lmS7g46PmuNnPD3aWD/gilcy/TBi8ASgo/b7/bU6IfWr81HVlEHOR/d7
	 /fTP5ST7EpiFTLDhzA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N0qr9-1ycGS91LMr-00vXXN; Wed, 23
 Dec 2026 09:46:12 +0100
Message-ID: <73f1f337-bba2-464d-ba74-50e047d569d2@web.de>
Date: Wed, 23 Dec 2026 09:46:11 +0100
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
 <0dab841f-82d8-439f-98f2-a882137955a0@web.de>
 <7073e1848b914718ba04631b27bf379d@realtek.com>
Content-Language: en-US
From: Michael Bentlage <Michael.Bentlage@web.de>
In-Reply-To: <7073e1848b914718ba04631b27bf379d@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7Cis1WUot19HSOlkehNQtWjxrtsFPNHCznh2CJvZKdEEN1ebGsv
 MsNmbDt3m9wTijyGERtQ6E0QEC2w7tec/ZwU8cPbb5p3jf8QvfqWd4OA8R8KUuv4Zyc6w77
 eCEbzxtvMMVTLPrkxIjDtPgN1zID5a+lxrOQWnedjIwJE6hqXezKlKNwvy7kFhaR2mpXfuW
 MAU4s7pa9r55kXIBe1m+w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:myKImL+ZwGM=;hXQo4o7f6utuy4EYaLCTIKDrRmw
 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
 XJL3+aVevo3Mkms/BJ/PBAd3

Ping-Ke Shih <pkshih@realtek.com> wrote:
 > Not sure the "120" is occasional, or persistent?
 > Just sonder if new RF parameter performs better throughput?

It was occasional. I repeated the test with 6 runs each, alternating
between both setups. 5 GHz, channel 44, VHT80, signal about -72 to
-74 dBm, iperf3 with 4 streams, 10 s per direction. Mean (min-max) in
Mbit/s:

 =C2=A0 =C2=A0driver=C2=A0 =C2=A0 firmware=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 down=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0up
 =C2=A0 =C2=A0patched=C2=A0 =C2=A00.29.29.19=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 180 (170-188)=C2=A0 =C2=A0 154 (132-159)
 =C2=A0 =C2=A0in-tree=C2=A0 =C2=A00.29.29.19 rollback=C2=A0 =C2=A0178 (165=
-186)=C2=A0 =C2=A0 154 (145-157)

So I see no throughput difference between the new and the old RF
parameters here, at least at this signal level.

 > The combination is not expected. I will avoid that.

Thanks!

Michael
