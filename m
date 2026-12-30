Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668031;
	b=l1s61hauWqy6pAhe1CtcqJ+kr4bWqIOStjBl/tYX1s9+5Of3lFJyeFsHkz2jiLfn+yK4
	 VaSmJZTDLV/qh1AG/pEkk+3/AaozbdAD2WM4ub/JFBHl3siOn8M3si6iLDvgLPmMQZ15E
	 FOjec49h5M9lQ1V9YbCht276Q2VDb4zOdrA9P8Lic/trp9mYkt+5b5+pKLaNFLKPlaUP5
	 pTH9s4NfO+Um0ZbwpK2EWQFsM0LP0wR1ywaEWYqrS75fPMH6eHhPiIF4pBE3VqJn3U/JX
	 tJoz/kIoIWQ1dy0OPefwM4Ws4Bj9IHVq/g6kcET2ZGr23OjwjJATsupLdEvH28OapRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
	b=Tgye5lw0c08LWSmIZStspnseYOgfAa8BgNuypIMutspjjngA7GRqJJkCuThfo0Fexk88
	 ml5/EB8hgnlovojfRL5RmgWS7mpNuCPZLxPhKwev3liYN3zdgq5ZEgV1Wi4Cp50wEBo1r
	 WDf2aYYeZj9D5djlNgJFstLd2XyKZQUxqCraK1Dk8lMmyOqFz907iMhgC8cwYNNvKJRq7
	 cnS9crDj/MwlbQ33s9Ez4L3ula9928xvBrzPbKUtZaEaoS6BLHD0uSdQ/jKTGOJhFGkbr
	 Q9FqSdXFLXztyhqB+vfu6tJjI1UnlUQTtgxy6WgXYuUK9rbJiCbAl9ZVVRtXgUzTFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOR2Ycum;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0067606A685
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0067606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOR2Ycum
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso484235e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668029; x=1799272829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
        b=UOR2YcumaEKAOZyti5veV2GM9ek5PYwth/sepcAtbY0M3RZ/zC/mlrS1J7JiXKmLvC
         SAPIOXkQC/Mv56TSAkL+G8lyEXGuIhxkOtNAuZI2ZfVAQq3j1p7Zs4W7ASOLd44E4nEd
         0WlikNU7MiALMBdoneFMy8DmmB603xb16Ur2Z28lrWwyrivQ1z/5n80eSj9U8WDskxX7
         sl7WHoHrWaxYciWxxfM05Q7DJnvc+wtKaweB8F5ltGu/9Go+F7ulh3ZTmIQGBIEzkkhq
         BM74imWjrqtEDMVLJae5YR9ymV3OP3oU8vyNwZgOj8fqirMgYoQxn6mMtdlGObko78pH
         ZxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668029; x=1799272829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esvCbI/gyMxqcBGXY6mxldVF6sfyyjdIbWRn6NF1P1E=;
        b=jqinLFuHOhHo1jUH5e9FpaaqPV/lkQaVYVby+rIm+RwyDv8g1bqgz0DVH0LnDqCVsD
         TofTrf0GUf8Fk5nnxTCN0z6tny5pR7nkoIDAaVu/54uMUko1ILJPE+h4v8W5+Ikca9/4
         awEiElZnflJD/7pW5euZ0rb9krx+h36j0W2rQ8Kb36hgvwXK1rynP35VPL2ZgBSFQzCz
         v+uImDnJCKNLyYXyr3Uu0s1JdUwOP3GO0oHHexAOLN87Pyimvef6K0ho1HzVF0BVuZDo
         5Uwux+tj/0SnsOeyXI++MdzjdwqLpWZI1YjaXOQUVG/sdZBeE9bai73j3VLmyMH5UHzN
         Z4aw==
X-Forwarded-Encrypted: i=1; AL+hErFSWMuoex9CBfasW8dt/Lf9zrejtMCrNgWQTd+eoKe6rLw6S9cdcBAinp8FIZ0yb40QWv3l5xxuwl6nT4jcGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4EuHNZ2Cc38b2+TODSm6NJMFNvxF5Zzg3sk1e0LhQRZufBPwH
	zbm1xSGkGFq2AlNONz/R/GeliAQywu/WkoT8iPjMkb8QsK98vP6TJNxl
X-Gm-Gg: AZFdTZfndDIzBVOoy5UR6Et9uiEMZZ+lIPMZl423zwSGPoR/w6CZFWJtNdNSl2xvDYn
	Du6hV6EY4VNAOs1j1jS718HeCR5VZWiQXpwCRyz699DHC0QRjVd1kNYgSBfhs5tGCDX6vyFQqwn
	/w3B16BurJh+DuUssFu4ygtjhFYw0aOC2B8y0O2m6xNMGJT22D0o18xXdAOuw6o3wVQg8n5egz5
	Sn0GtabMZEozR1SrkVccVGIiz4MQXAAXytbLzLqxE/wz/KTL1CUUsPOkwQ3SecsxiliE/1S6jkh
	OPcH2IIrwkZ3GZGvuhkVftnhjuyT2whhT5IOEt2/3TN29Elm5w9ylZhyTTFegWFsmFzWa86BEPJ
	dx04kELFI4mk+rg95VGoFy1EBErOryqF5KdbkxKM1esbnD+mKhwwPryw5sfUIhAU750b4lO8PTQ
	AFKy63kP7G+1pd1Yy/2BMuLLEnJWXPV/HXoubC8Y6xsdgwnSMJFMoPTqce4lu6zajWMSVLcnxrd
	EAyoG3bSXXoAnjG4L0vZVevRDW+fUqt/aXTrKgTHVKQchqG6VJbwTyeJM2Wntcav1yig1AUDVqj
	eHZbaljVAFE/qPWD84b5LGexwhd6tevRPxYFEiIl7PSuswdnDZNQQX3UHDjDqL1EtXW91XbzJCR
	36Q==
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429876945e9.6.1798668028697;
        Wed, 30 Dec 2026 14:00:28 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:28 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 1/3] wifi: ath9k: hif_usb: clear HIF_USB_TX_FLUSH when the TX URBs are allocated
Date: Wed, 30 Dec 2026 23:00:22 +0100
Message-ID: <20261230220024.3867650-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230220024.3867650-1-mehmet.fide@gmail.com>
References: <20261230220024.3867650-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

ath9k_hif_usb_dealloc_tx_urbs() sets HIF_USB_TX_FLUSH and nothing clears
it. After a suspend the URBs are allocated again with the flag still
set, so the completion handlers keep treating every cancelled URB as
one that is being freed.

Clear the flag when the TX URBs are allocated.

Fixes: ff8f59b5bbdf ("ath9k_htc: Handle pending URBs properly")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    2/3 depends on it: with the flag still set the completion handler
    leaves a cancelled buffer on the pending list.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 8df49611f166..9e73efcfc24d 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -850,6 +850,7 @@ static int ath9k_hif_usb_alloc_tx_urbs(struct hif_device_usb *hif_dev)
 	spin_lock_init(&hif_dev->tx.tx_lock);
 	__skb_queue_head_init(&hif_dev->tx.tx_skb_queue);
 	init_usb_anchor(&hif_dev->mgmt_submitted);
+	hif_dev->tx.flags &= ~HIF_USB_TX_FLUSH;
 
 	for (i = 0; i < MAX_TX_URB_NUM; i++) {
 		tx_buf = kzalloc_flex(*tx_buf, buf, MAX_TX_BUF_SIZE);
-- 
2.56.0

