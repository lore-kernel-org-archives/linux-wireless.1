Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374443;
	b=pPz7Z5iKtccOp9/UODT4GOlu0w/zwc3KpSeT4lfI/6EZuVi7PVGsInF4Y5o7dZ7nDm+z
	 s6DoGSz06Ocew+/ivUy0BL6dK3UIm7601NSbtw69soL8EGr2gtFkr+EYEm7a0CWsgmwGs
	 +vS1TS/GgKpT2+0bkTfHlJUq0tPnVIAt2LS8cj/izdyJYGawcvDgHsA7eqtfc6YPSJ6/o
	 F/AhqH6bkQQR57XlEMjN4XPSnQgjlwHVKhYUYKHXMEwodNQqjFVTMEg5uWWOUl1Q1cVFN
	 r21xdvua88YUA1Em+Jp3xlYjXMv33pNnVDCmRbX6Qm4yycpd6IVAj63n8s++tNQ6YEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
	b=e2+GHEc2FuO4Jru7T+cCId4fZvcUqXma851ITblD9nCt4mbeZPbVNXi7ieJTaeEHX0/l
	 rEx9tkVJ8+W/7o9lpFCnb78BvQSMaeTMObn3zws3gSDFWEK5S8+B47J9Pg8qNxjOlDMX3
	 McsZ77sU3q8h4XvtphxXu04jrI01aQkLAyy3vOEyI0wTjH1/hpnbudmn8b2MNiYO/92Ex
	 W+m2ACO9WHdTyHj8kovjLe+/t4AePDKNSlShD/Be4NOw9S6GbBYbQcKbxV7Mee3yd7/vD
	 pbU1uSHNWmlviBECLV1wdrqTwNSTuzIV6tUQwCsZDzL1TRBCLsPItuaPU10NUEs0UwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mvcu8gDY;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F00606A68E
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F00606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mvcu8gDY
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11155145e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374441; x=1797979241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=Mvcu8gDYh6FUZ1oBWOgDr0b19K+KGM3R0hUFcatNMk2zLJWo8XmC7dAfjDsgq9QvMW
         Akz8P9eDFIk9pONOSsZ1BoN+mX27X68+EXLgEI07ZS2wFu/J7XdJNSM34DxnmjNrxkxu
         daH6X8ymWBsgq5K/f8QAL+udwW+XfjNcmbVUHETYhQWvOiEmvFGwp+7jfGJ9gOsQBqCu
         8x0mN34oViRZUXRTc1mDnsbICP+5c+SyspeUyzWqRVkuhHxl8F9/9Dszv/1ONNzJ/T1E
         UYx9Uz7s3j+i8SO+0e50o2tH2Ri4ZWz3wk+F6mLh5qAOSeyiLlTTnuh5+QdkKwUByqc+
         0cjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fzvay4PF5PEhHv0IX6gFWktZDh4kl4/XY2xCSJWiKs=;
        b=kN7v0x8HbIZMvM8sOTNbt2A2c/UgKqo1IqXpQlffbHUoyiTT5JfAC5OymEfblOYr+V
         r5p8ZkosjFr2/SOmS2xurQTb3vT4McZqczgQS2hT3F6sLx1ux60rzwSX4sEDjIXVpUYv
         fZ28gDxfnfRZSdy3fpJAoo2w5kZbVtG3Pi+i2MhviNSUsMRIDBRRfVAbCvV4wcyhns4R
         /kA3LXMg30taLTgs6ppb4PioTAknoD+iuEYqZ7s5MqHjt4NQ0XFGn8iSw2x1pR+8Oqqq
         FwVTLhx62E14fNui9liFucUkSZmQbN+M+90OswPzmITpiqpfb8mEpsDSGKN5S89pZP6Y
         n2OA==
X-Gm-Message-State: AB4q+uEZJjGvW7lwRjkDnEFs0k0yhBgVMoyJKNyERyi2prfNXLpREWMN
	1bsvULFySDKC8Neu2mEtxd0hWp4rixQxwSK/p3HpvClEhzxKVolG2g+y
