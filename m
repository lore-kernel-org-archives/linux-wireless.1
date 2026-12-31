Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717223;
	b=iOACs/3iILWnAyyaITh/ObQI4V8Ha+MRl/iCy1gEB4LKmkTXCr2xrV7GE842LuNh1R4z
	 S20oVqF6aqd2z4HGosOy/0Q3Jm5aggXECPU06EIAivL2CcBDIuj1TsZtuViqXU7mp2r0C
	 kODZQEAEAJk4cpq1iSQ3+5FQw6L0wLUHOj+SvpjI/hjeiYPgcopUPUnl1a9qBOlLCU6KP
	 ISaMxGrC8fWnW4PKxvHIUvp1pNHhtQe4g1aCGuXKNhPTnoep0bMrJs+4a9bzCXEp18tRO
	 or+UeQIKTmSPQNImG3p1rua1nZfB27qH/6mM/ySwugKr053qrLWURj/akjZFQGnwU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717223;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=DNr9VerrbAtu7ELCQrpd2txRMqlEeK6hPNd2lTvAheY=;
	b=d5/pPkDFX6pW1iZTET9sz6QJzQVeVdxUQoLQJNvzOH4rAToQKsjWDiNyWd3sJSv0OtR0
	 D5TVvOracKMyJ0/KJLZhkxoZo+GtUv0sitbvWhhEpFcWC8VJxrwwGla7d63InI6JVDwqO
	 zPC6/PryK620OeSE/k5uNKbKR02glJK4M9mhePuwsjQBmnJvuh0qCZIq0F+FiOEPqmqe7
	 GfOllrPUAIeAFMC/nfgK50e0r7MBE9bbHI4Xfbt6YemVfaIiwoKM2kQNSCzo2I2Cpbh4x
	 S7Am31/PWYPHFCEZdiiC1k+x2JLJFdmtS5gG755JTpxuZyKktALU8ILQBlxssQgf7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJ0Lpwzn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE53606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJ0Lpwzn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7F51F000DA;
	Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717222;
	bh=DNr9VerrbAtu7ELCQrpd2txRMqlEeK6hPNd2lTvAheY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iJ0LpwzngvrgbfGkeq9i4jsqadZXujwxMJEKO/cQOVaKgWIoRybKsjdF/MDuRxVwP
	 MNzgf+cLosw5p1a/oI8DqEUlY2MYxXrplMcnL+bppT4p+lf6C6ncZ7Gfq5vmBATNfH
	 pEmNgoLy8T15o8uCWrNF1eYF0QPHYyA5CEATMBVSTgjX5xorJ59dftyj3a5LeaKh6W
	 wf9HCLZvH6JgZyfUJULbEHxgDZYbp2tCNVL2TRyvHNJFudWnKlTPhhQaUG0WRyiA/b
	 lQXnsvRlCZ9NBhbA5XFo/YZMj33vbn6UijL/i+HTOnfMYZ7OmAUdSSvkNV/HF/mU6P
	 ifFmDPC8HfKnw==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id E62865FA34;
	Thu, 31 Dec 2026 19:40:19 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 Aashish Sharma <aashish.sharma007.as@gmail.com>
In-Reply-To: <20261230061619.22539-1-wens@kernel.org>
References: <20261230061619.22539-1-wens@kernel.org>
Subject: Re: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India
 (IN)
Message-Id: <179871721992.548996.7017684977287346483.b4-ty@b4>
Date: Thu, 31 Dec 2026 19:40:19 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Wed, 30 Dec 2026 14:16:18 +0800, Chen-Yu Tsai wrote:
> Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
> and used together for a 160 MHz wide channel.

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
      https://git.kernel.org/wens/wireless-regdb/c/7b24c573837e

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

