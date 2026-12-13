Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120060;
	b=lXxPQNWYcg7hQHLWvs1/2X3DKdpkDGNA2kNw2Jkl3wGCb07uR8HMwI06WjSS0h9tUVKg
	 U2/gZ1/aXvI7RrGLwrxn2lFGYf2V/3AcBegkMx8QPEc4Kc3WFf/8WE4AkmPHwpoo+OeNf
	 gGuW1Ase2sQ9ajoxt8ahO/LqgcUWNA0qNjjhMLZHxAcWKp0gGsYaYWVbV5u9xSi98Hzl+
	 phUZ7cmI1pRnWNwA2jYig0g/1ieeW3Mle+yJ448Y64NSLDpYL3QHbrrZhmFKcYyiFSN3R
	 Rvre/zP11pkdR7+xe3BK85KL28gUVOJwW4ZhgguLFSrSPDWtuublkg8jwQEb22uH3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N9CpQORHaH47gt14SqiBxs6PHsobihWxRBlTurbdSGE=;
	b=cpehsiYZhfGuXSjoCqS9JcHawwRUhisYargtzfvjPnF2Wa1Fjpmm3bw+Bi4JNTUJptM2
	 L91M5ZLrVuAkfxW1Bobhr82fZt9tOYue6iSpmeqIA+01GAt6BnKcQHGafsg0MyMeMMrWW
	 wv12+jo3Tp80DhOO9UbD7rs+Gi4pEMsBqjVZ86iuP4Kc2LHU7wxhcM9ySVyYwfgFdKGHd
	 F10GRzCKCyaEnC7ABl6U39V+eE6MmcVPuuSxbkw4RFegIn7vLFhS2I5E0h6fyoRaHsxyt
	 ZjLks5XWL+ldesXz7zpmXdAZVX1WHCuUUEm1IsxIjENjwmTYeIH/a5JEK7cBD0o656Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PhrQ4/rM";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA85606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 00:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhrQ4/rM
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c527383d51eso317377366b.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 16:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120057; x=1797724857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N9CpQORHaH47gt14SqiBxs6PHsobihWxRBlTurbdSGE=;
        b=PhrQ4/rMGkYz0OENUAoJORpNQYzDKPlIF/s6ox+hN1TeRxkmCwHQ0L9eb9TppgK5Jd
         UVRDAUKNK9RRH91KnvZQgazisWOVI2YXozf6Ac+AXx89FefMzVYofbpsVHJb44FIArfV
         qLQNOPoqXvZzVsVAem3ehbKTm2PpDD2MHcYyTnHPPKeLe7pzmP75dST9kU2irU9i4W2w
         djNUIuDdAhYm7TWiBpz3W66nxqNn2WfuOXDe4y5awYbLn+eggtUPnnfVH1jAaxXSh/TG
         15mYzABGNrhntQ5T8RbJBUgYnNAyZGlHvJcs7p3WeChbV6/i6KvvCN0u8kbRo/XZGYi1
         AYag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120057; x=1797724857;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N9CpQORHaH47gt14SqiBxs6PHsobihWxRBlTurbdSGE=;
        b=zAX8tn94+3JmZEO1BunQZhkBrt4+BexKZk9b+MkVXBq3U0tIgLNrJdjdisWwkjAZwL
         foqcUFc+xJb4IUhRojaPVsBJhcqkuJYt32qiHDRYNSwJa++ff8KkBmgcHKqLgiOUSV0N
         DbEoGTY5iB2YUHwrhAl4A4BLHpYvAVCBcHyw74lUWhUdthooQjL/5dPJHXNCdKI8eCuS
         QoYJ2rqsY7LAp4Vb9pb/+LNDEi5yY59tkhjkYHp4nXmM84zrUL56squzhV10Y+VtUi2x
         MmmW7MB3zO5QviXWyw11Z/0+/R3Nnr866M7feWO//zvAJaBcF2sV5xrka2ZgoBhH1hOk
         dnDA==
