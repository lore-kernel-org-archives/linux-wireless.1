Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682921;
	b=gegDCuPG/6eX+N1q3Uu+VWP+s3TAGnxSfDadhMvrKcQHulAYh3NP5iCXk03zSjGJNdpU
	 smX/MQGFC3zcd/7SVIASzAc/40hrbotfuZdvxdPU/p5AvD9jT5tKE1JybnQZW8BWbwee4
	 KfF0ISDKu9bPKPjoHsqQ5AIj68ipErAJtZUzO3/4s34VAxSKrCP41QbKX/K8nRy4TUU/D
	 1Uz0XVd3d16vDqNLw5toy5pIuYcINwIhvXdsGuDzcL6WG0RXyyCbVFxtEjejZKa+l92F0
	 5EpgcISMQ4hMRhsR9gaQG2s0PPfA+rrcC06tUZq3T0jXNwNBmIdNpgxn2AuqpAoN4Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
	b=jRkcvrEysh3fjjuHmxjMgx/sEgzNbtm9VQV3V4n0/7qNDHu/1P+rTdQlBW4kclK4mSdT
	 99MHiOhq8gaeJeFOX9Q9KtMJCdyJhaihNOTOJbLy8TAdRVNdEaLJvbtR/t+LYmdRXeeL9
	 c1VshnDNif+XO4rkegmIbZwfwUToJbAW4Pev3DQxkyx+6gOOHkesIQuv0dw4A6s0YP5ug
	 0z7KmIfx9cTYPyHSbaVO76cdvEQbF8q49VK17Smhr4oFhFrgBbjfOa4MimVTik9PSiqCM
	 YAnNrMU2jJTpr375okiw+gw5iXKDQUZgFmpwORUpMqo/grKC/eqjMGvrC9r4M+23b/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B5C606A68E
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B5C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1043456f8f.3
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682919; x=1798287719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=KjIiPwvUgqdU2YhtXpl06uRwhAK6LGNoaxUCGQVVNs1943yuZg6odXaXty2H2y+ssG
         cWN8KxqDFLYbthKgaf4yJUrB8mkztxfUOU7E3uUXe15HnKzRmuNpCenhYvLkOT4iTeVP
         wK/RF+4BOds1ynKkpra8a0yO3AE85ZWat8gKMHVlMZ4arHoLmtvGFsoJpdS0bUA27KKZ
         zP+x4W8QmaVC/pcpV9nGcYBJdYa8f1PXglKdbEo4pSO0gLvzepuGiH1oop3SsuX2mkFv
         rcInW2FocjhKH9yQI/xiQg2sboOQHzM0NjP7uaWbrSojG+ZVTL/NIiHtyBw1kXdQmEj5
         TYSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682919; x=1798287719;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=hPb6Y7g2JaZTJs+8CsEMfR+14J8uUR5FT+f//RFfKjcLsp7F+tAQiryrdr8IsalzqW
         DUlrbB/StAK/lEbNhdm7e0wZ9V1BtSCEfeOzOQddcmkHYQrHcUQUUNKhD+fW7Ia42OHv
         46fMYF34CqEI3BkmyodPUyegVsCYNL4cLw9zh0wt56HZb/DQOsKtjmg939Cj0iTfXEeD
         9i8ShOVXFvgopAZgdRO7pEBbVF2c6c7VrM3NwQLtesT/H0bLYY+ww5gNjsSjp6UVEn8b
         puugXMwsM5t4MKd+Z3ka817LRrr1v0hZI7cadrBlXdJgFZQXrD2AsUiOtjiaWZrqH55U
         VLyw==
X-Gm-Message-State: AB4q+uHqFggBCKs1CuzErws09IPF9eRF1Ple7IjU3QUFovXd8tu3oEJM
	rxAv/3w8QylyNO7GZX/WiKcaJu7b0XeUgOql25BhI46mmZIo7kvm6l8=
