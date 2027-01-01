Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762846;
	b=C9cNFgWqpsE6QdBws1b8WXKCDBdruLVFtcGAjDyE3pMBbQTBo5Lt6zrwS7wTOCmHAaDh
	 A3F2+/gHODblK66ROVM3TUwaq1HT6iXF60W6XxmDaTW4nj8zTEmxMaJjFnhinsNnk0TZk
	 R+RMHlMmq2z2LamADN+5XmuMW9Qkmg/rBTgGh0a/pBNcYhT3fHlEnsk9DFTBbwyhfA0uM
	 tPJW/iJWaOqBm+BrMxr8ynM/FUwAfVebUSJhpcvLsfUYQ9ILT25h7Eps59YzCLWarfUgh
	 XPzngNSiFLOd/QhKnEDMkQKfm1/0lolXvVAr5V6oNK8n3ge52yAgUC3S8HqJeIvcEnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
	b=4TGrQmcvSg1qHOx3BLijf/BttwuuK4OCyIKYoNQi7o795JhT5HVHhpxns+0Ne5vgNDpK
	 ZNAWEq2+JrGIpUmCsRmAClS6c2pOX9kbRxypIgol7YoQQxNmDzSdPv4SY3N4BWFikjWna
	 iT7kNSE3loL5iA8zShU5CyTxBq8nvS5FC6eT2pF9EqVjlSi6AK6yy6I+7DIpiC3TwDd2p
	 Kd9dcbrDkPdswIc5HbnL8wZyRAbw6hF3g1unxBhZR31RIaoliACl6BBBzUAgGV7nkv+bO
	 pXmgS4MNEI6ubMplLSxw7ntfj0BhsMZS+zLgZTe/dEXMDXfUXr2w8ceGlFhgVRYUEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGg7H71g;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6375606A683
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 00:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6375606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGg7H71g
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso77527825e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 16:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762844; x=1799367644; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=PGg7H71gknHz7ab3yioEHmOS6vezEl5BmiQSIM2JOWx/9bujUOB7qoXytP7KN2sS1f
         lSXzTUAYcKr91jOeC5PkUYXikom87ltQMygX/wuqX33D35/yACbfSXLqZlc6M1bCp6He
         oowZFU4m1CW0OmzSGJ0wHgdPv73+iByfWRvJWNQjjmP2RNQnTsA1BadY3Wvf/L6Y/Vhn
         b5ZDKBztxY50XmjLk+nBZtvWs2d4dEXCU8a2xxbDtBuX2qN3/Iny2pn2zd6Hb5T2MR9E
         gFpldsTFKq9qb+PbHLjD2R9P8MNysawqwuFAuXgTTXtUMsYivHhpK0wXyfi6mrOzYynd
         mC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762844; x=1799367644;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=rQoc5DRvN++sckw5j9Tq4YRDxRBqKceZSPu9KTCv9dl3tnFjMHMacRMGnOSmuwnjFE
         xTUnJ3z75Wp9bOZX0TEQu0OGReNVA4bjBye5BVpznT0KmoQR1I7kP+Qq3DU3kUS1w6Zi
         YQaEeX/sb+qMch8oq5SXfIJPZKG2Acb95cx1PU4SIi6wAi+zJtKZbo9pCDdC9fT5nROr
         69WJrQBw0boYlY7zGe2JpIIkbvk635biZTpc37XC3i4ix/iN7IXW8EJkIBGFeq1DW6EB
         g7hyQj9RnM5pheTySf2nB8wHc2YCerkIDhk82PglarvaZSp6OWKPd9vpVJXDpEbXPkzB
         p73A==
X-Forwarded-Encrypted: i=1; AL+hErHqO06uBkuZrfjc9f6AcmIwKKoyNzayM/LEFNeiqc89uGr3ckOyCzmWjm+KXrxSNGVu1cwoAjSwwlY0ECOB0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uED+xVxe7K2Y34hFkmkRt4r5yDJpRoCs23+zGGZVeMM793qxCal
	3qcj6E8ZYDIQxmeIMNpXUqY4yOSk+83nl6FkcwGq46Lb3uzlNaVuujtEcBU+5DG+
