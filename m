Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632919;
	b=RJN/rk4wW9Np9CMrQa/yRsEL41FAddp1a/+L4+2I8W8IVqfYiweosmNuGRlMrRNw9SIQ
	 cHlgjQ/t67pR+IhYqKe0cVPxLyj3GY8ggkVisiqmEQvBN95PQxSXlo+4F46gzh7MYLoil
	 +/0/1ReDmSldcNVVPAmwLw67FI4D+6k2+Y3kRlck2IB0N/9qwp/fvj5aI3lgPcleNX+8x
	 pLpRQnk2yzHVHi+gkWgePdwqVYmkdFZtP4c1K5zIpPRQGBh+u2M0zQhSLksgMTxuuNIpm
	 lQhZKsQzMvFFcbzgFNb5v3VNLw5nxze3+iropwzvPy83njFlzQaEisx16mPLmOhqs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632919;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=8e7//YmuW8b3+AZG2LDJ5ZOqdreFoDrTvfGXuRWheI4=;
	b=xMVbLQvHG6bXrHOsLxyQd6jlZqpdkTLUkGDDcqJAlzKeBjUIW99qJ1UP8ib2f5ai+Rqz
	 OgiiXu11X7yv17DQrWMJkoTCMaFihfVU6cUmF1HJH+qw++LdPxwcLNSQKk9x5LcMe9xCz
	 N6YahvhphQ/kMRKbIFlc/C4Foau05ckGYIWbNIQKDPM50oqwaUAF6v15Y76RnWBDVsfY6
	 BF2otABFD25itVAGMLYHYJE/hKPQWT2zAH+12ROnqCYz/za3fle9tOfPpuOD13rWIqjoA
	 mSmy+5qT/UDqH41SuDMY5TA9HiZRJyDd8uOSDuSB5kC2HmaaJ7YxD2kx5ZyE5X4rOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef7yxr5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508E2606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef7yxr5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A131F00936;
	Mon,  7 Dec 2026 08:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632918;
	bh=8e7//YmuW8b3+AZG2LDJ5ZOqdreFoDrTvfGXuRWheI4=;
	h=From:Date:Subject:To:Cc;
	b=ef7yxr5sd5jx96Ixv9czbq2/MzFB4MW9prRjVkzuMeTX0Wj+fNwlrNAQiiULuCgoW
	 P+0zxORzyCYT1L+cJURe0lKilAOUVauxwH6MIVlluBzTdwXVXXRwlYilosY5k3Ckeb
	 EO7ZOH1/H955x6731C9eirJuxRHn0/pDGNM1KiC3B7KEESNfmGf9LBQXHtrhJUOL01
	 TiouDvctCGOqyItDoMXsM6Vg6P2cwp4cA2n5jtVslS2MurIVkCUyohO5IkwbuUHEB1
	 OBHIszT9Q14KLr8r+8ZPWYx/aEP7EaaPMZgIQ6fwIklAHKefNzFaR/BtIJmTxZ9vxj
	 h/EtnX9uFaFnw==
From: Lorenzo Bianconi <lorenzo@kernel.org>
Date: Mon, 07 Dec 2026 09:41:46 +0100
Subject: [PATCH] wifi: mt76: fix rcu_replace_pointer() usage in
 mt76_npu_deinit()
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
Message-Id: <20261207-mt76-npu-sparse-fix-v1-1-78f204b6d8c1@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHNpocxXpQtKxnYVpyNgii
 Hcv9B3gHXBtpo5EB5p+ze1dkKjvCPk1l6eyPZAIEiT2EgZetyFyqR/2OjdXXmznW5YcLjJGvUZ
 0hNp0sf2/Tvfz/AEwkOtQZQAAAA==
X-Change-ID: 20261207-mt76-npu-sparse-fix-9c2c04286e56
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, kernel test robot <lkp@intel.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
X-Mailer: b4 0.14.3

rcu_replace_pointer() declares its local temporary with typeof(ptr), so
passing an untyped NULL makes that temporary a void *, while
rcu_dereference_protected() returns a struct airoha_npu * or a
struct airoha_ppe_dev *. This results in the following sparse warnings:

  npu.c:514:15: sparse: incorrect type in initializer
     (different base types)
     expected void *__tmp
     got struct airoha_npu *
  npu.c:519:19: sparse: incorrect type in initializer
     (different base types)
     expected void *__tmp
     got struct airoha_ppe_dev *

Initialize the local pointers to NULL and pass them to
rcu_replace_pointer(), so the temporary is inferred with the correct
pointer type.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205065756.MAVmJQWB-lkp@intel.com/
Signed-off-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/npu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c4c7c0af6321..91f22b2bc441 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -506,17 +506,17 @@ EXPORT_SYMBOL_GPL(mt76_npu_init);
 
 void mt76_npu_deinit(struct mt76_dev *dev)
 {
-	struct airoha_ppe_dev *ppe_dev;
-	struct airoha_npu *npu;
+	struct airoha_ppe_dev *ppe_dev = NULL;
+	struct airoha_npu *npu = NULL;
 
 	mutex_lock(&dev->mutex);
 
-	npu = rcu_replace_pointer(dev->mmio.npu, NULL,
+	npu = rcu_replace_pointer(dev->mmio.npu, npu,
 				  lockdep_is_held(&dev->mutex));
 	if (npu)
 		airoha_npu_put(npu);
 
-	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, NULL,
+	ppe_dev = rcu_replace_pointer(dev->mmio.ppe_dev, ppe_dev,
 				      lockdep_is_held(&dev->mutex));
 	if (ppe_dev)
 		airoha_ppe_put_dev(ppe_dev);

---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
change-id: 20261207-mt76-npu-sparse-fix-9c2c04286e56

Best regards,
-- 
Lorenzo Bianconi <lorenzo@kernel.org>

