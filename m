Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363442;
	b=MiyAR9HQpSxpTjuT/wDoyEWzUFlNzKTODpcUkeYuaOQ3HczWzD8uscy0oaOI+/vDOWSy
	 GpXkHSA11p2lI5FjgryuBW+vBWKFBLwsbblwhyfJATbGEV4OAeH0oq/yjAXaJKBf1uZRn
	 6tI0E5BudZaLuXcxz5+QUOnVceTKVnffrCZrd9JzMt5JygasxuR51gPVAd3rDNRIs0xXg
	 Xqkj9HA+G8toXuX79FBPnz6i+/N/NBJWO/SvorS8dDnfYcuOi0O4MDaJEAmCHrt3cFgfa
	 pWgjiiYrua3ap88yJakDc8dknwNKMXyfWq+lZQ7oge55ifmWjB421SedH0OM+leS58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363442;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=ber02kjGyUWNevNxpVy/soe2oDTZqdQW+sBt4YyTVHw=;
	b=5K9mVn3SolgKqSe+xFpGE55TR7DHGc5HvtpyJfOv1mIEYMapM1ni79cKAVhK6It4WaR+
	 AiABDFk+70wKS0TzI0Sa7FgZDki80RN4T4eRV4OlWo8RQOMVwR/40M+31QVD59FyA0hD3
	 i9LdX6G+prh1eWPWhYZtjaWYaTC+/g86x8lNss/7YRE1AEg4QtNS20l3mnfhGUJdcA3MN
	 dUD52xpV2ANfLxOBdA8vM3s0Drwp2SfNj7QjYhY0F7VUOKHcyZ76hTSVAkwyjp6fpUb1W
	 oit+1pUl/d8x3EW63I6HD8RnBIBoVJjC+khrFVLaJJCMtMpVv53mQ1Cw8HpTVnURuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="pMToVu4/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71033606A339
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 05:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71033606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=pMToVu4/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45nwGE32568117, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796363398; bh=ber02kjGyUWNevNxpVy/soe2oDTZqdQW+sBt4YyTVHw=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=pMToVu4/7PKcDARPdytSzBkeGgev4wK8wr1TsTvOCWFs3oMdW2N/xuaqcVWN5yL6R
	 Rei+b7yjvGPbQI/hE6LQidtpyVCXe4la+R9znB0Khhc8MlgniuMZdkm2i4DToTL4vP
	 5H5o1aekfo3P+j9SSQ8o/FlekwTnnXPqJxKmLGlmd2Ee07zawsvFZvdc1lCh2IkQ4a
	 PBwLXDM65aY6Q1Ae7EdMbxCRdQ3MieWRU7eliUaE1Y+V23TkQQ4kAxrGnGICzRgVbV
	 N+7b2cLJdkFdV6BoDdvaMYY1cUf9x8SpOmE2G8oj5fH8wyQFYTELz7AgbDcZ2xszsa
	 pRo3Oo2AyuFiQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45nwGE32568117
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 13:49:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:49:58 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:49:53 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Wanhui Fu <fuwh1120@163.com>, <pkshih@realtek.com>,
	<linville@tuxdriver.com>, <jussi.kivilinna@iki.fi>
CC: <linux-wireless@vger.kernel.org>, Wanhui Fu <fuwh1120@163.com>
Subject: Re: [PATCH] rtlwifi: usb: Fix a memory leak on URB submission failure
In-Reply-To: <20261130060437.2257472-1-fuwh1120@163.com>
References: <20261130060437.2257472-1-fuwh1120@163.com>
Message-ID: <4c3b9c94-c016-400e-9b5d-ffc3f6254b30@RTKEXHMBS06.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:49:53 +0800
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

Wanhui Fu <fuwh1120@163.com> wrote:

> _rtl_prep_rx_urb() allocates a buffer. If usb_submit_urb()
> fails, this buffer is not anchored in rx_cleanup_urbs,
> thus no cleaup callback invoked, casuing a memory leak.
> 
> Free the coherent buffer before freeing the URB on this
> error path.
> 
> Found it by a self-developed static analysis tool and
> compile-test passed.
> 
> Fixes: 872de8ff0492 ("rtlwifi: usb: use usb_alloc_coherent for RX buffers")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

f2cbb393a0aa wifi: rtlwifi: usb: Fix a memory leak on URB submission failure

---
https://github.com/pkshih/rtw.git

