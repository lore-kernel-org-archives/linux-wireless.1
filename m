Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374446;
	b=f0X29rH2BjhZ6Gwd4iPhu+lDEgv8vUtnyujzucZuvoefBlwi5K0QSnbdAOzuXALX0HzV
	 o6U+rOTUEN/3t9Ox2Q5oyHh4LYsRml1/fcoQrBSaGFlIuavQUpvuF1i4O7iwWQwbTHsdR
	 oWstbE3qcjUZlAhVF5xJCL98ZVJtj05wzy2tNuXYWCbR8h9Ctb0VIXTIEb+KUyhLqvT0q
	 jgDhO8XaoHiEvCJLgaYBAWNZoTuIXrJNhicya6NSwcpabvj7oCZ8Lvg5+90fwIIWQEggX
	 N//OOXKGLHq3vGBKDAbmhYBJ8G7n+upGCCjxyN8zYqkBL21WW2MnH10ZX0Pr5kZHQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
	b=PIdW2NpE4bnWrl+2wi7hwbmu9JOfEVXkF23qsXAy8MqLQbcWlVwF4Hz8qiyoH+2hZ7h4
	 FmFUAemwu8TcMVmpDCK6EYrCcEjwIxB860v9z/vXz1uJ/oVBxOyJz3fclFmid3xca2ZFN
	 r5uSKumx7qstnbmddINarFViC+Nog7c6eg6VcqTb7TnErJ6XMTZisnVchWEPfzo9ai7Ub
	 SrRLqwUkOmTfUhYVDAFDbPgmWA3hRQfQUxRXYvjSu19z8xMiIvZOE2twHdEErskElbjLc
	 sgJyhSggVUpewCQ6DYRA42OAMsx8rEK/cYnfpH8ZQfcWrJHpJGnqzy3LA/lOctdSdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhZZC6vO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC96606A681
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC96606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhZZC6vO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13265315e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374445; x=1797979245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=hhZZC6vOhPqFln94ETqcsA7BkEOyW9xRsh8TfzF8oEC266tSa6WZC1S1F0Gn5WXa55
         qDxHLqjaLeeZHs8cRiOQNRoC1HreWHmyy9Ooa8EnkV9LFiVenYBoxtWXXAfvk2Kpat4M
         7FLfWjFwy445PgxnavnmKKBd7186CkAz26VkKopesvpJ2bho7zNV15vVr4Sa4pQsUoQu
         TvL85n4FhgSfcRStTZEKMBt74V1Fz2+nJLpt6QVkjsx+Qp3bukV96INe1E5pTt4Ij7I2
         uij+KLoVE3ipEKmCK6mHzd6IpSh7zOzW4Citohw90G/7jFOhFngqNdCmH4v2USLQvvDy
         MihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374445; x=1797979245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80ifYzPTuOhedJ+iWto0fmMmokyFQthQnx69No8MWRo=;
        b=cHTNamErCjBhaJfyzFfogZVGctxEs6PN8BQzj4k/6ZVJcbLgFOtntBwVJMsKZ4mQWP
         eXlCulmkH5o1MeI2a3GZHKoP3hRcr7OHnlJ/OLrSmX7fMnBuFV5VAdJy/jZqTZE1NqrC
         hg0okj0E+cW8s0S/Y9nzc/UmHjcxDGdpyPOH4mifw6l5v+w3XAp78iWRaxj2r4Me2XFd
         YAJ4hnCV2GifSBvrLK/KxwV1E863YP28NZrxiStE/hLEnINkECwU6RTnKQMXZP6NF6vD
         srWQ6bWE8k2glxKv5Iruz7iwACouD/lNaKtq+UbeTkAQOtix+3AhtrlZXNG/VnhrfKTL
         ba0w==
X-Gm-Message-State: AB4q+uH5d4SL8P+qe92q2ymq2wafHDb5eTkaXG0U+SFORJY1k+4N4ds1
	FgxgvAHh0XsYUKczBa31w1sGd52+PQkruXwt+o7tXDpHf8NRuE6HLfuB
X-Gm-Gg: AZFdTZdoUta4vBFPtpTV2v0lgqsOCke5nPTd+g+axYNBEzgguf2qTIcEoe7VNNqHhVb
	cQf9ib5aY0pDB+MWOiUz0Yujg4jCblfqsN2kyv3kk4QVu8YoWf07VNga2ZX45lc3cTb8qn5jzlK
	uwS0YUI22eoQuhUfFQNiIw9obndXNDelXiCwGU6qFIlDfcNBIK5vhZqQ8BzTTxIGHbGqfKihE2G
	+wuh3lcYxQW7sNb2N58U9HYN2JdlxvDrh/bz51Ot+3RvkFRUrax0sqSqO64Mv2SJWLQy+CUS9PS
	jix92SG+1BFICehGAnBk0Ov9dIbkrel4I+j/UAS7yUsUERvB6tC7ge82JicRn+LqcvPLuyfIa4a
	cYIRmREfhRpWIco1ehagrcngz0vupEhWMD/cBDWs9vycpNHdwavxBNcTEvKwL2HsvSC2er54Ned
	FJ77MOHLddaRm8N1ULOJr2ELyfstHWdVJgnWvKnWUuBRtUBARjDFt7jl6y5abbKZrnajSYuxrDI
	Ux2mKpR5muGJHH4xlP8n0gQNRurGWWsiBr5FEod8pmSsaTlUM9SIZopjS19S2pG5o4tTODmpCqs
	Bf88daH7YOHAS/UXGx/kUj86pqTW/xzIyNLU5mbk/blHAL5l
X-Received: by 2002:a05:600c:c174:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd936afd04mr7264425e9.5.1797374444739;
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm88897575e9.14.2026.12.15.14.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:44 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 24/25] wifi: brcmax: add mac80211 support and debugfs
Date: Tue, 15 Dec 2026 23:40:43 +0100
Message-ID: <20261215224043.182821-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266748@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-25-wafgo01@gmail.com> <sashiko-outbox-266748@kernel.org>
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

Thanks, fixed in v2:

- stop() disables NAPI and drops the pending TX statuses and frames, so
  nothing goes to mac80211 after unregister. set_tim() does not queue
  bcn_work after stop(), remove cancels it again after NAPI is off.
- The debugfs tx file reads SHM under bx->lock.
- The HE color is cleared in bx and in the PHY when the last AP stops.
- No radio tune for another 20 MHz part of the same 80 MHz block, so
  channels 40-48 work without the tune table.
- Each slice has its own copy of the legacy rates.
- VHT max A-MPDU exponent 7 and HE extension 2, like the vendor driver.
- HE nominal packet padding goes to bits 7:6.
- HE ER SU and VHT MU frames are dropped on RX.
- brcmax_chanspec() checks center_freq1 for 40 and 80 MHz.
- Link entry and TX header points: same fixes as in patch 23.
- The ucode file shows the ucode revision and verifies the code only
  when the MAC is off, no -EBUSY.
- The debugfs root is created in module init, before the driver is
  registered.

Not changed:

- 3 bit LE_KEY_STA: vendor behaviour, see patch 22.
- noise/rssi lock hold time, seq_printf() under tx->lock, u64 counters
  on 32 bit: debugfs only.
- he_color plain read: u8, no tearing.
- decrypted counters next to TX data: later, perf.
- HE Doppler and DCM+STBC decode details: only for monitor/radiotap.

Wadim
