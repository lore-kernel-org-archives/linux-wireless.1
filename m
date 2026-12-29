Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570980;
	b=ACQEZ9DDYS/1necHeJT6B176axoVvL4A8XzLlB8IwGvVUBsWvFCmQiUa2zTU8cBquIGQ
	 Ux9pJ9eaqsBtcY+paVpZghGf1HtDPBF5fv9gCVjTEAMn0b7ZSyyBAPoxn2A7svP6tjTd8
	 sib+nh4qfFcScAq9EFoxFfhmVxHxNjOH/RGMybdNqzstKDw6ZtA0bESkbo6SaflIPR/C9
	 kr/FHGnZx4X3l6M1Yx73TjLkQpM8/UN8PpSS4BKKqUC/Kvs32pBUVokR6cdCFMbt+fJT2
	 KTC/izkEsXleyzgabco3jW1YS8ERiEHhCgV0K6aWi2epOHcaOgWvpSK3BU7rHClp2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dy53F9KoLZkWLiXOI1rxtjXfybuITGY6Mn9VZ4Wa9fY=;
	b=E4H4ka+9KdxsJfVNo7xs/tFpPqGf8lCEDYFxwFRO4lChWtiX363Op07LjpV2SNw3SvPA
	 WdKa6C+nGIZPonCy+LGKiiQzhG7lFbzsWdN+XJRZJp/SgN0+JEphpJYLNVpbpCQQGMNlN
	 urqM15uVm8R72dYjmi6oQgyITMGpFv9ArmrQ03EdB4x4BZfElDZh43IIVYXZ+zgdWvgFa
	 FlQlEhTmiU6EhmfoxrvLL5XWNJMQmsk67SMW1ixgACy+kKYL3O2H7UCJlWyu0aJ2aTfVT
	 5gzmC1T/4tFCe/Cq8wNA5NmnuPTq03zTToE0Ummq/JV7+oPsVhWYe9bb2keCM4BBPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwFyEsAm;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EED1606A683
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EED1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwFyEsAm
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so59375835e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570979; x=1799175779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dy53F9KoLZkWLiXOI1rxtjXfybuITGY6Mn9VZ4Wa9fY=;
        b=HwFyEsAmHHo2ynLB6J0jKPnkdopbYC2GiaBDhgrD/AvBHQF4I77xVrCdckAY/WI1gA
         eUtOESK2VnkN7CV+4zFacyD6VAMJwn7ZKx1QPSmNBciWlgPdqhj5Z8xLtbnqiQqfiIOr
         t3Zg41d6mv7xGQ27oI1lxUSMHGljES1gt+7ddd3glzeYG9nH7t5od0NavMrwL21YPm9V
         ldIW4rLEw2kmxT9SYFQ2zxNcH+/OlEQzZW+bjSAujqAwnCbxeNBJURHKYN2W+biQTfhi
         SaFONr4klBpU+PsPGDq0xEmDlSO6H9cvtdQPbAY6eFdrUp7zPHUNqbO0J+rZKOaxRIOf
         ZDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570979; x=1799175779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dy53F9KoLZkWLiXOI1rxtjXfybuITGY6Mn9VZ4Wa9fY=;
        b=J3TT+LXS1mVgpEXrYbGRCN/yWlWpym1eJreezG1WRoUDJI1ff/VOgbH9XpwcNTxFe5
         lkYIOQcvGeQrRMKwsjyAOpYFk1bZCteOxQDS/2uhzwXMGXPHXQfZoiB+kO3G/W+9Pt5i
         gadKEG/I4GrYPAy6Ht/3qX4WgNbtgWbwSYvDav3cRV49XrhSiakNRw22UvFxL6lYG/Zg
         APFMcDx0G3RbihXYqOAw0gcAOhpvr939a3Bz7s6RwCenZXbBozrOaovj9Q1KorsliQLs
         QTdfjvuOxXsDlogUPpeCcPzH3l6/74kxPYK9SVwfi0OcAKZ68gm1KCu2fmCrxzMof53Z
         KiXA==
