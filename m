Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955710;
	b=hPmVUlnY6oU8uCxGckFaC68zm59n6rPU4ztTVjTDMvk5ID0j5YVreVVbfCRByTX8/Cao
	 srHdn33/vmMDKrrpOqdbVaZOqu+SnwzrWNY7wxzg3JtFiqg1jCakpL3+j3FtK0Xlbr/LG
	 7LCcXVvDlsyAK3ZmuTX+8Hyf3RVMRvPtd/DKOp8OAmLPCCKaChVp4d37Tg9CHRAVZA5GI
	 41EnZv1Stkg/MS9Q1gdfj9dT7B3gn5+yL+0FLHuu08kw77FJWTd8M8/cDaA76UyyI3WZL
	 QzijkPoY969ESDYFE7KKJ5vbfCKAc+n1z++aiLjKPfLdoXk3yL+J2Jy377PWrPGqXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
	b=i0rn2NQR9zi3rhmLuKEMrOysdNsOb6vCsko2CdgqPlgQ3+6xCu3+JIjJBMHdq1k7Wc2p
	 qeC67aB0E7mBHRhbvfiCCckyHKT9yjG195KgtD37FL5sw7WwyTWSYgqW3izctqHqd/eST
	 m63ZgdVggWulHO53g7qw+iA3IIo+LI+IEjkJA6o01O8bjc3JmhJHHpHpk/L5/lVMENWwW
	 jNjmeoHcjc4BSPT2YglG2oq9PXSJxtakju9XjZvhHOzVYShOYjQ5fFhoVX3mHVaob3jyA
	 kVaavlV3nZ2bzTxK0QcFYQ+ZhUxhX763p1GXC5/xx/SEEhxbWNqsLkLjPWREs3Af1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WHORmbO;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98AF606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98AF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WHORmbO
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1026153a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955708; x=1798560508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=0WHORmbONnvIE9s0BWUfVqeFG72ikVerzl8X4BRpFSqJJqSZFnxt9tqohnNmTUQ49x
         M5ev1dnyWL/qknDT6k5nIhY6z4AnujZhFZNYD9KO1aVRHx8K98/Vo0k0Y9WXg2REvgfE
         t5igVidYN4TfH1Mp0IebaR8JQ+gSA39NQC9rtatnvKLUbOfFw9havawUQJnn+IBu5c9Q
         GslQNHPBstYWCEiA5RyWKz0lyJnk2wrymjbP1s2jjE5xqVYRuQ5ff/XZiWBQsKEWBY6C
         2B9KITJykI3fc7ekEpaibf+suRxg4kiB9dLS/alM5sLf/v4m+rrmCC3tnt29xOwN+bTN
         Y+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955708; x=1798560508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBENCp42/b4sgp2+uTvGrvQZw8vObrDwhfp60X/HzBo=;
        b=K4H0I3JGGEaCMISpmlrVDZToO7f2RJwz8af2txO/yopQjAjy+WJKtzkgHPpAf44JoN
         OmDoY/dFDW29q5WwvgBvYjMXfUnkyoud4NjxlS11xUi2ahOk+PSP+6XGJVU5fvqgl8eu
         ArPisyKF0+3v93So6lYP0kiWaVhFlOLmd91ici38iPuP+vXh1F9nVtMhmQPllQLkx7tU
         +BoKxZSNY6APnhf0YZrOnfcNtN4o344XLEhMXbp2bRYfMw2GZ8pYYIJsCalbqVtZ6uYr
         CFD5zdZPgMi0elotMMRY6iuyUB5QDJLF+cbYeFufvl1iraIQ3wLU8AH9LiaCzW4fM6ii
         iW5A==
X-Gm-Message-State: AB4q+uEBHTALSc7n83ADLduVR8kMFqFe3+1A0zdv6Q1sgFACWlhA9jaw
	6xzUh+qeqDfAmWi9LydHp9y5gEzR3ngn7zlUrWzs4NuGObmmZDmSgLJvMPM1VhZ+JQ0=
