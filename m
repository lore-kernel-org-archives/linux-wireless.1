Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474839;
	b=jBFr66t8d4v1BJ/tyBzcGE7fMz6GM4w4gvl00DV6bFzKk6hXZfHNPqaHG+dZ6/xKbGgp
	 h5yvNXDtI31ea/u5ROQ5Dr9e9ekHr6DcIJ+uu7+ykYFoy8+23I95oqZwfOwyzqp2Hv+wC
	 cUGnZnZIXMwA+qvCXvha4smT/8QQ2VKbaC/+7JrV5k9YE66sqLJZASO05DfNPRa0juNWh
	 wK8L5bUE9Vqwx3vFo48ezSdk4zaI/fUImDXlwK0v1L6rs9k76fMFeToHStzeHq9JQA7DR
	 XZuFr74WPE2nObeaJ9J+G1KcJK4cnoJPuZVOVQ10EnQbbdinNlWllS7CpurI3+RchzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474839;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=plZpZgp6t13uAWqXZeowih5XEbXQUM8vle4mJTA1WIk=;
	b=nbgvX6AhxQtNIQwtWNTR39r/fYdVfxLCCF/3v/odxwV2U5Hgb/HuY4G39v+rx0TGgbi/
	 rmQjF60wWcpJSXWjcESt318hpdA3RzvwJy6qDfoAk/T4EHNtK+mClLOwmPqA2kVTWdf4h
	 LMzc89YxVcBwWPTq7BDzAikXUcr/TTfWoJP+yO5IbkjIIeukRFJ1O+H/4vGetF/duTBJt
	 DYxdug7tG+yS3huBPGjhxCunorqcSvWaqX95/p3/ZZ9+bW/LO67pOhraRwbWrtSSQfEgG
	 rOZfsbR6nMQq5yVO3zE6b/sbvEddyaVCVeHtwzzDHplBT6yBxzIPhJaUieon0hnlR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=iP9aPgyA;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA8B606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 16:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=iP9aPgyA
DKIM2-Signature:  i=1; m=1; t=1798474829;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:jWpZSkd/5+vY2XAVVIBlv/1XaTub
   WD9k+qScVDLz+VnOXsO1ziALNTAOcFwFxcD/Zts01zCVQDamVgQuhwo6e5qMGF181M/EYaYx53z
   MaArw4MhNtG5uwFXw1NjzWd2wObKK8d+hLEBttHGggWgasnkLsVUfv/wO3TeBFd2eidw9IPHwAX
   xaIByPO4YfPs68UaXGL3Hgjel70Wk5qwtP6Z2YgNYUrRcIJvTgdcOw5H+RXoLdHmXpyS8NbtXjV
   Ljw/fnf9+lWAtY/QtbjYCTfHhSe8YKAun3qai8XSNyI7h9xp2PDBWX+woU2FAW+VGRJUmWnv/b8
   e0/2K8IhweQbXg==;
Message-Instance:  m=1;
 h=sha256:
   qwbpSXZs5nXYGi/4/m8iX+JJ28+6qhS0WGCoB8fc724=:
   plZpZgp6t13uAWqXZeowih5XEbXQUM8vle4mJTA1WIk=,
  sha512:
   Cf18/Eg+KrnSva453aM7s3Cr5AWg1sawR4tiN3SNfpHgykhbIPvZTOgI61DcuYwClX0Hx3rTZI5SjWfhEuFLlg==:
   gXnSWiMZqLCVxq1tGarMAlKr2x5Ye/+2vQGfeHOAxPvr4MxTe0v3SnKebsZ5XOjuWHBhCrRtkmq3fVeAXyJnQQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798474810; x=1799079610; i=michael.bentlage@web.de;
	bh=plZpZgp6t13uAWqXZeowih5XEbXQUM8vle4mJTA1WIk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=iP9aPgyA//zwUk10l58MOszWmNcvkOTu9EQyJwLrQEiy6a0A7wsvZ2qkvpt45kzk
	 pPYR/wln5fqpqIQpEgm70/9T4vP/LF3fcCHp0mllYF+VUxSLV1GReymhxXN36Jf/4
	 7/A7ZHbflHQ+SXmZd8W9GVmx5sqiiyVqER2WrXPfCY/SFnl2Kj54acYGgOTqtcNHc
	 bjnY3ynhBTwkkM6qXXlQtdkh8zFsIH+wW/LZUOPvWzZ+ylhJ2eVGdp/yJKdXyjTVM
	 88yTmPiKHl/vGn9/2FbQrqriRC7MiF8B9d2BHelgK8ia+d/YMEFOrRReC6H+p6tfL
	 Q4d6hW0oc9aFjeEQqg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MiMAE-1yDRT541B8-00btLj; Mon, 28
 Dec 2026 17:20:10 +0100
Message-ID: <d47b565a-9c13-479c-aff5-f8121c2c8ddd@web.de>
Date: Mon, 28 Dec 2026 17:20:09 +0100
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
To: kornel11051986@gmail.com, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
References: <e946d888-7ebc-4c4f-8855-441782108491@gmail.com>
Content-Language: en-US
From: Michael Bentlage <Michael.Bentlage@web.de>
In-Reply-To: <e946d888-7ebc-4c4f-8855-441782108491@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zHRZQMB0F3lj6jPePzRFvKjNV4COSJseFRUiWHXVdA3VT+v7L9o
 wznX0MczzSZav4Ot+wGwkU/n9pxEJORZF8DT0/kpZo3rRgJQ8R+9F9fesCrDjnGW0HpT+gw
 x7mOdQC0d+wwWmykvgvJRbaazJAAf2veKe7ORrWos1W4QODdkzz7bGOrlo/U/bVFY/ox53y
 6g7aFay0rLQda0Ugg86Zg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:YT1dRvu5LYM=;Gn1mRSK/R4aYrmxO1D+mh7271D3
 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

Hi Ping-Ke, hi Kornel,

I can reproduce the txagc_offset freeze after a scan on my
RTL8852BE [10ec:b852] (RFE 1, CV 1),
kernel 7.3.11-zen1 with the unmodified driver, fw 0.29.29.19 rollback
(linux-firmware 20261224), FRITZ!Box AP, channel 100, 80 MHz, signal
around -77 dBm.

Driver reloaded before each run, BSSID locked, iperf3 TCP upload:

run=C2=A0 event=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0txagc_offset after=C2=A0 =
=C2=A0 upload before -> after
1=C2=A0 =C2=A0 forced scan=C2=A0 =C2=A0-64 / -64, constant=C2=A0 =C2=A0104=
 -> 17 Mbit/s
2=C2=A0 =C2=A0 no scan=C2=A0 =C2=A0 =C2=A0 =C2=A0varies=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 101 -> 104 Mbit/s
3=C2=A0 =C2=A0 no scan=C2=A0 =C2=A0 =C2=A0 =C2=A0varies=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 102 -> 92 Mbit/s
4=C2=A0 =C2=A0 forced scan=C2=A0 =C2=A0-64 / -64, constant=C2=A0 =C2=A035 =
-> 5 Mbit/s

Before each scan, txagc_offset was varying on both paths. In both
scan runs, txagc_offset remained at -64 on both paths for the rest
of the run (about 25 seconds).

Run 4 was slower overall, I don't know why.

My normal connection was already in this state before the test
(-64 / -64, 17 Mbit/s). NetworkManager configures bgscan with
simple:30:-70:86400 here, so at my usual signal level I would
expect the issue to occur shortly after connecting.

Michael

