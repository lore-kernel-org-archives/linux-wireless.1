Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599609;
	b=fb8j5koNF7jJ73C/ioGjfKhQXZqk3HOZ3Ccof30GeJgB4qmTkp6QOCrXuLre6bBt6DWH
	 3vwVqH8vc7Q/YJ7fXjZPWgRJ8Hpo8wdMAGVHRYisCa4vbSImdt70N1mb2VzM0fGJMJTBg
	 7UsuOUdS6Bt02YIMR6aWfQ6yB+jwWxs1YOt2HSVKaC4pf+yZXKxUM8StYwWbNsV2bcaAt
	 4iKEzUh7Uj2aNg4q/OO54cK0EtC/HWXD1MK/zfCMJiwtJwPL8SFZQINhAiCnL4W70iTv0
	 selpD0lxkR6CtVJo/CGqdhfT9J6al7R3+bHj+LpZbzGOUFHCXzvhuU2FmZ/JUrwpU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qfR8Q3ZDSXFliYsNvV6tX20m5p55Bh2TAtNVV9oU+4=;
	b=zWb9EYLe60wblfz89hjHyCMszVd723Olm7+dcEV+DXIbuAfgGmLuyO8HVhnDKQh+M4Ql
	 ZEj31roZT0qdsKNMR7J1pyN8dQDa2d3UsWb7s1iz5bIm7Wbj4i8G7Bnj/7z1wkLX3u3kt
	 FyY+6js3wvizCRJCRbGk2/r67H03z9EsxZ/eCXGTgdK9edRqnyorq5IxQscx0WPjAs484
	 5SaawPfVVpfuLwxSFTdJSaDgam/Qild7rhF7OXWGVouEYPTptOrIobhkKk/Ox6eqd2clW
	 6qsAU9LrxuJva763bJMBg/OgTdQulZRazfQSPxi0gzZv+WzFg1QI3QhDV5XwLRULqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mHETsThL;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364D6606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mHETsThL
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9qfR8Q3ZDSXFliYsNvV6tX20m5p55Bh2TAtNVV9oU+4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599607; v=1; x=1797204407;
 b=mHETsThL9LSQqEfjEEtWOLA2qe1ZybO3ayELuAC5UrFRG2+vioaL3r1TR1U6gk/A4xHf2XxW
 Oz5HzCKhETZ5Ze/Z9QBoyJrOf9qYRrBqlcBArLe4IsP6CsVhhVz5NO/Gvzc1bCAZa73mABa5PZS
 bJFI/9iMcJGOvRfJD5IamE/g=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8d98e70ae7ce7f5;
	Sun, 06 Dec 2026 23:26:47 +0000
X-Mizu-Trace-ID: a8d98e70ae7ce7f5
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 3/8] wifi: rtw88: add chip hooks for efuse, firmware download, TRX init, and H2C
Date: Mon,  7 Dec 2026 00:26:28 +0100
Message-ID: <179659958214.692530.9250364012611936189.rtw88-s9082c-v1-3@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23a69a-50481f10-3f3a-411b-b5b0-fd76320ecea2-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23a69a-50481f10-3f3a-411b-b5b0-fd76320ecea2-000000@email.amazonses.com>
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

One suggestion about the scope of this patch.

On December 6, 2026 11:35:57 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> Also match RTW_PWR_CUT_ALL_MSK explicitly in rtw_sub_pwr_seq_parser(),
> since cut_version >= 7 shifts cut_version_to_mask() past u8 and yields
> cut_mask == 0, which would otherwise skip all power-sequence commands.

I think the power sequence fix belongs in a separate patch. It changes
the shared parser even for chips that use none of the new callbacks.
The legacy firmware header bounds check can also stand on its own.
Splitting these out would leave this patch with just the new hooks.

Best regards,
Luka Gejak
