Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029282;
	b=0iaYnU6qVYr42P8ceStRQ4j8l1uq2rWIt4K17x2TpJ1Maj17rOcWgfbUX6nkX0YJGS/b
	 yTu/qBDEI0iGahE2l67JdW7mZcjJuuukBFm21X+PCXY/Nvw8lIj9mVDdMqbpwoVh+s/AS
	 OQzujpdF9ccnYueIeECKnpP6O9cnen/DA4FEfSUCMpeema+FsywrlS4tqBWWG706mlZdX
	 dSPaZbqo0N1bKip2iHcqGiPgMB9RB81Ny8eDkH31TXtt65kWUE0YCzOcQ4hZy5yh3gB8R
	 sb9qHZHzmhHr97f0HJtjlwoZtOUqYKxaJXfNlQfWrBuulTNBQcqdpemfLET6y1SEoxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZC0OhYXqk4Peo6hyeb+Y05zdifUbtS6wzjqPEXavCQ0=;
	b=CqAVWtR++EbJ87lqqLLmqsC5j/JulXPtxa6pzCofUGHpew3hfdfFUkbZfpurjoOcu6gl
	 e7EtYj0NQCSQ9XEFHndebwb7gRI3ry2U5s/TOWb+XtMn6NsJvrUjcFWjhCf1gsKL9lOhP
	 mDmlieZbdW9y+6xelY0PaTIm5EyotNggIzLxKO2uv31KOOWsu2s6egGZZMN1pnu/c6Fn8
	 teFI99i8OYPMDidt+up6MYWF+99ZJnBlqoiWx4WcYwj75WRW64bEZFHadF2uxZiEKTauK
	 GCbU09UwvQ2Gh1IMPy8sTuY37ALIXvyfGbNTURq/30MHiZ8LG7Yz3r0q2R2Vp5lZoXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PowNEvoC;
	arc=none smtp.remote-ip=95.215.58.151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6069F606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6069F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PowNEvoC
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZC0OhYXqk4Peo6hyeb+Y05zdifUbtS6wzjqPEXavCQ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798029279; v=1; x=1798634079;
 b=PowNEvoCEShf1ZOQw3wCpcTvCzN98TKFaNRF93dnkll/2JyPKatcYxmXromOg3rYA+DRX0TD
 dHTjk1WkWJCdmOJKDye9JpZmFEt0ftX+AD377IRBZLm4QMoGiBpDQX61xd0OQnXFDIfihn8BDEv
 oYQT9LGH+kOCf/huX4vvrVHQ=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d144e33bb4f4ea2d;
	Wed, 23 Dec 2026 12:34:39 +0000
X-Mizu-Trace-ID: d144e33bb4f4ea2d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Gwanyoung An <agy0304@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: fix VO/VI TX failures on RTL8822BU in USB 3 mode
Date: Wed, 23 Dec 2026 13:34:37 +0100
Message-ID: <20261223123437.122421-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222213345.49155-1-agy0304@gmail.com>
References: <20261222213345.49155-1-agy0304@gmail.com>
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

Hi Gwanyoung,

Thanks for tracking this down.

On December 23, 2026 6:33:45 AM GMT+09:00, Gwanyoung An
<agy0304@gmail.com> wrote:

[ ... ]

> Could Realtek confirm what the bit does, and whether RTL8821C and RTL8822C
> need it too? Realtek's drivers set it for them as well.

I looked at rtwlanu.sys from ipTIME's Windows driver for the A3000UA
(1030.44.0809.2021) [1]. The pre_init_system_cfg() functions for all three
chips set the bit under the same USB 3 check. Their RX aggregation
functions use 0x281 for the timeout.

The bit was already being set in Realtek's v5.2.4 Linux driver from May
2017 [2]. The January 2026 Windows driver [3] still does the same.

From your measurements it seems to affect how the USB controller handles
the bulk OUT endpoints when TX pages run out. I couldn't find anything
in the vendor headers or the firmware that explains whether the bit
changes USB flow control or some internal timeout.

RTL8821CU only supports USB 2.0 according to Realtek [4], so the check
for USB 3 in pre_init_system_cfg_8821c() should never pass on that chip.

RTL8822CU does support USB 3 and has the same TX page and queue mapping
as RTL8822BU. It seems worth trying the same setting there if someone
has an adapter to test with. I think keeping this patch limited to
RTL8822B makes sense.

[1] https://iptime.com/support/downloads/24885
[2] https://github.com/ulli-kroll/rtl8822bu/blob/9445a8da338604ff6c09f10039998d01f55910fe/hal/halmac/halmac_88xx/halmac_api_88xx.c#L1004-L1007
[3] https://www.catalog.update.microsoft.com/ScopedViewInline.aspx?updateid=a28694d6-ed53-40b9-8fd4-853fb2e1bcc1
[4] https://www.realtek.com/Product/Index?cate_id=194&id=589&menu_id=357

Either way the change looks good to me.

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
