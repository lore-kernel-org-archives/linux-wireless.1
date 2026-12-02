Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201771;
	b=yH/bjkm7fv2MKUoeJQtLMKrHwPD6A78AoVojkle34tYAOT5pqsFH3Z0vki84xmcCTWNM
	 bKOBzr2Yh2qzJmByJmIEsZTg3AjJn3ww5p2sox5Tgom0PcbhthpdR9KkSRJQrh2lXY+oR
	 UWHrSxsW83/IG9LVekJ9mhd3ZUm5VpTzCSjrtCCP/WfH93qwLZy/azln1HxQlaTGzqulF
	 MOUQkgqFqof0lIPAr5QDr+Yt6eybecD1VByMTwieO2hCV+UUHJ7JlHkXFD/p25sGTbULV
	 alKZeWsOvRP2fmw/VHDmgiq1+xEevi5dsU0iVKy21L8taez/EIM0Wvnww5is5BpAGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201771;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=La9r2i1iDQ2RXltrMRM5BeWjumxj67dM56TrQi33P4A=;
	b=im8mufOWkjjZu99laB74mWR04V7QqKORlZRieYAgU3dtAox9rfqO97bkVva+eBQzJX2t
	 N0R34sL2oHtqwH69ngFp8ncKhupqZklnP7Q+l3EOA+CiydQc20Ls9RLrtAHuaH2nVBUri
	 oVQBB3efDHlLD63wpLpN2yn0JTkxlLzgc/gFWT20qpETXk30wzLfuzwTHFqoiBk+kXr/k
	 bJFNxn1QD4nKj7j8DTVz0VHTT5n1KoRyh+UF4TVhNIsQ0uhJD2ggZ+t9pkjX3jH/epE+z
	 tAXfZGAw/am2m8g57FSq3mFBozANMOoSd+pvSmWg7wVc4f0cJUmH7oHcSHxZqqE5xVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmJVP3yl;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F09606A33A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F09606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmJVP3yl
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fuXtK8/kMeBNiIO/VEFXOct3SgkoQg1d+e2eMIuYBPI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201769; v=1; x=1796806569;
 b=vmJVP3yliLjR47seqCqINoGtQgARnYCnEenwJWhK/DzG3NAjSWfRiYlNaQAdgMj+mNkOxCOR
 BbK3EY33zittrb0rK4w/oXmUKnor/dZ6bzpFBs+2BgqWyB3nze+yKH/7pnLJNv/WD4Xn2rmIPox
 J3dnCg5lc5nIhu4NDPTw8oIs=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d95756be9763e729;
	Wed, 02 Dec 2026 08:56:09 +0000
X-Mizu-Trace-ID: d95756be9763e729
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 2/4] wifi: rtw88: add RTL8189E and S9082C register tables
Date: Wed,  2 Dec 2026 09:56:05 +0100
Message-ID: <179620176108.66578.15387173343253225096.rtw88-rfc-followup-2@linux.dev>
In-Reply-To: <010001a233726efd-88d2966e-2ffa-4474-818c-4d39a1535fcd-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a233726efd-88d2966e-2ffa-4474-818c-4d39a1535fcd-000000@email.amazonses.com>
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

Two small formatting comments on the new files.

On December 1, 2026 9:11:07 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
> + */

This fits on one line with the closing marker. I'd use the same
format across the new files.

[ ... ]

> +static const u32 rtw8189e_mac[] = {
> +0x026, 0x00000041,
> +		0x027, 0x00000035,

The first row starts in column one in each of the MAC, AGC, BB and
RF A tables. Please indent each row to match the others at the same
level.

Best regards,
Luka Gejak
