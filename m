Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528212;
	b=v6MPxQLJ86KjSlt5Tpyg3gTX3wf43HLjLsER8dxgFE2vUhc6hoGKYfcnF7ZKxR9nH3zk
	 VYmaVo8adQbQ1udKPzk5IeDGf5QA599KtvBG3VHJwuhKbLuZqJ06qgK/xVSiStwW+fnFN
	 U5Kb5CcZH7zV0olJGLbSRbM85glkQBWh14o3GFWi5oo6j6y3Arsc+Rg7/eg2avg9vhoe6
	 10zMlKwRrgSngnBtunt1z0cb9SOLcZx2Ce8lvSp9M48GCQpZTafjEAhIMEc1OXLtgs7XC
	 PKz8Jcx+D9mMCjJerynlFphGYNquv1ltWOfEM/5Q8PMnLnCWWF1r9CkDRiwMsdLy/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528212;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YIrC8VPE3F3RNCaehpNXcwUs+LSGlGyQJ/0h/SgR+EQ=;
	b=Jqh0MGB8QYohFeoLnwpYpjGOv9CEJfzbGmsAq31rS+KZc9kxuFVLwrFka+H22u6rbpx8
	 mf3xOpCnmtTdlJl8jCxHLp0bBL5eJR0bnjAWX7YAzY9DzdK2tinD1kwhAQbGwmZV9BXIF
	 FnkeiBWBww5RMPr6zb4AzLFZGIiiorkAF68ooNJkNdr4jGvPjqPSieqP7jU6s/29lou64
	 PTqkUVOHC5z1gP0N5gOiKmokoFSQaT2D8ZZqFc3yZP1PT6rs97jWWQX3iD8SNCfnL7S6f
	 +kCUyHgNl/ocDnW0DgsQZI3ZW//opAVSM2RBKgUlbGAOvAE2NGAP5R8mDNux8ZPHo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iqCf5x2d;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448DE606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 07:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448DE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iqCf5x2d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YI
	rC8VPE3F3RNCaehpNXcwUs+LSGlGyQJ/0h/SgR+EQ=; b=iqCf5x2dXGSWYmOU1h
	pf5t4hbCWXO+tX9uOqb8IjLWNdL1pPLCcXfrQEejwHKtCHyMtINPX+Cce5BEohfI
	lqTIxw3NS5LKqd1oIJa9tXpo5oXFJn35bIjccqqFJqC0bc1+Y9u+CxLJE2WFJ17H
	FCPjmj+pBIMW0HA0kC0Y963Jg=
From: bc <13848396639@163.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	byu@xidian.edu.cn,
	bc <13848396639@163.com>
Subject: [PATCH] wifi: rtlwifi: usb: drop RX frames shorter than FCS_LEN
Date: Tue, 29 Dec 2026 15:09:29 +0800
Message-Id: <20261229070929.789256-1-13848396639@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:QCgvCgCXipTCXDNrjAc1Og--.9048S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr4ftFy5Kw4fJF43tr1rtFb_yoW8GrykpF
	48W3s5ZF93Wr4UAayrtF4xAF95Ja1ktrya9FWrZ34ruF18XryfK3WrWFyUZr1UtrZ8Ja4Y
	vr4vqrsxGr45Wa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUnXorUUUUU=
X-CM-SenderInfo: bprtmkaytzllitz6il2tof0z/xtbC-ALufWszXMKgUQAA3a

rtlwifi sets IEEE80211_HW_RX_INCLUDES_FCS, so mac80211 requires
skb->len > FCS_LEN. The USB RX path only checked !stats.crc before
calling ieee80211_rx(), so a short frame after pulling the RX
descriptor triggered WARN_ON in ieee80211_rx_monitor()
(net/mac80211/rx.c, "driver bug").

The PCI path dropped these frames since commit b43f4a169f22
("rtlwifi: rtl_pci: Fix problem of too small skb->len"). Apply the
same skb->len > FCS_LEN check on USB.

Reproduced with RTL8192CU (USB VID 0bda PID 8178).

Signed-off-by: bc <13848396639@163.com>
---
 drivers/net/wireless/realtek/rtlwifi/usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/usb.c b/drivers/net/wireless/realtek/rtlwifi/usb.c
index 0048591c24f4..0922c44418ae 100644
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -384,7 +384,7 @@ static void _rtl_usb_rx_process(struct ieee80211_hw *hw, struct sk_buff *skb)
 	skb_pull(skb, (stats.rx_drvinfo_size + stats.rx_bufshift));
 	hdr = rtl_get_hdr(skb);
 	fc = hdr->frame_control;
-	if (!stats.crc) {
+	if (!stats.crc && (skb->len > FCS_LEN)) {
 		memcpy(IEEE80211_SKB_RXCB(skb), &rx_status, sizeof(rx_status));
 
 		if (is_broadcast_ether_addr(hdr->addr1)) {
-- 
2.34.1


