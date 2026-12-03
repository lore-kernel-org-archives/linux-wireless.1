Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331838;
	b=5UYboCU8j5D1NNT9jJIdDQw0bIWYBpvsz/UFEdBCEz4TMlJTuo3rXWAWV1oN9IlB4MuD
	 6Zsp+b5NMcoongL2TVycDYlOi3PFQzXd+YMyyHvw8aHuUtQmEDUjcrHsIcatxSe7h1G2a
	 j86D6uny6fjMFEKt4ju+8on9lIrinQegNfCmq85WZXYwzfdHpMWFuHIRsrCKheeqvLjeF
	 Vvcp4oZ5ZdkjR+C5E7TSKqMxi0ZVGMuSlaG16Nqe/EGMKdaWxA98A29dK4G08MiK1sBma
	 59ntvqX3/zr4EV5p32PIgxDs9PxrrKOKG1nmti5mRKZRhSj3yJk7XcntNNM4qAs24dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331838;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z1+09+KAPQuUFsYkw5ftSzoLMMPTU2I6DUCFpjGiyY4=;
	b=zadNWG1DS+HkBwZCKZ1Q503LmnaKOw40LnbFVCjgBC01t9QUsYww+HsIPV5bXiF3moo2
	 Z7YugJ7AysOKcLgBMEK6hgJqtXg1J4jna16EtoF2uiPmXeGjI0QqeYbz8aa9Ao8V7CtXt
	 y4tBbWNfrsckoErOofwL7ndltKENizo+D+oiy3ADJM4/KT2ggltJ+Gq70W0Ydm529z26n
	 /vXOrLPkMhSQpNlso1P37BqO5XizBwJUSPBceVnm6oC5Em7k6ZW6rE1toQE7TnYb1ojgP
	 Yp+AH+llMz+x+pYK5ejojqLkip8CuVJwRxhWphFnJR8pNvH2sUDlbP/fZDbhmN6zkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BGkSnfWF;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D2D606A32D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 21:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BGkSnfWF
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z1+09+KAPQuUFsYkw5ftSzoLMMPTU2I6DUCFpjGiyY4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796331835; v=1; x=1796936635;
 b=BGkSnfWFX/zJYWUbtihnLmtxsLA953fPk3jD3O+boEsDVz4jy7olWPFiVpo7Hy5nRU9gqM3E
 oTabZ+OZK6mkxqUSqIDAFFotVtQMSuvBdQiGsqxAjXVnlfbo+iXFoMUHKHbU1Q4AosMUwyVij6/
 JIchMW0RbrsDl277kM7okd7E=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54811835e85bd6d6;
	Thu, 03 Dec 2026 21:03:55 +0000
X-Mizu-Trace-ID: 54811835e85bd6d6
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Robert Beckett <bob.beckett@collabora.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Po-Hao Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	matthew.leach@collabora.com,
	kernel@collabora.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave crypto to mac80211
Date: Thu,  3 Dec 2026 22:03:49 +0100
Message-ID: <179633181691.103641.4031921917735493662.rtw88-pn-guard-v1-3-reply@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com> <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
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

Hi Bob,

One question about sw_crypto.

On December 3, 2026 8:14:10 PM GMT+00:00, Robert Beckett
<bob.beckett@collabora.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
> index 9f080fac55ad..05c7e2df5a84 100644
> --- a/drivers/net/wireless/realtek/rtw88/main.c
> +++ b/drivers/net/wireless/realtek/rtw88/main.c
> @@ -34,14 +34,18 @@ EXPORT_SYMBOL(rtw_debug_mask);
> +module_param_named(sw_crypto, rtw_sw_crypto, bool, 0644);

If I turn this on during a download, a GTK rekey can move multicast
to software while the download still uses hardware crypto. Turning
it off again can leave keys in software, since ieee80211_key_replace()
skips the upload when the old key at that index was in software.

Could we make sw_crypto read only after load, like swcrypto in
iwlwifi and nohwcrypt in ath9k?

Best regards,
Luka Gejak