X-Gm-Message-State: APuU4Z/bMvdRMhqOQ7vzL067u6+1eSNLUvKhtCJNYqyxgJztPCIKbN2L
	m/uN2yz//e0KOj+XYKWxHzGyFiTfVffe5s02OKFvlhkh5G0YGB9lEOrcDa65sQ==
X-Gm-Gg: AZFdTZee985h8m6WKF9xrfo5RWk8h1zLc7UaVzVQGZ1OBk46r4maXfhvIP1LG3pFoyi
	dc7em85PkFDh2kHVzWFW0kBetlhr2I7T2osqqq+TFp7zfEjfT015jZL4bill/Z69VdJ4ovnP5a7
	3JE5ZQVvPaNWefN6x2Ipr3XnJid9c1wm12HzexAvceCSIKSw52cPNoVpUA//oKOKGATYl9y8qQ9
	4161w2aSoHgrrmZFIniTCK199EFtGIDSljbJhs5bCAv8/xdHgpT7D0WDO6sjiK3DKdAp824LMm+
	YA8tHV2tYzZadlJPYqzIVpq3DU+womizKuUnwkeJcxwvp8kV1DPhQvfBBE3LKdbAzbz0+CUTtH9
	PCYLai8PQSyVdPAAx4FXDK+WHEXVLJP5EmZBTL5ggqq+AbC618dd9IspDywWgqql6GtahsmraFO
	Rce96MYhou3SBtcoYzYWgaPL6Sn/+BNhaY5FKZgkdfeVgyF5XzFWHJjmosKaekeRIuLvXadtvkT
	cpkt2MC4XNLGCieI5yCQEQgZMYckFryMxbGBP0UY5CpJBTQ7ybMyafhvBvzL60Df8KycmrgrpN2
	7hUI1ZIha8dVbmR6cz7izOL1UFpf76hI3kaU2c/tmg+pAChT8jGBdrFF7fpAGgy3Fj8/sy5gGaA
	qDLAgEg==
X-Received: by 2002:a17:907:3ea0:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c55e936c18cmr223846566b.2.1797120057246;
        Sat, 12 Dec 2026 16:00:57 -0800 (PST)
Received: from komputer-matka.localdomain ([37.31.56.142])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789382sm6989866b.14.2026.12.12.16.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:00:55 -0800 (PST)
From: =?UTF-8?q?Seweryn=20Kwieci=C5=84ski?= <seweryn.kwiec@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH] wifi: mt7601u: preserve key and IV byte order on big-endian hosts
Date: Sun, 13 Dec 2026 01:00:42 +0100
Message-ID: <20261213000042.43831-1-seweryn.kwiec@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On big-endian systems, MT7601U devices can complete WPA2-PSK
key negotiation but fail to exchange encrypted data frames.
DHCP requests time out and ARP resolution fails even with a
static IPv4 address.

mt7601u_wr_copy() passes byte arrays containing key material
and initialization vectors to mt7601u_burst_write_regs(),
which interprets them as native u32 values before serializing
them in little-endian order.

On big-endian hosts this reverses every four-byte group,
corrupting both key material and initialization vectors.

Introduce a common MCU burst write helper that distinguishes
raw byte buffers from native register values. Copy raw bytes
directly into the skb while preserving little-endian conversion
for numeric register values and MCU addresses.

This also avoids potentially unaligned u32 accesses when
processing byte arrays.

Hardware-tested on a big-endian MIPS32r2 Lantiq xRX200 platform
with an MT7601U USB adapter (148f:7601) using OpenWrt wireless
backports 6.18.55. The fix restored WPA2-PSK/CCMP connectivity,
DHCP, ARP and data transfers.

Compile-tested the driver objects on x86_64 and big-endian
MIPS32r2 with GCC 15.2.0.

