Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072280;
	b=0rE7fdOcxluGVKVVM3uEt4OHzSQJqVtBVHXFqg+aPpetJgMKNCLGGp7XYv+BoP8AzAme
	 D3FG7Yxq+SacgPuLPPxgHDAl29CfhxKAX0fIY0w7toi3/Q6ZI1oqd4+3s5MiUs2D5LkMA
	 w0ZNF1C98ZZzL/P/BqsL2ZAqkAu+sems2Gp1Q1sKXuapUjmdZuUPk+sQFsNOH1mNmab4W
	 Z1HokNLvFQGUJas2/aeAgZ+nxdFB35LqXc6+xJRb9cwh2vSkXZOhjaggntF0bk7eOW5rT
	 5vMWRKVbuyQfOhy3owKzxzhy+QWgasx6Adx0EVN5DeV5SN3xMIzR/IQJ0sFch/dy70w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
	b=niZnOUOf3iH2NmKCabqMh1cCBhDb91OEKXxFhpA3jqcOMTVyWVZAARx1c1KaiP6opd8d
	 gBP0KdYaSibcAXhuwHiy/mVmSU7fC9h2b3i1/K9Bbeboiehdb9GAbkFn17B5rgegD4391
	 G9r8TWIVjVYswRuqYxz6MiRg9l7wQ3jSzS9jrK1U/hhbeL9CUrYRxFtDRGeIalu9jRmrw
	 nkmOr6neY83+bQxNYqrmbWO205hVDY6V8p2GKx/jZVmnZ1XN19UaLxTckvmBUwR4Zgu/X
	 XNGPz9eN64FB2r44LUNATfNTgNaQkB5SozgxwR0ZX6yIg1fUgY6bdFc5czajieoRLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJk3i+7k;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4730E606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 20:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4730E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJk3i+7k
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so15471587eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 12:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072278; x=1796677078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
        b=jJk3i+7kqEbQJc/w3FFkjdRuRBsErFNC5rWFXW+TqC0AZ6Om1XecyCQe+7Mh+hxid1
         5bYZ2HtFm+Huo9OTEJursloLAYFEeHhvsp7VhhGjt7zvvbg6PadcVYflO75HuyEa0886
         U8Ge4WjCzX7JyDt/ATYeBUBRkkEJRkL0H6TkVdbspgqnvFFTjl1yVCGTL/JL0j5YpmMY
         6g9DYTyn1omfoXCOjC5QG1EeH+kaZD8yqrA5Kh312VVD03RRd7fgeoZ2/0Wv/cbnm5g+
         6a5EXFWyexYRzyhz8ZOG/rg20fcyQH/FkZhW0ELs/neN2Wg2nnzxBWFB9V7qObHftnLp
         bC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072278; x=1796677078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
        b=nlkSrATu59Jf90gJVRKi8t8env0p35MF9ZS4cQd7wYdLbTioOwdS8+w5/aszB1EOeO
         UGj8VLsDd9YNW8I+mWoPdT0wkwvq3ehfDX/vjrb+5GERnn/MLmkxF6JTYxpn2e3KeDdR
         jAr3dO5oZqVbashKSr3+E1kQKs9+vWNpFqwDpOPQEeS0Y91sMn5sUsv1NWGlqECtjuMb
         reRzpnJ9/R5pBvcVOpQSGLvalzGP1+AY8Tp6kMy5cczkrg7ygelhmu/fFSL+Nkr5gvdF
         sFmRWaQiZC0uWtwixZ7BBYdObfDg7MWY+2mN4teU2RTlGJ4lYdpVPOaIIxLk6jhYYhG5
         CwXQ==
X-Forwarded-Encrypted: i=1; AL+hErFmUPTdb36Ssi+lwkW6mU49JdoUbbAMgLUrL6ONBHjaHeuVvEUDfJHEZkPWgcI5QzQB9568f4SrUk3DGJ0W1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/A1arYQb1rf45WuHU67014b9MJzrWoPDY+uBdoCR/fZqMP9SlM
	Z4fQuUoF/kMPAN+/Wsokl/vgzE+ukokJJ3gdaGR8BgHZhGR4njIRgEpW
