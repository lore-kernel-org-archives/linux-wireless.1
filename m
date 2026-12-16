Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797388172;
	b=jw0wMe2qydEY+yvLloWY0rO1GD0kl+bL+MDY36w0EI2CSUTFE8AIEblgW0iGoOycpvEX
	 p7IJn8njFyN2rLuljK02qcZN58m7lL+69QXRwjRhQRhc6Tz/cOhtOw3IPRsm0CU/CuCUI
	 ANwTbnyYISK/iRiUatIbsB+t+Pe8g9SreHVW6zxlP/byb8ioUT0zKCrS6+qULo9o1DboR
	 SrxQ1Skd8QvkdPV3hCgn/e4ISDwnIUVj7K1BqXwuKP79gOSFLXgXNJ3d2DtHsmqDxCHCf
	 smkSOQ4nvaMsNp4YCG8muDpmaOkg4luD9XjxpSgVeUv1Fh5JQH47RqbWMEwMKn7s8Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fXtGBzOSUu8aV9O3gvNG0wKBVxJVJcb9+LbGuBVGGpk=;
	b=OW1NsRLPWR3V8dWlScONImuMOxzj6EG2IcJSqnL2KlQDVEx3Mk7GkNnUigvY29uea9Tn
	 UH13eTSBkfFcL3Jyo4kB30tVM2tSuy2IvJYgfTbf3iOCO2Lvb1hLpqgrCLjPsSQA3/JiB
	 8pKxbhfsUCxiMxQ44t95k/6k1VkOTaHFKDmF26GOcy71N0YRbCxf728kPz+CEURqspUp8
	 R+v6vv5r+8hL4CtgaCXrsT/ddK6t4XPqTDIJtnjwQC72CWlS+mnzYA2RZZ8ICckEZ4aJz
	 6L6egooNcN2t/ifFeunn3mSEcecZvPYmIsCnLMvRsSk5HiMvSv5PZ/oLCPcetfvrTAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="buDpe/gc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD16606A69D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buDpe/gc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797388171;
	b=ziSGEhQWk7oGhu/V01ljnVG4B8yKO1JqfUa9rQJwEe4zsfFgRCyG+Yhi7o3qzwdXnVWX
	 Ea+q9DcJ1hHPKj2pDKimHDFNCW+eMU+Sa1Bis6kuU8M7dw2dUJAbpHxksU9cahTMW+yLO
	 6lAmBJziL4dfQPh6SlGhaV50g1TTonafssoklWF8BYQa6gzkb1vMxKCuq4sfTPUYph0xN
	 560yoIHDwxTU7q/pzl00etXCZyDUjHsqcmHsmC5E+5oNQhdwoGtoLEhI58aqQYyBDfCno
	 tGe4grXGLtZ8yYRG5SwOEcHUU+gQkCYzV+5V+TvA5B2ulrTDb8bxJk+emuX4mau58Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797388171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fXtGBzOSUu8aV9O3gvNG0wKBVxJVJcb9+LbGuBVGGpk=;
	b=0YCo81rvhGWiThNbUbNvcbu++GA/BZV9FdkRtmN3vMAGhpjkvzW9c6jEJqnGfuESz+hu
	 MdQbl6GyX9aXIEraOszeXLO8Scbv404IYtc1vYyh2wvZn68B14wFr3YdJ/Ig4/kVgWFr8
	 pKWP6bftn1Nhs6eYS7JNgn+L6jTYva6WNReEwXChGEeMI7rAiEUjWShFQn8vl08cW6NXO
	 iJNPT0blDKTimk7aslqNS8nRBHzQ3GEkVloapRAu9XXCCAAnhEOcdFRob6oVxzeJM2Gdv
	 qruiq7MBmBs0zbhkzbXe7xStmt+CCdHRnn1ydNV339BhKsqh0p6Pz9He/Vb4lRX5tkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E5B61F00936;
	Wed, 16 Dec 2026 02:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388171;
	bh=fXtGBzOSUu8aV9O3gvNG0wKBVxJVJcb9+LbGuBVGGpk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=buDpe/gc0kiZmplIYlwFAquB/JEkLT65MJFtNmbvyoDYoZpgcchaNHGzhnDVtEmeU
	 XTrfdoi/uVftyUwWXSPHTIl+m0qqh30rgQ1REXXzFNhytZOphF2z8BfxTvZPqdXX3z
	 s8/QlU3SWJiRwEllqqWzkhHfhEoVDiqjU0lemzFAPbOcawjBWNSRCzv5Z266SN0deF
	 TlN8unOMYc9UtVbmDSypTx2LeSiVois7PqvSvvwZmiHLNPdB9RGvugBm/4JbkvSOj0
	 NO6V1DJowL9Z7UCJhQojbawIiaZaRTemSXhj5RIJYk+6d4bYIwSJM01ksdXJAkGCzq
	 ax9cgIXzFVfuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E60E05443F;
	Wed, 16 Dec 2026 02:29:30 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 10:29:31 +0800
Subject: [PATCH rtw-next] wifi: rtl8xxxu: validate RX packet size in
 rtl8xxxu_parse_rxdesc16()
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rtl8xxxu-rxdesc16-size-v1-1-94bad6768047@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIr3IWsC/3WNSw7CMBBDr1LNmpGaACniKqiLfAYahAKaSSGi6
 t1JYM3S9rO9gBBHEjh2CzA9o8R7qkJtOvCTTRfCGKoG3WujtDLI+XYopczIJZD46kh8Ew6BtmY
 3kNnbHmr5wXSO5Tt8As4vTFQyjL9EZncln9tuY50VQsc2+alZfx4aBev6AQJLFhGyAAAA
X-Change-ID: 20261216-rtl8xxxu-rxdesc16-size-7de3647e65a0
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, 
 Jes Sorensen <Jes.Sorensen@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797388170; l=1561;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=OW6z3jeBTHYB+uNoUyg1gllETQs3G+4NqF5+1+KTuYU=;
 b=3wdrOrUHQZZCrPpM0QlNRRjhSGkEw7CyiGpMY5f1U+FXgJe28pivwjyJLcsiIiLGfbggiqQv1
 a0mXHHEaER2BhcRfDCTcytmavV3i/yodNqmv3AiipGhgjXeuAHRf0e6
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

rtl8xxxu_parse_rxdesc16() does not check that the USB transfer holds
each packet, or that the driver info holds the PHY status. A short
transfer or a bad descriptor then makes it read up to 28 bytes past the
data the device sent.

Drop such a packet.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
This adds one check per received frame. Would that be fine here?

I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d28119de..4a1d7a1a1ec1 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -6571,6 +6571,10 @@ int rtl8xxxu_parse_rxdesc16(struct rtl8xxxu_priv *priv, struct sk_buff *skb)
 		if (rx_desc->rpt_sel) {
 			skb_queue_tail(&priv->c2hcmd_queue, skb);
 			schedule_work(&priv->c2hcmd_work);
+		} else if (unlikely(skb->len < drvinfo_sz + desc_shift + pkt_len ||
+				    (rx_desc->phy_stats &&
+				     drvinfo_sz < sizeof(*phy_stats)))) {
+			kfree_skb(skb);
 		} else {
 			struct ieee80211_hdr *hdr;
 

---
base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
change-id: 20261216-rtl8xxxu-rxdesc16-size-7de3647e65a0

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


