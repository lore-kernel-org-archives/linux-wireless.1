Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370592;
	b=slFSu184UTKhW5ciHSjSHR06eILyzbBeyg0zenUt12yCPIg3Ir07Bdy+PQe5Ix5G3V5n
	 WZMXq0aDYEZU0HlKm8tm94trN/1iLRyGv1/foSSYfUPpRGjUHeI0wdkrx1niaBJg7qqMK
	 6RG+nRkNGdyAOi1FSC2qxaOvUPe+OyaQZ0GkvShzylRIy8Pk80XuleBiv0Q9B3O8owew6
	 E0vcO18oPlzlICaevAz08AdVmQ1V/TnTePium0feLoeTvZJddyN7YpLK5f01lf+BOIobI
	 3+hUra37E8Wm7L6R/aW0qLj9mEUIbzjeI4EFGB1ugtecMBQZOAudqA1Q2AQb7cup8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82B1yccDhDsPqcvvqsoB0PXAN3PG970LpM+bOLqVo1s=;
	b=Ih5qfJ4gNiOKo+CJPoG10Olu7/aFt5401+VUN+4hZ58+Hi5oYVGl+HSdGbGQp2csHsWj
	 27JELq93NhYL5RqFzxKCE3EtuEHcM+g41FMjiqYIZKN1IXaB4wwywUNrPFhG6NU7NHYh5
	 XLORFQfj2ubKRWCfNR64Ajjr2jRvbzSZtE/D36o+wlTeREfnQz790rsF9nuo+AdgJGi6M
	 nAvDNvOVVIEZW9p2JFeTDvhMvUyYhM/i5tt2LlcNaSK7EavB+P+jG/owjuoMiKSXWHSiz
	 gU1e3MdSKaYVveidX3BWR25qV+EGRjQKSGnpyZGYv6LD0jZ/EUGCEHYEQ0oxNrziJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTUO1aT6;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D882A606A336
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D882A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTUO1aT6
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so4661755ad.2
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 23:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370591; x=1796975391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82B1yccDhDsPqcvvqsoB0PXAN3PG970LpM+bOLqVo1s=;
        b=qTUO1aT6INkSa/84Dcq1mH/5hI7IyAZAKwK15B0JHf+l36Gk/yavdQsekLNeLEsiCP
         9IKddW0rs00gunrdrYMnaJQc9gq2bXQq1FUp0NiYW3FI60XvSp0cHuBBzG3AVlI0LJkp
         47q7Eb3yGDUkHuMYNiyutQAOW3VgBgtbvpj6QHa+NoEKLsefPkp6TtTLKVDZt0IrZa5H
         x5XOTw8lRRRBycBghSo5jXPOSzoeGDByMwb9pj9Cm2BlNGFskcgLS4orbNEAXTaL9p9X
         wmlaxijr6Ok/L4Y0kNtC7H15m5kE9sg6uLqJjbFHlOtlPZA9LFmePhIDIvmA2S2k2840
         gF3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370591; x=1796975391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=82B1yccDhDsPqcvvqsoB0PXAN3PG970LpM+bOLqVo1s=;
        b=wP1pztgdxvwQF2vQyr1lAqT9yf8GtSh4Wq4wjsuRcJ/2Md1RBPBLO1F9eF05wKq3aT
         PuIylcf2euglbNUzQ9Anwqm76ret17K2egwoSeXQMjl+lB21t3XrnYOYODvEFPOqSyg1
         TyVczRvHUqenDz5CTyDnGvd8LCgmCMbnNwWKdAOxQctIp8JDeEfbuN57SY3jrnkMcVrT
         2+ZghuY2Tc019+wRoYOpbaPKzYyr2AqggGNnsu3li/F+qkb9VfkKJ5nvm0mu00Yc5DMk
         TBq59P5wDGlxi5liM1OMstx4xOh6oKyOCwK4P93G6BxUNw0QdbT0gb/rv5k4fJCJitEo
         6+nQ==
X-Gm-Message-State: APuU4Z+05bWiC3XYYDOjNg53c/4YYh6lyCXKyuVukTvwkVgX8tl0+vQp
	WDJnUQGBKUwYasrZAOfi23hba8Qgd1hlGKzYgDxb4tJy9CHo2lplEv0GKcr/XQ==
