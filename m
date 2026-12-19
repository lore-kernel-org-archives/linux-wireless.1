Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658214;
	b=HRU6BLos+VQ0hNEZH2H3SVgnZJD7TQhVtw4qOCFan3xpCHsGpG+nv6InMz56Ld/7O71R
	 XaaE7RnZMdfwjipAj+3wdtzOaahMBiKO8Mk7efVvQgM4cjXSglQyEvAxJU0ftDse7c0jE
	 eQGnrFMbMxIPYssJZt1lW2a8pPxDbPV8oUN2W+vdqPY6Qe1px9m8tVdVX2RIVKTS3UiAw
	 jqoowC4UbvC7PfIWnvXrWGUarB/1iM7sAlTxHc7LA7x/NkkuA/GSC5GSbB1sFsCfffO1k
	 enOyttDcYHJibgMj1Zz0RJTQxoq9XFtdMB1i+ojyE5+Umi7ft7xENGiBDLHA467lZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
	b=cphW9NfqR4T04vkpf6SGgQid4+ukv7LyfDsAD6VyrbQQTi7yXbq02JgXtP3yqb6oNNN+
	 lVQVsKKC8LKZkru5ZBxcQTwZS95g4UnHo+fhJ1NWpuPRWHJbLDX81ra7YGpiayAjYPDCs
	 T+LiBL1QD72aJEHcriFl34jX26r9TEm3H5Xozr08YNv9iGHeUcPpLo7jsVze2dHmU1Blz
	 NAw28HGmlRABLjnzHT5wPKAnzLPaxI6+qjpa0IaivEBGsUTyo2Jes+1q2lJiBc86E2UeV
	 3WRRXHJcGvFFOOKqOMovNlZSwmB6Sio92Zkw8VZkLT5rys14nS95x4ITKGME+dsKgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htXHa3Im;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56344606A33B
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 05:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56344606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htXHa3Im
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so863504eaf.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658213; x=1798263013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=htXHa3ImdzL3BHXTwbI42L0fiIKdJplwh7uD5OBZFcuFLGi7gsrCcD7YmxLYtB1rHO
         Wl/7HLRMt1oJO+QOJgh30KZt7Xc7bOknmMhbLlHv+ZzdXIjIQVGx5fiIdE6mDENitE27
         +fqfFEAcjWBxptM5tfWJ39hhMDohH9/wbPacFGCI6GIkIF74bp+cSoHAHm2vOuEX3pfV
         aFr+pvhOHa2dv/Miz7LaNzDtjfbni/RMKNOgZ7Tx8Qa9H5d952UuPx4Bivz/BS/vYkGq
         f1oz9rVRlEaGxfeZzsLphx8lOGcDQ8druOjnQOI3onBGLitCy24BpcXg6AsfkrOWA3au
         6IOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658213; x=1798263013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=Ayq2JbK7BS93/JI8tPRnzX3mbwWr52uAxERQFbo8AQP2WFrfTMK0Y0VRRLdhr7+VKG
         2CKBFSXwTEOYosUCltjAgmLAKkbGf/cDBIGCdMRWICU5O9pCjRQhn8sD7dsy93PIYpRz
         riJ2GxIA78AvQqlN1OMkQ738ijkWcld46cc+9s+SY7RweU0NwOepH71wUUAkCCXkSLXN
         ScMX33w7YkDo9NZCtbeL/VwdxeSWwI29SXypZfFYNVnJ6dxPrnjYFhxfvTQPImS5lgmw
         3XdWksPNnFiTlY1Hfw5V0Bwr/pzqtBIyqfp4fax9dAwYQwuviyQyxryhFRD6DEeFWhZ1
         3O8A==
X-Gm-Message-State: AB4q+uEfucTWyourMCn/f3JkLo7Cv2tWenJBd49G/Fp71pFe/4FEF5xs
	MQRlMJnn3fqcHm65YK5oWnsI3Sw4pLADYt4+6RK2URlnTj+yYjiWX8o5
X-Gm-Gg: AZFdTZcSNH/40V+vdzJozowVGOWfsVmoPtLiO7TqwIEwYQ7AQPzDSxnyFX8VwunBGlE
	FsEQ4i1ktRrUf+yrRp/Y8Crh1zX+lf3XQvG91Qc0XQakKUI4/S8OcszEMmN5d/FA7nXooXxfWsr
	QF17HLQ/dzBwozaf4Lvjy58kH5zBcNDs2WjpiqRBYMEE6f/QsN5MxhNfGu8nFoOLmXO9J28n5ok
	acG2jl8NAeqNoyibtPXMYta2YqqCv7txoDJSH1ix27/BI+Ih7NGGje9B3pEnQnqk3HekyfnYrls
	St5vN6CazJM2757QTnUZ0AKWUa8e63AbFfXUiXXus1vtUeBZn3C6ZKsG8HEy1X00fP6mHGU3bm/
	bWRpfA//BsFXQmvuVsquMPfb9lBiUwb6sUxeJBdRAsIZfICceyvdM8wtlDfX4UxiNA4rBtmFP3N
	b0XND7d7m1+0rcJHqCTrlnnwnF894V5/xkldx/fhA4bP84TVPH1cBNomePstYIOx4JEQMvYaA2R
	nsmhb3d/RdFWR3gvyzsTDmv49MVJMTVlo8kC0X9OXlKvUzTKI2IZNsYIKWochC+HoiGgm3OLfpf
	QCU3dXdNWpmjKGuiN2YK0eNX9652ZYNRx8jboEBZ2CQmkw==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id 006d021491bc7-72f59291b7fmr115849eaf.38.1797658213550;
        Fri, 18 Dec 2026 21:30:13 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:12 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:30:00 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1108;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=/eVtvAwUgb6Xu2GtiCHb0vlhhrfbh+GzShuPgxUXVIA=;
 b=M5KnmTnvrXndZCZzfhTaDnh/64/Qo8ZDIMTIVuQbsiKl2FlrFw1zt4JlbRKMZMgmzEOy3ZCsl
 dKELO4RDjKJB9Bqclu/f0hd6qRK67ae5ZSzms8GbkCCUCjDqEWV/sNA
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 3b40c4be089b..1423d00b1fdb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mt76_worker_enable(&mdev->mt76.tx_worker);

-- 
2.56.1

