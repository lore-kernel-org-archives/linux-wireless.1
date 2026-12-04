Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428757;
	b=x1H9+2I5zZCeU2z0yHoEKzPxMRPTky6dvtYtJIXsP0jZwgHhKs3g4x+sSeyqXfigS/sT
	 v8OcjGBlrvUbyN2GKKfMLksO8wHrZv3WWZEO2B07eK+Lm6Mhhw50cMRy160qKvSzy57tV
	 JNAz4OPsrddBBEgrdhvRKsbUETkm0371CzwhUjBwdZLe90Km0LcaPIVj9JbAO4SBTp3Wy
	 +y/DUbMuQzW3sBWtmOxOOQHFIeNAMqxfJxYvPeAgVO8nJRw29SWPyWT8+lj0QWjhXTtuz
	 vlqk9jvydh6OeDW31kqQf4JlSD0vpAFVgI60IbALfHzBAy8rNslq6jy1C568V12Ud1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mFQWYEaRGcJVzmy5fOhwVhX5UudPx9ugMBysM1xdJs8=;
	b=l+0Autm903s1RjFX9VERHnka10cnrT2tynnP98xRC3PMPWvf2RqrTJsdaolXXUeXHs9V
	 dRrSq4YjBKHo2sEgWC5polyC2QuPyUBIjhY9eNHLOHXc8xgeEEiTCFLhU6UfOIM4KhX++
	 4EbsnzFMFK6SzOkQ5UVwcxoaKvwC4rbCURckT+5jo7FvMFRzWhp1mjzr1e9OZfcUy2o60
	 CTjtnM5iNzSn9Xkioedxr6LJ2YO/KV3N/fsFzOAJ1veyI3iTwcEJR6rl+QxlKUbB6oTkf
	 IOr/RYdFBwjRGpU7Rep0x1eR7+gT8JVBAzc8U5gnLFN/EDYSgTNwZGP9o4Bd5puMsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=NSd9mBtv;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFEB606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 23:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=NSd9mBtv
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jtC39olOd9vGOrHa5rNGscXmm/5c8nDBfVp/5Ma1g4k=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796428754; v=1; x=1797033554;
 b=NSd9mBtvDFZ8XBxrste41MgT6WFLxn9DitvPWR0qSakt+PIfCRJGDORZmNJr5VSlXOtSQEvL
 7DCyGXkj4KW+fpbzaL5E6KC7aGVlVHzc12jQCf8dHDX0ezRDVNPsB18v0YnpvTpUEVdnDzoqXb0
 lmBGHjWLq6X2a0O8bgLo6HHqt+fIRQqvkkvt2QD6055bu5Vz5Ct+vs7QYc12ZCTmpbrNbj6WUUz
 jsarY/mBfSZaNujcGD9UOO7y56hvYvgQgGqDjPhn0Y0kcFGWyKt957umyQhw1pXCfNiHMrTjZHh
 d0N2O6dV84XAfcGkd4nW6hR2gO93wUtvYlZ1J0dE8Q73g==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bcc9e79780d00bf3;
	Fri, 04 Dec 2026 23:59:14 +0000
X-Mizu-Trace-ID: bcc9e79780d00bf3
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Fri,  4 Dec 2026 16:59:06 -0700
Message-ID: <20261204235906.40978-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179639218196.50044.14470548991559937611.b4-review@b4>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca> <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4>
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

On Fri, 04 Dec 2026 21:49:41 +0800, Zhi-Jun You wrote:
>> +	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
>
> How did you figure this out?

MediaTek's vendor driver defines it and its three reports:

https://github.com/MotorolaMobilityLLC/vendor-mediatek-kernel_modules-connectivity-wlan-core-gen4-mt79xx/blob/7f93dfc5b08f/include/nic_uni_cmd_event.h#L2194

Tracing then showed 20261126 sending it, and 20260813 and 20261016
never.

>> +		dev->fw_ba_offload = true;
>
> Doesn't look right to set this with every event.
> Wouldn't this always be true with latest fw? Maybe set this somewhere
> during init?

With 20261126 it is, and the flag is never cleared, so setting it
again changes nothing. I keyed it on the event because that is the
firmware saying it runs block ack, with no version check.

For init there is one candidate. On a Netgear A9000 the capability
reply differs in one byte between 20260813 and 20261126, the first of
tag 0x48:

	20260605   0
	20260813   0
	20261016   0
	20261126   1

Two loads of each gave the same reply. I can't find tag 0x48 named
anywhere. If you or Felix prefer it at init, v2 can read the tag there
and keep the event as a fallback.

Devin
