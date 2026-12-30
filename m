Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668032;
	b=pFg6DLFhyCcNFQaPgkiz7TBP3qwNFI7xfmZZwyquBa7Oaal0bOBDFkos/+kMTs2XNp4g
	 hQyQJFiqEZ3b4Ogj7E0GCg2JUnhTYzwMZJ2aKOhkxUq9lLHujT/v1HoGaiYRyq1okrTPS
	 pgsfKNZ+YyE4BjtR0LfPDPINhnrg3mGIDK9vSiN3qnZpHIdMCPRSWAqxfLwUrUq+YOKwH
	 UGdsvICGxpWpAna9MSr09cFfP5kl9PEGPUgeG1zkvKWlFnLhuv9IEo2toge2pgbYovWEu
	 hPAlNsz0/FXFfyu5mdleNL8iX8fmHL9m/LrUGXoZrvidKAHunEkVwxWFqmq6WTjPcUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zZcyzU2SKnb6gVv3yvcO/NRYAjmmjdKAbSHvtPz16E=;
	b=VPdezdXQRT4JOiWZV06ccNGertKAW8v7So0a6dfmqudSNAWZ8502NnH1b14BA/ENf58P
	 B/X7DHzChBtqaQiV5X+HXpu+IocuMxTaxqZLkm4/aBCRfBIXjHWCb+BMdzrNHSTRjyJhy
	 PUeGKTqw0tkIfv62WM7iNJqx4OJLuKGdJqO+K+cMU6iBtqSmXHBmEfaZhw3OCrKw+qZ/2
	 Ue8QTqLBLb7TnLGoQSwVVwSN+Mwj+JhGtBELozUxWZBSSsIq+Vksk48n09WlgWgCT696v
	 WFIMW18qJ/TPU7sN5zWx6Qcfszqrifsw+U9ud0XYeuTVH/SHizOfZXijnRxLQ4F5RLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cv0Na7hN;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E3D606A699
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E3D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cv0Na7hN
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4637230f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668031; x=1799272831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zZcyzU2SKnb6gVv3yvcO/NRYAjmmjdKAbSHvtPz16E=;
        b=cv0Na7hNdhaGEO/2Ud/b7vtzqh4qwlNibmw3/zP0K+/sNhj3OlBJ4C5VwXGXiwPPiw
         HxHfQc1F6C3qx1nAXGNKNc4phgkrK5nTmsbUHCWtkRu2t0l6pnh9OdGLSghIW0rsZ0PP
         A6wGvqoctYByVMzuOaZS6Jk9XXOfh+TVIa/bKVgOnAVvdN6FA3zBVTJsqDsS2GKeNWLO
         YqgG1xtso2HfVDhtv5AcCmjsOvRDPD+XWxklBTZTuqfqd1s4v/tlrc5Nf8mO1/b+Gc8d
         Nr9zPESF8TR6Jhm5ivK4XnZQzItfyElJfdHaotD05YQguSm4kID/aYaJ3CAy8PbyxHNx
         jT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668031; x=1799272831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zZcyzU2SKnb6gVv3yvcO/NRYAjmmjdKAbSHvtPz16E=;
        b=YwW0vYdynNbGVV1DReTzs+mgS15x92IuRM18GSacYC0D1x0ff9UfWrjjdbumz0LHt/
         ZWpnCG5GSw503thhfsNHlHYle8ky+nxH18nPtVIhEBzoIKtDWIwcANoSdtvHcQO+t8D3
         66In1HeTOxFIwEAV5eOlEMhyjAtF95xfyMv2JJUWM3pxNG6l3WThlEFWAQASNkIPUS+V
         EjkfIAtP2/fxPabu14ygaPdjKCPPzcEkUOKb147Yuu6WP/K+YDjf/YnK69ATxiD2ew5Q
         ifdgm6Cq+kBcNzvXflN8FnqBrdHykSAVxFV9PfeOuj+JLmZhOdMb+niuWKuMkLlNh46M
         ZX3A==
X-Forwarded-Encrypted: i=1; AL+hErEILy0bXYf5TzIbr/Jw9lPlelQEBlyXoo2+mdxlThCIj1vtvH1b2Zfn23S0kXBWJfRgpSzrCy0kUBiR1cWsSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEMEkFo+Rud87m6MrWO3dmvZjPNy7iT57/y3n9kA1kYgtIthvZ
	cMwBy4PY/QrXRXvcHxwDIPLTTZLPAA7GmkHY6ANLLL9qMAHjKSBF7Dwb
