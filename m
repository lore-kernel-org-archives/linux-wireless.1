Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377540;
	b=EQwm5kNi/jusmx0hFxNJUKmICClPgSmY1BX0MvE7NnutM4plfT4YOvrYzXfikUG+Zr21
	 /CGLmTKEAyCzBQ7uKAl3x3odfFn/yuHqbce+uB7MYprSaFHIR2OKQ7LKrNKnaU0j3Ut8b
	 +Ei10DOPsR7LLHBIf4nJXImGnujv6tsiR7SzDfnTHpnK8g6H93q7Qnkx7PCST1fciE/iQ
	 pxBPyJkjpY+g+s/nIoJAk4MT752czxF4oRaKUWiMaUZDjhl59qR2rFPgqjUBKsX1oQLdf
	 jj2g+8KTrbuwkESaK0pFjIF5m/VJWznTNvHmhPkendbkXy3Au/zlNUOxZ/2ANm/NICw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377540;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qrOszfm7h9fiKW0R1a0iyZwsxXCfWP0xFowQIULudOc=;
	b=Jy6TldT4nMRZHng2bxslhb//lRgo6GbPuTyAx7SsbOxIxrx6mfzoAo0GE7vCIufvhql3
	 o/yAPMYSoOAEk5GkiGge5AAQqBOqKizhMa3zBk5WNzhjDn4dxuYeIqzS7LtQX5MDLwKCt
	 m6FQd9g9blZ57EjareC9L4iJqTdkQ8a5IAWHTHL5thBxHcyeOyxvPlKHHpDa7WCqP8Ndm
	 4Hod7jV/ncBgicXUDFFK35SuWsudkN0nZGIVa0b/k8m+V72EN1zp1bCKZxEdWPzAnHYVB
	 Z3TJjpcupAZhuf/XXcPbNzfutiFQXFUiWyufV5h/dsyd6jMOoLn00syrycPaMVkg6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KWOrpVRU;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF14606A333
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 09:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF14606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KWOrpVRU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=qr
	Oszfm7h9fiKW0R1a0iyZwsxXCfWP0xFowQIULudOc=; b=KWOrpVRUs+3abP3nNj
	6w7awAwvEhRQ9Yup1B0LhoA2vWvE4xgGZKsVkonL+L+Kqzw/Z/BwebSb+Xd6g0YM
	nRn+0TgUvVzYTMgjWJ8xmQ6URl7wHhWPtPgC1KJPTm5vNxQB+z6qWXKCZL9FXxwJ
	XvE4RH70auHGYvUayCx20bgdU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wA3FxOjixJrbeNHMQ--.62135S2;
	Fri, 04 Dec 2026 17:45:09 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: pkshih@realtek.com,
	yhchuang@realtek.com,
	sgruszka@redhat.com,
	kvalo@kernel.org,
	briannorris@chromium.org
Cc: linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] wifi: rtw88: Free the H2C skb if PCI TX fails
Date: Fri,  4 Dec 2026 17:44:37 +0800
Message-Id: <20261204094437.1656649-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wA3FxOjixJrbeNHMQ--.62135S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr4furyxJFWfCr1xWr1DGFg_yoWkGrbEgF
	10yF47AFy7JF1ayr12yFW3ArWFv3WqqFn3Ja9aq3yfJr43JrWkur9YqFnrArykWw4DAr98
	GrnrX3W8Ga4ktjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUYsj5UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QVrC2sSi6V2gwAA3q

rtw_tx_write_data_h2c_get() allocates an skb before calling
rtw_pci_tx_write_data(). If the ring is full or the mapping
fails, rtw_pci_tx_write_data() returns without queuing the
skb, causing a memory leak.

Free the skb if rtw_pci_tx_write_data() fails.

Found it by self-developed static analysis tool and compile-
test passed.

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 66d2e5f51444..025b9c1502b2 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -906,6 +906,7 @@ static int rtw_pci_write_data_h2c(struct rtw_dev *rtwdev, u8 *buf, u32 size)
 	ret = rtw_pci_tx_write_data(rtwdev, &pkt_info, skb, RTW_TX_QUEUE_H2C);
 	if (ret) {
 		rtw_err(rtwdev, "failed to write h2c data\n");
+		dev_kfree_skb_any(skb);
 		return ret;
 	}
 
-- 
2.25.1

