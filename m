Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202313;
	b=Zv8xhKnKKnJKXQBdPdVqD/0pO0oQUwS8LUdUeIG/UHgVIEcpCoM4VdfVwmANIJ1NRfXG
	 zXTXoq8LqWILnxKOGfwbkgILuNEihWH6OvfzvTrlGOz+ae0I2+pQ4qVAJblzNtFlBo1oy
	 xXq7LvVLpWKVUzwM+Pxmg6+DAmfAOa6kggJD3JORsDguJ2cyNQdw6gztl/K+o0teOhJwD
	 CDARzJje+f5i4jjrkwmcBGynvgvBAP98vtYjNfp7BnPNDH5HJ/nY5cXKQDRZ4zcTM7xq1
	 XCTko500VUr32mevSJUwkxIvTAWTW2mdsBxq155j2gr3SObOJkWC20SmwN9YGOpao7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ym9pzGRi6o+aZV7zZH5JPwzqo2UC81ZACaK3qf5yhc0=;
	b=aoGSP4uPhN6d0VrpRq1PTuQLO6dGZunnpjUC50nkWjZGG8BAAfLNPioLm5X1KTr9CljU
	 bnzVfmgiD6/HI8Edt8g8q7RV+6xdTsC8N+SBg4U8Fd5kGWp5ntPurZahLBy9PjSYZwe8a
	 FSJEDMYUh4S7p7ABtC64Il2Os2YD56SebbYx5GeQF87XzYeqRYFRomCtI9I0+9lhbDWcq
	 0vNn8xFqx7GCdU5PsrTf6OnnAc43Oih8ssHRibY5pdw2hvlAdTerf6A4hN5gkR5ZXmTsn
	 vR/pA93L13wwuRIv63GJ+lExVy1Ax5VvRNeV2Yx8IC1mOMZXQBuY8Nj17rbiNboxjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0EejPFeh;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA91606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0EejPFeh
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so22100791eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202312; x=1796807112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ym9pzGRi6o+aZV7zZH5JPwzqo2UC81ZACaK3qf5yhc0=;
        b=0EejPFehpPROvtZ26gOfKckwCVxUsmLioFosP1C+5Jjy5jkDIuHUtewZ2qXJgEtSQM
         lecJ7vCI35xAW/vGzHIf2SahD/iC0iermoi67vkvorE8el9JuzwWHCWirOJsJxqsy4EG
         PBJ1JTh4GnUPaJ820hwbtSw7Xv1qLz3LOJjBKLwFhI2lhg4NxBV41LOWCOiTRmLrAzPx
         4AhKD4gEc1QnlKPJsZK1OND0kORjPf2bj6la7oD2ZAxKpRwzOjxKgHJOGaCcxCNQpPRA
         s4MWKij7nMSZ5P3HW+U00IMCpcjMx9AiLfHTtXCi0kZMINhLxfPsQF7R0mgfpIyvTVFN
         bAYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202312; x=1796807112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ym9pzGRi6o+aZV7zZH5JPwzqo2UC81ZACaK3qf5yhc0=;
        b=USwrcyYbiCWaXbrfUlLzTyBZdOX8utO/mTZjoJ0giuP/bYAPvzvd5B31QWGlAYbrUD
         +oWGZsBafUzI4B02WbMdQjYYZPxwkMa0rRGdMcOVgITwPIiRPIJUYq+Z5lyTlNEalCDj
         lRwuMVMBc8Zgn9O5qJrFN44fdCDzOz7WOI1G/ClIOBUlgRd3nZzERMTPz4mkDe+nN6Ji
         KcRH7NQFcUgxhZIY4/hsVGEJRb6RHHFBZK+kj1CSOP8QsnWhQWzLwLvsm87lKvBiMaIV
         NXFFarYRSQKQp8KVmElHbUVtjEO0NgdJ1ZTat/+XNOU0hUS4IPfb9ZKbecGhbAXEqG+q
         tXDg==
X-Gm-Message-State: APuU4Z/Aat4E7d0Juytk2PS/fAbt9bmXk2Zm51Fs5Z2123fiJW6c/Qb2
	2W4g/odKPInD9geiApJk1nYwxM/XqdmOsfFCIdCxJFh3jUKs9E1juMepcWdLrg==
X-Gm-Gg: AZFdTZe1VNrkE7Bl0M2R9+7Y2+ZX1OmVjabPqGZcQOqxmMNmZ3VIRN3EyN5/hpTZRK+
	HXBC+J2Nm+PtnmjV3jUoDuyhb2elAmk/6FB7cCssKUQNi+To3rW/IF5loIIw4Afye7r8asqWkC2
	++vZwaNPB4wh9dZuDWoao63nsF22hHzLsW/eGO2QCX3Eh/MmGkgfON4zlFcrtVmyRM0MvOj3vth
	U6FSN+ICF3yffWjUs7rtJHvVZ0F82cohlbk4c+dg6yHVx0xYF8BLAWcEsMihiDgg6Q6Ne4rFtN9
	3okVF33L+VnPZaf+X8DsdV3gANcaK2cX3QW6ozkO5tzJ/fFUsnWiY9bEi4xVcdVnTZLtFKLa+Cr
	YzuLdIDsp991lbeceZYjF1/7bGHM2p4Rbv1CQSTw9c7TV739t47GKNburmDwfe7iwvbfSSNKPne
	z6lin5C03K5tblasaYVNqpPhAV/fZ7hh5NNVzDNthZGVd9fhbjlEklEYf4gZi7Kf+dXwcLRTgfq
	uG6IX1Hh+0awUCuQoPcKd3sa1I5TGhETOI6bMZOGXO1zxX6AFgYeg51wOypdrSbM756LkygwRJG
	ncx1LYZBuYMnExb8AftTlwT/0gWhn/hAi6M7XNUca+l/yrME3aBPUNAYLb63NbdIM+cDZC+2DjI
	=
X-Received: by 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr23297729eec.2.1796202312273;
        Wed, 02 Dec 2026 01:05:12 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm116526757eec.23.2026.12.02.01.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:11 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX packets
Date: Wed,  2 Dec 2026 17:05:04 +0800
Message-Id: <20261202090507.1613331-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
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
rtw89_pci_sync_skb_for_device_and_validate_rx_info(). Also check the end
of the copy in rtw89_skb_put_rx_data().

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v2: Move the rx_info->len check to
rtw89_pci_sync_skb_for_device_and_validate_rx_info() (Ping-Ke Shih).
Keep the check in rtw89_skb_put_rx_data(). With a write size below the
data offset, copy_len wraps and the pkt_size fallback can still read
past the buffer.

 drivers/net/wireless/realtek/rtw89/pci.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index 2b6a5e22221d..c47d1a0ce18c 100644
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
@@ -298,6 +307,12 @@ rtw89_skb_put_rx_data(struct rtw89_dev *rtwdev, bool fs, bool ls,
 		}
 	}
 
+	if (unlikely(offset + copy_len > RTW89_PCI_RX_BUF_SIZE)) {
+		rtw89_debug(rtwdev, RTW89_DBG_TXRX,
+			    "oversized RX packet: %u\n", offset + copy_len);
+		return false;
+	}
+
 	skb_put_data(new, skb->data + offset, copy_len);
 
 	return true;
-- 
2.34.1