OpenAI ChatGPT/Codex assisted with packet capture analysis,
source code analysis, implementation and commit message
preparation. I reviewed the changes, built the driver and
performed the hardware tests.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Seweryn Kwieciński <seweryn.kwiec@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/mcu.c | 34 +++++++++++++++++----
 drivers/net/wireless/mediatek/mt7601u/usb.c |  9 ------
 2 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/mcu.c b/drivers/net/wireless/mediatek/mt7601u/mcu.c
index bad6ca821..3a0a4c968 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mcu.c
+++ b/drivers/net/wireless/mediatek/mt7601u/mcu.c
@@ -236,8 +236,8 @@ int mt7601u_write_reg_pairs(struct mt7601u_dev *dev, u32 base,
 	return mt7601u_write_reg_pairs(dev, base, data + cnt, n - cnt);
 }
 
-int mt7601u_burst_write_regs(struct mt7601u_dev *dev, u32 offset,
-			     const u32 *data, int n)
+static int mt7601u_burst_write(struct mt7601u_dev *dev, u32 offset,
+			       const void *data, int n, bool raw)
 {
 	const int max_regs_per_cmd = INBAND_PACKET_MAX_LEN / 4 - 1;
 	struct sk_buff *skb;
@@ -254,15 +254,37 @@ int mt7601u_burst_write_regs(struct mt7601u_dev *dev, u32 offset,
 	skb_reserve(skb, MT_DMA_HDR_LEN);
 
 	skb_put_le32(skb, MT_MCU_MEMMAP_WLAN + offset);
-	for (i = 0; i < cnt; i++)
-		skb_put_le32(skb, data[i]);
+	/* Keys and IVs are byte strings, already in device order. */
+	if (raw) {
+		skb_put_data(skb, data, cnt * 4);
+	} else {
+		const u32 *regs = data;
+
+		for (i = 0; i < cnt; i++)
+			skb_put_le32(skb, regs[i]);
+	}
 
 	ret = mt7601u_mcu_msg_send(dev, skb, CMD_BURST_WRITE, cnt == n);
 	if (ret)
 		return ret;
 
-	return mt7601u_burst_write_regs(dev, offset + cnt * 4,
-					data + cnt, n - cnt);
+	return mt7601u_burst_write(dev, offset + cnt * 4,
+				   (const u8 *)data + cnt * 4, n - cnt, raw);
+}
+
+int mt7601u_burst_write_regs(struct mt7601u_dev *dev, u32 offset,
+			     const u32 *data, int n)
+{
+	return mt7601u_burst_write(dev, offset, data, n, false);
+}
+
+void mt7601u_wr_copy(struct mt7601u_dev *dev, u32 offset,
+		     const void *data, int len)
+{
+	WARN_ONCE(offset & 3, "unaligned write copy off:%08x", offset);
+	WARN_ONCE(len & 3, "short write copy off:%08x", offset);
+
+	mt7601u_burst_write(dev, offset, data, len / 4, true);
 }
 
 struct mt76_fw_header {
diff --git a/drivers/net/wireless/mediatek/mt7601u/usb.c b/drivers/net/wireless/mediatek/mt7601u/usb.c
index 9306870cb..0e8f4c4a3 100644
--- a/drivers/net/wireless/mediatek/mt7601u/usb.c
+++ b/drivers/net/wireless/mediatek/mt7601u/usb.c
@@ -210,15 +210,6 @@ u32 mt7601u_rmc(struct mt7601u_dev *dev, u32 offset, u32 mask, u32 val)
 	return val;
 }
 
-void mt7601u_wr_copy(struct mt7601u_dev *dev, u32 offset,
-		     const void *data, int len)
-{
-	WARN_ONCE(offset & 3, "unaligned write copy off:%08x", offset);
-	WARN_ONCE(len & 3, "short write copy off:%08x", offset);
-
-	mt7601u_burst_write_regs(dev, offset, data, len / 4);
-}
-
 void mt7601u_addr_wr(struct mt7601u_dev *dev, const u32 offset, const u8 *addr)
 {
 	mt7601u_wr(dev, offset, get_unaligned_le32(addr));
-- 
2.53.0

