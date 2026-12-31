Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753632;
	b=2DxQuyNLqJQR72bGceBlWv1qBejcnWuNfZEAqgjWK+Q9fBbSDnHY9th71h/6HQk0sg+0
	 A3HVKwAa+qU0Zgk0qZcVzJqK2uj6q3WINawv1TrmTaHPjDlE5IoAcutK1+tH6mKq+s8zL
	 LyYeUcQ1m2/HhwFLlqGMd9DEvbzrFftlmKNTv23zE6ymkCrlHakUoeIV1bOsGdfklP7kI
	 1cxsTjdaKroEjlGWwtviR8LzkFA47Am2WKYlz/xdAFRyMu/EHOPqlHwVtiKJJY1TDnoia
	 4PzsqOFTFZxSaSbV10fF8RCmfzSZ+fNIhWCTBhON2anqDY10BgMdTw16rxkVfBiiyOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=;
	b=dhcrUyDET8lfPO8jaNStBbkD7F1dsldtKEuF8bSER+8nibNBH02+tp3nrLaQz/ZpbtVk
	 jDX5TV42TYxhB9pmCY05ASUttHwSjyMBt7dYrxj0tf07qwAYMHMHQoc/Mu3Zux/Qk9ll6
	 dBAhoS6EI1nvYj9CEksYzSX7kQeG3zoZvJWtlrxdcMM+T6YrB6zsBzValMPxwS3LE2zx6
	 1lzuSea6Ds5IY5eThmoNVRoy2hZIA9veWNgGXEWubjvMiIiP+K6We0bMos9Yb8V40Eoaa
	 6ISYEBQcQOMtpTZu1w3XbkFRAXZUF07hRYpnPI4NDhuarIn7lRQbye4S0EnNUjR/a5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EdYkqsPl;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9727606A684
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 21:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9727606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EdYkqsPl
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5853489f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 13:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753630; x=1799358430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=;
        b=EdYkqsPlqsBhzsCaDZ/jb+MdsyKz8Zz5+S+7uduq1RajcE5OmU9IlbmMU0dOFgkbvg
         A+qEKasipBxTi0VaHuj9wJigyEcACBEAStyySY1G5pv+GepwGf3NRGNym7vDChvD91C7
         Jv/bRShJmoefok9qRcQz/F5VoM8buZUj0AgUDE9phtHAhmZQ40Fbpq9oTJWDWv6IUfko
         egisyB1n4iv/swVtXe+kT1C3DrezMQyqKtt2twr4IW6NtUaFAzBe4PK4yasCu8S0+x6G
         E+boo3HByE0skI3yekQUq2FcCP7PqTiYt9rUEXtvQ7EsBE2w0eNVhM6vTMeBtaIJ86/h
         7++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753630; x=1799358430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTA3seUMORwF2+c8O0TKD4GLsgLAFgVlF8W5irGLazM=;
        b=Ua/SB21Z9JvB5WwhWiXIlj3h1TY4Chpd2O18KPJBR82JeSbWuuSH+Upvt1vnk3OT+r
         vgFOKylRKhKcm7pwVhbUcBCoEKjZmdUQFcX2it6cP6IHdpSGUB7OnTsUo/NslAnLGz8U
         knUuj4zJfUjPekKYK/FEGRbMFTjuNXSh9IX3XsnfRgxdV8hVXkcLUdTqvdQbThY/hT4f
         f4hx5tzXEX4Mhvjwj+FP8cxFbq6lkIat/TcbqHG37k16Dr+LripVXTn1qp7QWgo9RIXO
         od3fnc+m1Ljfhyt2ekGA564G/Dl4Sa8mBNujoU3b76V5ftwbIg3KzaGPsuCmMTL9rqPk
         Qgzw==
X-Forwarded-Encrypted: i=1; AL+hErGtfszNgpAifxW9oC3njOOY3WYnQ3CV4oVbfTQRxvI9L2AJuOMz/w39StiVY+d+KFOEUYga9i1p1+kdjMRmGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHnijocQ4C1dwKzmYZYe74mthZdM+OvKee9X+iZfyTpvZQdJSY
	RbjpFzp9oy1+p/BP8w2YTMZNczI3O/firF9CrwQ/canbIyLQYqsRd+awGtepnS43
X-Gm-Gg: AZFdTZeSPATw/Zsvu7cixO70wYm4NufXyGoXYAxxVQ6O/Fd+DYWOWSlDEtkVI+A9gxI
	TvEa4fCIBJxzOlqk19PFcgca+ADgzm35hCfau18HEFp4mnFbiQB8nJyQbDyHTH4uprqOhYt+Edy
	cXmPY1ACq6OzCoGwBo72SmFIC3nkECwxFEfqpDm2dzPhwaOV7am/kzmzPV8qVmJ41Iz61+8l5v1
	HL2p+tJnMsD5+b420Jvjm+LgHjYg1UxRMS6o+uJKlVsEYidJzv+jBlicxDqdXZl7vfCh6696gQA
	n7aS38cDQHZIDkGgiSMnzhInSI7+dZ7LdeFOitA2zbv8dg0KAW76zq06yFXFGpIEl6vFJhfSkXg
	17JZHRXalN+SeKdqPbnTLr/XZEnltCV7Mrw9spg4X3aNbxnSLMbYcOlCLST/2pbbTl+p4IQpyp5
	sDmhckGyFma47lkknmHcZc1XJppqMeLrtZnagNj6SUhh0MPmvr71O/lHnaY86bjJxsuEFwIZhYc
	QFiSnmMv74NC881xncoSu/Ef6vZaGLjt0mjCu0kVdoZ9Z3EUECZbn1/tlR0MOludHslNJbB72Hj
	+7k/muoQ8JLmPkIhl3QWr5IX2xuQLo+oxUU7fMwqprpzOqKWLYYRnCSEcpZKatVw1BKa4dc1GeI
	LE4LfjHMef5B76LnJlfg/
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr386020615e9.2.1798753630216;
        Thu, 31 Dec 2026 13:47:10 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1143784795e9.3.2026.12.31.13.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:47:09 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: wifi: mt76: mt7925: reorder buffer can hold frames of a removed MLO link
Date: Fri,  1 Jan 2027 00:47:06 +0300
Message-ID: <20261231214706.2660641-3-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231214706.2660641-1-sariorkunemin@gmail.com>
References: <20261231214706.2660641-1-sariorkunemin@gmail.com>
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

Hi,

From reading the code (not reproduced): for MLO, status->wcid of an RX
frame is the per-link wcid (mt792x_mac.c:145-147), and the frame can be
parked in the default wcid's reorder buffer (agg-rx.c:186-188).
mt7925_mac_sta_remove_links() (main.c:1661-1672) frees the link wcid
with kfree_rcu() but doesn't drain the reorder buffer, and the BA
session survives the link change. When the parked frames are released
later (reorder timeout, next in-order frame or BAR),
mt76_check_ccmp_pn() and mt76_rx_convert() use the freed wcid
(mac80211.c:1432-1472).

An AP can arrange this by leaving a sequence number hole on a non-default
link and then removing that link (ML reconfiguration or TTLM). Whether
the free happens inside the reorder window depends on RCU timing, and
newer firmware answers BARs itself, so the practical impact may be low.
Devin's pending "wifi: mt76: mt7925: reorder RX frames for firmware
block ack sessions" (v2, 27.12) would start the driver reordering for
firmware sessions as well, so frames would end up in the reorder buffer
more often; adding Devin to Cc.

ba19a2575b fixed the same class for rx_amsdu.

Assisted-by: Claude:claude-opus-5-5

Thanks,
Orkun Emin Sarı
