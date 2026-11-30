Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073862;
	b=gw19rqOibX1gr+N3WV+Ts4lyQwQ7TqfHCED0gBw6qqgIClKPObIQ8R/16oFUZszIXVG1
	 K0SAOG91RSANRQHJb1oPlX5LWmv8A2U72nG8pVtu2jT86SslW5+CWXoV0xqd1daOX62f7
	 t3B/1KKNVFxG1IifLcnC9LCkR4zgEhZrToAgC2Wb4fgzczUCyszyzJ2q9beF7ozBvwqno
	 1SfORDU6U+PnHEX90JVeKv7RfQ25zB2a7+BihQmZIXN5waH7lO73E9X6MoqB1pwPJ+P4w
	 MYhyIZef7H18/CaWi9UurSMYK4vVLPm26U578L+jxl7YPb71zW2iNIeF+7e9KepvExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
	b=rJJr+x5xFTPwmDkBFB4+9wAoomnx0//UYJQG/oHWjMjAEnlfW+6t5DSH3ADG8cAWelyH
	 7tl379UCbSz9P+w4HoBOGXVoTP+XKCLHmSg2wruXLBnzS8/fKSTai6sZI7Y9adoGGgm1F
	 xH7RiopFdogHuHBap4BC+tPcL1Vr6Z/eGsp5K8OIVRUqQFpaxBrUAkR3x4fySBLXvGks6
	 bbxe/dne9VuzPP+JDXxB9qFVXwjrvQ/d+hGNxxfEmqLnDzLooYACF10PjVhfRFszJt00e
	 /zCsJMq96/VoGr/drkJ0ZTMt7ardU4dfaLUILwd/lEgGxN5//l3zghzTkCz/w2/KzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvAVHiJ8;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0533606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 21:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0533606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvAVHiJ8
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so15506567eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073861; x=1796678661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
        b=gvAVHiJ83YGflPXX6h75XW+1ziOBrGSFCpY3qI+576EHR3JjoFhiOTNx+TpXJkFytB
         CGprZmfwYg+ZISwUeiwvJI+Hxaldd2IMHn2ywJ2ZfOwySELqQCn2kBmyIjKf+m9sT1/w
         1OabIR6mcJjnYtcb5dZW6mZRFW4BTuUYxHuSxM3XTHl0m0yhsbv/0Bwbk71dAwnROono
         3yv2ucdAERtjBdtrAi5/+vlN1/lfD80dUtNXZXgMhZNMG3HZFLesIAo/m3BEYesGwkkk
         GUrtIXAhhya1DD5fIe2MY4RnHwHMzN5j8J0WknuJOyITQJy0cpcdBbmuFY7p53xOy/rv
         MlbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073861; x=1796678661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
        b=KYMpdonJ+dacEdBGCE0nly94Pw1T5I3rVNe8RPFbcqtVVqx/HT0hHEqavIQWmnfPMT
         e3X1MGiumTV69RQ04eZkCsq2W6QUnpUCaZ7rAFlXerO02VjrRZ+3l6tsricce8+HGUYz
         0GeZ0sKcGeiSAVLxTIq2DVAU7merQHneRQTLl71iLhgchUAJYe2QS3sHciF7fcZoWCUW
         A5Y2YN3KEvIK5v+z6EKaqkplQbWM+qC7JnjPGl7ssE5iaAHH7U/8n2t1dFP/StKOCQj1
         f/+NjKR0l1UGPy87rlH7nWReg3geyBhjkSZxltlCPnm3yNymPDWxBdD7udaEH9eTSDz6
         86Iw==
X-Forwarded-Encrypted: i=1; AL+hErEcO6o6s5K4PlCFBmA9rR8pDQxraNYAiQ3Jr+xrYGm6XZJswX3nXRvvU4sPXeIz36Hbu6NvgFnHD2lC4pxBDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8oailVzyvcwwwUGiytkyxtfDTmCTOOgWXbMz1A06Cfn29X4tOu
	wVuFAAIn03QysYW9/8SS6JVuOgya+CEFpWjw8JqCvX/YFHCTD1xS9JrW6lP9ydiYyc0=
X-Gm-Gg: AZFdTZfemBV+qhIWLgnQMETGC6/9kqWhZs/tlza9aP1H7shqWXYQ7gAtTCJxVg+P7wi
	ahy/mIR5GTMUIeDu/8q2nYU0h1dotxxc6KpdBfR8LuUxVHgnUhkYoi54k839hQN90wzWS8X3mWk
	hYvX6KUrUbQNh3sbgki9Xo9GVoe2LNfPwhbWQ7vIfwelYAGdJCMME8VA2aN5wIE5YtN7xlInqBh
	ERbcPAlgzfjg8Cmm2S/j2P1SmgRQb8RFtdnBBacqP2jLDX4HBcaSz5BR8R3mJf3pR2BjZoGvQ5W
	sS1dShwXEb5aSNIoaqWusWZkNg1w2DLux0dOc2VKAuTht7tqzfYgBTi0iEs4/QnVuS4aFSNy/qU
	SBRcq8SuS+mB7OuLDX2uEpM562xxmknEhz9ZZPY9Zg487XkoQ4E1SuifCz4Uhn5uRfZYdOm5rxE
	nHn1zW7gXGJCClbA2lg6D9+fHG1owboskyqBQELLx7mScwsfOc4xoptdGTO/z3Ik17Jkzt7rfev
	ES9ii9GqmVTPxkMqX7ZIG8tP97ck7r6l2NCTsxbAEJnE0rNga2Qnega1aBpMzE3xrFFwmNxiacA
	GoLq0z95wrHT0m00DxiD6HHmtp7gs9Y5GwzWHEfqFCB3hrudmg==
X-Received: by 2002:a05:693c:60d4:b0:369:fe81:a575 with SMTP id 5a478bee46e88-3857111f203mr41775859eec.35.1796073860710;
        Mon, 30 Nov 2026 13:24:20 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm102261205eec.23.2026.11.30.13.24.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:20 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: toke@toke.dk
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath9k: validate skb length in USB HIF rx reassembly
Date: Tue,  1 Dec 2026 02:54:14 +0530
Message-ID: <20261130212414.85571-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In ath9k_hif_usb_rx_stream(), when resuming a partial packet from a
prior USB transfer, rx_remain_len bytes are copied from the current skb
without checking that skb->len >= rx_remain_len. A short USB transfer
following a large packet header causes memcpy to read past the skb data
into adjacent slab memory.

Add a bounds check before the reassembly memcpy to ensure the current
skb has enough data. If not, discard the partial packet and return.

Fixes: fb9987d0f748 ("ath9k_htc: Support for AR9271 chipset.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hif_usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292..79396ac 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -570,6 +570,14 @@ static void ath9k_hif_usb_rx_stream(struct hif_device_usb *hif_dev,
 
 			index = rx_remain_len;
 			rx_remain_len -= hif_dev->rx_pad_len;
+
+			if (skb->len < rx_remain_len) {
+				dev_kfree_skb_any(hif_dev->remain_skb);
+				hif_dev->remain_skb = NULL;
+				hif_dev->rx_remain_len = 0;
+				spin_unlock(&hif_dev->rx_lock);
+				return;
+			}
 			ptr += rx_pkt_len;
 
 			memcpy(ptr, skb->data, rx_remain_len);
-- 
2.43.0

