Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025133;
	b=a7U5jG+vSGuoYJSDu07uNk2584NhFBwjJaWhG5JEduasSsycGA+eVAAFXVWc7uQKgT6G
	 x7zCuiTORQ2LtFzTxwW8AoC0I0u9e9loTZ9vm1x3yk/O3kHObTtfeIeP9lVjkhdSL2w7f
	 MZglqzzIDDU552ddCqvd5+tyXY01F4ULWD0kF+/pyisDYMqnEA5vdgEwscH/B5BMTEUUC
	 yIOGMhUMVVjeLT16HCUm4GMhunG0n8W+fOJsGjVghHpfbte4BBnTimtd8zwUtmG3tYyEt
	 Pblp53Fp9rMbaxj0g0R4BHXek5C1kVk8PBUzzeWhIc8ES6zg6BPyPooGPAbCEvqvgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
	b=GqLd7mww+JXXXN7EUaGKX7+/WC+ZwQWA4j1+vxM9z6zFVYZRxt3v7NPE/rU3q5ecz8yW
	 Wp4P/1Fzuvg5/4aj5vZPSBoWbulX6dd5QYCF3zvq8WP1buLCh2bXD83nM/MErLpmw8/KI
	 EFVswwc+PewoPG/+RifX3mK15/3wGcNP6oSHnCh57gJFy4f70rzc46FrXV/9SM4C6/Fhg
	 cig4Qk5LqnC5Cenf90/iMiJfc2KTD+tN44AP8eJwmBAtllN9oFhW+uyQlZRT27e5yQ4Oc
	 wc+paGSPtClXxRlOzMx4RztkkvamB8YjgJgxYj+ITS8Fw9FDNlcjLQRvvsH4pqD2bdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6w9hNi2;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2825606A333
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2825606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6w9hNi2
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5603e0fe3bcso17583031cf.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025132; x=1798629932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
        b=G6w9hNi2SfHR4+qd4J1FKgbTRBaZtUItvA6p2tN6q3sKpt2sBKksovmKVWx1p+Oj3v
         O4AtiwNvvqAr6IKbVR1z34zd/Dl5YOMYpeJ1eXh1IBw42NmMoRzRWz3DXh3t+B8PX6VI
         mbn0mvpmi4Pgh2FbJyhCumP8mpjVQuRDEC1gMJLL8mByHWizjDnICoGj9oKC86CITWqn
         kjPCIxnv0GDx03Ech2dNJVmvy4NN1Ocwy4qR5NUfo+twWhNxdGo3inDZ7Ob+hhIVZP9V
         NgoRv+1nCL7doau4JhSAYRtph6cFJQvDyegj3UXM0tqFZwujIS2iRAs6cTJedAu8NJq7
         mz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025132; x=1798629932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
        b=gw03dLkAX1GKj6YeT1QtaEeEedMnfIYTA4nUNR6k/1WQ9kIya+CWruYfCN2fji+bMp
         EmU1LLyFyTo6OvEjmBAHuHooWlaZdxWKoubT2T4NMOkvKhgEkZrOO01QGrOx2FDa7yRL
         sV4GAqhi23IXK9hY432DLbI5G75juERe5jdVhvh7fut65nbE6lX5cIMm/JpbXBPDYjUv
         amfB/q7GUoggFNb2vQaMLXQopey0PGa12vTtu4h+gDFlUc8vPbvNaF+FEclrcJsmAoXv
         nF82kk9GsTlYdZkIsTsYvHzNEuCepZEFrCIBI8doot06up4lcY9Tpf49QNdX0Oxfzyme
         CLRg==
X-Gm-Message-State: AB4q+uHRg13jQW68sJij+6boM+OhTjRigYCCrKbYZHZMwyZTuHUEMhvF
	8fMCJhKyhHLhg7bcCxE8GOimXNm184JJR5CdUrRyxT6uCIRn+w9szLXs
