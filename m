Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516598;
	b=vDnVh/bHPI8NSlhFx+OEa62DkcM+j+vnz8nsdoS9zP9sPqw4Opjd/lUgMlVcNVWmQ1Ti
	 eZJYpYQVcYXor5OUOa0jmUIabfQb9WRTLDgOAtDevGdZ+SLhzeyBvrxLhpxGZAeRlaXBb
	 Xp1U5ju+Ixs6QZF6FM0209vLQqr608RlgIiQypHOkcmzEdP+0I4ofDxFMKXHj98zWURlx
	 dXU8IG47DqTtCyblFyhcUhZFDpfcjyfjruvZ/ygM4uZ5g2lUR0Bb67xPJ/BUS+umNQ35Q
	 WDMZ3HdW8pYN1ythy1KZAs5p9v5R2k2v3F+SIO0jDLj0whp1LMZFO/fO6Z0lDEViweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
	b=rgcRA/M6zGlHq8fYuWtutMcVENdZO0jqH6LIKlE66K0R3WdV3im8M8J1FA9yaOblD4m8
	 rI5Vm1NOGz4Eg4cEi8FFLSBeqeDYBqbB/LINgFzVH74jPus9CPpS7Qi1LCLLs6wCLwd7U
	 Nn6NYaNDliTBIZ5CvC+sfj7p1vYMEMGJ4gu4XL+/f0UVeiMtTQZzfz03qhWrso428WHiV
	 Ofxx3gO8ZZCfcIkct1OnUrn0tjzSi1qJK/qu8PLtfBenvIphe8Z60SMXsIuZB9KPZVo+n
	 jpMSI0IVSefUUvke7bs2QkqEWgCy7usEUFyIQTnmv5bPH762hTfERvOFqDtErFg8gUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjn8PcYt;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79827606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79827606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjn8PcYt
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2003072a12.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516598; x=1799121398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
        b=fjn8PcYt6KKgvmR93VKU5gMjdMz0QApOQJpbDewMdiDecxWiSLrO7h6VFsSm8FPWy0
         IrzV4gvUzjX317vhD8++DnB5/AsjSQGHOa49nefT9oHJdYMBhxLSz7b4Rh9LFbd3QFv9
         l1B+szCH5Ixl8wgQnhMLbqeFU1t7/9m0dAB0zUI0HKrpzSkyfM0ck46ZU871J22Ke2j1
         ynqqA8z98tCfHZXBlOXY+hUa5hXGIUH0n+AzO5omAzWgC1Fw70XZfbAaY3MFsqsHPBlU
         h+4/Vh1rtGIdLfOHne17y32SR9lJavGQ52UByMy1lEGBtwLpbqmfheOibn9pwYh2uDkk
         T30g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516598; x=1799121398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3MTsGebhWJjK77lN3+yrsl/HMzgKnVYEbVYm/XmEJuo=;
        b=sZ8lbs0C47Td9rT38zq0aIQXt2Ucy6TE8feNwwBqGd5FtArAHofNNzJaNLiUgaL7VW
         p8XmwL3wrNt5B8o8SfiJWHzq9Kb/y/GZcss9GQmKhzH87/oGlXBH1oeIJNCX8nbQTQvM
         N8VnL8E2PUUSKFoaiqMh4GzwnqJIgjPMIeiRHplYmZAP0rn8njphN+uemEQhCfY9+Az4
         RxR7eZSt1Y7zy0I7lFCDrFiNAGL9VEXFNWCuDreDPyjimbkgc5nxpiASoc+0jls9FcZB
         vdzjpvh05yLBJsq6OS1+HmKZkJ8Rdo68L9v69hpUv4LRlw+3hSMpfxFxwADKm07ySuw9
         R5Pg==
X-Gm-Message-State: AB4q+uHFKSz0Hajx70pc0Eg4hnCsQsgvsIt0VsZ/OlTqJqoB8KN4Vnt3
	ZhhJiv4XsbKXQbSXdU9CIvz4GgQuw3KuqmeDZxQSF8tO5WtcW8MQAOn3
