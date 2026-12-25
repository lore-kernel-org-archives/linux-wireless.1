Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209498;
	b=hZyMfekSBVX8jgkVJxyvlJxlZ3JiqLHo0zMLfj52/ZyZBAsVtaHXPYohxqpkwgwqANWy
	 yOT1P+RJMjq5wHm7kocgxQjxo+xoAfP0CizudtPV2IVeB6ygkQAsJB6EPJcHpkRpyzPgN
	 Kbv0Smgl3tb5sVbP7xrnjbsjYzSu8WsPQF7qvYSIo0iAgVRdHnwemRpZrs39b1RLK1T5q
	 h9Qun9WVhcFcHbxsi0wohJnSoHxc0HLsoAx49twsKs/F3zD4aBcMu5b1MDZEtW5BaN9oR
	 Cj2JBz/T9SepbQxAUVIyY9Time52yYVMBFAYDvKteFU08v7uBPx4a3bCbIMUQVRc9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
	b=3i/LEadQxN13bgRsMfFW4Q4e6hTlKXQZHDJenVycp2sZRKKWl0P+G91LorbKxqNm+fMQ
	 nU30OBf3EFiULtCjeIhCrGz36B/M59+63/q9XRyEPIPkKJ0w1zY1zrMlfIcMxgY0DKEri
	 +ombj6B/4lwz41CRCtI52WYIFTsDC6IyYNbvM/T0vBNhK2eJ1j+0rbfdBsmNKK42Mid+E
	 2XjEURAB5+SOMHu6AIIyrltIy3vAdYMUvbnivSn/mh1lcj70PVshTnqMsjopn73oXnbYQ
	 LGZE4lA3eSYg7bDOQqUA+2ls7UtVgrg+SNuush2N0tSYrQEZbr/9RZWoSocP0BTvysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUTA+kwd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8573C606A686
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8573C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUTA+kwd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1759118f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209497; x=1798814297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
        b=xUTA+kwdvswRxGX5jusRc3Ne3Px3NODfikhHMaMls+sy/b2IcwSz2/sTP1Q8YYp7q1
         vQ7yx+Vp/FSBKhXW5tUSdsSVxVAbJHzER7JgKJBcPhQ/N6h7DDCc6eTfaekmIHfqzdvI
         cqGHN6ACZwN6Z+04wnqqgB2Jd/H9tzabj0NjW1L4OPsPJbedyRvCC/buFatxu08D2q+5
         lW1pZToyiQsBIeNRNkXnVQNh2/yHnSu3sKDQ/Eq3RawWExYPKNkNcqgNnQG/zq6XhA7a
         IBuSnm9hzmWtJJ1aT00R04PpLo+H0aku+g68vlW6JA4eqGR3RtSG+B2xr7jvCf2AAP6W
         ouWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209497; x=1798814297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
        b=nFUfTHtjZED8Br5OxDFzOfGis0Jm1gjAaELs90Kuh+Hwbz8Gnd2hxFjFz4o4jc5ZZb
         5XOY3ZvOi6ILZqO3jeD9j6xTbrT+UEbcT/X23DMONvtwtFa+kvQVWkKvztIIhjXocVOs
         wfuCU5CqH9484DQ727GhHl19YF+3ZwY2vK3t7VwCO4+Xm/yp72VvsprxENvyy19nYxfl
         Ys0TiM4dvxQ9RnV/HnNamxkv6hlP5P7ebg/+DLKr1hlEJjuh+dpMhvf4VOqS6+fONA3o
         tp3V+IbMPf3X1a/7ECb2u+8apsR0dp7FbA5mivb3NvgquPuDGmqLm+5bJ2oxcVhb5FQb
         zrZQ==
X-Gm-Message-State: AB4q+uHNoovPkx0yiuodAIfZow0HKz8y5YOf9Z+OGpbBSBvx2OKJ7/XU
	1CHWEbtkdeoDWmrkm6u6KVsTLj744k8km8vEyOZ3suip3iekZahinxTYBYbRhAgcmMY=
X-Gm-Gg: AZFdTZc07rT5MwilZpZCMNN55g1iSRFSux8RsnoTL6CI5YSxCfbjnlNLFHkTq5zv2VP
	R8MK/yITokB5+eagibDTipjB00OPb4beddB+3Yq5jNtF+1f0q89LeEzVyBEdtp7OSj4RHb3YP02
	dOXBgZpM9jrF8P1ERQZMOKG1OCbfirMSLZWz80WV4T1gVs6eONoS5aMaHyOyNl0GtRB0MrLi3DN
	1rAIcjM2m7UFgNUAGNAobUdJRKdMef8/KvfHvioFaLkFGBJ/55NM/pbDUrw/dhOYbpDojsML6Hj
	jTQTGt9nKu6l9gS05DoAg82JwyfgUGniWBS8izXxURWYNovBkikO1dLQbVpqOHFhOynZlUV3PCy
	0NZZj4cel+yxrEV+cEQQnuZVtLESOQw/4LaWlR9MnkrBE0NI4QbS1kkDPbCelNkFdwWb1fo2+Jh
	frE67V4EWVVQD5p0kLstH1/FsZDx3ruiw6X01B2+MSE2nupxJ7PRd8RFQiRsLfZZUkRvgCG14A4
	uz1hV5KpxwECampSSOzPNqRvFl4pQBpApt4EcH4sM09ugUanYnOuCkEvVw/+JcBs2QuXcFm7ex7
	iCiGpRAVn42EuYfeGcnbrKqhdV4u4XeTmDjKdiirtgagdAlcVHDDM6dHn+1+e0AZqqEQ7kE5UDZ
	hH1dHQxlONRCBGF8tD9fI9XeY27lZ+tSHfDG8M5I7Dj8COXf4t7HlDvAwgRw6pFAyELWJDYyxnj
	Pvtr3x9SzPAgxad/7w4XztYEeRYItc5qFR33ud0fSnsICDROP7FBC/BPd1P4mnfjZoZnIHxz5Cx
	5s=
X-Received: by 2002:a05:6000:290a:b0:4ef:eff8:61f with SMTP id ffacd0b85a97d-4effe8b8e33mr21916041f8f.39.1798209496935;
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH 6.12.y 4/4] wifi: rtw88: usb: reject oversized RX packets
Date: Fri, 25 Dec 2026 15:38:13 +0100
Message-ID: <20261225143813.23176-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Maoyi Xie <maoyixie.tju@gmail.com>

commit 2ca95fcd555e2c1732b0401204f7ec3220813e87 upstream.

rtw_usb_rx_handler() checks pkt_len + pkt_offset of each aggregated RX
packet only against max_skb_len. If a corrupted descriptor claims more
than the bytes left in the URB, skb_put_data() reads up to about 11 KB
past the received data.

Stop the walk when a packet does not fit in the rest of the URB.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: e9048e2935f7 ("wifi: rtw88: usb: Copy instead of cloning the RX skb")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20261128055454.4121906-1-maoyixie.tju@gmail.com
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/usb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index 4ac1dc0..27304d7 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -705,6 +705,13 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				goto skip_packet;
 			}
 
+			if (unlikely(rx_desc + skb_len > rx_skb->data + rx_skb->len)) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"oversized RX packet: %u, %td bytes left\n",
+					skb_len, rx_skb->data + rx_skb->len - rx_desc);
+				break;
+			}
+
 			skb = alloc_skb(skb_len, GFP_ATOMIC);
 			if (!skb) {
 				rtw_dbg(rtwdev, RTW_DBG_USB,
-- 
2.54.0 (Apple Git-157)