X-Gm-Gg: AZFdTZesRIlH9Qn//ULKkYU664mUWblx25QCi1mOGmXtfk2KXMglsd+/Fn4k8lJeWuZ
	84/YyaXBW+yw2I37afHIXl7grr86CK1MnB8LoxBhu3aK5nYozNuiW7qg/90KzzFFD0IHI6B6iqr
	Xln6HOyxWBVGDv9NnrrNSQSxh0dvznae3qfwpcMm+3C4RZeqFBazBkkiD+ndSoHrZlgUw8CgQjg
	3bemwl0UvfOyKw91SX/5Ri+lYsy8IM8Nd/cJV6uVqFUHuAbNKHCZiPtBi+Q3gLUFzMnGkZN1WyL
	GB91JSbeYIFupsl9a71Zoi+shmWXKeBh20Xv8T/JEZkFUHGXFTXPOohAffCKFvcnLkfjwOHYYSq
	NXFef/Z7lxqKHLphI1ghVdwIZnhey9Rf4D1rIkDMaWyoiuU2OeMBq7pchJ5Mu1Ii55o2+FEYk4+
	Lr9LchU5ksGs++VXyLHyb4s3cv0YtLK8Dle2xSsZTK/YBGSiZx/n3q4Gjf5pqSnKn0FpQmETHhA
	crengLMpIr3grPSlo7W3fjl0peRU6LSRZX5CA0WBvCHk7o4ZOr3SeFdGAUuOeUgYM7fVGlBMaaY
	G9MUcVC8n/yEbHe22j0rmKovCy5w6ysnDt85TJ/x8iDkppjqWHtV/cjyngb/xvRzl3NgL784CmA
	q
X-Received: by 2002:a05:6402:5d5:b0:6d0:6dbe:d960 with SMTP id 4fb4d7f45d1cf-6d2ff7d46bbmr1381429a12.17.1797955708130;
        Tue, 22 Dec 2026 08:08:28 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:27 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 09/13] wifi: brcmfmac: flowring: use one flowring per TID with PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:12 +0100
Message-ID: <20261222160816.946121-10-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The driver has a flowring for each access category of a station, and tells
the firmware the number of the access category as the TID of the flowring.
PCIe-IPC firmware has a capability bit that asks for a flowring for each
TID. The driver acknowledges it, so use the real TID there. A station can
have eight flowrings then, instead of four.

In a short test, I did not see anything fail without this.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c   | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..fdffbf930618 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -67,7 +67,7 @@ u32 brcmf_flowring_lookup(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	u8 fifo;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
@@ -112,7 +112,7 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 	bool sta;
 	u8 *mac;
 
-	fifo = brcmf_flowring_prio2fifo[prio];
+	fifo = flow->per_tid ? prio : brcmf_flowring_prio2fifo[prio];
 	sta = (flow->addr_mode[ifidx] == ADDR_INDIRECT);
 	mac = da;
 	if ((!sta) && (is_multicast_ether_addr(da))) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
index f3d511f9a3c9..08d3b401ce41 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.h
@@ -41,6 +41,7 @@ struct brcmf_flowring {
 	spinlock_t block_lock;
 	enum proto_addr_mode addr_mode[BRCMF_MAX_IFS];
 	u16 nrofrings;
+	bool per_tid;
 	bool tdls_active;
 	struct brcmf_flowring_tdls_entry *tdls_entry;
 	struct brcmf_flowring_ring *rings[] __counted_by(nrofrings);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
index 9cb8a8b71879..0e1cdb039775 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c
@@ -1926,7 +1926,7 @@ int brcmf_proto_msgbuf_attach(struct brcmf_pub *drvr)
 					     if_msgbuf->max_flowrings);
 	if (!msgbuf->flow)
 		goto fail;
-
+	msgbuf->flow->per_tid = msgbuf->ipc;
 
 	brcmf_dbg(MSGBUF, "Feeding buffers, rx data %d, rx event %d, rx ioctl resp %d\n",
 		  msgbuf->max_rxbufpost, msgbuf->max_eventbuf,
-- 
2.56.1