X-Gm-Gg: AZFdTZcTOELk/BnQKlwrk344XFfShq6iDj6NaVmiOcwkKKYBNXunesbpOEc6RXzZphw
	6Z09pWCNrpBsLSY9Hb1xgT/Xi2t68+1ySJt6qRP+Kcu8npT0jtW8swGviV+oeCPd/IY4j8frUHD
	RtecwN1jUf5hX0EPcvMQyu2U7pVVIvowdPVdXy8X6NVyWXC0DsNv+yKtjAEX5q22VHZyZiNXACL
	3WoXIOZ+Q2PnVFFsHA4TxMMbVCznD3t6uX7FwdcqnVMnkodyYocd8ow76i0xXlGowYx6nbxRYqq
	k3XZvjCudrHQLWm0Brb5O4YQFL+HZ/4GeQsKzlnDEMNLCYEZT3Q+7JzxagfUJvNnoZo8tazLasa
	oF+dsqVvWnsIh7jeJUAYZMnvyjfnLzWbMDNKZRYje3WkN+ucZ1RnRESdaHe0zg9RRuMiYcxlaUV
	0uMnw2eSouSkUCSBiFUOZU8QOZG91CVf/aajf9bFHhVPt3v52OR5dUVp4VmQ+hIFHcYaKHqDRfq
	gNGJCkOONXyxlcP1qSnnubo5SqKd1II/UL9IUMvIVjEGsgNBceR3WmvaxWupCmepfZjAXz7fPNh
	rBxzi7Et5fSSNhrUf/cY1Y+B3Glq2rKtluFQQUR7YmrhUqOR+Sc8wcFVz0Jc0OOtOenlE5Tm6KK
	3C4pJ/XMXAN2og3waSrJ9WjUCoNtWSBgTpeuBARvoVOlgtFEjlIXzvpQ146baNNM2bc2f+1aWp1
	lP+xoCV66+DKQpiErUz1bM
X-Received: by 2002:a05:6a20:3d26:b0:3fa:c74c:756d with SMTP id adf61e73a8af0-430dece5c12mr19418652637.73.1798516597825;
        Mon, 28 Dec 2026 19:56:37 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:37 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:29 +0800
Subject: [PATCH wireless-next 3/4] wifi: brcmfmac: skip ARP/ND offload on
 secondary BCM43752 interfaces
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-brcmfmac-p2p-43752-v1-3-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=1217;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=r7CBZPR+IY7b4whTYNoL4//cTHETXhecEIeVjCyaa6U=;
 b=E6U+cS/6+eZ6vBs4hOiZk5H/3AmXLAsB9FHPxyzTq5RAhMjrsRQBQrKsWoBW/fJ81RniOI2ef
 zRz+VT3lzyBBbqK29TLbuI5/F7+Yw7jZ7FtNNcMfXT2by6skRA8/XxW
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware traps when the "ndoe" iovar is set on a P2P client
interface, which takes down WLAN when joining a P2P group.

On this chip, configure the offload on the primary interface only, like
the vendor driver (bcmdhd) does.

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
index d1810dcf4a74367cc7822b36ee28d44fd1767e4a..da5189d13f164f055e86494f3a9350b44d9f992e 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -115,6 +115,10 @@ void brcmf_configure_arp_nd_offload(struct brcmf_if *ifp, bool enable)
 	s32 err;
 	u32 mode;
 
+	if (ifp->bsscfgidx &&
+	    ifp->drvr->bus_if->chip == BRCM_CC_43752_CHIP_ID)
+		return;
+
 	if (enable && brcmf_is_apmode_operating(ifp->drvr->wiphy)) {
 		brcmf_dbg(TRACE, "Skip ARP/ND offload enable when soft AP is running\n");
 		return;

-- 
2.34.1

