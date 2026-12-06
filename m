Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577149;
	b=dEF1LC33dNBbDcEusjBpWKfRr3WYpWoe+vLgVQIFYXVXaOUmnGdl+IO2Vy/4W3qZccoZ
	 MRZwI9BY/df88D/UyqBlkQ3lPqbkrVFQ4dVMOsyC2uAfGOdIB5O0rGi00qUK45k73jdIE
	 EKGoT+riWWw1W6ym2pztAaXnwM2f0RPIRsHA8kvvesI622kTAELC21alqTtTbzRo1tWxH
	 vru+4vPjL1edY8TpB4tFid/iqn3EkmgAf0S7NyA2yTVfDeF30Y+O75aLiDgg3bJFLpXVV
	 oLx/tfJiZ+ss/eRzNIZObbFoEYZIwdFZNuay37ttZ1qIEVVq1CCcpYfExr7RqO/tfTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577149;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a9JHBakU3oCH7/Y+seQAsXzKPEZklkIHCOH4OmB3xvY=;
	b=z6T0tdwHR+L8I6gfFkB+O/mKDe7bHCMmZtHFaQqT3+K0tnSNRMikQbOxMmBwETIXv9OH
	 OpgcnzRUPRh6SaASLn8ImApntehTzWTr35qEdAhDlGobhfTg1QiTVaP8RXLaqhrKn/OFL
	 6XgRy68AwgfroPazOz2ZoNyci/REACVMUhRATRvlJVEwctab1mzjVhKI4v419piVdguuS
	 RYI6aJqAeJLJABUdS/7aRJR1xuOz0nulEgo/8+OeRyZI3NSkYSJFbopdX67k4+iP5zAUQ
	 IlQE+H2FtL/zMeQFfznMW9yliwvZhpHIR7M0TFJjcdrEEgFBMoKzvhyo6Tc0kyTiXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=eLwL24y2;
	arc=none smtp.remote-ip=91.218.175.242
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E08606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 17:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=eLwL24y2
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=a9JHBakU3oCH7/Y+seQAsXzKPEZklkIHCOH4OmB3xvY=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796577146; v=1; x=1797181946;
 b=eLwL24y2a+GeoKbptcG9gWGUW1SjhRsqczMYEqLyAShl17+KG9Qf9ZtAgYmg7ewpkKi83twl
 GgjTNDdBRL+g8HKrJmrSUNZuaJcVkD6U6LYLm5mhTAHEoet558qdgBJmuH2VUqjCSnbtvduyhnl
 vbfU8f6xrla1igy64+ZYseDlUX50oO9/8o1FptUkZcyzM8dZSH8dzhQFNYA+OX5DhRll/20Zadq
 DHnZtGVlcXTGHNaTz4r1c5OQL9X90jEaiiVPKGoKxCPRaOAzBXpKp/IiNvAmYIM63U9RnfU2MV3
 GUAXB5/AnNlxNurWxZZxXcGgBve7pQGgxJpIHPdyE9QTw==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3634959103f43a75;
	Sun, 06 Dec 2026 17:12:26 +0000
X-Mizu-Trace-ID: 3634959103f43a75
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Sun,  6 Dec 2026 10:12:08 -0700
Message-ID: <20261206171208.56613-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca> <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4> <20261204235906.40978-1-lucid_duck@justthetip.ca> <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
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

On Sun, 6 Dec 2026 16:34:38 +0800, Zhi-Jun You wrote:
>> For init there is one candidate. On a Netgear A9000 the capability
>
> Which one are you referring to?
> mt792x_get_offload_capability or mt7925_mcu_get_nic_capability?

mt7925_mcu_get_nic_capability, the reply the firmware sends at start-up.

The other one reads a feature byte from the firmware file, and that
byte is 0x80 in all four versions, so it doesn't tell them apart.

Thanks,
Devin
