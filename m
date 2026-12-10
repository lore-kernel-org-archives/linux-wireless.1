Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861812;
	b=Tf0IE+Rzu0MmV3qHD9AAC6XjYeDoMS9BVhbt+w5U6QCJ1SJjBGntN1GPb/7nnrNEyLNP
	 UvIf4QTR817p2HSMFz6xOBrKwHWH/ai/sIO2KLzCM5/z0hpJEBR9iKNQWP3tczNnpczBQ
	 DpwhJ6YtczK7UdXHEgboACXAPxbZdsXqTtJnjiO3WF3ex0o5/ovo92jtL1Uvw9orzWHa2
	 wYtikWsBz5FnSRxdBNjvjW7CXzIb6KKDOdX8/1hFkGte1MUsNxkjM9biAw4Iq5cTj4NjG
	 +sGwf1pJmne2ISeoYdRz8PQaFysPBSbS6G0CR8SgnmrW+xulTZ5Z5WcFe41ZLbx+qig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
	b=rWYHuTH2IJk3AGQHin9fK4+mwn3znoHiObYe4ER1tY3KbJEVyGWAnPQY3FIP2yjWvYwy
	 zGnGIvvAXVCC6oVthNt3xNCvCa/K7izr38tg39zHf8Uy5UOofkH/7Bh7p/nUedZE8Fhse
	 AqOmYCbcKpHgxszUFYnXmdDhGizuVp3XGcW1apx1ZTOrD+SDMK+MX2gTZ/O5zgRLizTiA
	 Bm0FymP+Fc4SHr4Wmc1gt7cVe7NzXfU3OT+Pt0/rBxYm54SCT+Twa3XBoK/SDy3Ik8QRF
	 Sm19CA+kXTVIaJq96mijdZ6KtAj21QdvmLOM9qpkuRfVSJz0qWLd20z9MxlEYT0OeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9wvgVB9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B131560A2607
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B131560A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9wvgVB9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so3328322eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861811; x=1797466611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=S9wvgVB9QtA4DtVXRWJubn4aD+WYejmFrdMft+eAud7ss43J1Qsh3nBaNgG9u0AEa0
         HSycC2OL3HMpa5g8xO3RUmPV5cKQDTNBqTnzxJ3hXdPqmQzcOl7CM4a/XFccur6eypbQ
         U+jx5weu8pqsbm+rDatfGvKqFRaSHXrPaQIHO/jpfDB6FCQGMhKh7VjNbFIY4xqrrwJT
         lkaPVQBFTWGEznarqibQw66mAmF8y6jh24a6fJOXU3WWsFN+msik+RmD56VB4xROqOKO
         MicS4k7IGlzS8+SPDl/l13buRQXBlUP5RXUAVCbjp+8JlzLnyw/psg/xhriBq0CLcBO0
         lAfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861811; x=1797466611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=HH+20uJTCUeqsX8q3LGL64iRmKH593kQS0weUEGN0r1dmIWo7K+SVttAYB++/QQLjK
         RWZAt38fHp/679PRVmVv5/1yCAPwiiMYw9J2gNfBpZzqG4M4x+YZmiagoiMDfAQ0J2rv
         2rN4/ScEMon0YUQucPCFkK1QXCo36P1poiBVwMfEc1uHWaYPxHkL4fsf+QZ+Ovxz57F0
         UtmkfON0wNrm4aaQA04T9ca4TsGiCTdPvsPPQx31jEXyeKq1s4Hp3+NWyy7sjrctcm6v
         XgTqzlrdfHZTnWqAVFZR1bz/DuW6q5Fl3wGLm4oLyFZPQqaBLFTEYMIElw7Qjb1bik+r
         eYmQ==
X-Forwarded-Encrypted: i=1; AL+hErFwzgUXVkE+bVMiDT8OfOI/szzh9/zwq/7RKToZF9f1xUdUap6jZqa2MmE9bbljPxyWr8Xhv41TUDYY7KZb+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnWf8r3EZV9z2N07fwLWfGgWnDwH9uk12wTQW+37GTmH9VPRI+
	qEv4ZUKXExTK8tninlYD+OJIRvw3Ej2+kU6tohHxLrNFE8TS4lmiMzJ8
X-Gm-Gg: AZFdTZfTXKWuoecC1pGxXzgQzJfNTe/DyHs5WKK7WN77ktU87h/9cxPy9DrgPmsvyXk
	K11o8KthwhOwTF7f2X2RsCRPxtSJH2cuuC2TMN1wVSLGGqeWjP/RkhnzHHK6+z7R33LZdks/Zzy
	0LRihTHal7Zjz89Mg3bc5KVfpcOg6sMkDvx1+F86JjmBB4VIzVdEwZgVJAa40LQQLnRve4GrLKY
	4aetXt9BnF5blfIiNsOSL+1CvGRbFJBfCz6yA1TptDyBarBQ4trqeaCDk0GLmmgJQxUGrPJsZdn
	iZib68JJspqRAiMBATwi+z1Wm86y12UE4vLcNEBHJh/5AkSwJgyNoNRCbNyiPc9nC9SPALsVw8W
	TCnUPPFzYX5z9on2yzCCCHAHCpr9ct6n0bAVRQGR29LsbW+juC9JJrMOfooKxARu3QmDlo06WnC
	Bu9FKbC9uxdjcUrnsfMgO8R7OuSqgHhWOWtyeLNm2eCXY6VNWeMIUBFBtvhkuGAzZVt5t3m7hoF
	LHZEudm9cTAedeVJ/hvXnCvzrpiAJ6qkrW/ZlmSt232zpvaz2fPp0sS5MhwpkAFh9QxlOrb165U
	fwCRFY0/bCmWLCeXAOapA4fVWmlRUMljlxWesF/K1lxrXK0BjEM+QyCs7tObzU2HeOXD28+gLdk
	wfdfTwteM7PZAvXUHJvb33adSEV2T54zay2dZT/KtjlqKxRXlRTX1pAVXQHOxLEV8atgCS+lNSO
	VwUPdIOa7diuTfW9Bv/uS9vqFe
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr4081342eec.2.1796861810698;
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 8/9] wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
Date: Wed,  9 Dec 2026 16:16:18 -0800
Message-ID: <20261210001619.110708-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and queue a USB reset instead. The reset unbinds the
driver, which frees them while unregistering, and probes the device
again.

Tested on an MT7612U by making the init fail during a pm_test=devices
suspend cycle: the device was reset, probed again and reassociated, with
no oops. mt76x0u is not tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 9 ++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index e4df8f1716d7..b9f20b6a6fd1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -334,7 +334,14 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		ret);
+	usb_queue_reset_device(usb_intf);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 2809dbf18faa..f3f679c048fe 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -152,7 +152,14 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		err);
+	usb_queue_reset_device(intf);
 	return err;
 }
 
-- 
2.56.1

