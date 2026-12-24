Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137830;
	b=H2Yk687jI7kvJRRfIgdoWGg6fI14z0YkBYwNNrebnqr9L/uSEpob9Y/ioqFMIb/VFYsk
	 d33fDmJ601qKVwUiwU4xKPyDisq/59jOs7mN35Uz9RuPBQ5Fv2vaxedOZwvJZVOwCujej
	 gucYcEtk6lu7jkphxWeKez3vevnF0FRHY9vBbyerX7WftWDyr+oW+a/B/+ssd2jjDCK7e
	 wueaun9Vtx2+4ImBo8iyuK3CteSvCcxvmsMdiDR6CtSl7pQITGzqvAhk8aB4aSiU32vSt
	 mv8oKTrGDYKNeQ514P3Bl2DZcpX9Rxd9n1ax86S33pTC5irOwfOvJaKXZC6K9FRZkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
	b=pbgaaXCQMpsvumrPFrEE1hYWPd+kgmk7s5Etm8Jq93pYl/3WZPWL+tif85rpvH3bowrW
	 ZpyOEBGL5h+y98e+uxgZZcSiBew+uu1lVNwT12L4Fg0wJHZuq88uyUaxxk56pK6Pca3mx
	 mt7i4qElHXQp5d/9xvj9iltxkIT/j2T4M4vefHou/BDUJJaSCXM4sg/IyufE5aywsotiR
	 eIsV7Q9rTxucu2hqUQTBwT3I7sH4vvD0S4Pt5D4rUJikea1g/H1sCB9mZOXs8RCHhn4Ka
	 cbn5OfVZmY7jHqpR6Mpj9XwZdrCozse6fslwRWgw9YDPGFQhzLe1ZZQJCwWDpias57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhX9nfwt;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA06C606A339
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA06C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhX9nfwt
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-866c38f15cbso52450a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137827; x=1798742627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=nhX9nfwt8mR1rtnKyo4Qh2nOvHTXRym9TgcHADuuqnVBD+7EgerVmrTh+wdV/pwZzU
         LCfD4q8C+jtcpnfpiRgbZ6EjRXvk6QzygK2ZJMSv9Hw4wmyW5/tYrhvKefGVDyqOF09i
         hzswaFImGrPfN1R/mWrW4S51CgONl9IvbsDt6KDXerAbox8cZT7LkboP4sJlwt4HFCtD
         tFc9UeuSC+1/kDjpaQXs96m9W8yYHleWfIe5PfQSoJSIggbiTSfyUOvdXVGCQnXwn7VE
         AsEuWEFcN8fYqSe9C79Z3jFznPxdmR1aIJwWTKXULwA4SKfl4aqXPa2aBpTasHCBUdN4
         V19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137827; x=1798742627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=Ur2Si/pJ35r6wiwhwCcftl3X5eZWUhd9dleu2boBll6nx8GFsaXWrbRmBtDf7vp1CJ
         gxlC/Ei3K0JNoNGXR4q/BDlp7VfeDSE3t67YJyjMdQF3RE6ycak4PqMkWeg70evzbLOQ
         vBZPr0vhWrLaWSwbD69SkBu+AA9tMf65Zkn3+tj6F+YEhEOeIC+b593eph3hirTKThOD
         WkcLldJDKBBaVDRJceyHxtjBTfXIjZycraDnm0Ib40DGcy6VpO6+xnsPylKYN11L9oXr
         dd/9Iv8tbEuZQhGm2E6nHDgJrmHAxu81l5cLDOBCCaO9Pxi5p54Vq53e8EBMgZfcAEWp
         5ZTg==
X-Gm-Message-State: AB4q+uGkkuNFg3hgRVX37eTcy126AiSI+892cQtm2zMCIqWQbODpPC/U
	GtbWqfFbFO7NQIpWfkttP2DWk+5D1cQJOt0Dd1tchda26I4s5d9Tuxjn
X-Gm-Gg: AZFdTZfjbHCEkLq7rIvD7GJ4t8Hc7MHmNEHmdGEw4n5mFzhJw4Ak+kVIpALHPL0bHKM
	QvpWpWzeiMpIGypDwnknabzuhpcqTiVelRKAZjm0QsBCahUccWmSH2UV+HY6S5acS5QBkpTfgDu
	vcODi0XTvtNdxO8TbjzGXgSYN3K9o2nkA9/zg0LpAZgsM2wztGAdA9+dCFeH7+i6j52U17jmXVk
	hEeBmrPYp6U5EHMUnPV0v7YaL9mwpVB0ESslakYRGk4smiJCgHBd74k9bab7ByH7mq6nZg0Lyp1
	BUtvOGwh+5ACVilZJlwJD1FVeEh7MHAc1ykrHdSMO9346tB3y8Asz3mv3c/cuUjGTbh1YJtCcA/
	DfKZMhwWOSO40su6RwEgjZEpbSXnJ3oq00HyAXDyRH3CBEDKl4BR6KGz3pXg5Enndnx6e3240MY
	Koama1wkp6RPinwWIskXKmzh0VIvon17+uooIU+wJwJ2grEfhZJrc+38P3PQ2qLBGKSBNpdde+o
	dN33WDHwRiNdpAO1FJ9tGVB2NoN5Jnvga4xQRd+gVlayaFGWCDRfr80gxtWl+VsVbwx+eYPuMgr
	waaoXImjGackKzrJTbkCHU4v0zUSK0rYTlx+ckKK2bK+0cA8k/KFY9FG
X-Received: by 2002:a05:6830:34aa:b0:862:a53e:6f51 with SMTP id 46e09a7af769-86684022a51mr6341516a34.11.1798137826877;
        Thu, 24 Dec 2026 10:43:46 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:36 -0600
Subject: [PATCH v2 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-4-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1145;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=BpEdetYHG44WZT8XhI9hcCxuLxyiPUyK5QCglLTrCHA=;
 b=XDXpt/S0HkPfoYXVUJnUqRMr9Cs7dyMOILE+syYCGROOtpFyo+pnafS1jwZ+v0PVDr8d8M/Q+
 Qo4zwEp7ANhAOtytzBCp6zMwtKV9/7FlHNiqkQlBQcyh4ND74I2NrNN
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index e5708a66af76..6c60e7415045 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -247,6 +247,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mdev->pm.suspended = false;

-- 
2.56.1

