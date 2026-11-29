Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795941882;
	b=lb4mobPVEt+tYkHq9zqkYByReP9jS9utW7LowKCXAl9bw/hQ3Ku6Us4eEwMO6bJwiTLC
	 9TGZ2M3FPNPk0CpNLRaWepY5utAlg0anDizivgY4i+CeIM3QlfK9quSAe0dvPkeAOnWI5
	 I9H/AWy3yDRVq8oKnGrMK0/RBwTRCymd1tbBNXk47MbFA9VRlqsilkU1uK3/nxkoDvGgG
	 6moyyfBUFZAJEgYmJl2axo7ltcAslQBwSoSQo1oDkyVyDecTs0PnwsreiNQgxxdTjpdjB
	 3g0gbfDg+NgB70mN5izun9YnrQfJ1o49BeGppFeAM4X6jU1tKiZ90hpyyWxhx5KPqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795941882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fR78B3gARZnJX93mCkaUpxZonRB099tap1v8BRTH0us=;
	b=ffSR07NbXP2Sq9ulMwqWTp0X9BRme4UDYgXM1PGV+aF9eJhHYq8BcAwh4MAlkSf4zWZ8
	 adDkqqsPbFSfOq91DkUCAI2VEruyq6MhoUZq/ExeBabkpPqjW+7X1ei3x+wcIRkvxJ5wC
	 PUPrUkFdssP+TR5rK0Lc4u8ocq5U11e9Ez4+LoQTE/y3CTo1M9cowV0W+xvgogXN/+6WL
	 GdrY9r1wFrKrRccovW6ixVV+OvWRnn+gqSTMlkuHcWni0LuMChNAQq2RfVJ6MyeXRjKFL
	 msbD7HHOqBGd+tHmfbsTHbu6fePD6e1wfTM/AyuqW2V5/QAP6qwQwnZs+nI8jXhcyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV2953gk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7855B606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 08:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7855B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV2953gk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6346278f8f.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 00:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941881; x=1796546681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fR78B3gARZnJX93mCkaUpxZonRB099tap1v8BRTH0us=;
        b=EV2953gkAv+D6YKFNMCGMCpIjR688aFiuyvMV3G94mdx+RdizwNEPo03tKEPL5uhHv
         636UlstURfI5kpHd7KY0K+154EKV1HgBoxfPXJGDD8d4JWjhjf4mHd9ZRDYFpMm6YCaM
         IzVGZDQN+AS8H6+HsH3w84f8rAzzuLTIW6AXlSK2prsMUF6ShXYqeWXAc1Nv1lxg8zSu
         KU8nIvemalEqRuGZBnPIez2r2WU/u6g41JSLZ21AFS3xNbVVFZmlZAtHc3sxnid/4MA8
         bmr6ytTsEbW6n6/rqr1phc4S/ljdr2ggoN1X87Zy9VewAKT74yu1IjXq7g69Lh82lTYL
         yBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941881; x=1796546681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fR78B3gARZnJX93mCkaUpxZonRB099tap1v8BRTH0us=;
        b=O6q2Ni5tXY6EH1/ZJ4KpSGh53Zap6kYhGkmxnlY81l1vK70/tLyOVqZuzv98XzWShJ
         9z2uutcu3qLWupIqFHU2i+SY8vrv9tSUd5FKJuPK76vQclb8O3UiFFZBnkl8x9/R0U0o
         RmbfXAKdpLU8JgtJBzAQ8XoS8FXt4lihzwrcDoMaR6CT9CgxjzunDfBUFndeTx7WWbEr
         MKUoRq0FbgueTf/ck7tnEefRJji1gUeAerZt8xr7FfIAVQwGuWhbs9Aw9cVXGhIpxI/0
         UqY0D7O1VHKv1KSZ1gzPppSHwfP4BpFHYzLFnCb/7R9DKudwuklgDxUJ6gcgShhlUnPs
         qrhg==
X-Gm-Message-State: APuU4Z/4slrOMKp3MG9jnCP2oj2ljr74tJT8JOM02JuAJOfKDyJam/fv
	RNSgs9KbllzPK4BGLXRBokgLAXIV0EtahhnKD1wWtynIrQxQM2Wu7dGj6Ik1Imcb
