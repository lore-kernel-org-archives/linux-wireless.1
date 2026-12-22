Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965384;
	b=G5PTrahUOL22zltsdqH3CIZopwv86Saw2NVBzYmhNBkwRjERjWjMZFBvYXNldWyulu3j
	 GmNE84VDVN4cwH+tvYqZjyoQYE7jss8ynvm7jB/dEgKYIscdXMkLdmA0pmiMVLFFsd6Qy
	 cn47pnWqQbMbsGnxcTCGi7Am3wWRQghFwxpwIOMhxTH/mEjLkrVhnUbvZhcF8jpLMoYTj
	 mUmj29hMp251zYrdA2FIfB1+F5cVdnzmfeFjTfWG1jkXJIxt3OTOa6EQWwSuC2ZbEzGn8
	 xzQmD1uqTFzseYdUe5Dp8l1g6k03Px7YDcDnim7Tsn9hWF3+SjOropx1x4NoCjWvVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
	b=kgZ59qdLkWWsLKEaJQLBQQS9HP6C7rXao/EN0ehW2cp9QFrdtAQaibQbqUxKyPgOmbFJ
	 CvQ73sbhDlyWsqRR5WoL5Uw+lJfhcRhpU9VBFNipMXFntszdR9V2d4+idKrvftrNWYRGx
	 kZwC/bIb0JZVu3fujTMJDPgXYvStC9dKj4L02BUY+jUfTOHKPq2b8fceB0f7M3/DZ2nz0
	 d5hS6Oh6jEjxfjTCXmf2i9NeAROVE12NaV22UG7lBfSwGS0RZJC1obvJ2PjRluIqFGjlS
	 nuosbzphluruYtyPYjDpOb6RrOnlvYC+ZR+S+GqaFqtVYdN5Qmc63W5D0mG0owKRqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2oA67SE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C41606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C41606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2oA67SE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efdb556955so567787f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
        b=s2oA67SE9TgE8Y4coGvnzXv206szk+xuf4n6J8oYawlb4dfarUD2T6xcqGD7pbnfO9
         vLbsMY1EA2FEpvLeRBWFu6h/auuPyHuO12+qEEPQS0kCfpELQfpMYzFgt28YvO8XFIY9
         eLunoN6XG0vd49wl0+ZV9XUIAG/zT4Z/SxnXxNZxf8tTrHB8U2yXXDOsY3+4JRgZfUpV
         jiGMacgdfqTsHJvpVEBK8gDySScjLTebCOCiSpoh03gzDhQK0axp6QGR/J1/8D5M6yh9
         Y3PpOcSxb5ameCcIZ8ePKJSicMRlZN8oJonC2YPHH3xUGV1bZObWE8YlYI0Nxd0DDCzl
         /4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
        b=iap6tmb14j7rPEB/kVHuRAjwVyMUmUxonZ69OaxQji4f7H8nHw+g5al/hRReINz5vX
         i3ug2hwRTRd6ZcGOgiVeDSR48SWGiG32uVBWMzuoGEHrGXt62rCnz0gHAGPIMnsC9WJJ
         VW50FzegFafEpjn9Gl7SQfYHnPRflcDny6Mfagrz8IEle7RE1x55m0/+k1hkDLjgLvl4
         VwgIeM/ejYV4xiJ+yJ9+s932uYJ8gOJKg0uTmggQJ4BVI0X5Fcc3/cJExBmi+2inpiOB
         nU6WuDgqEf4NxGo7P/9e67tZOyWknwwg7bdKnFcf9YtxAXyA0BG6s1vRo3hg7DsdogLl
         Tl2Q==
X-Gm-Message-State: AB4q+uGYGJ9gfXoct5Sd25pyQdiKuEJJDOpyqcpQauJdzRM6K531KZDM
	oHvLtkeJtSBBhYnRbOBm9yn6r/DzlHFirtPbC9GYU5CtwiMBySQ+ikfqKaZdbfe2
X-Gm-Gg: AZFdTZd+Bw90OZQP94qbQzfBzDXbgVxyi01aJmzKGvIjHWROuOXCnKaWTz7fK4Mn3L3
	EqfkBDFajyo0ndpUyxh1XMwFdLz2QogEDYZLIq8lfZ7+bT2E4YHM2UR+TOoOhnxQ2qAIJepUsWh
	8er0rd382VEfQA6JZkfzGvtzpG8W/cYo4WxzY0kwDyQrWan1BNtZkYrmyH7BL6Xe8hROuQd9ijR
	j5se5n6ohJxEkKtwNtz7CNA6yVLmx5Hk0eM166zDSrv8FybifHyDz9ix73UYqrvLEUWl6TUyFjE
	/fzMb0mhzE4xBVqdo2UsPZYdA+o5lrdX/4YeO4PCxuIftbMUxu9ZX5xj18DK2dKxS+h6jJrQCWL
	wJUgcsFjz54rQBh/5gkdkfXpu/tkj+cE+vU7LdML93H0GXK9n54n4477iCGP6kTtQtF+Py+uu5P
	n65uPaAPajEXZsfRgjkcDkKKFOvc0xQXqZi7Tcv48mybTgkerD1Om/pyFzC1u410z4OfgOeKQbQ
	KVU98LhJtg+cgjQ1m3BT57og+OWSOH0im4FGtA3yMwQh3kk+ni1q/qnBBEx5KEGoaYipS+nDbDn
	UiHR6ZNvmZWQDREI+60xzrCelJ3vKPG9z1I1POJjsYWxMx4gu4VwIU+Ljp9pIql9Dd7e6ghqAgF
	SwjCRL8LwmNpx0yhTRSQXFHXgdrV4WUwahXqPA8lnXGlcN/lfnN6advdngY0Wg2vbkHHUipKGkC
	Om1hQnGfaFxtY54cdkTBK+6kfzLC4E8vrR2MBY19E4XRyZNxLDl0z3tyj397q8vUZLxy53SzYf7
	bmR
X-Received: by 2002:a05:6000:288c:b0:490:411a:1eed with SMTP id ffacd0b85a97d-4f00def1407mr5848716f8f.39.1797965382711;
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/7] wifi: ath6kl: close an interface before ath6kl_stop_txrx() removes it
Date: Tue, 22 Dec 2026 19:49:35 +0100
Message-ID: <20261222184941.63865-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

ath6kl_stop_txrx() unregisters each interface with the wiphy mutex held.
If the interface is still up, the unregistration closes it, and the
NETDEV_GOING_DOWN notifier of cfg80211 takes the same mutex. Removing the
driver or the device with an interface up then hangs with RTNL held.

Call dev_close() before wiphy_lock(), as nl80211_del_interface() does.
RTNL stays held until the interface is unregistered, so nothing can open
it again in between.

Fixes: a05829a7222e ("cfg80211: avoid holding the RTNL when calling the driver")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/init.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 6481da4c1..6fb9cb00e 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1904,6 +1904,11 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 		spin_unlock_bh(&ar->list_lock);
 		ath6kl_cfg80211_vif_stop(vif, test_bit(WMI_READY, &ar->flag));
 		rtnl_lock();
+		/*
+		 * The netdev notifier of cfg80211 takes the wiphy mutex to
+		 * close an open interface, so close it before taking it here.
+		 */
+		dev_close(vif->ndev);
 		wiphy_lock(ar->wiphy);
 		ath6kl_cfg80211_vif_cleanup(vif);
 		wiphy_unlock(ar->wiphy);
-- 
2.54.0 (Apple Git-157)

