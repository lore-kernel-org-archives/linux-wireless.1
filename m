Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222673;
	b=On/NdqeAyY3bNZShoUWyE0FXb4QjZy7mD5LroBbI8eDjuhedrn+FJo7e9pbjABJ5yuZE
	 9hCBbtmZrSbZc7asTI7h+am8DTlEdqkA1hZqHiwDUMZepT4Vpk6HRrnN6CL1mjRaVYbsW
	 Rs6GP5339T95e57JZuBb4gFVWTRYHvpWjUTVfAIzpHWVfctG6F/UX4VSq18Tcb9uuyCvz
	 +irFRJsN4/phuJh3uwAtP3+qFvInT/N8Jkn2DIj5aZnxP89c/qvsyVvw9Qfo7tawCuZhV
	 Mef5K9acy9wGj3cGq0h09leAYdBtROSCvhXJ8rf9gPKTKmYskiqBVcnL7cKCTSub0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
	b=CVmic0JvtVf7cbtk9DKLHwsNMCOEeJrNQnkSWMk+ptOqmP0ekkA/lV4AA9Tqc5DtkeUV
	 XMI9obmSHDyIVut72p8XpuUuqSn0bw54psRyYRBLVB7TFsGOSdXhRdRgGPulAU3PfRamp
	 MwJaHovqAnPbMokGkG2RTZt2cEaKLtxrjmdHkhKYF3Cgi3MNzaGDscIQMngCSEZHuzwfz
	 h+hmCe2gMQNOT1ruKO+AmRev4z3xBM14z/u6bFGeT26LQ/XvE6u1+gku5H0mQvpNcOUah
	 /UzNyb0c9crUTAkx5wNeO6rGa5aMITWzuD392x0qqw78UCZNcKdXzP+bpeYbgLlafjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIb1VX1j;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F43606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIb1VX1j
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso11533063f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222672; x=1796827472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=VIb1VX1jJqKNpqF2LMveVuyQY6rluQLZLFDCQmBj9PdQixMQZy7n7oO/UZp958SV0/
         fgBDE3Qmu8jCkM8YVYWOgrVaUKSrnGxv/caLQ0Mzes+d7tdk8QR/BOUTZZPlybIjGc0w
         Auh1tTgBYFc9X6D8jHaxP2eNjV+oy4DuGA/69lYGRuMjwkSt0BCjfFpHrgGZanpE2sU7
         Xqw2J450twT3CuFODUOQXXFWqvMtL+3bm2haWh7zauvkwltzbUNhHTijBCHlQUlwEO7U
         UC+YZbFbLTtcLmTx2jbOfplBWgqECPTzzBArCHh7aC4Qny2TxgH1AMuypdqWLRNGXZOP
         yVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222672; x=1796827472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=0WluZvTkLrcT25WqVjtxtd1lyAz+kc1goXgVRwZHZz6Unju3uuiXiBOaTNIQKTnC/f
         wUoRJxymHgueQ14RZ4A8SHKxS9NhP+lXbh4uhcYJKIeqMewySoYwqzQvnCClfV+dExRH
         9yFX4TxuM8+90f5rkicRIMH3TPkzxfznzMtpwdWTjjYBC0NO6ZXDGXZYpnsGTbD8xJr/
         SugBfqO1iOeojKDfuevjeu4NWYnD3Xck23VIQS1XOQm5ApI7IuWTJg5XwrujCfM1ma+P
         BZ35E8MvmwphGwHuPCVqou0OwCQ2dFPoSUPeoQdNQsDUEmQz0u1j0vYh47+99Av0ctyO
         RAWg==
X-Gm-Message-State: APuU4Z9UeJH4HEbrbOgmhxHqXzSGu10o9bSuzoD51O8e3sw4MHPP8U1H
	DmS9+GhRWOVR2BWC0chYaV43tQP8glSFX9+ySuHUrorvv1BgxhozWQ0=
X-Gm-Gg: AZFdTZe0h0oyWp/XFYQnEoFJm3SDpnrHbvI0aaWHoxYPi3tIxqjgY/CZaq2u/SG2dhj
	y62GgoU9Xc95uPJtJT2Wll78YMUxsjh6cIehzTFLD48NLyX1k13S3+7TRja71/xJyyoeg7UiINY
	/EA0byCkKReRzDIYYaNSGx1YJOoYHGUJwd/AXWBgWlXWo5PlirSCkUeHK/8waWewnn7TPHdTp4D
	45E7Gj7UaKpXtDE1GWyeu+X/1cxtqRVUC0e3Qir7uhKs4RzlDGRu25MkhRVL3uAsIcvS3/RX07s
	ZHQcmnLVELpiN/NfuhHTnisLpqiyEO1D75YRynRIvu9QTfsdFHIC2N+s2kxkiTt/FDKQMVMJfHx
	2gFkaPkn+JrfJHddAz8YBQ0CU50vv5tOlDUh0ozMtHSrAatjfE9hfMBvOZTwu3pRsRWUQOnehQO
	uhCiflcMQdOMNn/xkZcEuCEJr95Nb/CTzM995BfyknOuwTUdPQRj0jFhyyLSuEFDKMFUkVGTr9N
	WcJ3G3mKP4KQ+SvCZUZme+VnXky0Wx9C6AAVN7pVr4+piVXUuL/+z0b3MlVdFkMTKkG9c+XBmk2
	MjPmU3WXV+iCW7o=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr916555345e9.8.1796222671708;
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm933585255e9.2.2026.12.02.06.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Wed,  2 Dec 2026 14:44:22 +0000
Message-ID: <20261202144422.4187803-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

brcmf_sdiod_skbuff_write() zero-fills up to 3 bytes past skb->len
before passing the aligned size to sdio_memcpy_toio().  When the skb
has less tailroom than the padding needed, the memset writes past
the allocated buffer.

Check skb_tailroom() and call pskb_expand_head() to extend the skb
when necessary.  This is always called from thread context so
GFP_KERNEL is appropriate.

Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Compile-tested only; no SDIO hardware available for runtime testing.
The tailroom expansion pattern matches brcmf_sdio_txpkt_prep_sg()
in the same driver's SDIO TX path.

 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index c6dd4148a44ce..315e64ee206f1 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -323,8 +323,16 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
 	req_sz = skb->len + 3;
 	req_sz &= (uint)~3;
 
-	if (req_sz > skb->len)
-		memset(skb->data + skb->len, 0, req_sz - skb->len);
+	if (req_sz > skb->len) {
+		unsigned int pad = req_sz - skb->len;
+
+		if (skb_tailroom(skb) < pad) {
+			err = pskb_expand_head(skb, 0, pad, GFP_KERNEL);
+			if (err)
+				return err;
+		}
+		memset(skb->data + skb->len, 0, pad);
+	}
 
 	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);
 
-- 
2.47.3

