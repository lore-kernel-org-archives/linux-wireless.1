Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841927;
	b=xqqB72kTh7SgiXElkjvDPniocGptnfM4N5/sAICzsZ/BMNCjxzLmh5hQJXoSLDtf1Vtr
	 NHPyOuqgUXVSsML4gWwBtrTcm491eOy7U/vXEA79mhOTXvopMCG30Nm2vOaRmzHGVisO0
	 s/PJFmX7C1n5UxbiQ0RofNkBO3D95yfpp85N9nhQXmGvkP7UrgzRDo82dYhhCa4pnWe4l
	 BfBBPX1AVa6Tum1L+mZSbRHhWuaflzKnm19gb1BBrITWRD1g+yBJ397YFe9I0XTR1WG8C
	 bA4gbCrS2YarUfqyhAl1exgU5MlawRujUrxolI7DFoH/wtCiyIp0M2HlA/+U5hu2qAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841927;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VCqaXWrtRA3PF6u2xoX3Y0IqrIrZg5GYO8PNZjV29W0=;
	b=lSAIM775YiwXYP0dR3DPM+t65BmEY8uQkNmgZjX5rlwZs1WSC+zC9DTXzE0Qrtw3bDel
	 KNgl4dTiJWr4bCDf3dDl8pc5Xwasr0NUnFRZChmCyWx4tTHmlqzG7OKwiz9bkIaX5WUs+
	 LhB1IkE+osnogfmdc525GRcJx4baD//ul/YHZwJYUT3KW7tBXzDokq4CadP/OXN1FW01N
	 FFt2j6vIxkFXHtgOko+pQliEHHNc/qPeXWl0i2wIKkWDTbzSAI9tu2d0zLBHLCsVXBcAd
	 eDDUVWVVAkOTvvHqnuVX8B3YCetxCqp+LsUpcxFQ/9+zca8EIiLPDYN1Kl7l59u8mQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sRbKTQr6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC54606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sRbKTQr6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL8W3yF4529678, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797841923; bh=VCqaXWrtRA3PF6u2xoX3Y0IqrIrZg5GYO8PNZjV29W0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sRbKTQr6CCaKUMWyX71KN/HGM4O8QmtJ65W/qY4EbI4Nw93q6fBoayEPvssECfGw7
	 agvpi1dq6Gr8sQgfQUmSNI3II0EzgDCrqVK19WSFxNuCgcG0z0E5vKgGtoZwhqx3fm
	 zP0+9nJIFCzq3wcUBQ5xQT/8EB7K9fm+UPpuZo77fM1mggJfuyZKWmLqeGg0N8Au8N
	 4loqARp+pduTPFt7ngjS0l045ZLLtKt+bnLlVvtYZQN8d4i083WBJLPdd48iiWs4t/
	 bPqe+GLsw2+cvw3TI1KxSrPqm9/N1gzEtmR1ZcTHSjB9fCXcwPxjws+9Mw9I8WRNU7
	 +UkZPtCqUpxEg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL8W3yF4529678
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 16:32:03 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:32:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:32:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 16:32:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Syh-Xiong <1850029304@qq.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH v2] wifi: rtw88: Fix a time-of-check-to-time-of-use
 (TOCTOU) bug in rtw_bf_assoc()
Thread-Topic: [PATCH v2] wifi: rtw88: Fix a time-of-check-to-time-of-use
 (TOCTOU) bug in rtw_bf_assoc()
Thread-Index: AQHdkSOOWB+wc8mjj0WS1NW3L9GA57dnKCWw
Date: Mon, 21 Dec 2026 08:32:03 +0000
Message-ID: <c56598094aca455e95ec8fcea92b10d1@realtek.com>
References: <tencent_199D5B6209875CFAF89B6BDC8256BFE9E706@qq.com>
In-Reply-To: <tencent_199D5B6209875CFAF89B6BDC8256BFE9E706@qq.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Syh-Xiong <1850029304@qq.com> wrote:
> Subject: [PATCH v2] wifi: rtw88: Fix a time-of-check-to-time-of-use (TOCT=
OU) bug in rtw_bf_assoc()

I'd not use the term TOCTOU which is strange to me.

I'll reword the subject to=20

   wifi: rtw88: fix accessing vht_cap out of RCU lock in rtw_bf_assoc()

No need resend because of this.

>=20
> The sta's vht_cap should be protected by RCU, and the
> commit 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc=
()
> outside the RCU") reduces RCU region because USB/SDIO may sleep during IO=
.
> Make a local copy to resolve issues.
>=20
> Fixes: 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc=
() outside the RCU")
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>