X-Forwarded-Encrypted: i=1; AL+hErFPCkrKAkEC5SOlED3w53y/oINc7cwCNJ6YJuLGVWfUfoDW+sGlM/gsCcnwM0pIBhfplKgCH8XKLIM6+ay1kw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3sQc0f3DUaS7IcOWxeGekaocWNCgoeLOyTvZBrAKw0sO1kxtg
	t/IaBXKYTKMUTer0tFuCh0Fo1EG+sdEwD8Wz3hONljdSfGi+zZHGFRu4VbR2owov
X-Gm-Gg: AZFdTZfAdEa7lZDRzbMrRqAtYL5LODUMOETGckaNRno54waQFUKD20iNZdv4B5r4ujG
	i7wut3OuVzEI8TxixcGeazHB0HHGrGq2id8aqSKCCiFlBoTwEMEUlVc7Fl2s0kXwN/vfACvL6oR
	AjsvYHM/o8yPYrtB8/2NeR8fIjeGiWD5dvHP0NwFYYvNynRLh7WKOQSFi2X2hI8wkVy2cCQsYgv
	We58z7eehUVWkYKi2qsGWff8zUIXOCnXsYi9vy5ZBZbGrqG9ThFAzn7oJJDRyB+nkT/NL74o5pB
	Vu5a2AJ7vKd006pcBVW8oZBwlCU6Fb/Za/h8A0Pav6wGb7fZ7jB4ngYLWrVXeyeMA60xOpavg8N
	x7DxGoR8aGNKus+aASOAgWZlmgMDApu/PwcicT7V+DwJAv/gpgmBUYu8pn/pjuXlUvVh1MnG2o8
	jwQXBkv6KBTDWRQPWpB+NmnnErwtbeT5Kx9V2/aaSLZJ8Aaz/Cipn+ooYgn398QfVYZ2IvFRjuY
	IzjaDxkXaQvzLWojJzYMeTi2rmMm9QBCczpn3Rizk5HhuXohthqH5EOW7C8A3mkHDYYyINHYWVI
	H5xl4HNwSfdIpXlS1x1l6BeZ3Optf/t7btqBQ6DtxIWntbOyVCfNe7r2
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr386146655e9.21.1798570978890;
        Tue, 29 Dec 2026 11:02:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:58 -0800 (PST)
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
Subject: [PATCH rtw-next v7 08/10] wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
Date: Tue, 29 Dec 2026 20:02:48 +0100
Message-ID: <20261229190250.3651374-9-mehmet.fide@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

With the hold time rtl8xxxu sets in REG_TBTT_PROHIBIT, an 8188e AP
misses 2 to 5 % of its beacons. Use the value of the vendor driver,
0xff in the second byte and bit 0 of the third byte set, which brings
the misses to 0 to 3 %.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v7: rtl8xxxu_write8_set() and rtl8xxxu_write8_clear() (Ping-Ke); the
    Tested-by tags of v6 are not carried, as the code changed
    
    v6: if/else with the existing TBTT hold code (Ping-Ke)
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 1cde44ece1a2..56acbf03e03f 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -1154,10 +1154,13 @@ static void rtl8xxxu_start_tx_beacon(struct rtl8xxxu_priv *priv)
 	val8 |= EN_BCNQ_DL >> 16;
 	rtl8xxxu_write8(priv, REG_FWHW_TXQ_CTRL + 2, val8);
 
-	rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
-	val8 = rtl8xxxu_read8(priv, REG_TBTT_PROHIBIT + 2);
-	val8 &= 0xF0;
-	rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 2, val8);
+	if (priv->rtl_chip == RTL8188E) {
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0xff);
+		rtl8xxxu_write8_set(priv, REG_TBTT_PROHIBIT + 2, BIT(0));
+	} else {
+		rtl8xxxu_write8(priv, REG_TBTT_PROHIBIT + 1, 0x80);
+		rtl8xxxu_write8_clear(priv, REG_TBTT_PROHIBIT + 2, 0x0f);
+	}
 }
 
 
-- 
2.56.0

