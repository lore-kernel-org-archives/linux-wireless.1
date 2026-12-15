Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374416;
	b=hnM8qQkq6hLRVCIDd4mJ5zIycFAG65s8ooDnM+9fm4AAM/8CP6KiwnJ/GX4tRwG8YqXH
	 tzNuPaZgMGQ1994ReKDyev81yBqXNoS4YpdeWX5srJEYu3uLvctm22VbdSBfy7jMbdMFT
	 9+xG8/qXunvTqRPc0N/u56jX2tHJPK8PgEgFj+rjGQzHlw1wM7uPO6vRv+m1HxNll+8Af
	 qEKrg3VONZpZk1A7tV4uHZw9sQju+HPs3DHoxIPiaFmi1v63TydhhEybUupOiUKpjNXKu
	 g70YU28gLpr7pCU1F/Z/9VmdX6V3nfBYVmVbolkBx19l63Tmj+/giz4xtsRo02QJ+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
	b=KWah6XrdYxlfBl3r9QhrQ3P6xzwTy7whYmussErgkImhkU7ipC4IMp8I9wjDTqkKxEeQ
	 P8bjwFmbRorjFYIDAY/yoFumdUC4Ks2Pp1Hw62IxcBVtE7ta1MHvdZo91QjypFQyEjcTi
	 Ai9r4Dd6f4hYyiAD69nGRRNGZrtIVSKxoMbOshBfnQklSGBHqh1k6y1wW38Dt61Ss9Qh2
	 1NIzVYcUbqsll9lhO3BVcdKIeZpy0fMSaMtZePgE85XKoWCOm+qKxisEelKYU+Kivw/WZ
	 a5UdjtlD/0DLLkBdul4Wia845ZiyXXP1sNgmxPRnu89qIaRp4KkVvuch5joWX3osZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eouMdvee;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B459A606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B459A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eouMdvee
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso11968355e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374414; x=1797979214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=eouMdvee/Gp9sPKbXSzAEVoRshJU+o5xBXCWE3BEFNc7pIiVmjRecc2gjcvnljGzzD
         2MxxlmYvLiad8oW1ktQk8cFwCgFXDlPHcWkx6hjQZkmTSG/J1SQ9fz9VicWsMJ+nOMcb
         Y0GIF3O1eLj2FUPwQB9AU/8hTihjzvNpTTJfaaBJ0dF4vj8pKUnuxpaIKX+V8q+OyDrW
         qayzgC/fPL3ZN/dWY7qD+m09sr+1+Wx6cV9dUUyrimsOw7oRnEDeoxbpdGtVg4lUR5v4
         mUjJCEnhahM32SCQreUeuF8qVhSJxU9OODF/vbE9ggq0SEWt8ekDfCNmSVrH2jqcTTBV
         bw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374414; x=1797979214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=ymvATiWKXMUxIE07Xndhidm9buIYrU52a8PFdqJa+2NkA4JA/LhP3NyTJJ3oB/Yjap
         Bzp0tzeCR8eZ+0kiIazmQljBvch2m5oPt6xFo/zf+wkRTnp7dmGaKBwaRAb3AhI+1FSG
         KwMwIWcBpqFCR0jOGfa6/9Kq+QrGadjZb/MXABC4GQ93CdutlxHaI5kOtu4h0yIGjai7
         4J0GMYzwIGa4ZCubkVxdTC7FPb69dHHqicXqIL5KuQBPNkv25PFJCcZ5LxWzPH8DPxUP
         lv7ztQcgbQrwG+jVw8pZX//YI0N008csAi4Uz4c9mfDlWjdQg254wpwdfZdN1LhMBP57
         x6BA==
X-Gm-Message-State: AB4q+uGs5zzgQwbaPkvyQPs85MTTwaHicI0DCIqhfz0/aPYXax+EbWj2
	xfMMOf5TDFBVSjA2LLaIkp4pHcB/oiHLRbWbvFmOxxJL0uV8ZgRQv1Ej
X-Gm-Gg: AZFdTZdbfdeDePC+FvpX1+oKeKm2j03JCPFVBv5NSLltnEMf51E8WS2pLWnrIN20PeB
	MExfYowRsI6pE7A29Pqy+rJQWGtdNkG+iflnsJHpijXLDppBJeQSU30GUsex7XaN5YF60O8BuLh
	N7j3GodMPuoz6z6QTZ5+eyRrG9PtL3iFLKnNKRcfwWDBojgsz60drIlOn3shEoCJ6psGpL5V+ad
	BxPO1Rq/LGXY+hcry84CVDYqn5OGszY4CmUyfLaUW6u2YzgTaJGqNXSVUvHwdhh9+9GyOxp+2ed
	tkVHiP3zDCRY1+VP5jEs7ZaTREoGhcwBzhBAtoYkfUHrDp3IN3bYu6zlvBvVYiNZLIew5UuFeRg
	RY1JA7QG7JG/S0g0RWaobL4yOcmWMjPohjIzXbDaKkhSny98PDoHYf42Q++nZRLW6soIxVEQjwU
	MV8fJZQDyQbByMlpldqJgP/Ykp+eVkAmvJEB/OkIg/HYdpx33ko8Nwqxs9CMRktRPPsFXRtIgpT
	I6LKusK3OWgIiWoXM2j6S4M+D4I7Lqwta9IUb9FEaFu4BCP2D04CN+P70Y8LmhGDiL8GOz4ckCx
	XgmyjYF4L+MHXuxZwWy/9V7NHx22e7n9V5uBt219XBNR65Ud
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr12486605e9.31.1797374414148;
        Tue, 15 Dec 2026 14:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm81622035e9.12.2026.12.15.14.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 16/25] wifi: brcmax: add headers for the BCM47622 802.11ax driver
Date: Tue, 15 Dec 2026 23:40:11 +0100
Message-ID: <20261215224011.182331-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266741@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-17-wafgo01@gmail.com> <sashiko-outbox-266741@kernel.org>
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

Thanks. v2 of the driver comes as its own RFC series with the DT nodes;
PMB and bcma go as separate series.

Fixed in v2:

- struct brcmax is about 11 KiB now: the STS RSSI table is allocated
  with kvcalloc() and the per fifo frame tables with kcalloc().
- Comments: BRCMAX_STA_RIDX (normal 1..31, probe 65..95) and PC1_SB /
  brcmax_phyctl1() (place of the frame inside the chanspec).
  rxhdr.h includes linux/bits.h.

Not changed:

- Slice from the core address: both slices are the same d11 core with
  the same ID and revision, the address is what tells them apart. I can
  move it to a DT property if this is preferred.
- Board PA data in the firmware file and the 28 dBm max: known limit of
  this RFC, the driver is RT-AX56U only. The TX power target comes from
  the mac80211 limit. Board data from DT or a board file comes later.

Wadim
