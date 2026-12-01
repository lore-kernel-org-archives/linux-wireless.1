Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104974;
	b=LpYSfRWQGKczMSNbW1Wl98WI7OjcRUk6ooIY/QiqTuzT14IXUUscmdYwuhrxQiIBwOWt
	 D1Sp2HEHPrhMgCp3/WTdacPpKnZOjAScUuiqIdHLMFKg+NiazX9aW5O4624N2zFo0eiDI
	 mFlACgy9Ttc2d45qO/1WYBI902Ocqp7rc20rcwFHu9goXGTfTv4Nc8QqH1DzxNSh9A9Ra
	 vR7ZceH9G5/Z/nWVUCPHFH2FMCGJuVaqmFUCUr0x4+hhbEoaq0LOVfOHIhYepEUKZECdo
	 NIRvj1/hd+wQNvrzn8sgL7va8EiuyMWPXoufeiLRSA9XI3T5/9g7I76PLjA96Pq8Omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104974;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGm4B050ugHhDsDT47b0Qjn8UWUCitQcGytdYP/wPyw=;
	b=zGVYm+/IpXkb/qpTHSgxajm9db/27tyddf1zqjxY64MNyG1e8kcpIjNefTJTIYYYz3fc
	 WTC87SBvPhi5rmbth2DtUfWiNkLi+mx/cbUBvv+wtkJrirH1oAMAy6ey3R2hgUVD8uG8E
	 BEKOwqcLtyAv//swATLMDSn5fj5QSaizYZpUBBPVWNfgOVguj3lvtIH/K+bKZvvUY1BIE
	 afdZYk0SDcZ/A/eg1+TN9iLMduJIo14wqwPOB5gk4YXfGOuKpFDbv5yIuDt/AoOTpujqn
	 GWM+bD60vnOVvOPEaoDoSPQw7NuxQdnoN8mJGTgyZHWcJtGvoyg0qisd5HFIL+LX4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QHzLFozm;
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E854606A33A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E854606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QHzLFozm
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RJpTtvDFc3ZRuaQpFaJCI3zy7rhbrJ59ptQcVLI0T9E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796104971; v=1; x=1796709771;
 b=QHzLFozmXheEd6LXLKrsfTlnl+GKR7r8H75+fO2fMlHp1v8bq2y9nbFYDEL5JVKy/ZUqpSKi
 bv5XEQSID+99BSeyLmbeb9G9Mwa4odZ+Km8o9R+YuPJaS8bGtzxiiryepzFOBq1Frly/GO2GHYF
 PWqGkkotLnkaarEkF7B3qCAE=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 64700b6510cfe4bd;
	Tue, 01 Dec 2026 06:02:51 +0000
X-Mizu-Trace-ID: 64700b6510cfe4bd
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Date: Tue,  1 Dec 2026 07:02:49 +0100
Message-ID: <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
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

Hi Ahmet,

Thanks for the update. One comment below.

On November 30, 2026 11:35:58 PM GMT+03:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> -			rtw_tx_report_tx_status(rtwdev, cur, st == 0);
> +			rtw_tx_report_tx_status(rtwdev, cur, st == 0,
> +						st == 0 || retry_over);

Martin's receiver saw no one stream MCS8 frames at 80 MHz with the
retry limit set to zero, even though CCX reported retry over each
time. With retries enabled the receiver saw most first attempts.
https://lore.kernel.org/r/524b527f0ee4499a8819e0f63849eebe@realtek.com/

As far as I can see, this reports a NO_ACK frame as sent on retry over,
and NO_ACK also sets the retry limit to zero. Do we know whether that
status guarantees that the data frame went out? The receiver result
could also mean the frames went out and it couldn't decode them.

Best regards,
Luka Gejak
