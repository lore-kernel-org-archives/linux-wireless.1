Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919145;
	b=27YPxkQjTw4UyiPazdW5Js22Ren8OypUtdmOj+T8ACj/PfMKXvnnmSn3uLxQgDV3QaEN
	 qptXjAcCzJNDmcNJUE4QXMuyMFusi5wUjP0qzKemG4JYwBNo0nWi1DKfE4ReyXPmKp6SP
	 nD3E5v1IqmDVYi3OCPqdkjY7ryqKtxtRTQxVd+3E3F/SNp8Kdu5zJaLMrCPpyvcqqRK3Q
	 jpcBM7nkilLtPmQTQIsss6R8qE/b3MlQ3S0LhBF9R2j7ImFc0D2pjExLVQAfFAx3Gi//1
	 yOfs23f8hUzheuz8/ERm6iSU36nX62fh5liaBh6S+piaA9HNVVZT3rsJD9V0TahPX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xMX3H3tUePQ//tqRz6+gsrP3bIx2GScRlz6QSBpR0VE=;
	b=uLaUghu2xCEHRan5VshnivAqu5CYgMNjx/el/UJgwjcSJD4Tv0/vt1nFY8VA490g3v0k
	 fHU3b9DlS7MIqIp27BzOtGPy2q4vFsZNoOe8dwx7onF9ikjPzVtz0zDkE0uyYWlb7KAVo
	 NkfI/S9Q7C609KxOUBErzcBTVWAZBf5sAK+DhuDkxm+Ra5W73SmS3HdWXFCuGYpzVqs9F
	 Oxn3RFP02m57at0HxQ31OhnYWJrIPd4xcKexgXWnSgdpZBeB0UdMCRzy0Lu4PlWu0IYN7
	 yzP52MM5Eaw03NnqIDKBAwVIPAxVrVLe16jJgczRBuXH+QZTWpTWZ8GVygk6h0J9QqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9U0qvuP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD71C606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD71C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9U0qvuP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so19420325e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919143; x=1797523943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMX3H3tUePQ//tqRz6+gsrP3bIx2GScRlz6QSBpR0VE=;
        b=i9U0qvuPagIZkiLZUxE5pXHwUUcNi0D+SmcXODIf0X/pW5rhp8V4RO649C0heNAc+L
         RFx3YwAZmEsQ3VagjWpUaOIyUB0DNtxwtcVRPO0eC57vYCL3PelLWzjvZgaC2nXouMu+
         O1ZM7RtsQ3zdiuoOZxE6CbyX705gAtbK9S58WHIO2hQH1V+lPbdoIjcrTZvaIAN+5VYG
         bmwPM3drof2kFo5bkaFgFu5bXZD5Hf44mWIOawaLarrzS1Qe6YU4Eqon+ZWdpciuQZK6
         Ji6oQ/+2ZPhesh23a2pEG6NOX5eQFjd0AWyguoIKQB0ZaAgCv+7rFgiK+1gpPgsugjQJ
         cXsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919143; x=1797523943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMX3H3tUePQ//tqRz6+gsrP3bIx2GScRlz6QSBpR0VE=;
        b=Ju/fGFtBKRCxQDPpx8uEzSB3oDBziDDlh52yAqaoMMIjyNbH6xmoouKU9y49V9mhfQ
         ZcR9AmiLHnxqezJBttksNnxIjNfcYK9IeqzEZclILZnh9ClIe48lWEJ/P2MUn3iKnYFs
         IsoVWRymV5I3Hzp4jF1rnF97K1QHY2aHGFLBINLv/hvVO7AFeaLUqpcRpHcGvW6X98PO
         OzTSV6hB4PzHzq15KZsgNpRYwv+QN/wSbMvgCJs0TW5vv0rRX016jHyUml1GySbtpZxr
         /92bRCtru+/hPdEW1bxd5hnBAqQBEdqvJFphZu/CfeUQK3JePe3k7iNpS3HoC+WhaRgn
         O4cg==
X-Forwarded-Encrypted: i=1; AL+hErEBKQGK/2p1rAR3ZeaoQX3druklSe/l3FVgNVOPw5ciHcdcl1eOqCTFIs8x1PGSKMtwToAT+m/E5GKeMe17Ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z/j+kTGpU+rbLE0WOaRJNGH33hBYqtGpFLV6CHNGH94n56wHJVF
	uGPxcHZIq2fqtTQ14i5VMFb2Fz48tnPNPn0QIlVHDDB4w5KFDj+eH2J/
X-Gm-Gg: AZFdTZfv/uwP5NAuJqRsFvD8LZjrz0/QWEnoJjAVbnZW8c549KCAmz7Tj33FeI8iIPa
	YbJ2vDJs2v5iz1bjQB2ACH5rTI0dxZANd4b9ARDp1C+HO3JxxzgVvduep+GJ+i6lBw8lUkhAWjW
	kidb5BdNE8/1OX/KDOsImyVfCjS2QrRrldVu92TkSfrp+cFVuQHT005qdPZpmV8BYzUlcg8ZOHw
	WvaGfq9tXnAXjOTRaOkJ7EPVM+hqZ8snVVbbjojwLtIOGjrz42xEyAsu2A0RhDXRJQgvt81mDB0
	gjarMftIF4ck3TpOsZTSHA8dM0UNBkbcfqQSyz1M8o5p5REa/8MJaqg7u30WtDyzjcuVcikUzcP
	Abr85BmGrpH1zmP6z+dNgeWg0LrcqvMiPe6u4It4tvNQ7RiBFzfaPUb+m+TfUsu8uHWqeH5rnd7
	m/W3eqXS++oq0i3bOXki8GaOyGwf+BlHmsQzdxiVmC0trXhqSAqUvqE9ZCZmzREjewq1wRkt7t0
	mAuM9h9uYyCCTBoi511ZdA0toK4PICX9nBAjEJ3+FKY/WnWZAflEAeM0npE9pBMFh5c/MLUhTvL
	y1HndJ/wHyKC+avS200/m3fAm9luapMt4UA=
X-Received: by 2002:a05:600c:314a:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc0ed26af0mr111663615e9.22.1796919143189;
        Thu, 10 Dec 2026 08:12:23 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:22 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 7/9] wifi: rtl8xxxu: keep the 8188e beacon in the queue
Date: Thu, 10 Dec 2026 17:12:12 +0100
Message-ID: <20261210161214.3325378-8-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

An 8188e AP sends a single beacon after it starts. The chip clears the
beacon queue after each beacon unless bits 3 and 4 of REG_MBID_NUM are
set, which rtl8xxxu never does. Clients then find the AP only by an
active scan.

Set the bits when an AP interface is added, as the vendor driver does
in its AP mode setup.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 06848dfbcbce..1f5e58073650 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7004,6 +7004,12 @@ static int rtl8xxxu_add_interface(struct ieee80211_hw *hw,
 		rtl8xxxu_write16(priv, REG_TSFTR_SYN_OFFSET, 0x7fff); /* ~32ms */
 		rtl8xxxu_write8(priv, REG_DUAL_TSF_RST, DUAL_TSF_RESET_TSF0);
 
+		if (priv->rtl_chip == RTL8188E) {
+			val8 = rtl8xxxu_read8(priv, REG_MBID_NUM);
+			val8 |= BIT(3) | BIT(4);
+			rtl8xxxu_write8(priv, REG_MBID_NUM, val8);
+		}
+
 		/* enable BCN0 function */
 		rtl8xxxu_write8(priv, REG_BEACON_CTRL,
 				BEACON_DISABLE_TSF_UPDATE |
-- 
2.56.0

