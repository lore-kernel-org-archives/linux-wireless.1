Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663474;
	b=XvgWchjy14px64iSQhjLdWMZN6yh7XYSVTdeeifRB1YBdlDHJbQpM55GYrsydGk5ddvj
	 AguxwjH+FkSjSyKMrlFLk9iPSmUEtog7j7cTEPfPwzRxjaOUN0620fnSNLVMUgbkZjaGY
	 7tBr9IxOz7NVkmHwUNcRXiYHHtX5KpPyHN0St2BzWdGQNi5tOm6flozNml4Hua4xOew9z
	 KuLInL7s9SSFLlsITVfQDJ0E4RGAjeIeyVULsJcGPNo/ZQUQgMjMHpDbLoBxW34Z+N8ow
	 NcXbqmt8ueOGgccLwcyigL8Xhp33Cwxmn91HwgPZCSXN8O9GhQ0jvGyIyvPn4a4xMTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vfWoAGVocUBOasZN4p28OH2IYxrV4HxAwm1bbPXb738=;
	b=jGstnUB5mF7n2ubCOS9hPH8bpJ7Wh7BvblxHr8ccwfA3Y9tQXoj69URydXNHzUhzQd6n
	 hsW8pGGS3M+616xFpDT0mmXKu6SjFQDxy6joDNCQqP1q0vuIRYzVci09+3pg9Br9LovYC
	 J6kdgVqZsH8OusZJnd7Kbb3dRuxoZvCtYzZeSlbTOo+OPomF0/UrhvjSr3klxxsNRgXNk
	 E12mFyJVKCiAL9K/CnDor155WNAnQMf9rqGmds6mclq3n+409qRAuI9pfx+hWmZeDws4+
	 TTYmp6/1Nda5KclfOHrMlFebuB0mfYtQ4CxgfDsaUT49TO3A9MQwdFA3pZTwoXmpLwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBBygGBb;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6EE606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 20:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBBygGBb
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2050762f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 12:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798663472; x=1799268272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfWoAGVocUBOasZN4p28OH2IYxrV4HxAwm1bbPXb738=;
        b=eBBygGBbsRdr4e4WLNaHaChqL/ZUUH++fDi1vw+GhONrjgfLimPSKI6dw2fb4Dcrue
         +naUPye3hanKCrNEHhbFwrkBd8VKEY+gnYecjoxMEcZSScMVM3yeNqHLKqXZNUSx0UPq
         wexVPyXywe/UBRqP5qz28IQNTG6wvAucEkswhd90H/d+Uf7iB7XgmUQAYG6I8ID4ncsC
         i5O9nEFd2icebXWye/MitnsYizMUbzmnL6nUCU61GMzVKTnALUBcc7GSKP+3NlJkOCGp
         KiJNiqemZjc7XXdYf0d9dYIOs8v4abmumtvuzCHllCphYiuGIivQBfFsBJbwQXsN272C
         2Rng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663472; x=1799268272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfWoAGVocUBOasZN4p28OH2IYxrV4HxAwm1bbPXb738=;
        b=hkDTBeNUdFVUF309y6hIC2USXjaiK18efmc2gMUqSN0esk/xOgmWtRV5CimFD4+Eat
         XYfq9pGXjs8GYoauMifhFL6TubBWsbS6JQq0fYdboGys78mBl6GsJ6WBAGU1nit+Uvof
         ZaEtGyz/C3mBvpIBiHeUxQcHmmjcQ0ayaQUF9XgATHn+ksAmG0BMQ3g34cAnaJQ3AAp3
         Vbt9yf/4wNyVQ9ihgVqXNaerGzC1S60LODlq6EDULGJXplnkbVoqB2iunLsGo0xXOfiW
         gTDZUHJ8KChB+Y1PGjXcbhNxeW8dghBcxm7SeT05/l8u4YAGHort4PtanIKfhH/iU0/w
         c7zg==
X-Forwarded-Encrypted: i=1; AL+hErF3mbs/UdnzrbpSyQ3y8vQ9DN7Tzhtr6dsxZEPFUpY3k4cud8+BN3dKCex/7t9yMYGGKGWI09bTdyRUSveoqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5T+8GU20aQrvAG9z1gHCKdPl7FsYmW2383zJiMTPVIKH9U6R0
	qMfN07sa0QYHJvfLTeSbIVl0nikvzESyXYSAxs1ZvuH2vs7B87UAuqjE
