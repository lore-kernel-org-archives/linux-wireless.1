Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907415;
	b=JyejzSrOTalbOAvCc8HCfCavhg7hjjdLIz8BsKQOrsyrjjQkbe75+gWeBKx+M0ohVtgO
	 vhPxJIPe0PfpaupzvkX17v07K9Uuu33hSO/GZZ/zEVA7FYe834KU1EiWG5sYxyDiblczS
	 H2n6y9jAZvgmJOeFfRP7EWg/KVB47wJvIAAFYRK9qxVoVCtilMic7jGTpRIvBzRarE1ue
	 1Es2i/aAPoULM4UokVGknWZtFzmeTUrxQcdbkNEQ4yda9T5AuvYmQIDV8upwgABi2nKXf
	 5MhiZimPHrLda2LEzPmPFq8kzRGRYyqemAbf9LpuXBhT6vDwpWrsuTDEQRKVz+5StJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rk/tyQMABSl5VuDnZ5LrtdM6JeprrOrOT5InfFk/jao=;
	b=FeJyNyMvEvhbB2z4atMyxLAfAd1uqn7WsIboLdgXSsxssWHNAouxLnTZB32loMp/7Lce
	 hy6Kzg9DLAqG4gxcIEtDsIdVxNe+1pdpR5+HqeG/5Jvo+7yh8T8C8rwaVKuTCtzrGrnRr
	 Kr4nfzzkDB3gXNS3964mWB6nCIVZYLPIpRSZvlcfgN5xBJr4avbQesb1JTctdinCwz7dL
	 niQwcJQ1GaMNsonkTvQ9DVHACNcf5m52btM+OemTMTkFcVfcOvLfmREJiwA0A8lO5hfuW
	 dWsGgUEfremx7iSM68nLWPIPUqTd3BjPQsywAB8bxfvhpyl64m3Kb+jweuux8lIO6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXz+zUDx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C6606A685;
	Sat,  2 Jan 2027 16:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXz+zUDx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AF51F000D4;
	Sat,  2 Jan 2027 16:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907414;
	bh=rk/tyQMABSl5VuDnZ5LrtdM6JeprrOrOT5InfFk/jao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXz+zUDx3u+sbTSHN5Nw32qEygN9AXpWbdhZ+O9y7uUSqTz4GXEq9UeWRr9Wpp5gm
	 8llLZA+rWjp6ckd3kMqwY4iPx5G6tG0ESJOp+f6RVlOUDeZ9fPoS0qkwYUeZJgSnRH
	 Z3tMgvanx1Z9PVugz2xGObrePTncwR4+ABatEGuxZh1zSDQCIMBwfmvMHolQKHWH43
	 6Mz5VFUVsMfSkc+tPrKjiDLO/YRx2ZZFOVSleCZja2uBYGuIble9PG+R/4TTc6hRRz
	 9k7idv8X8EolXE7w3+TJa2+56Bg1m486/qSjC1l1sbRLh+bq9hi7AKKBzpsA59qQuA
	 7zhkadytaz9Eg==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	pepe.schlehofer@gmail.com,
	pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: Please apply baad96aeac74 ("wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band") to 6.18.y, 7.3.y and 7.4.y
Date: Sat,  2 Jan 2027 11:29:55 -0500
Message-ID: <2027-01-01-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230182420.10020-1-paris.oss@icloud.com>
References: <20261230182420.10020-1-paris.oss@icloud.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 09:24:20PM +0300, Paris Sözbilir wrote:
> Please apply this mainline commit to 6.18.y, 7.3.y and 7.4.y:
>
>   baad96aeac74 ("wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band")

Queued for 7.4, 7.3 and 6.18, thanks.

-- 
Thanks,
Sasha
