Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073306;
	b=1UZVMUQQNaV9b5pe36nLhvraAydGezuFc6Ea/vNDtsZl/8dSQpR1cnKrZ/URigY/NzNC
	 rDRk0LRMGpaLNJ3qn0cKj4aSaON6Jxm7rpqziI2jOYhbiFGVJ/Rr5GHYiXhAXpuLiYyDU
	 YV/+X88PR9oy2aPI7QBfBJ9w7E1l0oc/8uMw5Rl8Tsi8yNhEuHtJlKH/rqWRthOm7XSRj
	 rjlXM3hENNC1JJO65BTbf5Xzrb5qf5ayQhyVDwqyKjx985OHOeTXhsQdGt0f872mWLwfO
	 r9msB1KIIiYXx8PONXLi9NE4sPCqkIzgrIMk1Kg2tOLiA8UFcDCrb68H/BFVQqs8DHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
	b=ztelRUirFJtm257gM/RABBd6Hrnqs1BPM7fjO7pwWNGSZPeu6N3bc05QV0Tkw/U4ryQk
	 WOp70B2LqHUkhlWjjxnU9vZQyoGeJr33FD1PxmhH0qAf1k/rLJG7h02gM53POM0XtLoCY
	 7++OWYzWu9cLLaYsOXf/sxiJ3YqpuF6Og/FI0f9LTjcBI3tvi+NuFrPrrHzlepUp5ao6Y
	 U/9Sr4dwLLylwxu6czgSRQR8oXUft44eAiD+FoDbEB/Z8AQFTP6N5IvDZOO+SDc0Rp9T2
	 vJ5z7XJkDAe+IHp604Z0se3N28g4jA6Jdz9YS57jDnlbAGhbqSP4Jmmiiwwg1sjgylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFGJ8LrC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45540606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 00:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45540606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFGJ8LrC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22702455e9.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798073304; x=1798678104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
        b=xFGJ8LrC4myEkWEorp/R+bW8gNuMdNm5+3CJt/TyI1ROk1BPHZbId+zaI8fveKSa2m
         7oQorfwL6XtgyOWyYK5POwIf7IP39n3p9KxdW3/Eyi/UA6X+kdNm6dbkeNQhqmgkU5aL
         RiHyMfZYKWRjAAhkziBZZo/Zo5esFMIJ02GRbsmt3IILA8VvMQtiu6JaRI4cxZZ+7wJ9
         XDIpTe4VbGf+xExco9L77bD0fM2xn9D1ajlJXxW8FhgYuixz63kAfNHI6DuScBpc3XHm
         Gz7DwJde7vr/JDoXuepB6gXOX3cCgIiyvYBtbjsQ5cbNhb0CePbqx+BlzmDMSow0KR7P
         RCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073304; x=1798678104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
        b=lcTOPyLfjVctf6oqAKVkiTvQE9Mm82g54F2co76Qq3ET26ZJSJj/5E5k+VLRz4f3xB
         2COXGphHNA4LsWAqV0f4Y0+1CoGp+mN3EWnb+o9b2xHxNnJUob7exo7dAofZdM/QcoWF
         1fd5O75JXWNQjuimNn75yD4ywer6XlEpbowE5B6Fi7D92VioS/mgqfXNbuPFDFQa921r
         ds8G1FPPavLjsUHBZ1nSPacXVxSURTPZKoAk7YJjuNlilRIOI94nq3yI1nStCG19HnWg
         RnmqUey056u0ps3ARGGMQTKjMfizDiZNjjK6ns19lQhMOAyzz8S76Fb9OOsb9jQ3oZF3
         mDsg==
X-Gm-Message-State: AB4q+uH4TYW3OFvv3ynGL26uyqMoKFqLNiQdSgqHi5F5HNG9FfL2rura
	AxtREMsKuD9UoUpKzU5zC0mrSs+rckmXxqIRB4Qz3qTD7EL6v1xR7dYKfYpE
X-Gm-Gg: AZFdTZdO3VBsPREgh7on1tVDLVUpk1+gLJGUAB0qy46z7w6BcK9PMQbrbQOGfYWUaiD
	LWpxgqyz7dub/SpMHpqS3ogofi/rzkihKBHEceKdnhSxsLYMr+pIzTqtVzUw+2Pa214OQ+cbUyc
	fBp4NX/zbHZfsBPERochvHrccMgbCO8mqnvrDewx2m+7MpjAlSKZRVkejkWQUleVraSpneK8oEK
	ts1h5ax1mEAh59NfkDqIShjQYyjwnnj9yf1yAohU+EqwHXwDwNL6cwq6GUiKWIa5s5vtjDchJRT
	Q7+I6bYPaDCTeId6TPCPs4TgcN6PxIRg3rxypCoSE/JoN+tUSV/Yj1/Kg/vN3Q8CxvsnGXuBPw7
	OTRf4RVWn2PcfIf//TZAhli6EC0p72nPMleHQpnDl4K6tRnwqyLnIbvsdpPsPacpwgyW0VPoVgo
	ZVuwmiqv5exoa9AtML0iSkxZZ3IhyNbS3UdcdLJVZWSg3URbPXkl9bx571m4uqt7OM9vb05X3zI
	e5TFe9KAxArxiYEfOac5CWWG02NoIUjYuI59yx5YLojxkAgu0vS5dc6EE1QqILn1LEYlva7EnPg
	HBAJBiGkTh8uclLrzKUjtViD4+M1BBlgkQjtX6x6W9/GH3ZyxBPc/to0DA==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr123406485e9.31.1798073303450;
        Wed, 23 Dec 2026 16:48:23 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm284665765e9.3.2026.12.23.16.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:48:23 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Kalle Valo <kvalo@kernel.org>,
	Amitkumar Karwar <amit.karwar@redpinesignals.com>,
	Prameela Rani Garnepudi <prameela.j04cs@gmail.com>,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 wireless] wifi: rsi: cancel roc_timer in rsi_91x_deinit()
Date: Thu, 24 Dec 2026 00:48:14 +0000
Message-ID: <20261224004814.2094242-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rsi_91x_deinit() frees the common struct without cancelling the
roc_timer that was set up during initialization.  If a
remain-on-channel operation is active at disconnect time, the pending
timer fires after the struct has been freed.

Add timer_shutdown_sync() before the kfree() to ensure the timer
callback has completed and cannot be rearmed.

Fixes: df771911914a ("rsi: add support for p2p listen")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Use timer_shutdown_sync() instead of del_timer_sync() to prevent rearming
  - Correct Fixes: tag (df771911914a, not b78e91bcfb33)
 drivers/net/wireless/rsi/rsi_91x_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/rsi/rsi_91x_main.c b/drivers/net/wireless/rsi/rsi_91x_main.c
index 2ce5147666208..47faccf4f5aba 100644
--- a/drivers/net/wireless/rsi/rsi_91x_main.c
+++ b/drivers/net/wireless/rsi/rsi_91x_main.c
@@ -419,6 +419,7 @@ void rsi_91x_deinit(struct rsi_hw *adapter)
 #endif
 
 	common->init_done = false;
+	timer_shutdown_sync(&common->roc_timer);
 
 	kfree(common);
 	kfree(adapter->rsi_dev);
-- 
2.47.3

