Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570979;
	b=zuOUDBS4lyxJxl9rrFgH0v8FIJpoi+5WZbAqKL0NTanGqacVwYcXXpweH6BFDYUaZI1c
	 150Sjy0qrNcU+XJMeZybjs9ZI6kU1/p/AS/iCQUeJjEPtPSnPNhMLN+vyE/T5zoBIQ54p
	 KhcUf6GsYeoXV4LTBAAkh1GKNlZlYyLlh+6RuvAmXuT/hmREJ79wHMl3SvdfX52KTLhC8
	 +hCCs6OAPVzssazkDXlNw8TT8FRFdeYdLnGYcI5nisHZssmI11rxsl9BdWQEykDv3NbQ9
	 ygl5ARzBCykVy03TAvkjaQth/bLduiF+TWldDWwkYjhrLUfkB8M69HtPefM++AT8vLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c6EfSzDSMHgIgN2FKVKGvbQqnQQ8uWPAPfEEUod5NH4=;
	b=V8RsDAWKtiiFcaVWVxwkbl2ZvIjUNM14RX4tq4KjVMSsxBIlSnzUr+RrMoN6O7+Wr2YS
	 UqA4fLGNOdUU3ETZ6rXu4Tjf+Qo6Re3Tpmc948JctTUomD1MB1ZxsJoU2IKhRYG8a5W4P
	 ny2PD+gAnS2M+snS0dzIShTiLzeOoGbyw0Rmzc5BfYc2JQTPT7/naH3SFMMm5sANq8LIo
	 Csu8eYqgT/Dj5aFxf9u+fxHRQGnwxSK2XaaA7h/lAd33NCwfM2/DulOF0qxRvHUQQ1ja/
	 BO0KZw/UN5Njnf4NqvsXGTsOj1hA2YcgpyS5xEON+gvqQpNMQgrx9KuHDljteqEdpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIKTuIiZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53D9606A684
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53D9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIKTuIiZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so51163565e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570977; x=1799175777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c6EfSzDSMHgIgN2FKVKGvbQqnQQ8uWPAPfEEUod5NH4=;
        b=GIKTuIiZJWhC5HjQ5OpMemt8Qcxm301YGjTIkqSTP3gvshjgQoHTM5VK3TcvJbn8M8
         zCZzx5kYAOsHLz7/HaDu8SopnkNipqKPhCzqeONi+3TZOO8leo/+Jvx9ENs2RYlmnXoZ
         K+bHBTB7ReCmZqr5n3J/yRSlB8j9+Djp8UyO40ry2Q26oCOtIY2VxdnA1QEuM1K6JpyK
         2nACaUzZJ10X6eBQWmYVk5IbXPVs7kQjts5NsgGzyNl/2HZSl687FGIwjbHtlwICvD/k
         7hIrVhPdH5q4+Zs3AbiWxSTkSaL+VB9z3diafPGxIN2vF5IRD3Qh1LeeCfiYEa1K6vfW
         09JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570977; x=1799175777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6EfSzDSMHgIgN2FKVKGvbQqnQQ8uWPAPfEEUod5NH4=;
        b=YG9ibHeL+4/W733gXlHjr5cpE+4rK/6lQ2+iVI8aD5hbhpkP5sLWLuYZUSIazOyTs7
         uyLt2SROK7MKZwDrIwyMiWChI2R4MAFxj1h0T4eIdKLSa3Ry0kZooyhCBz7ydMyyRUjb
         tdSiT59Abv8rOcrVmibtT+2BEZEp3g8DDFcj0WN41JISua9CaQO7sAGqJvlgZQjSbx2K
         XEkPinWKWhKzpDuyQP/Luw27rg5PzursQs8149d+aN1Vsteb94G5mqxmU5VKOjFLMgh8
         xj30dOsfe2bIxBo5SvAekbiMbfT1SMund5Ptkw5KXcrPhAb9x0Uih7z2maYXPeyCqgSI
         LO+Q==
X-Forwarded-Encrypted: i=1; AL+hErH8batBM1tmP0bE8HJKhAVeixHl+M6lJU7UX8pZzdm13Er5vQSQe/Fs4TQ99SZnOOxI42vqpLUu3BzIik8b5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZLjQE0hH8YiMF51E6LD51n1nC1GLUc6wIAzcEGncJmavXTM2w
	akiFhoKJNRvkOJegUJ6IBEgKUQltzwq4GL5+9LuSGh50v2eLETToH5jT
X-Gm-Gg: AZFdTZcgV0/Mhi0q1PU3f/mp2PLk90gGME5yQRfbaXpivsAW5agvJTvfMsEKx8pBBhv
	iYgo8/xoxGFUdzHVghSHqqEWVkuA2kjFwHIYmJ6AmrrtAb8/XRFGoueFrzADo5kGTTlrb9YQKwR
	1so4KbzNoFUoJJe9xett4m/mWDalmHkFgvtlOOw3XHZJZJ1DATcSjSvj5KRICnZ/i6T+ca+QnJz
	2/qhXmhzLp3jgRtdm1+QHN3gbgpBiNNPxsaKSwpvi/HGMwyy0/Uszn36QI9J/jopUEUbqX6OR1t
	QQ+Sa1oyPHBbuh2JrqVV5cUA7UwwkaCcywxJ7okM99vupojiQ+/YsCD1YYAfm92RdzSPhiOPNZk
	TclSbjKQumGVmEqBWfi4usVR1S7N6SuYkbske3wLpIf4IRvd+v6K2zm9ZdXIKHNEtOdf1yhl7Nc
	DXY6+Zx/1GlKmZgOVbbInNtrm+J5a7YoeR/3mnb8MRpEz6hsKudbYgzRG6cjOJFUiuAojC+YxgP
	SN9dVF/sZGMmLVvY63YNQlmspfTr/vUIa23/+93d+L/aDGNJYtG7eFQ0MT/eGx8jNUFyKqB1Y5K
	JgWGV0jsVyxSnyFK+9x+ftjz1H08AWnscIUYKKti5nMRSWAZA3lhd+n4NTljz/WSQfKiBFCJ9Sd
	fJwI=
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr399628155e9.0.1798570977133;
        Tue, 29 Dec 2026 11:02:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:56 -0800 (PST)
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
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 06/10] wifi: rtl8xxxu: log an invalid 8188e TX report item at debug level
Date: Tue, 29 Dec 2026 20:02:46 +0100
Message-ID: <20261229190250.3651374-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

In AP mode mac id 0 is the broadcast and multicast mac id, and a TX
report has no valid item for it whenever no such frame was sent in the
report period. rtl8188e_handle_ra_tx_report2() then warns about it
about once a second.

An invalid item only means that the report does not update the rate.
Log it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Tested-by: Georg Müller <georgmueller@gmx.net>
Tested-by: Alan Almeida <alan241093@gmail.com>
Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v7: no change
    
    v6: dev_dbg() instead of a station mode check (Ping-Ke); his Reviewed-by
    of v5 not carried, as the change is a different one
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index e9c635e558ba..687bcdebf55d 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1759,7 +1759,7 @@ void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *s
 	}
 
 	if (tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
-		dev_warn(dev, "%s: TX report item 0 not valid\n", __func__);
+		dev_dbg(dev, "%s: TX report item 0 not valid\n", __func__);
 
 	ieee80211_iterate_stations_atomic(priv->hw,
 					  rtl8188e_handle_ra_tx_report_sta,
-- 
2.56.0

