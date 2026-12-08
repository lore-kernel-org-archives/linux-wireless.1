Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757145;
	b=4OQE/ZBifGOQBmL5OuMtDLMdauIpmQ6fiHI3onFtAuQZw/TqmL1RhYkN/S5GMyQUoYvf
	 Ih9pC/JicI4b2eTkAYvIguGexfvvZS5uUqGR6ADUlnTWbCqeYh5zaoA5aOnhyzetNcycf
	 gbKD3mEnJDOUmTL7cRAST45D0JUTYh8/hfk8pvAvYXCUIzJPQGgr8UWRdQeohhaXq4997
	 90e5qm/eE6hM/gjV2oWE5P4XAOrnbzfae6KYP4TP3go5PbzWVJ+SHFmNZqBEQ8amUdRbV
	 evLV+qNHhNjM7BwP9TRB5l+s0bQ+jMAXPCOXjbBc9BRaNwqL3ve1qqh6K94m+bhWf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757145;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=VBjuSOBrOKJsEYyiyQXN1V3V1UxM7KBwD/RnQ1PN2gU=;
	b=hCqq+BaBriNvs+9bnmlRLyPfrNDLl+Q9InTbv9ugNOwKVSKdvbneGbK/AQEKEpspoWPY
	 x/gzo+Wpq5HctJDoBWMkQS5BdUDoC8sZ2mDxxxCgGFba4MeXsAGjghZ5XawzI206wLzZK
	 eeE7Ce8ptQYhDeScAGY7g+L26SrWSbF8Jq5aqHWoYor8kY/Uuca+mpAT33evFKwCiOQE7
	 Y5XNm6c6PgkcPQl31gjYWK6fstqGI+HfaMskOe+tk1ysJZ3ZsIPwxzLM1u2LXFyqW505q
	 zSHr9BQ+b+3atV0SckMaN86E8pPfiBJQxAo8G8lOxIeXPOTQ8JjkjkNhzmjPkAzN/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="k5g/HtgY";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C8A606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 19:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k5g/HtgY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796757143;
	bh=7cL3RP7OebZ+/xvveKAvL/lIleu8xCxlXYS62kwnh1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k5g/HtgYFj+AJ0kiSfNw9Myoud419+mqkSIdVqnt5wSz9DlRRFjIys/WRYevUBYs2
	 956roLzEcwJhvCgL4Q/xi8mt792j6x7k3IrJFCZOt/FirRDh9PoPZ63vsTj5qJ7Dkj
	 FX9bn4UuG3/g9ZPcDGDiYuacfocKLqk+8wfGPY8mQ5JqqkRvG9iGDeldxBKfuNOpxO
	 Ynmw+yVeS5b5UQjCBuH+toPb+YDMokB69+EZTcBct/KEo/OADJk9Py1I2Uvg9NLdsQ
	 xK5hVjMGgXerzScXtEz0XtN1Kr3VxDO6U3PHIHre8wxtLXWtpaTX4W6N9FTCJKaha2
	 rNUUt6QfRfF7Q==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 96ED917E0CF4;
	Tue, 08 Dec 2026 20:12:22 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
Date: Tue, 08 Dec 2026 19:12:08 +0000
Subject: [PATCH rtw-next v2 1/3] wifi: rtw88: do not trust a claimed
 decryption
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
Message-Id: <20261208-bob-rtw-next-pn-guard-v2-1-8bf529dfa26f@collabora.com>
References: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
In-Reply-To: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Po-Hao Huang <phhuang@realtek.com>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, matthew.leach@collabora.com, 
 kernel@collabora.com, linux-wireless@vger.kernel.org, 
 Bob Beckett <bob.beckett@collabora.com>, 
 Robert Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

From: Luka Gejak <luka.gejak@linux.dev>