X-Gm-Gg: AZFdTZeq09SmSrTzYUmx5MNyeizgh+0YfyhTKHNXmIMUJ4O8eh01UYfwM+fg3HF2bZF
	AWKg5Mzy1uQg1GGSkl2JZ2ACzthgsepYcFG9mRQZAwl3X3l+YuJwDjjz1rqBL2XY2o+WBZKzokE
	zLgY75huDwWVIVH9G16VIVSN84Wc1hVK6ajcZKLyE2svIi9THpCbmPhcpV8l9f0xLrZXIKIps2E
	kJwizS3BUqBEfwSiHgvcE8gkJU9ZNg08YmM1wDTMCTmwo5jK18GWiB39z4sXPwfj7z0vxQefVJV
	AhjVod1RrqI+FIa2pNLWbiL7WabdNj9H8iGZySNZ/fmHOwGMAdWVOQqni55wxj2y+HfeRlU+K/7
	iL8fxtH4GWxRCb6cHUPnh0Z0KJmLuyv2IWv6MN25EFj6eqBYzWDQ9Zd874Lbz4bOwFAWnJGTJk/
	regUrSxPph1fSFtzh58IXoQrw4hI5JOb6mBFpH+kM34j4FQZ1jERXey3DPmdRIjcOC4EfMbdqUa
	dGUL7r/ZIdtNPHKXwtqofKVny5pd9n/UvUnPek3Pee74SDh+Kw3BmCfdycT11OXZmsSjILaBcaf
	/pHAFkCkIJg+NXtbkXB3f6ToGOwywhPpglm39JEMiOmLnSPynujLxVI=
X-Received: by 2002:a05:622a:1a9f:b0:560:71d3:da8f with SMTP id d75a77b69052e-5608f485cf6mr83636301cf.50.1798025131646;
        Wed, 23 Dec 2026 03:25:31 -0800 (PST)
Received: from AX370 ([2a01:e0a:966:e260:c02f:2645:a5c8:ab56])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113688401cf.24.2026.12.23.03.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:25:31 -0800 (PST)
From: Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
Subject: [PATCH rtw-next] wifi: rtw88: 88xxa: take the RX channel from IEs during scan
Date: Wed, 23 Dec 2026 12:24:56 +0100
Message-ID: <20261223112456.174315-1-guillaume.mucwicki@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Jaguar PHY status does not report the channel, so
rtw_rx_fill_rx_status() uses the current hw channel. On USB, RX is
processed from a work queue, so during a software scan a frame can be
processed after the channel has already changed. A 2.4 GHz AP is then
also reported on a 5 GHz channel, and connecting to it is slow or fails
with "ssid-not-found".

Set pkt_stat->channel_invalid during a scan, so that
rtw_update_rx_freq_for_invalid() takes the channel from the beacon or
probe response IEs. Don't set it outside of a scan, because the frequency
would then come from hal.current_channel, which is the center channel and
not the primary one. That is why it was removed from 8723b in
commit 1cca8775c2e5 ("wifi: rtw88: 8723b: don't set channel_invalid in
query_phy_status()").

Tested on RTL8812AU (0bda:8812).

The scan-only condition and this changelog were written with the help of
Claude Code.

Fixes: b870b9d31c9e ("wifi: rtw88: Add rtw88xxa.{c,h}")
Link: https://github.com/lwfinger/rtw88/issues/474
Signed-off-by: Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
index 69582929f886..638e0c0edc35 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
@@ -1607,6 +1607,14 @@ void rtw88xxa_query_phy_status(struct rtw_dev *rtwdev, u8 *phy_status,
 
 	rpt = (struct rtw_jaguar_phy_status_rpt *)phy_status;
 
+	/* The Jaguar PHY status has no channel. During a scan the hw channel may
+	 * already have changed, so take it from the beacon/probe response IEs.
+	 * Not outside of a scan: the fallback is the center channel, which is
+	 * wrong for beacons on 40/80 MHz.
+	 */
+	if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
+		pkt_stat->channel_invalid = true;
+
 	if (pkt_stat->rate <= DESC_RATE11M) {
 		lna_idx = le32_get_bits(rpt->w1, RTW_JGRPHY_W1_AGC_RPT_LNA_IDX);
 		vga_idx = le32_get_bits(rpt->w1, RTW_JGRPHY_W1_AGC_RPT_VGA_IDX);
-- 
2.55.0
