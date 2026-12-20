Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760087;
	b=nzhIMnA6Dasjm2LoOA132KvVoF2IlxGff08BmO79xa997eUjyF9EG1/0aRsIJAJQ2uHM
	 42mR/AB1ZHiWWRcRRWpUE+meSmXH0DONYud22GCsnaEurNSI5SvoE+B8qby4xrRhMWlJH
	 w6i8aXk2nOs0BAaLlEwPli87HWIDqi9rMOyVCCqRVAdM6evesSIgv4DpU5ZPTW+26deOV
	 JcJEHAVAhtJersf2UYxD7oUNOkG2m0eEPhzr1YslsOcbrKErng1XYGBlIbWofKHvnujto
	 U1VPjyrVLnWZkh175yaw2u3l73J78SfqYV0wACUXZ1OGwisp55HRRdHS4P2T0MoSWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760087;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gzOHeasc5d3884CuvUq341rxS0H14Negy46IzFdXP58=;
	b=zZfMpwfBO5Ju/BWjfrEBdryFsehLrsTubgQ9q6gJeeJtPQO+0+XWXXNKg7Cai0CJ5ae1
	 kdfhAuRYPhQXrL8k/pRpU8zCY8rBZjnfbxqagWvbH1bUc9DEvYfObGsFmfRJnxZV27Ql5
	 TlA4vKjgOSaoTm66LWGYAQ56g9qviST0/BQmoFjQ67P+xowmqXkAmAddz2lBRLTZv9/Gl
	 8Cu/lQEF04IDhIvpz02DjXPtHP5JTL8S/9KYVqBsOer46rmXKumr+vPzxfyV5crNi17BA
	 AnJ/yj0kSBjypZDfuCOsdJsFqqQvhrivKhN/WsOP7c7kfFiW4oLcZwwJ0prwMNQxirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fNgUYfqA;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC6606A32F
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fNgUYfqA
DKIM2-Signature:  i=1; m=1; t=1797760079;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:oFbMB+OVoDtLTtmj0rkTQF1sDtkz
   8wK8/1xZ3hfOY0hg1Com3C/duq9Xm+x9siYxBty56Cq4q8cp1fd03VKf6+FC21gK7WFPzTO/qjN
   aLqETX05EfxtkRlbMeb6oe2eqVimDMxOt26TFE1QsEmd5NBE3AmmC2uL0JnsfsDzSSq6CKnUEEu
   kf3VbDA2dvoz+41yQLtVckh9m9XCB4GYasSjT2Dwm2QdQwCNl6Hef+vEu4ybxOW1Ipo46ap12X1
   OmXaMyC4UWCaoz0wRC75Vdw76s27SNvLRJFqLyxk5U0Zjlwm7qbyODatoEMsC82p8YCmcZFaivk
   p+rf2BvpIHEigQ==;
Message-Instance:  m=1;
 h=sha256:
   DVH18fxtAsCXvwh1q7rDdVoSQdkCypGeyGfrTLFzAsM=:
   gzOHeasc5d3884CuvUq341rxS0H14Negy46IzFdXP58=,
  sha512:
   HD3bQFwY3zL3X4iUjFsfR+oGFi2kyKg0rH3osuLqsd5U6+2DrzTilqq0Y6HynMMmdiT4p1qoIKBlK2AjwJ9XXg==:
   IYe5UwAX2RgWFv063/OtN0j9HeIji4meEGvG8SO9kcLRQbOVIduK4J5OvuPQkQlJsD3TV4fywZbnjJZVDGKy4Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797760069; x=1798364869; i=michael.bentlage@web.de;
	bh=gzOHeasc5d3884CuvUq341rxS0H14Negy46IzFdXP58=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=fNgUYfqAjizmoLyFcyvnsYQyshks7ShPDQ9uJ3jw8q9Bty70kSS+j1mH4N1iMPak
	 AWJTHoB62Ok3QuxzUgGEEUvWpvR2kHKNwUIBBgvzKdQbwgse2HKFruMAyIlyzegsW
	 7Z+xM7KaSBpzTzCnuVA092VfGtnMi00Efhu2gBQWdvL1K6MTJ/xjXT+fTvPGwMf4R
	 EPO9+mNL1PPyP7Twa/3wyaRJNyb9nFxm8tNqkTFuBPq8f7ZNNy4+zTB1YW3f6FjfL
	 KKiZPa8i4ipgfTb5AY2x1gavNZmjIiDi+QhQgmPMVKDVFBu/9/t295VZw4dYTWcCX
	 UsjtDlKeiEEr142i/A==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MzCA3-1yZXZG0D6h-00vsTD; Sun, 20
 Dec 2026 10:47:49 +0100
Message-ID: <92f1228e-2bfe-4eda-a702-d8bd4b003326@web.de>
Date: Sun, 20 Dec 2026 10:47:48 +0100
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
Content-Language: en-US
In-Reply-To: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:ilAZsisUd6hwhHrWSDJhbKTMoLUoU9A5vlg0RLPkJJYSfwpli7R
 SyCrpBzBJs0JapnHW7z5ZCzTQMUlSzOlOiWcy7iw0vl/lDoGZoni2zZF8idNVkEpNGH3CJ3
 9Q+nc9IuBGJhGQwWwqBhDQqBh2djdUQPr4oyTRHWdugWsJwVm89dYpck9XgDq9gdK4fSgs0
 gmPU2ST/TWNVGww76eZaA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OaMrIc8w//8=;QeIq9XVSpTsne2Fd7rFfg/1v1QL
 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

On 20/12/2026 10:36, Michael Bentlage wrote:
 > since linux-firmware 20261124 updated rtw89/rtw8852b_fw-2.bin to
 > v0.29.29.19 [...], my RTL8852BE can no longer connect to a 5 GHz AP.

I found another report of what looks like the same problem, also on
an RTL8852BE [10ec:b852] with 0.29.29.19:

https://github.com/CachyOS/CachyOS-PKGBUILDS/issues/2293

The 4-way handshake fails there on 5 GHz (channel 153, 80 MHz), and
0.29.29.18 works. According to the reporter, 0.29.29.19 also works
with disable_vht=1. The signal is weak in both cases (-76 to -84 dBm
there, -74 to -79 dBm here), so this may depend on signal strength.
I have not tested that yet.

Thanks,
Michael Bentlage