The RX descriptor says how the CRC and ICV checks on the device's own copy
of the frame went, not that the bytes in our buffer are that frame.  For a
frame that is marked decrypted mac80211 reads the PN out of the CCMP header
and stores it as the key's last PN, rejecting only a lower PN, so a single
frame with a garbage CCMP header makes every genuine frame after it be
dropped as a replay.

Only claim decryption for a frame that passed the CRC and ICV checks, and
only for an AES frame whose CCMP or GCMP header is well formed.  Such a
frame is left to mac80211, which drops it without moving the replay
counter.  Mark a frame that failed the ICV with RX_FLAG_FAILED_FCS_CRC,
the way rtw89 does.

Reported-by: Bob Beckett <bob.beckett@collabora.com>
Closes: https://lore.kernel.org/all/20261016191100.1781056-1-bob.beckett@collabora.com/
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://lore.kernel.org/r/20261017083313.56113-1-luka.gejak@linux.dev
Signed-off-by: Robert Beckett <bob.beckett@collabora.com>
---
 drivers/net/wireless/realtek/rtw88/rx.c | 35 +++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c840ac0..2bf53da7c6f5 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -208,7 +208,7 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	if (rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_SCAN_OFFLOAD) &&
 	    test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
 		rtw_set_rx_freq_by_pktstat(pkt_stat, rx_status);
-	if (pkt_stat->crc_err)
+	if (pkt_stat->crc_err || pkt_stat->icv_err)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
 	if (pkt_stat->decrypted)
 		rx_status->flag |= RX_FLAG_DECRYPTED;
@@ -264,6 +264,29 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	}
 }
 
+/* CCMP header: PN0, PN1, reserved, key ID octet, PN2-PN5 */
+#define RTW_CCMP_RSVD_OCTET	2
+#define RTW_CCMP_KEYID_OCTET	3
+#define RTW_CCMP_EXT_IV		BIT(5)
+
+static bool rtw_rx_ccmp_hdr_valid(struct rtw_rx_pkt_stat *pkt_stat,
+				  struct ieee80211_hdr *hdr)
+{
+	u32 hdr_len = ieee80211_hdrlen(hdr->frame_control);
+	u8 *iv;
+
+	if (!ieee80211_has_protected(hdr->frame_control))
+		return true;
+
+	if (pkt_stat->pkt_len < hdr_len + IEEE80211_CCMP_HDR_LEN + FCS_LEN)
+		return false;
+
+	iv = (u8 *)hdr + hdr_len;
+
+	return iv[RTW_CCMP_RSVD_OCTET] == 0 &&
+	       (iv[RTW_CCMP_KEYID_OCTET] & RTW_CCMP_EXT_IV);
+}
+
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status)
@@ -285,7 +308,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	pkt_stat->shift = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SHIFT);
 	pkt_stat->phy_status = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PHYST);
 	swdec = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SWDEC);
-	pkt_stat->decrypted = !swdec && enc_type != RX_DESC_ENC_NONE;
+	pkt_stat->decrypted = !swdec && enc_type != RX_DESC_ENC_NONE &&
+			      !pkt_stat->crc_err && !pkt_stat->icv_err;
 
 	pkt_stat->cam_id = le32_get_bits(rx_desc->w1, RTW_RX_DESC_W1_MACID);
 
@@ -328,6 +352,13 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	if (pkt_stat->phy_status)
 		rtwdev->chip->ops->query_phy_status(rtwdev, phy_status, pkt_stat);
 
+	if (pkt_stat->decrypted && enc_type == RX_DESC_ENC_AES &&
+	    !rtw_rx_ccmp_hdr_valid(pkt_stat, hdr)) {
+		rtw_dbg(rtwdev, RTW_DBG_RX,
+			"AES frame without a usable CCMP header, drop the decryption flag\n");
+		pkt_stat->decrypted = false;
+	}
+
 	rtw_rx_fill_rx_status(rtwdev, pkt_stat, hdr, rx_status);
 
 	return 0;

-- 
2.55.0

