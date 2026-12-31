Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710635;
	b=YTdfoguTkYHwB/1hEHqrIROjdGChHIaUoEx6mA+o6Vwha01iwK4BUDEd+k94PHk/Q2Fr
	 IdAlEIKrpGEtwp2JFPs3nD9mG5woHMTpkWZedkoORVwn9sQCzhAEMCcq2ErG040g3nnyD
	 896GuXbhde8GFT4a5uYCUiW+/RMAw2TXyCxJpZk/wGCVdK9BFqgfu2vaxiEUi2Q/FBoTp
	 rHKJwPAcUPL1qwwJLwD0QJRM9y0pzVfIop0WmsRacbRYftQEWtJ0IrIf4el39zEC4EvqG
	 N+WKK798HODEsuvab9j1EflX99nGTI4nJgWGEaGnS8ESALi4PAEaNIDOxaphx7+L8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HHhkfKITUSEDrzsc9odlQwjeVvHEs/Kr5NLkA2FJ6Y=;
	b=L3oSiLkfNSEn/CbHHzjdgmsfxz5/LzcSYwMkVBOhzG0sMdXzwcz8GQc7Jaw4xgPLlg+N
	 bxvdHxNPEGvIVHr94jH/JzmmCieCdb/X5YrTHtUqcQf3u18vhpz63AowgQ6HwbxDBJcJU
	 ql2A5Fibqev8kwSUtMGlcFig+xQ+2rgIkFP2xRDpuPB1+rimsY6PZwCGNEO1/aNhXBRnB
	 LCS8HeAIIEErqqixcg616XHPIT+rPRJ9xr0sZvkEm8MQQTSeAof1zDn4YQiZaaaGbmbxT
	 nP6odSW0yg9u2O1Yu3Cqiv6Rzbt3bZdMoQMo0HDcnG13MuxbLAMzZti/W4rZ9saBtoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XJTo2FJf;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB49E606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB49E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XJTo2FJf
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 19264240101
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:50:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710633;
	bh=0HHhkfKITUSEDrzsc9odlQwjeVvHEs/Kr5NLkA2FJ6Y=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=XJTo2FJfKVSkB4UI049jYDiTsujbn/1esmNeZ85vNMEcPsZH8CPIVG9s5PM8kh52W
	 DYCURrm7z0m34wkgEgoM68ictYLmIL5XaF1uJCp6DseYIeHU9qIkCLFp7Ro4g3Yff0
	 apM4a6ol11Y4336J4e/ljSvodAJN0fudo+WJ+rxIUq+gRJYVgG6VRF2HEkCQPDXJ/L
	 VNCZffuxe8dR7U2TXXQ3Kl781zWM+oa22nBnqrsN7lNiti89eqbX3jiAJQ3fXoDV6l
	 nF/GIN1EyaJEaXyuUmGk/gcJHmXUePWHRM6qbY3T5hzy3HYHD/N+sGa68Aghz8oPq6
	 3L8UXTv3TMGTA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0Md20Kqjz9rxB;
	Thu, 31 Dec 2026 10:50:30 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH ath-next 1/3] wifi: ath9k: poll the calibration again after a reset
Date: Thu, 31 Dec 2026 09:50:30 +0000
Message-ID: <20261231095016.592402-2-nick.hainke@posteo.de>
In-Reply-To: <20261231095016.592402-1-nick.hainke@posteo.de>
References: <20261231095016.592402-1-nick.hainke@posteo.de>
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

A chip reset restarts the calibrations, and on the AR9002 family it
leaves the IQ correction off until the IQ calibration has been read
back. ath_ani_calibrate() polls a running calibration at the short
interval only while ani.caldone is false. After a reset with caldone
set, the first poll is the next long calibration, 30 s later.

Clear ani.caldone where the timer is restarted.

Tested on ath-next with an AR9280 station and access point: the IQ
correction came back 1.0 to 1.1 s after a reset instead of 30.7 s. On
an idle channel the chip's own measurement can take much longer; the
poll does not change that.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/link.c b/drivers/net/wireless/ath/ath9k/link.c
index 5d7e3ddb6dbc..253cfa6467ff 100644
--- a/drivers/net/wireless/ath/ath9k/link.c
+++ b/drivers/net/wireless/ath/ath9k/link.c
@@ -461,6 +461,8 @@ void ath_start_ani(struct ath_softc *sc)
 	common->ani.longcal_timer = timestamp;
 	common->ani.shortcal_timer = timestamp;
 	common->ani.checkani_timer = timestamp;
+	/* poll the calibrations a reset started at the short interval */
+	common->ani.caldone = false;
 
 	ath_dbg(common, ANI, "Starting ANI\n");
 	mod_timer(&common->ani.timer,
-- 
2.98.0

