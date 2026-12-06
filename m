Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551478;
	b=bHaXV02EVl6+T91Zt0nX6F6gOMoXv7Xcn7y5PP+ka9UBFWKuab23v8WS2R7mZdZHoBIP
	 RzYOPE/tprhUbCOgCJ4ObS0sl+/iWx+K5V2+3m9uWvcHjYTnWepzn4tiSX6kwa/7jg9Q4
	 7TZ5c6f82/0JPa67GiPbibQiva6dJskvLlWhIxlbhHP6mbBNlmVQ87TqEbX/JcSQTusn5
	 8gZGOuv5qFS2gzPzSBbvVP++I4rZ5g/vn82/WYJH3UXr0aFcCnjMaQkDaGMPLKRW7/+So
	 G8a5Q95Rj2wlB97kkQDkOqXNdZClVdniMmxn7PRoOKI6zOllYFCDqe49KN1zD4dxDow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551478;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iWD/iwU2SHYPygj7AvIN7dWPzHsLJl/JeFMg2M4ULHY=;
	b=ilFHWrIUGH3zDW7FzINnIZ75cIdtToT6iE0xDA8Ua3MUqDlhmXj4A5GkDwP/Jdrt9hJO
	 IHvHLyc6r3teNl3WUe4pUJ47Csle99Bjkuk1m++QyEJgfkIdoQx9zVTFXJWmgPiJ7lBS4
	 F+ayVphbPOrHoyG2v49C+TcoIP8ag9o3n+43UUoT/RM7IhXnzxuKKLd7TCrOsOCmvDg5v
	 tPWGx/o/iIjsnYFA6URYYo+x6H/4icCcpA21XCh2QVkcNbvarU89RFYS1DDAUS3yBJfEF
	 h209hZ94SHW8ME1SGxVpoLQ2Gmy0r5qXkOsLTNCMTJBMnbzJl2vubF2c/q5+syMFVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oy6wYrVp;
	arc=none smtp.remote-ip=95.215.58.101
Received: from mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B43B606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 10:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B43B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oy6wYrVp
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3XEnHauaeVC/HSpdKQ++wZP90tqFkASQmp9nHvDvncU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796551475; v=1; x=1797156275;
 b=Oy6wYrVpTwgeAwgSVVcHF7hyo3LzlqSP2Fsp3t7TvhKnYjPPQSF82FbftQ9/s4DUUWZFp32U
 aHIZiGrDRJdnHWC59C/gfegf/t0VaM0pYTzX9l2vK6Zsdd8LFitSOBhBBqEZQN1Mq5DGU42IgqU
 +W1W6LtQKx0w1CSRFv3vF1t8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e4871e3c03d42ea6;
	Sun, 06 Dec 2026 10:04:35 +0000
X-Mizu-Trace-ID: e4871e3c03d42ea6
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>,
	Augusto Carneiro <gutoohk@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Sun,  6 Dec 2026 11:04:30 +0100
Message-ID: <179655146360.146859.3058429763273768275@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2d97d45420c745268ecf7cfa9e5134f0@realtek.com>
References: <20261204233611.3062683-1-gutoohk@gmail.com> <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev> <2d97d45420c745268ecf7cfa9e5134f0@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Ping-Ke,

On December 6, 2026 2:36:34 AM GMT+00:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:

> I don't lean to list SKU or not, but the same product with different SKU
> might be existing the same problem. For normal users, I guess they don't
> have data to know about this.

I agree a SKU match could miss other affected machines. The product
name appears on 881C [1] as well as on 881B, where Fedora has a report
of a deep LPS exit timeout [2].

Augusto, could you check the board name on your laptop?

	cat /sys/class/dmi/id/board_name

If yours is also 881B, I think we can add DMI_BOARD_NAME to the product
match and cover other SKUs using that board.

[1] https://browser.geekbench.com/v6/cpu/2934971
[2] https://retrace.fedoraproject.org/faf/reports/1296215/

Best regards,
Luka Gejak
