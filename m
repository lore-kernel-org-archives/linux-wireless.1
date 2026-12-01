Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115711;
	b=XA00EUWhixtGZJj9DQtc1fGgo+ZgunO5qgiChsv43NYpn1mHet1RlcOOqIzBjk3Vete/
	 X0GO/ZkdznrrYZi0e4HRQML10lQ1G3FLT6zDa35jiJVB3PF4aMkFBIty5xOQJAy0vMYPs
	 4W1KRChmHy7Yl1Dmvks2ziKVm/ZnPRa3SEV109OJRj7NB2Wf/r7eYix094LYqPv0eJ5CS
	 eGwAcunGfH7UC+yyWfuoPFdTmtjXFAaziJmEw8d+WOcs/uSN9hHWya+BkjvcOB/zmrITz
	 qRWpjaoVLy9w0yfljRuiZfEzdS7ShGqVXFf//N0NbSnshXyrq4shmjREnUbfAaGPtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l8sXQ8fKDfMsa5TVMpcovP+t20JwgT4rxwhQ4gCB5oQ=;
	b=vXwJhTPTXKNgRb8kkYOm9UQPdFbP0BFu25DUu+BIu2c1iH0kMNcz1GXbItqnat/7LNCR
	 +NgDWDcb33Q4s9c7pGf9O1AfxE1TOCeSQ1Vx265D3ejltkkFOCaL2JEHqFSuSAy7JODg2
	 DFEyzzQpNPVkt/nPzSB8JzHkuav80ODtbtcFgUyooO1UPeqRkw6r4y1YlPevjOybZSMXK
	 pT/cl0tTf3X/SVxWXGakt9FjWN+8LvKVpM2bmdWf7XWq5x28RBkVHY0UlNzIf669kpjbF
	 QcdyDFnI35rEj6iCbBd+eRSVCCiHOV2CU50iNFsPwDvKsFcqEUH2mw8UynkH6POE4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfGKW6O4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B65B606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B65B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfGKW6O4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so19960056eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115710; x=1796720510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l8sXQ8fKDfMsa5TVMpcovP+t20JwgT4rxwhQ4gCB5oQ=;
        b=pfGKW6O4A22UWY3C1FUkzhS4HLgsEKyuy/7V+YLDQGHte8RB7IPC7YS83GEs+55I07
         F69fUY8/udPN1yiwND7WBtJHGgrVZ2R6GZb1yIkWb9A8q0iG9J/WOzIrGzYYkS9G+24+
         ZwbqTB8rag1uhZgKesqxcXUntWN5AcnVhYyxnDskQhDvkQx+ysQtDDMkHXuD64A7Z13M
         Vl8R1bSHYJZaxb22ZBav5t/vxhYiHVeR4UKs9or0SzzPChP70XcCz4cRt7cwCqqkOskR
         8guxg9eQLjlzLrc4EuzDlKs/MuizoVKq2kh+veLWfywHNu8ni9A+SF1/RXnqMZwyWpzU
         iNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115710; x=1796720510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l8sXQ8fKDfMsa5TVMpcovP+t20JwgT4rxwhQ4gCB5oQ=;
        b=L5wm6XfAZhduhRh/OY4g8dCHlKKFAV/8IxfkEarOjh9vUhKgIJ+8WqUKg1z/VPFXYE
         IC8OSHnbgmyOWNlouTALwmbuYJyOxOMV/TJSB3ufZZTJegb947vkKkQEV295ju9MV9Mk
         aLJtLNu7A6d6bb+eNVwrXlL4jnW7qrmZyBCQHYoy6pVyIlNNc8h0V5FUhMBI/a5zxg2I
         WyT0Fhn4CA613qUOj+F2OGJz4saQL5/CU5KUr/JnI46DB5n7um7BFWhki7KiBwQ3V6jW
         BYKOou/8nwhdm182gl+wRKI70vbcEF35AUzaNCoK5LrGSBfTj7bhoTKfhrVpuQytPu5b
         PX6A==
X-Gm-Message-State: APuU4Z9mkTTPNlr1frhUYDw0fXKQtwUFX9HDQ7pj2m9l7805uVSeD9vl
	z8HQUuYb2nKiNX29TXH/K2m32YKtH27si/tqc1mcTZqxSqqRHb2Isgdr
X-Gm-Gg: AZFdTZdFEUlM1Z0a2UZp56g7duJjEQwKPabqsCAEbgRTRu35eCFPSmZyviuL8VJrlrL
	CDKrEAxKrJxLEWqKttpbZwCORTeizJuRatvD3z6mZ4iaywwnKivTXzLXDNeO/TWGun4FvH9ZO19
	hbSdiZORZs4/URhQ0en6i8l2nlm3X10hL+taa6xj8jfPJcGT5d4xTan3KrrTYddkAGBD2lyVBIW
	NLAVztFH+FxAykgqxMJmSvqUXByu4qzxkg9bcmjJGgEzUnatgDwo+zJm8YF50rj/cmo+DN7qpDZ
	J6kdBhuy0AZqSbZOlRrfaC2QJOar0x/37ITydr3cSGCTgUGLvcNr/wq7U+UqMPYAuvd77+tiS6m
	zg9B6dFJRMR9uv/sqGujlJYZhPH5QvXnksutY38vJ7HViJiwrQg+AjrnxDPklCM3LpBJxLVBDA/
	PVHJkOOCRpFqtTN7Z2RvdZfPRp2wnmFnlryIBnGTLCPaTIq5vQLBT+V/YUWkLxpqA/3RARhbgLo
	DNat0lO6WtsqYuysaVM5n6EV5X3LgscP/Oy+eHpm9VK4wc8J1gllsy+hFfL1TV0YwUfxQd11lVv
	9PYRHBcY0HgrPDwbOBMsUKME/QbwefyxL4sa71s3IZh+GlJFHk6XAw==
X-Received: by 2002:a05:693c:41cf:20b0:386:c803:49df with SMTP id 5a478bee46e88-386c803524cmr21895757eec.28.1796115709567;
        Tue, 01 Dec 2026 01:01:49 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73973147eec.9.2026.12.01.01.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:01:49 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 4/4] wifi: rtw89: phy: check cur_idx of TAS power report
Date: Tue,  1 Dec 2026 17:01:38 +0800
Message-Id: <20261201090138.3652600-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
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

rtw89_phy_c2h_rfk_tas_pwr() averages txpwr_history[i] for i below
cur_idx. cur_idx comes from the firmware report, and nothing checks it
against the 20 entries of txpwr_history[]. A larger value makes the
loop read past the report.

Ignore the report when cur_idx exceeds the size of txpwr_history[].

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index b4f1802025c9..26675a31ced9 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3541,6 +3541,9 @@ void rtw89_phy_c2h_rfk_tas_pwr(struct rtw89_dev *rtwdev,
 		return;
 
 	cur_idx = le32_to_cpu(content->cur_idx);
+	if (cur_idx > ARRAY_SIZE(content->txpwr_history))
+		return;
+
 	for (i = 0; i < cur_idx; i++) {
 		txpwr = le16_to_cpu(content->txpwr_history[i]);
 		linear += rtw89_db_quarter_to_linear(txpwr);
-- 
2.34.1

