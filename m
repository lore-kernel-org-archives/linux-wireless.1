Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869434;
	b=aN+0Qqq8u9NeDGFoGQSRdGw7X/0X4mNSuXIzYoylF70sXnruBAPaMAeskc42wwTfFm3V
	 jlxFL1Gi5kuNwwLLr++zLffz1rE4exTvDYhocOZP/7CHIxaTEDy/nJjaK/sTWsX3PADKI
	 cjhVjPXZxmzD0ol/6EtswI9v5B+QzIDxLWxg0lFMtBBMY/XwsHkx+K7k3nTPpTVeR908L
	 sGde1rPir5fIXIu8WWas4aaNnsV8GTaJ8bcG0I75p+8QPBD/+N5xYv9UWlSXxns3woxuP
	 fDm8w7ArIktpv2yFsSf01+8Jn1B7yMq3WkaHmjLMWU2bnoAiBnCKjmg/xd7+hryOlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
	b=el/9ODcgWax+5Wv7Ak6cQc20mrd9AiG+7YSk7ZadbUa1+rJ6Kawm3eIcLlDSSfH+ZE1v
	 l2MeXiVJjRQm3b8jBkdsXtgDoTnm1wBQRX+IuidwlLuvkBPjjyXHdD3wTpgHfbO5U3UW2
	 7sMDi3l58OU9usmY+uovX8tYps/hrA9I7n1d1X3uXuTFQId/idIKpTiXEl+WmUF75yRWA
	 GpXrI1WyuArRjBbzD/UmRmRJXYeTIwFe+uIUK2o9zhrmlI8FUlljX9Acxi+hBvRpwoOv8
	 SNzqDFzxYvYAt4XFqxyVBtEGga1Qbv+vqsHe0Gnn15aECISqvAKA7D6cmsat0xfXmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2S8hpX;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A0E606A336
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 16:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A0E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2S8hpX
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f738ca2b60so5513175ad.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869433; x=1798474233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
        b=t+2S8hpX6M/Lzje0hM+Zf4N5AMIUwFT0X5Bgk+71uZHPBVm/XKe4ay7YdXnCnesQRr
         pLCllhxN8gky6LryKrreXr8kjGUTW845XCVw77EdrCvuyh1tLYr9UT44cTs+o8U6KI3L
         B+dKsFmonSu9Z2UhcW++gMgGUve12/4j4unuovmQl+3OStxx7q7Dr0PA5L//unpA3R/6
         6nlHP+ESskrpVkUTX/jPbNOYyb/8tGDov9BXC71gCsiSw2IKYknCXEc01ekVd9Q1cQkF
         yYAXe8+ITAmAOzmEWOslBoIfF2HAUki9aA1HhaMa+oTlqfX5lrnKZbqA79MDaArKdb2n
         Zurw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869433; x=1798474233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
        b=c9tAAfF6N0jkRn0S/yelRNGi6fwENKM9IvPosiD2GcXNU+oMKraT3MRAOaEL0vBcx3
         i+MBDmPVnNNHBTP2OtV3AQSzuScOjx+fkNbUhSZnaL1RaNkZBPB3DLEC0vfCnEUGWjiv
         +jc8kKQjAEcWQteYvoNSGYuWNDReBOZMbt2P4sfnBHVeqbqq6zX1WBFT61d/e3GaqH45
         2Twq0ICCsfMCPn21WVktixZ5Yy4GP/1VnX4sFxbZ12iJTdOPgOHIMRNttHBxUHl2ZlU6
         Ps7wy33fEOt4rwdzX8nxv2ggL4A7EunExbl3daVyAmDw6gYVo9A0251sfEmTChrFRYii
         namw==
X-Gm-Message-State: AB4q+uGM6RLPZh3PBfl+UjDTZ32ptpQ4sjOQ4bg7xk4+yWBAwF9s7U1b
	7naDXMDeCM+ckimVSeaYADKJEbg03+Alv5J9uZRmAXtHQnoZZvB1xyuUrntdCNp4FYM=
X-Gm-Gg: AZFdTZcdUoQMbsNP37lvhumvyMjt4WBX66HfultXHGRIQMakWq4pF7L6EQxuSEvGvB+
	CsUI4cfTHfHDxKvYte8ZgNKhhWDmHZAumk8vUme7xfppa34ArLvxmhAa+UBYc2xgsez4Z83zAJE
	z9E7uIL3LCFyFbUq55tv1G9tMzlbwSgkWqyRTtZfwM7l+n3KAr1+U6a9pdjc3MXd03dTl+dszG4
	NVWOLnx/2LT8c4UbRAwSFnRGJN9pnSj+neSeQEtTKiUbJLn59g0406qSPs0df2SO2o8bJ9ufac+
	vUHRnKKEUU2GpBAux3JqLRnRQcl9SBbC/UmbhHI4MJmmU6/ZRr7JDGSSo0ume14VrMz10/deWnN
	jpAbRPutJJnQ5oGR1cALTp7wRD6HDsF0rDWJCyd+PE7mwlVOGwkFTuh1K/f8mwucvnZqqj6UWPY
	TTBOOTX+59cAK850C7tIkznMhXtdYIXWOLynX2+D9KufEGapZ1YqszsrtYiiAP2VnMkRZfKqRwZ
	aVqY06aIRSeXN4C8uBnx8seB95ENIOxLba1fVRfNHmqwpEW7XorIOqw+rXOhnwlK4xtpdq4Zz2f
	uNLikgyshOgDwT2D913TpDydfGiBObOZ5uUHK0vSQaJOSRIarXs2C995vE9zrwbnaJTruxtXrSO
	7lnOM7mcJh2aDFjQ=
X-Received: by 2002:a17:903:3244:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f71d687d9cmr38024575ad.10.1797869433200;
        Mon, 21 Dec 2026 08:10:33 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm47751665ad.30.2026.12.21.08.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: rtw88: pci: free IRQ before tearing down NAPI and MMIO
Date: Tue, 22 Dec 2026 00:10:29 +0800
Message-ID: <20261221161029.557164-1-0xbeac@gmail.com>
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
Content-Transfer-Encoding: 8bit

rtw_pci_remove() frees the PCI IRQ only after calling
rtw_pci_napi_deinit(), rtw_pci_destroy(), and rtw_pci_declaim().
Because the interrupt is registered with IRQF_SHARED and the top-half
handler unconditionally wakes the threaded handler, an interrupt firing
during removal runs rtw_pci_interrupt_threadfn() after BAR2 MMIO has
been unmapped and NAPI/DMA resources have been released:

  BUG: unable to handle page fault
  rtw_pci_read32
  rtw_pci_interrupt_threadfn
  irq_thread_fn
  irq_thread

Move rtw_pci_free_irq() right after rtw_pci_disable_interrupt() and
before rtw_pci_napi_deinit().

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c |  2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1936,10 +1936,10 @@ void rtw_pci_remove(struct pci_dev *pdev
 
 	rtw_unregister_hw(rtwdev, hw);
 	rtw_pci_disable_interrupt(rtwdev, rtwpci);
+	rtw_pci_free_irq(rtwdev, pdev);
 	rtw_pci_napi_deinit(rtwdev);
 	rtw_pci_destroy(rtwdev, pdev);
 	rtw_pci_declaim(rtwdev, pdev);
-	rtw_pci_free_irq(rtwdev, pdev);
 	rtw_core_deinit(rtwdev);
 	ieee80211_free_hw(hw);
 }
-- 
2.47.3
