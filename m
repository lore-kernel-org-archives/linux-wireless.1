Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013753;
	b=vj0sdwYsD1GXrtz8Eq1/2q9sI5p2LKGmWqgAJpihJi8ZLeXifw/yG4ZBZRefQuAQpUHe
	 JEHYFSfSnNS1ggS6CLxk3pzgtDBlO4KK7rTLeZBU3Z9HQRLOMfVAVli5KqFUIWhEIyCse
	 QIlypXZi/nyIoZKzQcI74b5PATceHOmy4lTS7p1xjNfkhRDduyopYAlkJ8FMc+BJ2gnpD
	 fonBAVgdUY3Ny4hDQE0g3VA7QNaxRfwQ/NHpz478w4FGtQT/zZX29o1w3Zi9F20Xx4iel
	 jlSshz3LttWwPztg5Wl0O2gGlVstLqluWR9h9O8E5Wxfd2oo94FTFEZ2AMYLhj80b7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013753;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2hQ/JrYVf5DOAetk7VzGO7uUeg/qRs2EKJiOJVLQ4Fw=;
	b=hBz/ZGCDfEswwdC2n+T1xd/V/03fx1sS13KzHcgzoGfC53cMUdSZFtUC/ACI1HAwA3o/
	 tjubkt2q3Gr/K9MjpbO3B9n8yRWoPRNDGCZ9YmWVoOpDd5fJxYl0rKG/S5WrgCH78hb2x
	 0gCIH1AMw/zn59T7jIYkWlEfnca9L2ESXonctRy9kVC+IMzN3lIAnRH35aGf/nVQNrCcK
	 YtT6iGAFs8AKZfajaNkx8oYwFQECPAy0LLM0B6XibruKNCJX7mLWV7yc8Bj1nRp3ByJY/
	 nCm/CkTAKyaE8hAKIh9XfnInkhWncmfNS4JHYU9Vkxc8F/enDQrWLMxPNsDj6j09YGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SqvFpE0Z;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0568606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 04:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0568606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SqvFpE0Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2h
	Q/JrYVf5DOAetk7VzGO7uUeg/qRs2EKJiOJVLQ4Fw=; b=SqvFpE0Zce4+cePOqW
	zznKwFtWpswwd1zCmvsY/goj4T/LpJUxrXV0C7MKozl1gqleeSroTHbf13oA8Kpp
	eDluX14k0SF9vCFk72xvLNhj5saDNT+h8dQmxQg8IAF8NWz2pDAHqazfBRr8Ekg/
	RXVufUyJFClVwJYOL7jAkIoJE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCXdiOK_gxruCsrLQ--.40260S2;
	Mon, 30 Nov 2026 12:41:48 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: loic.poulain@oss.qualcomm.com,
	andersson@kernel.org,
	kvalo@qca.qualcomm.com
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] wcn36xx: Drop SMEM state references on registration failure
Date: Mon, 30 Nov 2026 12:41:46 +0800
Message-Id: <20261130044146.2202310-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCXdiOK_gxruCsrLQ--.40260S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw13Aw15Jr1kXF15GFWUtwb_yoWDZFc_Ca
	n2gan7JrW3Cw1UKF40krWfZrWIyas7X3WkWwnFqa43C343Z39rXrn8Zw13XF9rur1IyF13
	KF1DAw1Y93yaqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU9a93UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QzAYGsM-owGNgAA3k

wcn36xx_platform_get_resources() acquires two state handles
which should be released in case of error.

Call qcom_smem_state_put() if ieee80211_register_hw() fails
to prevent reference leak.

Found it by a self-developed static analysis tool and compile-
test passed.

Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd910d2..84a1f99f40a5 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -1633,6 +1633,8 @@ static int wcn36xx_probe(struct platform_device *pdev)
 	return 0;
 
 out_unmap:
+	qcom_smem_state_put(wcn->tx_enable_state);
+	qcom_smem_state_put(wcn->tx_rings_empty_state);
 	iounmap(wcn->ccu_base);
 	iounmap(wcn->dxe_base);
 out_destroy_ept:
-- 
2.25.1

