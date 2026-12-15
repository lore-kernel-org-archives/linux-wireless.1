Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358893;
	b=pawMxBY3NdTGSASZmSs5HMYaZsSvznNQXM41JSqia0XitrJoIf36ktZP96CGYRfktjv8
	 jWsb28581ThrzAoFFGcdj7cuemvc/5YzHSH7luXuqaEAzK3u3ztLbEeS+d2T/rcNu5yHH
	 w99zMdxRaM1+xtgBcFrRvjcabQxBWar6LI1uhee2zosNYPnFLUx/6daCRaNz0/m2z+El4
	 T9rEF/P2Rbnz6HWKAm4QSVA8g4Wt7pSbW28hdztNiIJ1hHzPgBuWW9lalWhE66h1msfua
	 CiFniA27Uz89RMgaatMKs7ibv4V5t7duEccB/ByDNf7OwYlZ+1TrXbeMLM6Hw5yQ5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ELByeqUtNvx96EmbTwr8uyT2vo3iVDLhHskMSxXYKDE=;
	b=UReqbM+Zoa9RdVrEnEoNnDsxjd32FWigTjkS5LLdmvssOlkFVQ1alcQRiAZorLOI9NFA
	 dNhtzyno8z9HVoj6wnXH1kzQIqJk6uRygZ1ox46dZ80m27JfRCNjnbztWgtt7l/esp6Af
	 17uCxHd1MGxU2Z9lM79SP87Bq9Mb4n6stimvE15UCIY8gzOUcfEgQjxhMaZ7jPDYq91N6
	 txJQnvoF9m/GKXBsczMrP22NuSjI064CtlzYVf3MvhX/y2qimoQ4uledHPuvBn3huSGEg
	 DFMUDpe5DPRBgrBXJx35koqFxhw35gFmF0g4dIDGXJ3+ZFdZhAnP/dnMshur/hFoAMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="pNe54u/G";
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68378606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 18:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68378606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pNe54u/G
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RHHgWsxwxuqDo7xUzgdHqS1eQH/DYh70kUCX1WpZGQY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797358890; v=1; x=1797963690;
 b=pNe54u/GKsJ4HqgmCZOUEXE/h3h4K+VnK9aZzH6lkHOPrutrqzmG8qhjmMnMiuq/cCSiMk59
 qw8RZl4To8IRsV1r1DA/SqjHpTYRYoLfPDdfdcLbpMP+Uiz+fPS7SMs3QpN5KGbezPTConTwhG4
 tCmwKqnX4otJGC7P+hio64Zs=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b56ff9744a0ab552;
	Tue, 15 Dec 2026 18:21:30 +0000
X-Mizu-Trace-ID: b56ff9744a0ab552
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: PN Scripts <office@pnscripts.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: rtw88: 8821au: USB -110 timeouts under sustained download, then rtwdev->mutex blocks NetworkManager
Date: Tue, 15 Dec 2026 19:21:29 +0100
Message-ID: <20261215182129.136483-1-luka.gejak@linux.dev>
In-Reply-To: <9352ce42-0584-497f-babe-5d52c9c91984@pnscripts.com>
References: <9352ce42-0584-497f-babe-5d52c9c91984@pnscripts.com>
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

Hi PN Scripts,

Thanks for including the stack trace. Could you share the full kernel log?

On Mon, 14 Dec 2026 16:57:31 +0200, PN Scripts <office@pnscripts.com> wrote:

>   INFO: task kworker/u16:2:49 is blocked on a mutex likely owned by
>         task kworker/u16:3:76.

I'd like to see the stack for kworker/u16:3:76.

The register errors look like the activity LED update. I wonder if the
watchdog was running calibration when the disconnect got stuck. It
holds rtwdev->mutex and keeps going even when the USB requests time
out. If that's what the stack shows, we could try stopping calibration
when a request fails.

If you run the test again, a usbmon trace starting before the drop
would help too.

Best regards,
Luka Gejak
