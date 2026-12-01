Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107941;
	b=W7xKdP85k5YPQQtbXdq1ZNUme5lnpQaSvg0MuZt8pDhOk4TdVVB9T8riJpQS9JT8dr+7
	 F51liT/piSewEhr1bZeGSXdWfMJnAzlLtwxk4ZCNru/vI+pA+hhtOaFde2URmr0Qca5ym
	 rT8Me4Zb6XVbWccJvuP7VibKtaCAdqI08GKWdIwBOLPFMzJHUh3AgXuIEtARdlcZHJ4xy
	 bdGSAVjAI2AmxX2vyR+1rbTN+6GC32KpXbhhjp5kRhMAbSwS4968m9Lfma72S9vk4MsyW
	 7Ir1LK8Ga9jFO0A3MoSpjuHRwtJxiY/1axqi6UNScEiYfg3pZtQOvgNlffbvBfHV0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107941;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pPbKFsXS/D9L/FReWeQhI9JJlZ1mjMu4zd8+0Aje5vU=;
	b=Qo9s/tvQIQSMw9DPsTAfmBvUHLsdgrCx3XxtiHfkBLlGKsbQBVZTM+9RLpy1mBK2PCdX
	 HYL1kX93RZ5U7UkFTOd6cs97YJcviCvu1uBiILFOOnna7xVxvZf+pIDKxWY7iOEH6CRFm
	 n5uPzf5wfxtuMZE4oUJkUNMD+886qIBA9AaOmIzpvdEthXxBAUoYFMPRKHiFhYiqbYV5+
	 2Nu3/rUt+RjoX+q1ibVwoGvVBeu4OBf32U+/GHIWMzhIXdWM9NcfwJ3oNUL/NlccbzBXc
	 VlX7d6CKKvaQf3hvgj8sG24jAXVH9zEgf67IvAKWMNZRQhoP7NPnfY8m3vTlmSW2NaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AQ2aALNe;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CD0606A32E
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CD0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AQ2aALNe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pP
	bKFsXS/D9L/FReWeQhI9JJlZ1mjMu4zd8+0Aje5vU=; b=AQ2aALNe56WFVSQsx+
	fpsinUvzat1f/l7FpSV7ZAM7W8CXcYp3bUpxQnTmh2KeKe6P9P6SLzUhq2uOqZFT
	cNoILeE19kBE38auh1rUDAWLOFWBwHweok/bCRfr7y6f4f2T/JByZuAmlHxCp1CK
	1R3lDt3kFa8Ij14JlVhIBSbiE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnn2Bwbg5r89soLQ--.50508S2;
	Tue, 01 Dec 2026 14:51:29 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: loic.poulain@oss.qualcomm.com,
	andersson@kernel.org,
	kvalo@qca.qualcomm.com
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v2 0/2] wifi: wcn36xx: fix platform resource cleanup
Date: Tue,  1 Dec 2026 14:51:15 +0800
Message-Id: <20261201065117.3097669-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wDnn2Bwbg5r89soLQ--.50508S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xry7Zw13tF4DCryrtw48Xrb_yoWDGrb_Wa
	y0k3ykKr4xAF1vkayUJr1fCFWxArZrKry8Ga1Uta4ayrWUJwsrWr1vgr4fJw1aqan8tr1f
	Ar1DC34Sv3Wa9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUG2NtUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hEWtWsObnEpogAA3t

This v2 addresses Loic's suggestion to introduce a common platform resource
release helper.

While reworking the cleanup, I also noticed missing state releases on error
paths within wcn36xx_platform_get_resources(). These are handled separately
in patch 1.

Patch 1 fixes error handling inside wcn36xx_platform_get_resources().
Patch 2 fixes the state reference leak in wcn36xx_probe().

Changes in v2:
- Fix the additional SMEM state reference leaks within
  wcn36xx_platform_get_resources().
- Introduce a common release helper, as suggested by Loic. Thanks, Loic!

Compile-tested passed.

Wanhui Fu (2):
  wifi: wcn36xx: fix reference leaks in wcn36xx_platform_get_resources()
  wifi: wcn36xx: drop SMEM state references on registration failure

 drivers/net/wireless/ath/wcn36xx/main.c | 31 ++++++++++++++++---------
 1 file changed, 20 insertions(+), 11 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