X-Gm-Gg: AZFdTZdEHwjlbTZN9sXDjSRn01Il8o4XPHBYZYllqKBdxvNB3hHWlppGZAYgD8Ls/vI
	yQQx53Z7qz/m217QYsO2hZI8o7pG3GYrQ8+f7pkFW7ndP/lcneb94y62OQ2jjeQEPVMvbli0sCY
	G/bjovHWXvSLhcgYTGjcR1fa6GdRX3CJPTpRBzwbDNjiWJMerMmnw0a4HW1pjZsY5d3VQhR5y2w
	7ON2lH+YstY2Yo0NR/+uIyZffZL9CrOdxv7ZMEajz+JwexmK78X/LwFENL1se5/J5S9+kOMVZbq
	/952VSgTy8od4BC1cSQhAi6emLNMgAjyp0DAnDL+5vdY9N1TECnWXZ1eypk/HZ6Iu5OaRDlANGG
	bWu6bzmeYLmP/oBzuB6S+QGuvfAMrZWP3XbnnSgH2CxTkrPoqBEaPg3To5M7S9hLXDOSaZLYeEp
	URgOnGBsfjh4V6zf4HkjtcE4JIHeZzTbrECZo7S6GQnjKz8NHjRJxUFIkxCurFCqCBDJmZ9tHZa
	1YIa8xLL2EYw0iY8tHNkMUNMUNdmFg3ahMCXFJi6Gh2SwXAXSCrEUvdg+1SasG5XIsYgnQFy3Gi
	q9XeSfspdAmE2WJgLgUa8bupQThianGYI+lDuxiiXrojOM4eUN/6LmSbVfTCzVTN9Q8sZq7tUGx
	r5Q==
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4f00dc052a4mr36195439f8f.30.1798668030610;
        Wed, 30 Dec 2026 14:00:30 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:29 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 2/3] wifi: ath9k: hif_usb: keep the TX buffers of cancelled URBs
Date: Wed, 30 Dec 2026 23:00:23 +0100
Message-ID: <20261230220024.3867650-3-mehmet.fide@gmail.com>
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

Since commit 03fb92a432ea ("ath9k: hif_usb: fix race condition between
usb_get_urb() and usb_kill_anchored_urbs()") hif_usb_stop() frees each
TX buffer whose URB is pending. The eight buffers are allocated at probe
only and hif_usb_stop() runs at every channel change and chip reset, so
under traffic the pool runs empty and no data frame is sent any more,
while beacons and management frames, which use their own URBs, still
are.

Only cancel the URBs; their completion handler puts the buffers back.

Fixes: 03fb92a432ea ("ath9k: hif_usb: fix race condition between usb_get_urb() and usb_kill_anchored_urbs()")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    AR9271 access point, firmware 1.4.0, TCP flow to a station, hostapd
    switching between channels 1, 6 and 11 every 33 s; ath9k of this
    branch built for a 7.3 kernel:
    
      ath-next       data stops at switch 10 of 25 and stays off
      with 1/3, 2/3  data runs through 70 switches

 drivers/net/wireless/ath/ath9k/hif_usb.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 9e73efcfc24d..e71a9d2aac1a 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -442,8 +442,9 @@ static void hif_usb_start(void *hif_handle)
 static void hif_usb_stop(void *hif_handle)
 {
 	struct hif_device_usb *hif_dev = hif_handle;
-	struct tx_buf *tx_buf = NULL, *tx_buf_tmp = NULL;
+	struct tx_buf *tx_buf;
 	unsigned long flags;
+	struct urb *urb;
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	ath9k_skb_queue_complete(hif_dev, &hif_dev->tx.tx_skb_queue, false);
@@ -453,14 +454,13 @@ static void hif_usb_stop(void *hif_handle)
 
 	/* The pending URBs have to be canceled. */
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
-	list_for_each_entry_safe(tx_buf, tx_buf_tmp,
-				 &hif_dev->tx.tx_pending, list) {
-		usb_get_urb(tx_buf->urb);
+	while (!list_empty(&hif_dev->tx.tx_pending)) {
+		tx_buf = list_first_entry(&hif_dev->tx.tx_pending,
+					  struct tx_buf, list);
+		urb = usb_get_urb(tx_buf->urb);
 		spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
-		usb_kill_urb(tx_buf->urb);
-		list_del(&tx_buf->list);
-		usb_free_urb(tx_buf->urb);
-		kfree(tx_buf);
+		usb_kill_urb(urb);
+		usb_put_urb(urb);
 		spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	}
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
-- 
2.56.0