X-Gm-Gg: AZFdTZdeZwry6awITK3/bycg1j/hfu0sY/w+b7cSAZs0CcsiI801ks7BPRdbmXv4KiU
	zEbUBcASfeu27z76tv+FQRdo6AYcNG/XQANrlTEU1H2Ag0D+BCV7WEsVzdCop6mzaaA4NNvLvLS
	Hk6f8nJFQpaZJGuop/qGAv/LABvSoSwhgbQk8C0u1Rlqt5NWu+FPDi/XMijpFzpITdJ9yyYzrhd
	wEfzd3Gs/af/C8auKqNIBal82tMQVQOHpPO3cVYuP15u9mCaGtwBrVONWMpcTPybfBm506JEQzW
	Yu9cpFNwv/yYe2vfQwn59T6WuYAI9kRi3iDdqbwqoXQRjKXV4mxj1WMmp9+Mgg+xB1EDR2yik+U
	yEEqVwa6pSPMv2ZbQgySfNuwU3fz0PQnNUrdHcoLWijsCgQT0fM7j8yZ0rZFmE0oBeud3AjpMvZ
	+3BX6K+zSZXxgsgPY+wsdkFdwzkiOLl/lqQHxtHk/+5gpe0+QtB5w69+fFl7TVff6UFdJkVMkjD
	DL8V62xJJJTanZukehPC3jqRQx+GqLXxKoahZtSZXrivmvZSpQHrqs2EPZSP4C5taRHb2GuHGOC
	3lRhQVcGOy25YOCF54DBqgmGcLaEFFx9bEnL9yyY0wCoNB5z
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr5768405e9.24.1797374441553;
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286e05esm12244825e9.1.2026.12.15.14.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 23/25] wifi: brcmax: add TX path and rate entries
Date: Tue, 15 Dec 2026 23:40:40 +0100
Message-ID: <20261215224040.182788-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266749@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-24-wafgo01@gmail.com> <sashiko-outbox-266749@kernel.org>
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

- TX status: the poll runs again while statuses may be left. A status
  for a later frame gives back the frames before it as not acked, so a
  lost status does not wedge the fifo. Queue stop and wake are under
  tx->lock, and only queues stopped by the driver are woken.
- Control frames from 10 bytes on are accepted (BAR).
- The TX header is pulled before ieee80211_free_txskb() when the ring
  is full or the DMA mapping fails.
- Rate entries: a BME error is handled (fixed entry for this frame,
  write again with the next one), no empty entry is written, the
  compare uses the requested rates. The change counter is per index in
  bx->tx. Entries are written again after a channel or HE color change.
- BME: no new copy while BME_GO is set; on teardown the channel is
  stopped before the buffer is freed.
- No TXH_FIXRATE for frames with station rates, like the vendor driver.
- Fixed rate status has the rate flags cleared; a suppressed frame or
  A-MPDU is reported with no attempt.
- The A-MPDU epoch key uses the full rate index.
- brcmax_sta_link(): after a failed MAC request the AMT entry is
  cleared and an empty link entry is written; brcmax_sta_link_upd()
  writes nothing then.
- brcmax_tx_alloc() frees the BME buffer when ioremap() fails.
- GID 63 is only used in AP mode (since station mode was added).
- NO_ACK frames get IEEE80211_TX_STAT_NOACK_TRANSMITTED.
- Frames longer than the AQM length field are dropped.
- If the DMA mapping fails, the next frame starts a new aggregate
  (last_ampdu = false), so the epoch state stays right.

Not changed:

- Link 63 key without MAC request: the vendor driver does the same
  (suspend, write, SHMX flag, enable; no MAC request for 63).
- Plain access to bx->chanspec and bs->he: the channel change runs
  with the MAC suspended, worst case is one frame with the old value.
- txdrop without lock: debug counter only.
- BME copy under tx->lock and the unmaps under the lock: later, perf.

Wadim
