Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217786;
	b=cGrGIaiNfLHA+KvzKxG14A2IY7clNQHQsPF5GMRAaUGPhiT0Unx3wluJhkp3qNNcO/5X
	 GnEvEfvcbDpYogdW2mDqrCHg2tZWLLHGCmJvwWfuYqUz+lc9p9iYriGbmYze6x6lzqXqb
	 Et0dgDVBAFWCtiblWzvF0BD9775dLKGpbUKiCXeXww6t0O2DU3dcg9AsYEj8LDLC/3GgX
	 qQSdTTm4FfH671ruoV2R+gVrG6SQYLDuGSpjdTbB+5s+QJOnNot8fAL5CvkvWC33x2niR
	 lvZuWih5aF0PJ9in1PvfxBAZh181PF8nUX39jgyz9M0ocv9LeduU8E+EctGcfHSp/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
	b=2oZKw4CNsfZHBEHYERHSu7qoOgCHjCrXVHBop4NbR7nQa50bEpLmNc1920POyQaVQGwJ
	 VF16tD9yg5vJt4BHiHoztmRb9TxJ2/1YKBHZ4MKBQsoOv8mfIwYuvMG2CyFUFUBArVCqk
	 SFhkr2SHIzIMS8Ea2gwaWrLWYf489q1XIzj1m8kcSzFtU+VM87LoJR4OfKf4TsYEMvuH8
	 TzScyG+avMKr0HtQng/iBPaN/521gs7GWocS6Wq76lhkKxQ3YWuxmsvOosr1lSNPHO4iT
	 qOl9GKg4b4GRwwsVGBxGk0Oy7WLssrLrDyJSZKzVNmUYz2+mcl+YkKkbFju+GoXAzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF737606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF737606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so89349345e9.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 05:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796217784; x=1796822584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=kOjXxovwWbCanvTydbwsdTvo02v2urlt94p1wslx8Ie2ZjUGIarTESMOmYKE0xTni7
         R8xkF+k3AlHHDVE1Q7RCUa8av0/XPCZmJu+3ddMO428R5Egkbb+7lPxVzcBNoEoBb33p
         TwJXBDbTVSM5PitPlppLhyulFvb+PseW2bOfPDw+YcWFaWjq8F4bK7XlPSQR/M/VGAer
         c6iUTbA0bb98NtxHeh29r/y/elcAoDF4AwtIB4qh2UyZI/HCaNqeNixzBl2ureV9VntL
         IUsTVYda94zSddN/KNoAsFQ4w7mw3yGsUHZNOMZ9R8VEZcacRL1yqdQq+7R2GT+zKbOx
         T0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217784; x=1796822584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=nyx/ghphsB65wHlO3N1ozQlSE8BNrBHI2VWprDnNutE8uqwDwKyxmTNNyhJWqvAIJu
         8CtkiJzZ4R3Bq6D9XwINpx19M5HlWYWP5+SXrBHAKfkkxBLhgU+iM+cijvI7wac018io
         ZOMlvNxytK/1P1O/lRwH9GuqGkb5t1zLDaq6BAxMPNZLazPaQsL4U4aAdx8DLALcgLJq
         dzxrZURoI5HGn3+5KXEx2oP0STp1geiQjF3Kx1v8noifi34uixdXd4bMXkuVimqznH5Y
         E0Vn3zux8mdWcpcaJ1ZUiF0GWBMFAC/ZCIzmxgdk4/RTgWJswAJNEk/5dPiDrBrIZGLv
         H5nw==
X-Gm-Message-State: APuU4Z9eO4MaCrwXeIfnZeF7yVsN76KJFwJpdTY6Ck7pA+PuIE/soO5N
	VQiItsvDA9PcvO63ft7tTwvFiTvQbRMW1fsA+jom0QznUldq18fjOefmqRT9LLyyIRM=
X-Gm-Gg: AZFdTZdXAFWciosePnay37p2jYrkibakUceT+OjSjA+bZWL9MJqJBNbypYGKuIUgCYM
	QeCLgI+VaeI7jU6Kt76tHaLXWJpF3dpc9we0JFw1EvMZgRmxss8fRSmHLA2bbGDm15gtzmmcwLy
	pu7OlrpskVQzYow9bjBiSP3l6O0Jqb2CZ7l6Yckp0IwTm6fqDF932uUbWz0tX3fM9sh9mfl8Kiz
	pl1y5fJbiWU6csPUdlyRbmRWFY91wxx7C608dWUN8mfywc+wkgOMHZ2a8lFvUNnYNqYL3LL5WcI
	JlJtwRV8Cz7nJUfJtR2ofz1Ge41MUpP8X6D6Cg5+WwdhjjFvngf5NfbpCEGAWJZ+vk2tKBcErMH
	qN2PVpkL/QKG1uhQzVJcz/81XGm8fII1jkYkInSRqY6e9Z02hIli3h7uIAA+ZhUeGd/gSkOvkyc
	s95g5etBVC7yMCxazxcHr8ON08CqE+alx8zyAShsjv0TPHuq7B0jFtczPwmNFSetN1PlM+/txf+
	5fO4Gx6YzWwcerzf/dVD8f7JWfxJYaUPQ/t7qJS3OaMpeZ14RkR5dKEBgSrFyLMylNQ+CxnyrLQ
	+neQjjZOJbB7c8AKIzS4YvHwfYIMEoWWa+EbcOxPvR/QIIVWPOHgjUhKFg9PcIZh5HLPQxuMoIv
	60IAh3vxwXxk/gPPTp8VlVh4vTdoR3FYDRElbvLX55rjWoLMpY9iVzJm5wF+UZ5Mp3kUcE/2lsZ
	1e/bZ0pd0VWffnlKa3XgrTYrCk+YA5hnz06EP7JqM+O0r/PIKq2CDTvGZa9sCuj4rwHA==
X-Received: by 2002:a05:600c:b8a:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bb88817772mr822192975e9.23.1796217783947;
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-147a-4cdd-576f-e487.ip6.access.telenet.be. [2a02:1810:b422:d400:147a:4cdd:576f:e487])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1145999725e9.14.2026.12.02.05.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed, 02 Dec 2026 14:22:55 +0100
Message-ID: <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202123225.45487-1-pmazzini@gmail.com>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
	<20261202123225.45487-1-pmazzini@gmail.com>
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

On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> The vendor firmware is what existing XR819 boards ship. My series
> "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> from Nov 2 runs it in station mode. Now that the open firmware has its
> own file names, could cw1200 also support the vendor firmware?

Hi Pablo,

As far as I know the vendor firmware isn't redistributable (at least
it's not in linux-firmware), and I'm not sure what the linux-wireless
policy is on adding driver workarounds for it — maybe the maintainers
can weigh in on that.

For what it's worth, the open firmware detects the host WSM dialect
from CONFIGURATION_REQ and works with both the upstream cw1200 and
the XR819 vendor firmware WSM dialects, so once it's in
linux-firmware it shouldn't need vendor-specific quirks in cw1200.

With the separate *_open.bin filenames in v3, nothing here gets in
the way of adding a fallback to the vendor firmware as a follow-up
patch on top if the maintainers are fine with carrying those quirks.

Thanks,
Arthur
