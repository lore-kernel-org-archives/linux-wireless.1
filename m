Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800790;
	b=a78EAeOD+5qMio5udzfg/zwlJysvsHTUYs9L0gB6aCv2K0KvAaT/hxy7M81gbdZh0EFw
	 NOPNzX319ZplT41Nqi4tyVvvHG8JnLWabD7CuKNlSTAZFK6CLnSwEBtOHHnqTcAIlnO3U
	 3O2e7TKD1apdF5Kz5w5G5RwUF6O9Pq6e8pt+tHO4w9r/K40A7nKekoATks2XCYwu+8PUo
	 zJ4TVL8hUVIYAGO6lZiERivlm2ebFcxwkHCVAHjFRy23F7e8JIk/74NqHXakkLgYvFf4A
	 Y29G1TIBnb+6BCsCjPEa8nYKwAv0VIeB00bt4wgsexHpySQoRpj98a328CJkdzaWrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800790;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=lnENK15DCNuemw/RAFhaT3tCprTHnubLS6BZLdY33ic=;
	b=JMRV93d9BvBAZZ8MLIQnusFsP+BJdhdlDgkkPFzm+mIYEFOoKSwiK38t82jBmcR4TBpF
	 IC8WMf5M2bc4Q3RK4amXArAgEfqK3N9BVL4r4n692IDNa9j6Jiz0U2oOIcY4VMWzoFBF8
	 8flLv8QHwHzaRsYMR9VJEj+EnUV6rUPThG3JDlLRoSCiv9kGAAoxsQXsbuQCbqgdecBpb
	 /Ak3GyLog8NTKjkls8lCG0tffmNqQwdwAAxCMwRBnZKQjyk4J/lVLod6iqZQ94zuFpKpG
	 932/OonNYbCaVmO4BBw7v/NbryH9SiyzGPimkjFCVltr1Fkq/1MDHSBv1rPYFqGlDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=L85rCcz7;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73B9606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=L85rCcz7
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B97JgTD22559270, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796800782; bh=lnENK15DCNuemw/RAFhaT3tCprTHnubLS6BZLdY33ic=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=L85rCcz7xf3w6VLM7qvB+I2jN++CM/EMlylKaiD+czuT6oAsvq44jMC8ZgvM6tJsV
	 Eck1g4xc8ZikxiqEPRDm1pD/Y9a5JVS0CwqQ+Josf50Uarr4nCXgNewg+2fclYsYhh
	 oNUb9NfoIhYeiE2Ty1mzcIrXojydK2fZalw/DCGUqAvkk90V5vV8nciT3EGy7hlm6X
	 KsPP5ozz8S4Iugi7YKnZIyxheMncL49vRX49HrvZhg+l+LX6xXOSGksnl9oYDvHabI
	 wJx2mByP7EKNHSX+w9Bw1ROZ3D0MQlNmZMrFkoyMiOR+Y0YgQhFhZEIBTZ7dmpwPNN
	 ozhLlAhJYM/OA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B97JgTD22559270
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:19:42 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:19:41 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:19:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>, Praveen Kakkolangara
	<praveen.kakkolangara@aumovio.com>, Maoyi Xie <maoyixie.tju@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtlwifi: pci: reject oversized RX packets
In-Reply-To: <20261206-rtlwifi-pci-rx-len-v1-1-b42986e5ba4f@gmail.com>
References: <20261206-rtlwifi-pci-rx-len-v1-1-b42986e5ba4f@gmail.com>
Message-ID: <8188261e-4bed-483f-b45b-b97aac6bff4f@RTKEXHMBS06.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:19:36 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Maoyi Xie <maoyixie.tju@gmail.com> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> The RX path checks the packet length against the skb tailroom, not
> against the smaller DMA buffer. A corrupted descriptor then hands
> mac80211 up to about 7 KB that the device did not write.
> 
> Drop the packet when it does not fit in the DMA buffer.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under AddressSanitizer. Not tested on
> hardware.
> 
> Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

b0f16fb9c4d9 wifi: rtlwifi: pci: reject oversized RX packets

---
https://github.com/pkshih/rtw.git

