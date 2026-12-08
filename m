Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716304;
	b=tnZQ0vNbrmDlMeyWuB0PpjuZAL1E5BXkO0iMLjwg0+c7xgrVaYCop+7F3O84Vn329o9X
	 7D+U/JGTK/pKrnyp5DoHkVOb9nD10KZu4UfTIa3LVOJe1KlLcAb6RFbaCk1WYQIlZutF0
	 aVvgtra7dcff3YPqsccM2a4n2zMRaTH/ARDA9W+N1oJNbgjNHq1vdkVQ8xh08Rsyj1IhT
	 gg3XMelpDhxaE2B/RE/u9fxnFUuuAMJct1KmWGvvdVSjQsHFKW05TBISjLLgEzuGTa0ii
	 V18do1wc2kYSBkam4Jr1YaCBbaxPGjJIIgqHuu8ki3xQB2Wk8fP2N3AgpSWPcHk9v+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716304;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S75vTm+vl/GI4pIg1pfzq5IWRWiMW+iMHhlg0uIEc3A=;
	b=ORb+iAfrcp/Jl5ocfx/aHrxrTlL77u30OYGn4V3+tt6piycSvw2gkd6A5VbWm5xfquB8
	 A0tUTay7fMP/H1NHinxqmPocfY5mAMIg6/nLkTMK8C5L3ZN+zefoqxrLbqqoO9fqAwsoU
	 Ged2ZF2aJHu6N3Y9TPrunUN+qQEjFJdUTR7kv/MJIXQxnolg26BIiuSdoz0qB5meYiXN6
	 hjXFaaqhf5f8DV2yZuIJ2v5A1EPOtP3QkaNz1A1bloNKKzD9OOhTtUA28fgGupqDgP/ct
	 3+KUvP1+WF4CLS6TsY7zPiP+iwbysuQQ088RKrpl0fvZ7z3NIuFJkKz2vdigOJE8ogw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB1JK+Em;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABDA606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 07:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB1JK+Em
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796716303;
	b=tf6nW4MMP4AFsl2CsYewKbmlYK+3ujjT9yrJJ86SptmFv54x1BOrNuWmiUHkRguNAG9X
	 pylkwFYX/tuuOMhOwH5W6tLdSm2u0d0XK34W3iaIiZFyvjQQTjpfSWvNZ+uzd9ZI6YBF4
	 VGlBY4bpV/2CmJ+vw/no5Ln8isGyjy51KYZ2/r/WYBDR6GF3zlxhnTu8SOVHKO9VfVzU7
	 gqqtj/j648pFavIcVM/woSQWXL8jnGJioD8nrbCMkVfjnmnB72QeFrAhBe++xDTr429Sk
	 xL8sko3dIFU3qiV7y40YyoJ9bgRLwTyww3UZ/rF1x7zdcgQXc1IkBVGMe18oJN6qlWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796716303;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S75vTm+vl/GI4pIg1pfzq5IWRWiMW+iMHhlg0uIEc3A=;
	b=HfXRlhkUnLJLk2XHHwO5mqC9zR+BDZGPqrVZ+WMVRQkbTY3yNemYEgnfv+2awCPGpS2f
	 mJmNNSFbjAWJJRdqpTg2DKCSsTDRlhhWzpvEs7XCIuNCOxpaE5PAvx7J7YFfnmCAdOafe
	 oKg2n8mWBBYom5rgqCXJf4udOo86/dO2yI+E7IzjcEZEWfU0BhJqUgQBP5UubIMfvqsy2
	 MgpiNjwAygnGq9pXPUzywrlQWCiV9PyYYhtcqQecAQcgc3utZfdF6iiOOzAnmXPVM0cbO
	 9mwxpnbj+RNoB1gbTSWGGCUCt4AKWJuoqY3CZv9Ad4JInX6UQmsd7BSdH890wgKJkEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50B1F1F00936;
	Tue,  8 Dec 2026 07:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716303;
	bh=S75vTm+vl/GI4pIg1pfzq5IWRWiMW+iMHhlg0uIEc3A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZB1JK+EmLMFDCROnoRABxlZRS9qng+yH5ll9SERkdlHH2P9PrwFZgTCwx2SSQ05Wt
	 Gdi7MNA/9qOmTQsucBxTzM94z+JPu+re/rCuChy4IkbyWtnYvmrQ1Rc5/zdocUFYzn
	 pqbUVUitTRT4khYGPp/Nz9ZurLcD8EVwhc2Dyk2klOWxGQlTmqyCIiCNqW0n1oHUHM
	 gbwpFBhlN4HVsWz7SaN0Pfk2Tw4k+JYDwFxuLRJ1hDvT63d+L7MTJKQQmR81PzbMeo
	 Ka9j186oLGXzKITqc1/eSXsnTZeSqjEHKmvSzLmip2ageFJvSw2cmAwFx+ZdZSHsWV
	 n7pdmfk4onXYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5B23501B3;
	Tue,  8 Dec 2026 07:51:42 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:51:42 +0800
Subject: [PATCH rtw-next] wifi: rtw88: sdio: reject RX requests larger than
 the RX FIFO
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
Message-Id: <20261208-rtw88-sdio-rx-len-v1-1-dcaca0b3067a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAA23F2sC/22MwQ6CMBBEf4Xs2U2gBUF/xXhoyyprTDG7VZsQ/
 t2iV48z8+YtoCRMCsdqAaEXK8+xhGZXQZhcvBLyWDKY2uwbU/co6T0MqCPPKBnvFNHbPriutZ0
 9tFB+D6EL56/zBAXHSDnB+bfo098opE25sd4poRcXw7RVf+QFgHX9ALRGUnWoAAAA
X-Change-ID: 20261207-rtw88-sdio-rx-len-b37ca5435394
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796716301; l=1962;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=v3uAAXe68Jctjc8LT1JeMZgNcaA+Bj26UURtQ+3DYaE=;
 b=CdxLS8LLl3TZzItGhGulS0zgwyRSdmnpcVGHQQ3WIEPGsdjSY7Dbidf+KAgp5wgnIw3y5HJ05
 q4Sv+cmFWL1DcyAS4rffcz2Xb9thZMyKb9ImkmWATjf3UkIpjkYS0aL
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

A failed 32-bit read of REG_SDIO_RX0_REQ_LEN returns 0xffffffff. This
length wraps to 0 when aligned. The RX path then parses stale bytes of
an empty skb as RX descriptors and can read up to about 11 KB past it.

On a card without multi-block support, a reported length such as
0xffffffc0 wraps in the skb allocation instead. The read from the card
then writes past the small skb.

Reject a request larger than the RX FIFO. A valid request should fit
in the FIFO.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 65371a3f14e7 ("wifi: rtw88: sdio: Add HCI implementation for SDIO based chipsets")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
This adds one check per RX request, not per packet. Would that be fine
here?

I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41b172..a25780f7a510 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1416,6 +1416,13 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 	u8 *rx_desc;
 	int ret;
 
+	if (unlikely(rx_len > chip->rxff_size)) {
+		rtw_dbg(rtwdev, RTW_DBG_SDIO,
+			"oversized RX request: %u, RX FIFO size %u\n",
+			rx_len, chip->rxff_size);
+		return -EINVAL;
+	}
+
 	bufsz = sdio_align_size(rtwsdio->sdio_func, rx_len);
 
 	skb = dev_alloc_skb(bufsz);

---
base-commit: 38484734f73b27cf991170262ca447c6feed27fd
change-id: 20261207-rtw88-sdio-rx-len-b37ca5435394

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


