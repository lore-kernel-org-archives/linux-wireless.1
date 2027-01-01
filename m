Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.146.49.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815436;
	b=b6vgDXO2KpGPndmF316HloK9RcrZXvduUs4QdKLK18h3Flu3nXTXx5cIW+YqzHJ1l4/D
	 O7KWUg2uWErqq6LPkHNKxqIkoP6dXn+yl8Kok0XFGSD3ONxrltCkdVgGBGhSAZGWWkfpy
	 ioE45V2OsBP6Nnfu58dAVUDHg4ftno2LPqjoAmw9eLUFiwsWBYE3mxyQVYFun6WP9U0IM
	 t2dYq3nFy4PacO8gNeeMqvRVn1axPYmaiu9PCtsHuPQV1i5ssPYxWXSjB0qmAU95clh1E
	 RKWRQS5kW8VA2q4Wh7lc/A99FAfE01HFQP7RCDF6KxOCr2ilYxEe+2YFCWaovzQWarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815436;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=kTtQgB4h5RZ3De7+mNsh2I4U/pnmRjnmWv080KJ+Zy4=;
	b=yMZvj1bp37mAsKbw3Nn5tuSRKnZkY19vycXOUBq2u5CdliCp7Jku3rI1HMLM9hdNIX/o
	 MhclQx2j4PS7PFA1fG6DfDnC5waJRWOAgNILMdgVF7XqUaoLtBps8wozCiK9+JBNbqVhd
	 9/6LdJJ7AF9gZl9KPjbaos4sklTExmv7qcYVKkGcFq55byhucd+eRWhnSSX9Rj7qmZpy4
	 rQcKfY//SEFORJhz3Mqz3MPqg9lk0SPuXt9Ga6/JyyuVK7U1K2+Dr4uKgn1EKAaqrDTtg
	 dJ8bzvaSwP1QBKqcjnQocdvcci9iCS5wwoF74IlCu/X94ddlGb2Le6hoMTHkLUT0+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blue-wave.net;
	spf=pass smtp.mailfrom=blue-wave.net;
	dkim=pass header.d=blue-wave.net header.i=@blue-wave.net header.a=rsa-sha256 header.s=default header.b=jrYoGc2d;
	arc=none smtp.remote-ip=194.146.49.187
Received: from mailgate2.quickhost.uk (mailgate2.quickhost.uk [194.146.49.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EEB606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=blue-wave.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blue-wave.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blue-wave.net header.i=@blue-wave.net header.a=rsa-sha256 header.s=default header.b=jrYoGc2d
Received: from mailgate2.quickhost.uk (localhost.localdomain [127.0.0.1])
	by mailgate2.quickhost.uk (QuickMail) with ESMTP id D5A7E2410ED
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:57:05 +0000 (GMT)
Received: from cpanel98.myserverhost.uk (cpanel98.myserverhost.uk [80.64.217.98])
	by mailgate2.quickhost.uk (QuickMail) with ESMTPS
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:57:05 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=blue-wave.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=kTtQgB4h5RZ3De7+mNsh2I4U/pnmRjnmWv080KJ+Zy4=; b=jrYoGc2dnOO3
	OG4caIaA/xNwmyqA/kVORpH85hgXI+aVa7Qlz5xO82jlSzBUFnJbmtGQdMypi5hEqaMYwxa+BQIRx
	96FLM6NlJ+ezhluyJL1A6mCsyGyNMXgeLz7hnycTBWkgNHNk0xNdPFLrZMXc1axMLCr7KnHUQMgQY
	jVzeebZ0vWpOrqw/H28powcW8EOujwi6sm00xSoUFSHNhCO6HXCFoDSsL5SpqyMqMaZn4liizuhZz
	gALA1cwfRyUPsFCGEbWw7vXJwV1KpHBDDCYGFwNDq0Nk2cBE7J8A5CobIZMKklY7a+8zUPQrk5Dug
	us8xcr9JHEGieFqE21DfEQ==;
Received: from [150.228.39.83] (port=7651 helo=lx-15.lan)
	by cpanel98.myserverhost.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rob@blue-wave.net>)
	id 1xje42-000000078Pv-1hvI;
	Fri, 01 Jan 2027 14:57:04 +0000
From: Rob White <rob@blue-wave.net>
To: lucid_duck@justthetip.ca
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com,
	shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	albecken@mtu.edu,
	martin@rfdeck.de,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76] wifi: mt76: connac: set a retry limit so injected rates are used
Date: Fri,  1 Jan 2027 14:56:04 +0000
Message-ID: <20270101145604.152107-1-rob@blue-wave.net>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231204638.29502-1-lucid_duck@justthetip.ca>
References: <20261231204638.29502-1-lucid_duck@justthetip.ca>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cpanel98.myserverhost.uk
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - blue-wave.net
X-Get-Message-Sender-Via: cpanel98.myserverhost.uk: authenticated_id: rob@blue-wave.net
X-Authenticated-Sender: cpanel98.myserverhost.uk: rob@blue-wave.net
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Hi Devin,

Thanks for this. I've tested it on mt7915 (MT7981, GL-MT3000) running
OpenWrt snapshot with kernel 6.18 and mt76 8ff5a5a1 plus my connac fix,
injecting from one 802.11s mesh node and capturing on another.

With your patch, injected legacy frames went out at the requested rate
at every rate from 1 to 54 Mbit/s. Before it, the legacy rates I tried
(6, 12, 24 and 54 Mbit/s) all went out at 1 Mbit/s. HT MCS 7, HT MCS 15
at 40 MHz and VHT MCS 8 were still honoured. Injected unicast data
frames also went out at the requested rate, legacy, HT and VHT.

Normal mesh multicast still goes at the basic rate, and the mesh stayed
up with no change in airtime accounting.

Tested-by: Rob White <rob@blue-wave.net> # mt7915

Rob