X-Gm-Gg: AZFdTZd7MiereZEFzFlrc6Jn8nRZHrXw2OkVjFfwxBOXXUeT3/zaSUt2Hfmk5IVJRx0
	+TTtpOAw5iRY/KXqjyuQ3+t4syA3lsKcxMlrx+zhbnaA9TFUGNpH9E4a/Bn4glVxFT3+iuq6qpY
	AV/5vYh8wXQzoP9c3EQOPZ687kINltAv/6UiPI9mxXl1Ehg8Gme4swigFdDwulinS7m0cv/ehT5
	eAJ+imiWXQCcPe+A4rwvj08QZF8YaWbVeKnST6Zbg25pMp/w+JtlGJ7NnYPzzcdOcWB1Ejuoeyf
	QXskLSIVOWbW2aJSoh3puYVRXNQY9890nJivhqipgiJwcMqpJAbaHje1Cqb9eg/oUX8AFkk0mrP
	olb2rr8YCs6lGPvMYPxccEnD7EhFz7GtgNMWL+JxEE+RaUiP4SjTYj0xNdX9koQX09rqeer+QQZ
	Fkh8aCbWxUCc0ZwNwHeXt69QyJ+vNwtHi1M5c0utuoYLmn30rKaLtXdmT06dzNhZpyFHnswxpZJ
	bPtQi8JhZm2Dc57IEfswScXIpjFs8mwPHuiwrMAq/qpkJetjbohWWqe6IMwiNh4H4CUNTNbg9fB
	orZISEpYQ4IqAn3KKMgTmHgZpGYgOExzr5/vpZRebugcm0f+KxQsPByRVcVQFYx33NZjRm4TDAE
	aJTB5g7PA/EeQsAPrmeFKVTdRIEnv236yZGD4LGrwxjupD+1O/HKiZHvac135R5xMHA==
X-Received: by 2002:a05:600c:3e8c:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bdb24eda83mr24313515e9.2.1797682919252;
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 4/7] wifi: ath9k: name the register multi-read limit
Date: Sat, 19 Dec 2026 14:21:42 +0200
Message-ID: <20261219122145.2089392-5-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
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

ath9k_multi_regread() converts the addresses and the results through
fixed 8-entry arrays and does not check the count it is given.

Define ATH9K_MULTI_READ_MAX, size the arrays with it and use it in
ath9k_hw_usb_gen_fill_eeprom(). A larger count warns once and fails
the read instead of writing past the arrays.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/eeprom.c       | 6 +++---
 drivers/net/wireless/ath/ath9k/htc_drv_init.c | 7 +++++--
 drivers/net/wireless/ath/ath9k/hw.h           | 2 ++
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/eeprom.c b/drivers/net/wireless/ath/ath9k/eeprom.c
index 6bf86d017c13..35c34605a5e8 100644
--- a/drivers/net/wireless/ath/ath9k/eeprom.c
+++ b/drivers/net/wireless/ath/ath9k/eeprom.c
@@ -80,14 +80,14 @@ bool ath9k_hw_usb_gen_fill_eeprom(struct ath_hw *ah, u16 *eep_data,
 				  int eep_start_loc, int size)
 {
 	int i = 0, j, addr;
-	u32 addrdata[8];
-	u32 data[8];
+	u32 addrdata[ATH9K_MULTI_READ_MAX];
+	u32 data[ATH9K_MULTI_READ_MAX];
 
 	for (addr = 0; addr < size; addr++) {
 		addrdata[i] = AR5416_EEPROM_OFFSET +
 			((addr + eep_start_loc) << AR5416_EEPROM_S);
 		i++;
-		if (i == 8) {
+		if (i == ATH9K_MULTI_READ_MAX) {
 			if (REG_READ_MULTI(ah, addrdata, data, i))
 				return false;
 
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_init.c b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
index 500cdc91ad0e..71458fb56380 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_init.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
@@ -258,10 +258,13 @@ static int ath9k_multi_regread(void *hw_priv, u32 *addr,
 	struct ath_hw *ah = hw_priv;
 	struct ath_common *common = ath9k_hw_common(ah);
 	struct ath9k_htc_priv *priv = common->priv;
-	__be32 tmpaddr[8];
-	__be32 tmpval[8];
+	__be32 tmpaddr[ATH9K_MULTI_READ_MAX];
+	__be32 tmpval[ATH9K_MULTI_READ_MAX];
 	int i, ret;
 
+	if (WARN_ON_ONCE(count > ATH9K_MULTI_READ_MAX))
+		return -EINVAL;
+
 	for (i = 0; i < count; i++) {
 		tmpaddr[i] = cpu_to_be32(addr[i]);
 	}
diff --git a/drivers/net/wireless/ath/ath9k/hw.h b/drivers/net/wireless/ath/ath9k/hw.h
index 983146208f26..e70e66407fc4 100644
--- a/drivers/net/wireless/ath/ath9k/hw.h
+++ b/drivers/net/wireless/ath/ath9k/hw.h
@@ -83,6 +83,8 @@
 #define REG_READ(_ah, _reg) \
 	(_ah)->reg_ops.read((_ah), (_reg))
 
+#define ATH9K_MULTI_READ_MAX	8
+
 #define REG_READ_MULTI(_ah, _addr, _val, _cnt)		\
 	(_ah)->reg_ops.multi_read((_ah), (_addr), (_val), (_cnt))
 
-- 
2.56.1

