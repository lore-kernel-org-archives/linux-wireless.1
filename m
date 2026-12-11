Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953788;
	b=ai4cDe3qXu/kHLOd3duLG1ZkPVqk9Oj6YMFudSKMsxxhQsO2x6WF7OLRpOdm80OnVWDB
	 R6J1GLg3z0tvt0wF+r0x3B3zLaN86+CO4JpUX43brAqMhdSQEZFmQol4N6ZOXaMZAFdvz
	 sEm0MnrW/Gms5EySOFN6Pbb98JJ/mhh/Gj9OvIIKxWOSuj01erTWMySjIjU5QyiHz5EnP
	 l3J0whxF7a10rPKRwtplzsegElDwogshIsdhB+TZB/7KeYOJDrDj4zh7jWvrv/cCT7V8F
	 WBaUS+tmu2kws6aI+QbTO6EIyEENOlwPKt3r48G8UDO4G60M4IgqRdprDW55gunCQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
	b=iX5sNkC1lrITwUpzejpwQCH6uZJFHopSNepKJxH3lB3dQJE5gjyrqvbOhZIteh35jUOu
	 sLZwmIINs/n/SXYE+03U/e9W3nkijCtfYzg0QHjjRJaqIoppWU7900ibRYFlyoCRtyFEC
	 OjXdo3ZZH2JEsucdzmXJnl2i5NvVZjZ7PKCvS/U5dqHBtDxNIBlOgckVfJ5Hj85OtCB8y
	 26J7Y8toqglRWM9+TO40BJxoPNGuFRE7V1Pns1Lsv6HACR62AYoplAOd08VlPx/qIRVwB
	 NhXKNZBkHDtBNbXm49T+YGMKj+zu2JB3Gh0RiOTeu2ToS4mDUHYViiLcM4yN56ePzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wkXtH/gN";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB5B606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXtH/gN
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso116568c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953787; x=1797558587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=wkXtH/gNr3YEbowWIL3NyBX1jCe+PdpdYRgkVTe/NFng1ypYDv/hSQYbPRdBRrJkuV
         7FtXwFOk4zq0DSNQDsZPTiaK+81CLD/HoXHbgZjv5EfxUICpmxUFFLup1l9JQOQcmMuw
         IbnG78eSGvjvkfLS+TXUsxq51yb8SsnzEtyTRer35cn2MZkQ1jAuWgsFkWhrX/EmRke4
         yuqvPPSKw/sSXBzf11hOHTDP9+mcLow94/xPFfpjFrpwINtI4Vmy7+BAneuHdNOSxXKN
         1RdQl5k5ay7XLMBhGvcWnsnk+H8FnJ4ObR/q+uI14bUkAb7OyJkYF2MBMQEnGi1IaZXF
         3Mkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953787; x=1797558587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=aT+ixwX0lR8AtXwlr2D9Qg9Yo2v55wpWJozcOcCv7Siy/hw1L1G2AP/YaDMk1Uhzsb
         ujiND62xQEIuh63pQG9FGvZ+yw0PHaUvY0sA8YQ/JntUUoRBurfm3PDP2qFd+5Sdzfe7
         vPgzlQtidh31uMvfBhE/dXOdDLvgVzwnzUM+8WxIHhyO/oY1u1Hk+rvtGnvEbiAIxeeC
         9N0osRrF9EIBFaB71CUdZkOiRW4nm09I+B36sm112an8ZoaTHJjfw/wB+yODIBhaDrmB
         p6psnp3iKX8mgPeAE3Mkeb2M0ctb/YrklB6cpuHAg4JL0QQNzaWg7f4Kg2y5tm2Xc+IL
         P2zw==
X-Forwarded-Encrypted: i=1; AL+hErEfrZndu7rDj0igm2frknzv/m87QgKAq0nFS+q528562V7hYBKYDwPlrrDYxL5946MHJ4/5exsq8oTsFiVZLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+c0L1ZU2LGAZS31UOGGQcRUAfpkGTfMLf0DSdz5szG4PnLJeh1
	2FA4QCNRKwhmtKos0hOJcl51ImpbB2OGQaA2DhpcIhViP4QEnSTlewbI
X-Gm-Gg: AZFdTZfzeWSc/mikxTZsVOFTDwHnoNe6WHXnPygTZy40veo22pEBYngP7y/bqvZ+ygG
	VI5YP8gD5OB+h3DPbt8VkTJiaKpIVWCq0FNxGueNwY6Mdm1g7PVW+nn5A+4CUEU0yM5iuAKgn+w
	15whQkdCMSxBxZAg7zSDnyxzKN2HlTbwdXzZmGwJ/tZpNX+KxGMR2CK+HnZalBgq9d++0tt/7P3
	EAa00Sv2CafYhyZKFEWxuTZBu1OIMnIje1Aks+FzdczOpJI/SxYa8yvyx1tjW3W0iSLpcVdLWNt
	+W+iUMIKulpV/Nlm8a2J6XY+M61e1KsySmAt17e5FwKFJ+KDIhhhUBoQLtUfJcQSB6Os6a0rN+E
	ThhfpysPSB1Swa3kUgwoXhGS4aLZi/aw9RgLOBaftMqyKhaoGD4qIbi1U2YRijBmO6fNE94lbbW
	3UGEwWl/j8wW1R9I8Ll9Gk3v+KVm5biZqTIFZMpoLhBeioEWEQEuVHjAwxU9QtJxeOMooEXSYSV
	iChYd/oqMzfHbIdTZFUxfBEwSzEDhE/9cmjKyDOtWQKEfANFC4+UvaprfUkngXCAB+WpYy9nuzA
	lk9rgW7/XWevmLYDcs44j/D4qZGPEWohPZ3Y
X-Received: by 2002:a05:701b:418b:20b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b614e50421mr1161611c88.27.1796953787159;
        Thu, 10 Dec 2026 17:49:47 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:46 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: bound TXFREE MSDU processing by header count
Date: Thu, 10 Dec 2026 17:49:37 -0800
Message-ID: <20261211014937.2958293-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014937.2958293-1-yyh94306@gmail.com>
References: <20261211014937.2958293-1-yyh94306@gmail.com>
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

mt7996_mac_tx_free() unpacks up to two 15-bit MSDU IDs per 32-bit word
but only checks count < total in the outer loop. When a complete final
word contains an odd remaining count and a non-sentinel upper halfword,
the inner loop can process and release one extra live TX token beyond
the header's total count.

Check count < total in the inner loop as well.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 2e855a90..f99f74de 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1521,7 +1521,7 @@ next:
 			continue;
 		}
 
-		for (i = 0; i < 2; i++) {
+		for (i = 0; i < 2 && count < total; i++) {
 			msdu = (info >> (15 * i)) & MT_TXFREE_INFO_MSDU_ID;
 			if (msdu == MT_TXFREE_INFO_MSDU_ID)
 				continue;
-- 
2.43.0

