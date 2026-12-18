Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583036;
	b=rqD5ixNBlHWZt9UX01JfJ6xQ3NxrlMPCNmHStx1va+2miw2MJLuF85SuefxlCRi8UUOw
	 +fNZoQpZY41SAn95Xlq2CWEDUGhiJtOibgiV0wzMFAcL4b70xh2kYX+2CvHZx59fYDaiP
	 fb0UKACk/PNyEnzO3Pikwqw2Vwf8i6rQi6hyzM6YMqADML/sC+846wDovtyJTDvWpsKAc
	 SCuojGGbWRhYQqOgBxJxTeDkBkld4zJconNrZx6ZjzSnOuwG5ohVIE/ZPTPkJ481V4Qav
	 PmbIgUZ1P74WbdEyG7IPgGwvGly3v3zgQSDOgGcTtUfyCvfnOqivzuP17hp0nLKhXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583036;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=xVOPfCQsQp/1H3F4nAqtHa3A0rGaKcxmbnQ+ku1tOP0=;
	b=Xd2e4OZo/FKQXYwQOwn5cOdBnWpIGOH/M5jPviWQKT5nzSvByBtxZq5LzWS1WTfwfEzq
	 0wUfFEHwYf8Ewq7pVAV6R/7zq09csXyReAIpM4tuIgxPz1WxSSqr3pgCDoxgTJy8MPSD6
	 xCeHUNitIKjb9nl2GAQQRNaGBrlhLUGiUuPEEqeJY9PUgNXstMXXXf8OLXsT5sfbY/NpR
	 3Y/mAKrzknSrxuFFIIZSrIN3J8sG4xWn/cKbolmOZIkfHIr2Sb/VNr9RcpTiYz9bPMlI+
	 GRIJQMw1l7ozkRdIlX+Cgoywm13hkhPse5LRjHkD+NN8BsoRSjY39sobMbPg/lfF5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwUmRaQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E12606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwUmRaQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEAAD1F000D9;
	Fri, 18 Dec 2026 08:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583036;
	bh=xVOPfCQsQp/1H3F4nAqtHa3A0rGaKcxmbnQ+ku1tOP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HwUmRaQTJI7QEgYXwhV+/H+pR3M0g8ROt6/kzF2CQ2gk7JBmvvrRwlcIGm3sHV01X
	 Q/oj8c5S+anKu89xApUyisnjcCDsKgBtBcZYhZ7LCIn37PODEnKmGiDdGQe1495vRE
	 wFATjDYaFNQ1jpFawZ6wvZG8FeX1iYbOiMAZPhNe72lVGzSh+TdMeO8e0dxWrMYJlL
	 FgKwk0M9rjAkwFbl0EfgjBKdPw1QbxElclwO/FoLO7UQB5BYiZeJV2/0msgdILZaXF
	 l41WQINIjEpZz0VSnI7c0sk7rv0mqdRlDqD20pyjZ3IKntmfOAY0TmS8IOSIJ+fKQ5
	 TDGiQMn+vVDjw==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 5487A5F974;
	Fri, 18 Dec 2026 16:37:13 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: linux-wireless@vger.kernel.org, Valeriy Kosikhin <vkosikhin@gmail.com>
Cc: wireless-regdb@lists.infradead.org
In-Reply-To: <20261214112321.81871-1-vkosikhin@gmail.com>
References: <20261214112321.81871-1-vkosikhin@gmail.com>
Subject: Re: [PATCH] wireless-regdb: Update sources for Russia (RU)
Message-Id: <179758303331.3281061.7269062687893799701.b4-ty@b4>
Date: Fri, 18 Dec 2026 16:37:13 +0800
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
X-Mailer: b4 0.15.2

On Mon, 14 Dec 2026 14:23:20 +0300, Valeriy Kosikhin wrote:
> The source currently cited for Russia is not enough to establish the
> regulatory rules. Two additional documents must be taken into account.
> Also, the URL is not a primary source from a government-maintained
> website.
> 
> Provide up-to-date primary sources as original documents along with
> their subsequent amendments. See the linked lore thread for source
> analysis and discussion. Amendments irrelevant to 802.11 are omitted
> from the list.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Update sources for Russia (RU)
      https://git.kernel.org/wens/wireless-regdb/c/da89bb8dac61

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