X-Gm-Gg: AZFdTZdJuWeU+IV1LMf73r8D0yYTB63fEm1lrAq+wX9vRCsMKH2/Fd2Gf71kHoBB1EB
	EIB9oj6QRdgx+BVWqdfXZZz3YeLy/wtygCL6w1ZGQRQ/PLAOCLxq/JBC0HGBwWK4e5WGmXY6Vrl
	A/PxMbh3r92x+DpvyprV1I/NEdKzs83Kc3BgRuo4Uk1iWsV+teGL3HMZ5j6L3jkHeWqOnsFBifm
	UCuZlaTSczfj56HfiSB+rBAVQxs5nxwvG81OGr1t2m0ebvWzvs5Y/O8K2s727sUJGPi9xub3Wsc
	61lIOOTnuao6ypZGTufO9dLyaBm7xfr96NvL3nNzP95BNOyYmjRLJOzszi6SyBHRymDRNV3HrzU
	9WQlxLsVLV8uPa0z+I3TV5GwGVSA+cahNAvtLz8R5c5SqEz2a5acI34E6vbDUBJgRZZtAeafmvY
	iMlwsScbfMxMN8MHaEzNUJ4gStHzisfW1R44GJbQt1iMB3/Y8A5vUwOPkFtxfGjqhZq3NdZD2qN
	LsE1mOQmITfcjpNQZZ5M3q7rQ5PlRlFEWm4RNqf+HjCTCg2CZNELS6oC6KoM/mwYxPmiHudrDrq
	FkAlBq17agWVOYBejITxiMMcIwf9ugYrSvdcnOLQRWD2b06m
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr31737270eec.37.1796072278158;
        Mon, 30 Nov 2026 12:57:58 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128491893eec.11.2026.11.30.12.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 12:57:57 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: pkshih@realtek.com,
	rtl8821cerfe2@gmail.com
Cc: security@kernel.org,
	kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] wifi: rtlwifi: fix P2P NoA bounds check using truncated length
Date: Tue,  1 Dec 2026 02:27:50 +0530
Message-ID: <20261130205750.64080-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d2a222a066a1419a89d1c8b2c119066a@realtek.com>
References: <d2a222a066a1419a89d1c8b2c119066a@realtek.com>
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

Both rtl_p2p_noa_ie() and rtl_p2p_action_ie() parse P2P sub-elements
whose length field is 16 bits (little-endian at bytes 1-2 of each
sub-element header). The code reads the full 16-bit value into noa_len:

    noa_len = le16_to_cpu(*((__le16 *)&ie[1]));

but the bounds check only uses the low byte:

    if (ie + 3 + ie[1] > end)

When the high byte (ie[2]) is non-zero, the bounds check passes with a
smaller value than the actual length, allowing the inner NOA descriptor
loop to read up to 26 bytes past the validated region. Use noa_len in the
bounds check to match the actual length used for parsing.

Additionally, the while loop condition 'ie + 1 < end' only guarantees
ie[0] and ie[1] are readable, but the le16_to_cpu read accesses both
ie[1] and ie[2]. Change the condition to 'ie + 2 < end' to ensure the
full 3-byte sub-element header (attribute ID + 16-bit length) is
accessible before reading.

Cc: stable@vger.kernel.org
Fixes: 8c55dedb795b ("rtlwifi: Fix potential overflow on P2P code")
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
Changes in v2:
  - Use 'ie + 2 < end' instead of 'ie + 3 <= end' for the while loop
    condition to match the existing coding style (Ping-Ke Shih)

 drivers/net/wireless/realtek/rtlwifi/ps.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/ps.c b/drivers/net/wireless/realtek/rtlwifi/ps.c
index 6241e4fed4f64..807d88fc5c6bc 100644
--- a/drivers/net/wireless/realtek/rtlwifi/ps.c
+++ b/drivers/net/wireless/realtek/rtlwifi/ps.c
@@ -720,9 +720,9 @@ static void rtl_p2p_noa_ie(struct ieee80211_hw *hw, void *data,
 		return;
 	find_p2p_ie = true;
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*((__le16 *)&ie[1]));
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
@@ -815,9 +815,9 @@ static void rtl_p2p_action_ie(struct ieee80211_hw *hw, void *data,

 	rtl_dbg(rtlpriv, COMP_FW, DBG_LOUD, "action frame find P2P IE.\n");
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*(__le16 *)&ie[1]);
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
--
2.43.0