X-Gm-Gg: AZFdTZcw02/E1egMB/lRu/pklKiKr+jjJD2WJfjtt9jBzsZfo7/stBJ81qyaKD+QOT6
	UaY4prhYB3whyMxb2UbLr2TyutwYUQeIIhnh+a/NWkZ4RwetBT00WOvFBXbc4gGDyilAG05+k6H
	nbmDXfoH3ShxKTY8tRVPG7TzJfrhPP72fvekySILyuyrRtPMXDKqMpi3J+83CZrcJlh6Ck5mIWB
	hQCaEGUqbVvulAVxXH1KF0YIndSBZf3U6P2+0YA+o5fPzkXGE/TFVtYH6LsltWdIr6Y3C4duE7i
	u/+5sQDVN1YNblJItyISortibj7wwgTWcoMbH7AtXlC+DWmUrlG2HjKKCoFCXXisuhdMzTncckv
	t8Q/dAX6F8ct8jVJUgrgqJJfqKXZfa4vIbq2WWji5xi8V+U2FeOgeyUSmr9/q4zdAjEnfH0go/i
	14d13uv/FWp/JfWbIdnNdQhYJ5w5vmfF47hzExv07LwiTc6ZJyXSDnpnCyWjP/IEO3a9IcPU7NT
	XZZxNz2uHtmDu7W1NLXyHIxUVt4p578hLmCPoTt+GyQ4XmxZWPARHaF+vz0621pCdGCAgzxCgVM
	BgMdWB/3qBppqLHtZ3yZ/hTyr6df0p8osiL+XrTUtPk+zqQuHUA7a4h2nGe/q+Qirjar28oXLDf
	V8Pt8ferJfY0KwXI=
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id ffacd0b85a97d-4f14fa66314mr32248801f8f.29.1798663472147;
        Wed, 30 Dec 2026 12:44:32 -0800 (PST)
Received: from cachyos-x8664.home ([2a02:1210:8a13:9300:2f5f:682:b3f2:32cd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm76972812f8f.40.2026.12.30.12.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:44:31 -0800 (PST)
From: Noam Rathaus <rathaus@gmail.com>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: mt76: connac: limit retries of unicast beacons
Date: Wed, 30 Dec 2026 21:44:30 +0100
Message-ID: <20261230204430.45019-1-rathaus@gmail.com>
X-Mailer: git-send-email 2.98.0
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

mt76_connac2_mac_write_txwi_80211() sets the whole MT_TXD3_REM_TX_COUNT
field for every frame whose frame control says beacon, whatever its
destination:

	if (ieee80211_is_beacon(fc)) {
		txwi[3] &= ~cpu_to_le32(MT_TXD3_SW_POWER_MGMT);
		txwi[3] |= cpu_to_le32(MT_TXD3_REM_TX_COUNT);
	}

For a broadcast beacon that is harmless: no ACK is expected and the frame
goes out once. A beacon addressed to a unicast receiver, as can be injected
through a monitor interface, is instead retransmitted apparently without
limit, and nothing queued behind it is transmitted until the interface is
taken out of monitor mode. On an MT7921AU (mt7921u), one injected unicast
beacon was put on the air over 2,000 times in under three seconds and was
still being retransmitted when the capture ended; the frames queued after
it never left.

Set the maximum remaining tx count for multicast and broadcast beacons
only. A unicast beacon then gets the default count of 15 that
mt76_connac2_mac_write_txwi() gives every other frame.

Tested on mt7921u, injecting 12 unicast beacons among broadcast-beacon
controls with a second adapter in monitor mode counting what reached the
air. On 7.4 both arms were built from the same tree and differ only by
this patch:

  without: 1 of 12 unicast beacons delivered, 2097 transmissions, and
           no frame queued behind them transmitted at all
  with:    12 of 12 delivered, 179 transmissions, which is the default
           count of 15 per frame, and every later frame transmitted

Broadcast beacons are unchanged either way: 12 sent, 12 on the air. An
earlier run on 7.3.9, with firmware ____010000-20260224110949 rather than
____010000-20261207090913, gave 1 of 12 at 1972 transmissions without the
patch and 12 of 12 at 164 with it.

Tooling disclosure, per Documentation/process/generated-content.rst: the
defect was found with a private 802.11 test harness that injects frames
through a monitor interface and counts, on a second adapter, what reached
the air. The code change is my own. An AI coding assistant (Anthropic
Claude, via Claude Code) was used in a later session to build patched and
unpatched modules from an unmodified 7.4 tree, to design and run the
controlled before/after test reported above, and to draft this changelog.

All figures above come from runs on my own hardware. I have reviewed the
change, understand it, and take responsibility for it.

Fixes: 55f7c9b02790 ("mt76: mt7915: add 802.11 encap offload support")
Fixes: 163f4d22c118 ("mt76: mt7921: add MAC support")
Signed-off-by: Noam Rathaus <rathaus@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -471,7 +471,8 @@
 
 	if (ieee80211_is_beacon(fc)) {
 		txwi[3] &= ~cpu_to_le32(MT_TXD3_SW_POWER_MGMT);
-		txwi[3] |= cpu_to_le32(MT_TXD3_REM_TX_COUNT);
+		if (multicast)
+			txwi[3] |= cpu_to_le32(MT_TXD3_REM_TX_COUNT);
 	}
 
 	if (info->flags & IEEE80211_TX_CTL_INJECTED) {