X-Gm-Gg: AZFdTZe0+QmRAKNqvbvptHj4/znjjaySmY1tpjE5iDZ6wKAaNAQnt1nUpB0lfeGVOb+
	XsiDdsQ97f930mfasFGiA9bu1/Kiaomjo5Vfm0OrOT2W4VnHL8gIKcZ+AB85P8Mi0e4Hnvah3ua
	ezA6d4Iop2H2bbWQ6JihRCDkVnIyhFSue0g1gKsjdg0rpnKNJqQdy4es+1e6Jf2bkPsS+kSNtnn
	vs/+Y+bf3FPeLPOhYeixwQhYImFYhNM189ck5jcIWEO4CiRYCHFLP2bQeWq92ggPZvqTSQtnAtR
	qGlPNnhUo78txXnokSIxQK+gRmH/HVN96kZMdn3W0hsxlwsxVpMYHjbsyZj6IZsriyFowYV9tu7
	VrQz+bMcG/SNUTXjzPx21Qc5bhe+4L2AgtyS8oEFPwHnkg9Gl3Z+DTDfHay5npQ6qAc1QbwrRHZ
	BGkTmZ1cvscgYQjqvaKTHJQZfMeLzgZhz6krizITcKzU1SNcDMBA6ZnyAGU6gtdpry6fFNJOLSZ
	xSTxrI7JHW2mof4avtfQAOJs8ZW5XTHGGUEUIgN61sWIXezLHRUXWeMh0+goAZuZlw99xUhKDg8
	UkZbK5xKPCwey44xj0sS/m9yeUSt/VwC5HsFnf2pD1DLnhzPyUopMpHMY7jSD0dekDNFU/1YUBR
	f
X-Received: by 2002:a17:903:1a2b:b0:2ed:391c:1de1 with SMTP id d9443c01a7336-2f1b9e67d83mr11640655ad.1.1796370591016;
        Thu, 03 Dec 2026 23:49:51 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412ccsm6994345ad.49.2026.12.03.23.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:50 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 1/4] wifi: rtw89: pci: reject oversized RX packets
Date: Fri,  4 Dec 2026 15:49:41 +0800
Message-Id: <20261204074944.2942452-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
References: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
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

rtw89_skb_put_rx_data() and rtw89_pci_release_tx_skbs() take the data
length of an RX buffer from the 14-bit write size that the chip reports.
Nothing checks it against RTW89_PCI_RX_BUF_SIZE. A larger value makes
them read up to about 5 KB past the buffer.

Check the write size in
rtw89_pci_sync_skb_for_device_and_validate_rx_info(). A write size
below the data offset makes copy_len wrap, and a single segment then
copies desc_info->pkt_size bytes. Use that fallback only when it fits
in the buffer.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: Replace the end-of-copy check with a bound on the pkt_size
fallback in rtw89_skb_put_rx_data() (Ping-Ke Shih).
v2: Move the rx_info->len check to
rtw89_pci_sync_skb_for_device_and_validate_rx_info() (Ping-Ke Shih).

 drivers/net/wireless/realtek/rtw89/pci.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index 2b6a5e22221d..51851d2bee7c 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -243,7 +243,16 @@ int rtw89_pci_sync_skb_for_device_and_validate_rx_info(struct rtw89_dev *rtwdev,
 	/* update target rx_tag for next RX */
 	rx_ring->target_rx_tag = rx_info->tag + 1;
 
-	return ret;
+	if (ret)
+		return ret;
+
+	if (unlikely(rx_info->len > RTW89_PCI_RX_BUF_SIZE)) {
+		rtw89_debug(rtwdev, RTW89_DBG_UNEXP, "oversized RXBD len: %u\n",
+			    rx_info->len);
+		return -EINVAL;
+	}
+
+	return 0;
 }
 
 static void rtw89_pci_ctrl_txdma_ch_ax(struct rtw89_dev *rtwdev, bool enable)
@@ -290,7 +299,8 @@ rtw89_skb_put_rx_data(struct rtw89_dev *rtwdev, bool fs, bool ls,
 		rtw89_hex_dump(rtwdev, RTW89_DBG_TXRX, "rx_data: ",
 			       skb->data, rx_info->len);
 		/* length of a single segment skb is desc_info->pkt_size */
-		if (fs && ls) {
+		if (fs && ls &&
+		    offset + desc_info->pkt_size <= RTW89_PCI_RX_BUF_SIZE) {
 			copy_len = desc_info->pkt_size;
 		} else {
 			rtw89_info(rtwdev, "drop rx data due to invalid length\n");
-- 
2.34.1

