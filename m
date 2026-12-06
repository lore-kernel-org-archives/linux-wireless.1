Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599602;
	b=2CGhf5QEJqVADLqLCeKZIwFZoLjPaN8h5m7hnX1vQb5mImulvFq5QhojP2WJgg2pRE4i
	 L3oAmZNwtTSUvjPUlXOjrlYxBzjdy99CljYS0mxKhX0M45HmFJa3LeHlQgdfW7uHGgdU0
	 mFviKSLLfNP9K+Iq68d66xShN3RQHFC0Due/rY1+/K53/QIouZ9bW4R0IepKJYHg58YOJ
	 wEZ8hBbZ5RxNy4zLOhr1a9VTfUOGZouuvux7nKORlhZD7GClhDHDLMf3aVtbDOHlmJ0Us
	 xbVOOhVdLbboxR4HA8y82YjTQioNWLh16sCasADZQPfRVsd3ObB/UBSJpacYtWfwbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599602;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gJAkYzkTp9dkL7XU4B6d3qJiZKjiOPw8cDNc3CI8aPs=;
	b=Fm5CH4T7+XxKQaPA7FV+ZDGXmqik1z5ABppVszEqjm4Lx1LHA6MlJzaHb5Y3QQcKmkVq
	 X3GiaqONgcjx10G8OjUdwz1nX0i0F7M8vCyfs0D1eCpsM4fsxXAkznM7F/mY6brw/+9mG
	 MscQPoAMF3V4JwstUehtqwQTz0NH8pu0F6WYQs7HIGcZHBzXR2KzzLbao26epJ39v2KY/
	 ybb0vCVTTMB/1Eovq/Xlazw7WYiHk8EV9vhCHGjYZKY5/75XwQvBtrRvqmMdbfQN5vdos
	 u6k7pHGCBIQy7DfiXgw2qaGOqgIfBCF8C+Qqp8iOsnCtF6K3h6rgXimTnkM30KwzGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cK0C3qmU;
	arc=none smtp.remote-ip=91.218.175.213
Received: from mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76316606A321
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76316606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cK0C3qmU
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gJAkYzkTp9dkL7XU4B6d3qJiZKjiOPw8cDNc3CI8aPs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599598; v=1; x=1797204398;
 b=cK0C3qmUecPCUka/YYD3UgN3dGGS4GCDl0vZ8nXVY/oIt6iCF4hCODbbnwEzw+ASafmL5ZOl
 1P/24ufF8SLkJvpwaLqxnyHJvA6NFty2DLh4/Miy0sjuDymEsLYmgYBVnSLxst2cbaw2SKnjYU+
 c/ZNPDbzzbYD0GSoEnkySImU=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b8e331ed86e1d92;
	Sun, 06 Dec 2026 23:26:38 +0000
X-Mizu-Trace-ID: 6b8e331ed86e1d92
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO support
Date: Mon,  7 Dec 2026 00:26:26 +0100
Message-ID: <179659958195.692530.9393965188758194164.rtw88-s9082c-v1-0@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Alex,

Thanks for the station test results. Three points about the series.

On December 6, 2026 11:35:42 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> rtlwifi/rtl8188eufw.bin firmware already shipped by linux-firmware with
> on-the-fly nibble swapping during download.

For RTL8189ES, Ping-Ke preferred a WHENCE link so rtw88 could request
the existing image under its own path. I think the same approach fits
here. Please add an rtw88 alias for rtlwifi/rtl8188eufw.bin in the
firmware repository before using it in fw_name and MODULE_FIRMWARE().

https://lore.kernel.org/all/d34cd45d652f4b88a02c4795b0e1aaf2@realtek.com/

[ ... ]

> - Only STA mode was tested; AP mode / beaconing has not been tested yet.

The new binding also exposes AP and IBSS. The reference programs
beacon control and resets the TSF when starting an AP. I think it
would be worth testing beaconing in both modes before the next
version, or exposing just station mode for now.

[ ... ]

> base-commit: f496c65cc2870f2342ff37736dd31d0748588c72

All eight patches apply to this base. Patch 2 fails in the beacon
enable hunk in mac80211.c on rtw-next at 38484734f73b, where the AP
channel switch changes touched the same block. Please rebase the
next version on rtw-next.

Best regards,
Luka Gejak