X-Gm-Gg: AZFdTZcfRCoP3gin2I4LNzAJsQTFpUB6T47HNk78WF6tGOTioPuRDP7w8fY4DeETCGi
	qn8jc44rct0aIUp3dEmTEScBH1aLD3/eN2E/4DlIvacz1+pCJxIPiRhOBJJxGJbO2KwstIFn+Or
	+ebVweo7NSbuqvMKlBZLe+pKnk0cWeJMYKoTVKXpfcORqGqstFnycwuKdXV1QjlnqhPAwyvxIwJ
	eHC7mdgkI2ACkgupv3tqVZ5+FI/2/NbiK5gHSsnh2j8mKtpEIANFu5ZGSYqAN+4WvKn1e3bmTS8
	hJIUQ6gEo/rBs2zuHmrZdaTFoucbmpcs+H99F2AX9d/yNPgb/8GJSfC9JwkcoQqXzx8RvKbcUGu
	CkDShFvkI8mr1lntmsZgpAoXuye0WjgvsGz0oTcrw3kgUczaiFcxgVymR3CqVEntVnl9W1k42w0
	ct6ii3iQl3eTQ7j+wOrhK1wRpKILfErjB7hMxZqiNZGFXFdC8sGfynMamPEYBVqE7Wghtw0TK4b
	ZvNOHbEcIuJpTuShiUtQUNw6UzmCVCtTpVNf31boIavA69ryHnk7v+gANva7R+GpfkMQfnVO1Z5
	S/lxWRSACNlPGZLlPkw+enKg2pDgYEelLUdTfx/Gj9S2/LD6MKaNzHXOjsBi1YnwcqJPE7xErTu
	uAlhiVcCYJ1VvpisiaCLs8ZLyjj1/WRH8MzWvTk8vFy/whsxVW5B+BfLs1O/b0UmMHB/egFCDoc
	XeUmymZ1iQ8I85wiVrDj3pR8WuVy6eugawjSwWMwGFw/rsjL6Toy59qK7Zjd7fq4NZsQSMxv6Zs
	w==
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr54420083f8f.46.1795941880626;
        Sun, 29 Nov 2026 00:44:40 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm58240596f8f.48.2026.11.29.00.44.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:44:39 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band
Date: Sun, 29 Nov 2026 09:44:38 +0100
Message-ID: <20261129084438.57812-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When ACPI disallows 6 GHz, rtw89_regd_setup_6ghz() frees the band and
its iftype data with kfree(), even though both are devm-allocated.
Devres then frees them again during device teardown.

Only clear the wiphy band pointer and leave the allocations to devres.

Fixes: 145df52a8671 ("wifi: rtw89: Convert rtw89_core_set_supported_band to use devm_*")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Compile-tested only. The path needs ACPI that disallows 6 GHz, and rtw89
skips that ACPI check on USB, so my RTL8922AU cannot reach it.

 drivers/net/wireless/realtek/rtw89/regd.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/regd.c b/drivers/net/wireless/realtek/rtw89/regd.c
index 017e6a2b4b0..e8a383c6680 100644
--- a/drivers/net/wireless/realtek/rtw89/regd.c
+++ b/drivers/net/wireless/realtek/rtw89/regd.c
@@ -590,7 +590,6 @@ static void rtw89_regd_setup_6ghz(struct rtw89_dev *rtwdev, struct wiphy *wiphy)
 	bool chip_support_6ghz = test_bit(NL80211_BAND_6GHZ, rtwdev->supported_bands);
 	bool skip_acpi_dsm = rtwdev->hci.type == RTW89_HCI_TYPE_USB;
 	bool regd_allow_6ghz = chip_support_6ghz;
-	struct ieee80211_supported_band *sband;
 	struct rtw89_acpi_dsm_result res = {};
 	int ret;
 	u8 val;
@@ -635,13 +634,7 @@ static void rtw89_regd_setup_6ghz(struct rtw89_dev *rtwdev, struct wiphy *wiphy)
 		return;
 	}
 
-	sband = wiphy->bands[NL80211_BAND_6GHZ];
-	if (!sband)
-		return;
-
 	wiphy->bands[NL80211_BAND_6GHZ] = NULL;
-	kfree((__force void *)sband->iftype_data);
-	kfree(sband);
 }
 
 #define RTW89_DEF_REGD_STR(regd) \
-- 
2.54.0 (Apple Git-157)

