Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550512;
	b=ZzHaWAQKMpx0fdlO7w805+dfFJEtG9BtEKH2JhQ/QZcq0PbFtj+t37ztYmYE8pq8TOHn
	 nkVD2AnOT1DQynUavMk4F5//Qf0OWSHwjHmTwGYRuI9YJFEAM8DHf59hy31CWQudC3ngS
	 aBEOkfFEwLGiYDlaNfswpuI3w+s3ZsDhKRzNEzvYMARmRaJc2b4zcc9mX3oepKWTdPCjH
	 DcI8GlcgDrA+6KSfFcShwEnNfk6HvxnKVjD9ddWwSnWKMXpYvl9jlmEfptxrOV6SrfJ7R
	 DZKceVUF9nDkvjsaqZ1zXmFMzV9tJPN+vjW77797PewmWmYz0S1Je+tP2hsjdDd7qBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550512;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AF4TzNtu324zV1C97/XDJ09bS0fc4ms/gQaz5HDIwq4=;
	b=lA9weDDj1BO9wu5bk8Ca+hpPzVfs76dG3bPN+YKd1SsMdhLrfxkRwVD/sAwCCUdFoI7v
	 joFjMpEE8AXZuXSvwXV9GLAHJh+8Yo0e0o8NUzpARRNZC026VILn+On4xRvKKp4s9kNDD
	 xuCt5EQA+KMt2KPgV9XiQQ+u1bfNd9qGN+ibU00G5yXzuEJSz9EQ99vakyKE0GECc0rCc
	 tZwLroA6eVHE3H2jeutq0XrvNkssiZEz0Tn5jEWaZ5qioQoo1d2wLX8vaBLnqsBpBH7DQ
	 tva436+b8d8Sx9EavOOOZjJB8JYsVEPKXgb4CvzWWf4zZNWgkKvUX7oW8HZjo5XHMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kXsX+wtq;
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0AA606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 09:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kXsX+wtq
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AF4TzNtu324zV1C97/XDJ09bS0fc4ms/gQaz5HDIwq4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796550508; v=1; x=1797155308;
 b=kXsX+wtqLr1p+xgauLCRczr5FQ3Cu5fSNNtu26G4c5u65nCBh+9jDMqqvjfNB0+63aJaFt2g
 EkjvAKNi0Y4VufryVDa2q8zxvjaIc2iThFCUGRl4jJxv8kVWwD188e3JnrPTg1h6axZ7bsIV2KX
 iQb78K5CWosQiT0p+nJ5Nbns=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b5cc00573dc9a224;
	Sun, 06 Dec 2026 09:48:28 +0000
X-Mizu-Trace-ID: b5cc00573dc9a224
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Kalle Valo <kvalo@kernel.org>,
	Yan-Hsuan Chuang <yhchuang@realtek.com>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Pablo=20Mart=C3=ADnez=20R=C3=ADos?= <pabloriosmartinez@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz authentication
Date: Sun,  6 Dec 2026 10:48:21 +0100
Message-ID: <20261206094821.143089-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
References: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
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

Hi Ping-Ke,

On December 6, 2026 2:57:42 AM GMT+00:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:

> For the FINISH case, should it add COEX_ASSOCIATE_5G_FINISH?

I don't think so. COEX_ASSOCIATE_FINISH passes COEX_RSN_2GCONFINISH
to rtw_coex_run_coex(), which checks the current band for that reason.
So on 5 GHz the existing finish case already selects the 5 GHz antenna
path. Since it also clears the connection flags, I'd keep the patch
as posted.

Best regards,
Luka Gejak
