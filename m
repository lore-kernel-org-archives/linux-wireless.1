Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109065;
	b=HZisIGJk6MvHMrRmk3LDriC5AMcP2LEO0q9oJ3w4Y7gFTLHM7VF7TkylQZaY6XlMBU6S
	 mHxaCA/SPZV/9LTanHS7vjfz6p3qKojVfa9odQJsbULv5nbW529pZ5UoDRu7qJh7U/C0W
	 59RAaHp6UUyLVXoQmZ9XDYRr+qQrLGKAT6Z5ouwHD5U2yDXmnEXqvNWnNDap6D0oCnlxq
	 HJg+RfsD8bNs5xChRrQ8tW6Th2njqFqKopFg8bDJGs2dUxsX1R0jnfm6/VnMVGhobwO7+
	 nQEUuwXmI612MfoDqjYJucOTxHns63+pXUO7nfsfzeZ/rAj+5sQ+eoh7puRgpiLoa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109065;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKGGp74mjU+BXNq2Gic0MeWRT5MS0WNbwEuURtfJK5U=;
	b=Z27DfmYNsY4D8sZkyAWDqZJ1UMHl7uUTRi60oXdTWi1M8/reZu2B3JPAgejyVe+65UP9
	 mYNTyedYg+hjHzbZZRrsBBh+6KFCjE+k/OM+/cIKE7pvkiJCFWsbY6uPflYdt8yuLjuAR
	 ZHS4uhTJ22P/K0Nf5QCX/4LNhgr/pxBNKd6+h8DZtj0mkhrgL8lFQJRZlrD3MZoPlODTj
	 gpWVTdYMU8NpbdijCRkD9OWHv8V1RtTuf4vkomaFfFr9oViyUIR/0T9WFixKtgMx/b0pZ
	 F5hwK4HChgbGqwzjnazgZBsLFPxzLU7eKiX1lRjKLNpXo6gTBB2sCYZgH4ptw8W6nQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=YZrA6HMQ;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADAD606A68B
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADAD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=YZrA6HMQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=xKGGp74mjU+BXNq2Gic0MeWRT5MS0WNbwEuURtfJK5U=; b=YZrA6HMQNf/yHRjnnLEyZhVHIZ
	Ro1pVbHszl9Y7iRH8MP/7uTWYkXy7u3DsBtfnPZ0dmfGVuqGs7htdhhN52XqmcyqKmr+Am9H5lfNE
	nL/1HdWeAsIZB4+d8TbAq6paOwdD/wdCbGUCgZmfvd5LElo52oDkgN74Vu6A+7uBdKdw=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-0o
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:42 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 14/18] wifi: mt76: connac: release patch semaphore on timeout
Date: Sat, 12 Dec 2026 21:57:34 +0100
Message-ID: <20261212205738.3482172-14-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

If the reply to the PATCH_SEM_CONTROL request is lost, the rom may still
have granted the semaphore. Each later attempt to get it then fails with
PATCH_NOT_DL_SEM_FAIL, and the patch download never succeeds.

Release the semaphore on timeout, so that the next attempt can get it
again.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Fixes: 1c099ab44727 ("mt76: mt7921: add MCU support")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
index 230487da1ccf..d1596f0a2cd8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
@@ -3417,6 +3417,10 @@ int mt76_connac2_load_patch(struct mt76_dev *dev, const char *fw_name)
 		return 0;
 	case PATCH_NOT_DL_SEM_SUCCESS:
 		break;
+	case -ETIMEDOUT:
+		/* rom might have granted the semaphore anyway */
+		mt76_connac_mcu_patch_sem_ctrl(dev, false);
+		fallthrough;
 	default:
 		dev_err(dev->dev, "Failed to get patch semaphore\n");
 		return -EAGAIN;
-- 
2.47.3