X-Gm-Gg: AZFdTZflQr/F0Xs59mM11pIkn0THu6uxBw/On9Bv+w0j0YSPdo/pvfiBPuZWsNtWibQ
	u6ZiTfDcEH7QPPBlSyHQdTF3IDnIDMA8iL6VHH9Iua10Xx5bG/UIdtj/B38REIWTUUUYnQ79NrW
	LyloIGo1EX7rVeAuUDEY/n/ISIHR0ys8lgg1ceJNo0xsvu09zuLoGDOOn4usw3KWFWk4p34TAe/
	Wud91MQRGGZYrOeU3DP2rRSx3tNVtoCArQiBXzvApKtCw0nrg4jdDtAPZKltKgacdFgcxdxLODB
	NtNjOyo9x9SkVt++Nh0QfYcUfxllJA1bSfubgQUwz3q3O7ob5HUSgxvD/FLgxnuKbdYNhPX8R2v
	8MUfR1Pf2vaOidR42x1dgD9aR56DitIXMkVeWYaxzuiouGss8CnPJ/bfCMIjZfNbPSNHZDvGkdu
	6p6QWAVBzFgOaUcp7KNxWUjn2Gk0DHuGwoF/gL3Yp/iKyq9VQJFxlYUCznSJ1UFl6QkNSNJR7Kq
	LKn1eb7dAI2CCjnD/c1wC2xLedfr7R86n55vxzSKfHYtDk3m87RX+4uH/b2KkG/YC7ItdwJRfsL
	UO1ABn2yA1DazscOxO2iaAIYZeV2WxCvrTUqaSZcz49P8JsG17PIT1ZrLA==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr469360525e9.31.1798762844166;
        Thu, 31 Dec 2026 16:20:44 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm887858945e9.1.2026.12.31.16.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:43 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:37 +0300
Subject: [PATCH] wifi: mt76: mt7925: Only walk the linear part of probe
 frames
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mt7925-p2p-headlen-v1-1-ee96681a4bf9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSOlwUX8W4wPIXxmhtWjQmh
 He3wvJbnLNQQlQkOhcLRXw06ctnmENBdur9CNYhm6SU1khl+DkfO2k4SOAJ/fCA5651rq5sfTI
 lKIchwul3m16uu9P7doed/yda1x8V9w4EdgAAAA==
X-Change-ID: 20261231-mt7925-p2p-headlen-96ff43c4810e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 James-LY Huang <james-ly.huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762842; l=2843;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8opIOkyiCaDyeM9MtQns5rUIJqXmbzYNEXVNlqmvpWA=;
 b=qe+3flqVBdiMQoDEz+vcMIrLOnHj/uzaEDc3H1Yug2IyU6BsYpqWByg2nd5vyldd9GQDqFpBs
 vD9LHektfeuAwVcQqJOGLdE6ZMOoqnO5YvaDWDLG9MZ1ZAMak+yXRNX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

mt7925_rx_drop_p2p_probe_resp() looks for the P2P and channel elements
of a probe response through skb->data, with the element length taken
from skb->len. On MMIO, frames that don't fit in the first RX buffer are
continued in page fragments by mt76_add_fragment(), so skb->len can be
larger than the linear part, and the element walk then reads past it,
into skb_shared_info and beyond. A probe response larger than the first
RX buffer, received while scanning or during a remain-on-channel, is
enough.

Bound the walks by skb_headlen() instead. Elements in the fragments are
then not seen, which only means such a frame is not dropped here and is
handled by mac80211 as before this check existed.

Fixes: bf9493ce214b ("wifi: mt76: mt7925: drop probe frames received on a foreign channel")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
The read is out of bounds but only steers the drop decision, so nothing
leaks; KASAN may still flag it. New in this merge window, so no stable
tag. James, Cc'ing you as the author of the P2P series.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware.
---
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
index 042a05de24..7dba97d0c3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
@@ -167,11 +167,15 @@ mt7925_rx_drop_p2p_probe_resp(struct mt792x_dev *dev, struct sk_buff *skb,
 	    !test_bit(MT76_STATE_ROC, &dev->mphy.state))
 		return false;
 
-	if (skb->len <= hdr_len)
+	/*
+	 * Large frames are received into page fragments, so only the linear
+	 * part can be walked through skb->data.
+	 */
+	if (skb_headlen(skb) <= hdr_len)
 		return false;
 
 	ies = mgmt->u.probe_resp.variable;
-	ies_len = skb->len - hdr_len;
+	ies_len = skb_headlen(skb) - hdr_len;
 
 	if (!cfg80211_find_vendor_ie(WLAN_OUI_WFA, WLAN_OUI_TYPE_WFA_P2P,
 				     ies, ies_len))
@@ -253,7 +257,8 @@ mt7925_p2p_rx_drop_chan_mismatch(struct mt792x_dev *dev, struct sk_buff *skb)
 	struct mt76_rx_status *status = (struct mt76_rx_status *)skb->cb;
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 
-	if (skb->len < sizeof(struct ieee80211_hdr_3addr) || !status->freq)
+	if (skb_headlen(skb) < sizeof(struct ieee80211_hdr_3addr) ||
+	    !status->freq)
 		return false;
 
 	if (ieee80211_is_probe_resp(hdr->frame_control))

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mt7925-p2p-headlen-96ff43c4810e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

