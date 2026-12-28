Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475355;
	b=yENU6tX8sByihDnEOkdHb5BY81htqMb9KEavUYWvIqK2AihMolnmfkBoXgNsssjibGKL
	 VhappFEqsXWEAo0Y6ZF0w6UaqtA7O6/tK65aONieEKGtt9YNnmOJ74oTceP8UmBA1k8f4
	 SqaPrUIQ+WweN08pPf9aYRH8WKvUrdbgfYbgXs84p5Q7XkxBTVuwIQa/5THIHQLfVs9pJ
	 TsWKI/fbXgiVS8zaQbatTHtY3+g5eKTjhOaspZVixwsAU6A60aXm+Vcnn5egZC87dp1bf
	 u+zTSyRVPtaJRzja3ODsiatH0+zBZwFitgljj+rq01H4QxW5eUzWdOn86xysT5m4KfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475355;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GB6gOcPZA+miBfLlRksYwzM6nJXsuSzsbZlN934HIXw=;
	b=28wYvGNj6deAzqnlKcKdhj2RufO15biSoKJHy4DUjywI/Xs9bpqNcy2qCq/aHVe6QRY2
	 7MzTZLs/rsh3RhAy3DWSXKYg1ybmxfHxT3iVrHXFrypwM4BdXlmUSA2PaAKZiz5CGuIcN
	 t+qHDCwab0H87K2S8X4wJDgqHxGfoK8/xPcwaG/Uwa9yDloSEbvt3KXrM6DQkHF5figEs
	 PnwclCaYq9Pyz5emuCkXUMkZdn28qM7ZTFYucTUKdIQ1w1W+l+u/BTItPrbc8bRd+XIxz
	 2k9bQ4jXJ+Zwfpt/rOpfAnQUiTkdL1b+hcPcBGT3zAHFxqHVyN5tO/D+xuYTORXEnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMp8nruJ;
	arc=none smtp.remote-ip=91.218.175.162
Received: from out-162.mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA5606A335
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 16:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CA5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMp8nruJ
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pXy9TS6i9Jo44e/8QkAUS3lkWv9ZaTU8NDBbzuKAL78=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798475351; v=1; x=1799080151;
 b=PMp8nruJ2vFdk9asupff4RHNWPIZi+06E8nwG+0YL9i+dhvbzWKYsxxlcErTvoRWr/ksuObp
 PbqyAGiSCg0n8+xVxPVUU1/quXAXEIgOFRqCfOfARnNFtOZjlGKKdXdzG5XQeYy9+hDqNkGeUKT
 Bo+80N7OBDG81C3R2d30ZM1E=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7767f93ac5c84ab8;
	Mon, 28 Dec 2026 16:29:11 +0000
X-Mizu-Trace-ID: 7767f93ac5c84ab8
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 17:29:09 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ping-Ke Shih <pkshih@realtek.com>,
 =?ISO-8859-1?Q?Josu=E9_Rivas?= <rivasjosue3242@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_wifi=3A_rtw89=3A_8852be=3A_RTL8852BE-V?=
 =?US-ASCII?Q?S_5_GHz_download_speed_drops_sharply?=
In-Reply-To: <0bde745153594729b455d192035e9f6e@realtek.com>
References: <CACzZ0QFPsm1Zh3jHBo8Fmt0XzH0c4zc4iuabRx91-1oYneyONQ@mail.gmail.com> <ef15a00f38ef4e51bc742faaaa8ffe8f@realtek.com> <CACzZ0QGL-Pr8Mj_JqACgLUexVCw4cms1ysJZz1L+sUypFYnhuw@mail.gmail.com> <6e04766e45714dbf884e6d8a9765fb94@realtek.com> <CACzZ0QGj1eP_rZGCbSNDrwMqMrOZvJTOFnh2EabrK+KBaGr-+A@mail.gmail.com> <0bde745153594729b455d192035e9f6e@realtek.com>
Message-ID: <E404E212-35B9-4944-8D83-3BE2864AAC84@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Ping-Ke, Josué,

On December 28, 2026 7:38:12 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>Josué Rivas <rivasjosue3242@gmail.com> wrote:
>> Hi Ping-Ke,
>> 
>> I tested both antennas.
>> 
>> Antenna B (0x2 0x2): much better.
>> First run: 200, 79, 97, 165, 149 and 108 Mbps.
>> Second run, later: 199, 199.8, 200.9, 199.9 and 195.9 Mbps.
>> 
>> The second run matches the speed I expect.
>> 
>> Antenna A (0x1 0x1): the laptop often cannot connect, and when it
>> does, it disconnects after a short time.
>> 
>> Is there a proper way to make antenna B the default for this hardware?
>
>The mechanism is determined by hardware setting programmed in efuse, so
>it just operates like that.
>
>I asked LLM's help to add a rule to set antenna, but I didn't test it
>please try it yourself. If it doesn't work, you can try LLM yourself. 
>
>sudo tee /etc/udev/rules.d/99-wlan0-antenna.rules <<'EOF'
>ACTION=="add", SUBSYSTEM=="net", KERNEL=="wlan0", RUN+="/usr/sbin/iw dev
>%k set antenna 0x2 0x2"
>EOF
>
>Ping-Ke
>

Let me chime in, since I have the same chip inside my laptop and had a
same problem. This seems to be solved by Bitterblue's patch [1]. So can you
try the latest kernel or at least 7.4 release with the latest firmware
revision?

[1]:https://lore.kernel.org/linux-wireless/c6f85442-dd1e-4971-943a-31bfb54eb0ed@gmail.com/

Best regards,
Luka Gejak
