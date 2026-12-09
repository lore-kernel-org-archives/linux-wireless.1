Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800662;
	b=Re1mz6HMw1kdEWuZ2QXm1wFXIdZxX05ZOhLtkCeK/aU+6J6czKfP/9m5a+2uJf7EnhZH
	 1/wCHHEOCpXyLFvvSu6MDziK/VwTtYt4Xd6dzVpPZ/6pL+s0qTyaOuXsAdNRZzZFFRbmC
	 lcEPdzmKdSyu6dGcjG131LZhHphWZc339EOv2QicxiALrCQZlDWpWxeCb6x622Y+btFbg
	 gcIyZ5WsIBGXKmL5HalJoQ942QZnaKCzU8SOfCqwtKNt2PZPK4Mrfh/bdG2/jylaAyzIe
	 OjijVu7WmpohYPYtORIn7OIG0XH08XyuWmfP7QnB1PLxe8rPwTTc8DFk5836iEleL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800662;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=1jlUQUvgIsqTJkeJWh/lBwA6YibJ3mhcID9I4NN78nc=;
	b=iXqxBjJjly39RRyVpcQ209RwYCawM6wCTV97mtFibAL44Nlr4hjWx28aaGpjnBa9OGAR
	 aDfu1/ZpfvpLvNgTEiJe6DBuVB6KWpDmBnrg2r2H49VF0qAObV04L0YZEkBy657yOMkMM
	 b/3ToQBSC5QLcCLamXZL3ApHLsjtvGrX3+BUMDB2IdfPs77oSF5+HEIluaX1zjgwtql6Y
	 zqGBwYxCAHB3Y/sLH49kEkrf/6SV8sgWgRrloHhJs/02S0yRE/Dgx8KsH4EZp3XsDNzcN
	 ccnazacUIjWYnRzMziR8NvHQUkTVjIn5a6CKrg+aJma+VFeKBkorn2X5UhcdG2E32cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rWEWnxa8;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896AC606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rWEWnxa8
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B97HciX62555287, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796800658; bh=1jlUQUvgIsqTJkeJWh/lBwA6YibJ3mhcID9I4NN78nc=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=rWEWnxa8VkeGla273Vj13lzuUQjQu3YtPTw/k8sNGFYBSzrKocBdxgqXiUBCBDZtp
	 i2Tc3o19tVnbk+HIj++DezgoHm6O43W3KI1XYXsrf46WiMHkZjTO0woeNcMU+N4MuC
	 mHpTUELibcZ4rL+Ib6tL/TbKjZ79DDnI9i6xPn1nCSf0WQzN6lPfKrk47k20A2DHpq
	 4phJbCwbZrl76TsvMVsBKzZuW/bMgSn6uxwoOrukKtxRzuez2XON/Z1X+1h8ITmV5n
	 Nbyxc0hauzBsE0NKtvZYLB9S2lB1IiSABvKkrEwhCSXI3Z/N+4d8ZupQHnWZM+grvu
	 zkTAHZFnSa9hg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B97HciX62555287
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 15:17:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:17:38 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:17:38 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ping-Ke Shih <pkshih@realtek.com>, <linux-wireless@vger.kernel.org>
CC: <gary.chang@realtek.com>, <timlee@realtek.com>
Subject: Re: [PATCH rtw-next 1/2] wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT
In-Reply-To: <20261204072858.56688-2-pkshih@realtek.com>
References: <20261204072858.56688-1-pkshih@realtek.com> <20261204072858.56688-2-pkshih@realtek.com>
Message-ID: <c0cb9e1e-ccda-4f8b-b3dd-0bc3705efd94@RTKEXHMBS06.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:17:38 +0800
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

Ping-Ke Shih <pkshih@realtek.com> wrote:

> From: Chih-Kang Chang <gary.chang@realtek.com>
> 
> The RTL8852B/RTL8852BT may occasionally encounter an RFK overflow
> condition, preventing the device from transmitting or receiving
> packets, including beacon frames.
> 
> To recover from this condition, check the RFK status upon beacon loss
> and trigger an RF reset if an overflow is detected.
> 
> Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
> Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>

2 patch(es) applied to rtw-next branch of rtw.git, thanks.

06240bebf2b2 wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT
75049d6b5199 wifi: rtw89: protect TXQ scheduling with RCU

---
https://github.com/pkshih/rtw.git

