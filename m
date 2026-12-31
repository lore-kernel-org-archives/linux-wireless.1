Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717223;
	b=XRUvipsNwEzSMdvRqR4SmF6J7rHwfIhQGc0F/uYP1zOG0AA5UfdENY8T6u+oXLwboKtP
	 JL1iM51mIheeVGXnoDUbR5c0Lm5B2Wz5rDRSpQb7OZ2cfFEntNGxfsWpwgvp+x1erdOp3
	 XEFf942pjGWwSk/xOrunl3V8/g5I8jYQTtZnJsWWLcMfZCzuaWp6PMpOvdj82JYRcB0/4
	 p44TBFQu7/0z1TOIv2XIm/dI7a35Bhbg+FXnt1ZIFevBtRBnErcM0v1c65RSJDXYcU937
	 EUcvDfEiL9k3X4NE4h/8KCcXaoefd3zKbMcA7nD9LlOViebUy4Meur+U+FrFH+KsHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717223;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=3A42IpuzyZMnDftqh10cQ+MT/i/rSY5MKXAiHUTdNMY=;
	b=FfLC8G/mfACR7aAFoZ0JKfBBsvruvJbAPkvzf4pIPMvJlUnlztVSktAJDc8ceVJxA95Y
	 xnilLP1/BEq5g5N9DaDD+CWj7ssh63luqbh94M1rK/E+72bz6xTQR8Jq8FJ/ZCbQOJvjt
	 onnTU4lVmUSLG4djdzMSc3NiQx9nWUTYcnhMZCwy4WX93pfR96+C6hxSbkSwLsWLO25J6
	 acMqE4gRf3CotBrxFyshcUHvhFWMdZKXnHo4F+xqseeZLLDfwl5lpj03l09MiPkAN7fBB
	 oevGgsnn+SfW94pmTEeCCdavHnrnaWDa+g1eH48/2CrzQPlake2Ugp27T94ahoDS3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lh/WjDC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE34606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lh/WjDC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D3E1F000DB;
	Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717222;
	bh=3A42IpuzyZMnDftqh10cQ+MT/i/rSY5MKXAiHUTdNMY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lh/WjDC/LfauBWYlZtpMFSXL1uhZq67UAd5ByJTzBLvOz4Z9v3OoNP+e1YETPradE
	 sY2xRi5Fg90AnvVljUTe1wFHfaEC7sLEFnbjMu1knkKsZXlZG25ylbmWKRCzXRiVAn
	 YG4mtGYRaZZI3sI0eVyQFoY5qAE/hkyJKniRt3onPKpu+juARAowUFO0iUPR5xyMd2
	 /QFyi+ihwr0+FJV/zmI58zAImvExNc2oXHa7uopFSqJ0LytSaFPagd2U12lbiNruwB
	 Vs6gaG2HxwwikWBce2XhfSbxqwe3JgHIdc/eZwMIAscGdSl5JRBr/6VnRsrBap1F+q
	 tnTZAXDwcU0zg==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 051BC5FF99;
	Thu, 31 Dec 2026 19:40:20 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 Mohammad Alhomoud <moalhomo@gmail.com>
In-Reply-To: <20261229071909.3793879-1-wens@kernel.org>
References: <20261229071909.3793879-1-wens@kernel.org>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
Message-Id: <179871722001.548996.14305950637176986931.b4-ty@b4>
Date: Thu, 31 Dec 2026 19:40:20 +0800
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

On Tue, 29 Dec 2026 15:19:08 +0800, Chen-Yu Tsai wrote:
> Mohammad reported that the country SA entry was missing a rule for the
> 5725-5875 MHz band.
> 
> Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> using old band ranges that line up with the channel boundaries, not the
> actual band boundaries commonly used in regulatory text. Also, some of
> the power limits are incorrect, and indoor restrictions are missing on
> the lower 5 GHz bands.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Update regulatory info for Saudi Arabia (SA)
      https://git.kernel.org/wens/wireless-regdb/c/e195d59da2d7

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

