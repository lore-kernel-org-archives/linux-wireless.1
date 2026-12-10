Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919146;
	b=FfzgXRTS4TXxcy1n7i/b8gMKP2OcnFU+nxpUAm1P+vjyRzhEwX4IrN6Mgir8G/cSiNct
	 V/bISBIj8khSL33lyyOVAhRHlICOtbB1gAIpu0yix8aG965wPxCSuerAvwuXLdMXPO76h
	 bekcMYnJd598WkeIiCAyyY+6wVSBk4GfdedPNAvtQGwqlrjmfBVLt1jFRcyzKxL3rPh2n
	 yfyVOKZUoe93HXgViNvSPUEvRmwhFedLLzjb2gqMacnzZlW9QxDLgD+NQPCtxaP2th49X
	 KaZxhX+vzvOey52FXPVWutfSflzYgXTKk4s3lnXpuwMDmYBM+8F0OCOnIw29lQWGV4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DP/5PXBkJKYF0qUcR0m6xG6oORM2ftn9I+tsmkHBpa8=;
	b=eLrJvLlZzQjXu50KaNrChj6sGqwFLfZ5WSkNKrj94hgsprVf+vyavOdUxwuJlz45Q3TU
	 yNZtEFOnhiCBWqMROxdDDbVM8pST7jumYoD2tAHWmOOxSvjbaRgPKYr678P6mF9TWC8wV
	 GKiAnDMG/PDW3rjLQClqiGG5RZxjhtgJMoXOQ9gfvYeBWmXgzg3nVBC3n/prMsTa5ZOmc
	 1guvdVP/ZUeDxlfmhvoJucWNhNYwWxEccOU7Y//KA1yCvxttLFL+w5BeHhytBZdCMd7mM
	 8E4NMJq0dNomV7+K7y1V7oEmxzWify6Bj9wQpknmXmo57vSpBoLoi6xx5qyhD32Rfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5BRtncE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3A3606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3A3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5BRtncE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso5387775e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919144; x=1797523944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP/5PXBkJKYF0qUcR0m6xG6oORM2ftn9I+tsmkHBpa8=;
        b=C5BRtncEwJ4Y6pnL4erZeq2w7D6lCZuBtBfWpYKd73u0Q5rMgIkB2Kva6ABU/qVjwM
         uLIG9x0J63M6zYyhpWCCjx8i1BATiq7PyVsB2L9QIvDAOiOKFnDi+9tyXACgYK+RDITl
         eBTljvkVppJF/5v0u6IfxVzCEBsPWXSTfe148XNqOZAVMbRxfa+m+ga77Kg+31yIhs8m
         gXe4VftT5e0o2PuJyGidsIBUbPbG0ftf7BpXty/ZOOpcMu0FEX0pVSy+x5Mz2zmhnl4C
         HoYyf6mdjCdhzxG30V8VgNOne1q/dM9NveytYlkR453IS7h+tdasx6VYYhVYreNU3Gzn
         oRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919144; x=1797523944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DP/5PXBkJKYF0qUcR0m6xG6oORM2ftn9I+tsmkHBpa8=;
        b=iZX+AaQnnzyem05dk1xPmKUA/yF9hxgsPSl8ljIxYafRXOqVx1I60T3u7Rtv0Ap6JG
         lgWqTdBP2jCdiYx5/7zrVNzmySwJH3amjo6mEmbjbtSblua326xFQsPtSF1k9I/uJ7VH
         RBo2ihK/PxE/2jU7TjreTC52C6sreIwnUE4YaS535enzXdgbWKJy6tIpW+E9W+Qtm17z
         FGfLsygoZw7IsoMH268LtwVVE0OextD3WFNqNBa/I14E6RvfLs0C+HioKOi3dks9cF+/
         6xODrEXzsdgqLSpfw0xrqoaVkIQ6ggHmGzu2nITg0M+p3q/sgbFIVxnVvneInkwlXyE9
         06vQ==
X-Forwarded-Encrypted: i=1; AL+hErERmZE1MXHraCcUdURExkInd0+aS12CGXqfWYbFeWfTyF78SAu6vH+H3C9jlypFeOxJEW8ZF+5AfV2124vEdQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4A6ip2EzvOwxp3eAQVXQSz0T2h2N6rllgDgCRae79W+FahEUz
	yfY78PfVMRvOqEAyfjajVg5eR2LFY8+swq7ck2yR3usBgR9xtxurxfOa
X-Gm-Gg: AZFdTZcr9MKzC4XowN81k8eAwzfcnt6WgVeL4P/fRvFir7J73VZVFzwoTTAdbZaRZVL
	kcJP3iNYP9Jq0D2OPU48kQjGR6Zp+VOkn4QuIA5xFOUXo6urJYmO8tLIa4eKY48ytDc7S40eDZX
	AQ3qK8WBLhy7N/jrLx1GEzOKyZEvRy2H5wT0EaLdw9h+JT7BCWYdTodSiFFVBoHOYq0pt46KcsJ
	jL2Ba4oRQs1/8wNBkgWTzpDUTeMalleJJRNNJbtx7cg/CYf2BPZqahJrrKoH+df+AaGr3fXCoR8
	mXAFROplcCN2zw3CteD+3TpM60gkvVEWroU05+nxhBs70ph3Y2bjsFzLFL6UnMrxLjhxr9W0ivo
	muD+tw3d7i9M6azv/k20bFOdMIdTVEuRVUTCki6c9Co4la4gmwDMziYv2E5TD8lwP9ZvKYP5xRX
	/4YHVPCbpl+n9MM6gPtv4jFPLIivFisbeaaMX74EaVI09HGSchuB/TJdrz5TbREATyOdf8p3KJ5
	7gJOKbt/5gE727tBlXRkbkSblIEEZUvM5+Rx6tlGBiqogpQTGYiBiTIaF/BIutYC9fab6BJ13Lu
	OGabjHw9pVKBFW1WTcKSP2DH9V00b+NIr6gk
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr58473895e9.14.1796919144087;
        Thu, 10 Dec 2026 08:12:24 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:23 -0800 (PST)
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
Subject: [PATCH rtw-next v5 8/9] wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
Date: Thu, 10 Dec 2026 17:12:13 +0100
Message-ID: <20261210161214.3325378-9-mehmet.fide@gmail.com>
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

With the hold time rtl8xxxu sets in REG_TBTT_PROHIBIT, an 8188e AP
misses 2 to 5 % of its beacons. Use the value of the vendor driver,
0xff in the second byte and bit 0 of the third byte set, which brings
the misses to 0 to 3 %.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 1f5e58073650..28eee358f5aa 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -1154,6 +1154,14 @@ static void rtl8xxxu_start_tx_beacon(struct rtl8xxxu_priv *priv)
 	val8 |= EN_BCNQ_DL >> 16;
 	rtl8xxxu_write8(priv, REG_FWHW_TXQ_CTRL + 2, val8);
 
+	if (priv->rtl_chip == RTL8188E) {
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0xff);
+		val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
+		val8 |= BIT(0);
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
+		return;
+	}
+
 	rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
 	val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
 	val8 &= 0xF0;
-- 
2.56.0

