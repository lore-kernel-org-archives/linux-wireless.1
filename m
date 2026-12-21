Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839120;
	b=JXDI6Erno7bn+LRger49JiYRyu8ZBV9Uo7URQal+p2j8SWrYRzlrRuJBtNb98LehzU0I
	 MDJhJtcAnkMA2RpCukoXVn90lej+88FmxN+XvGtP8467+ri6SnbuX3ZTYYQzjlPkh9wxa
	 16i+UKc53rka6xdcaz7T0Zre4LIQEgi5l9PfkC5pWR1OZSuBzx8Xh3xIK4dazQvD9PJYi
	 fHOOlfFXgvg32+rO3VYRTskWZS9NAbcCdvy1bfmvk8IJUQ8aUkqN6kzlyda/BVpjNvxNx
	 ntlC+5CF9X/x3Llmf9eWxb1d5e0dK3sPhrUpSfpiEReb9LkEvRUJL3PwaRt7++Qzd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
	b=RjKFG24cy/kwwOr4KLKpYI76nc7BZcOeEycEFHkGhDFpH08ibW03GDnQkN0RLY75puJo
	 llOEgDm5FAh/1HPYAAHHhMYzexS/CfS8imw85lxg6zFPP4lZ54EKbpMfm9KcEsGqXNr3f
	 tow9IwDrKzR6IeFWMWdBBE02t4zSdqDVw/F4HFdwtLTk9rHl8yAxNVzkWiDTUj+uCkxMG
	 Frow8RyIU2RDjiPPtqTKTadSisA9Z8E1xDuzEJSC6HDqKyG/oq0UVUH3yMIlpdXmic9fk
	 F6CI7nesJsVdg27P8iSD22eNV4vfNzkyp9ssPcNbE64nsJho9OCGMG/qXsk1t1aKqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihoJb+ie;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F16760A2606
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F16760A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihoJb+ie
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso3405275e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839119; x=1798443919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
        b=ihoJb+ieQx1Oc+lvermQVFF6PEm1ffGck9iUc/+IkFuPC8ywVBYD3osvBTjslhMojE
         4yBeLk+SwAt8oVwp1WNTKE9uQXq9kYVHmJYRff1r2wXezaGihCrE2b1KpLMQPqDn5XJB
         YrgbNkFfJQDQoCnUAzL7MJyk5wJ3HvyvHJh5LJoqjpR7ZHF87THqIL7LiCgU/GhWamps
         cvPbpIFHTPeRCIJ9yPS0UxDrL+4HvqUkUGAEtZN1cW0724ceVk+jAeC5t00lG17sZzMr
         T9ZIBlnM3ymI5m/N7cwDJd/Dgfkwf2dCTL96spqytqYLK/z1fwTicNMiAZRwSdgK13oX
         3rVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839119; x=1798443919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
        b=aD17HvrCqN+YQcFR3jGKMgGFfBql3HrsCNbAj0bDVcfngBNwl50CsjLQuliu8EWf/5
         kAS6EdUU+A2Ohp+2DZTXQknDBtWGgDLNJ4CpxsqEnir9igFJEwuLY/H1UkzmWEPb3tHZ
         N6638tiCBnElofFjTwNw8DT2wVxMzEYPIOjBgWtkicPMS/vkncjgeek3zRnuwp1HiVsJ
         BxNrVuLN20yN2QvJONpVEDqajfpoY1ycay/D8HMJ1no9m/F+LmzLVI5ytei6gvTwDwep
         FIum3tVE9EUFzpipiKkT5PrZRN6xyqYT5ntWy1bq6FF9vbkOLgqShzkuRU3ChlGlcT/A
         cQrQ==
X-Forwarded-Encrypted: i=1; AL+hErHc6QF2CL8NlIq76MOmB8azrARtOcDtlUIn1N4GeJIU1aEWBPWr+Q3Usgz8D+Xs5ADix64iFpw6bENy5Ojirw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDuFRt2bTHo4ZC65YI11fTihvhjmlz5DW+87K/fRSm/Yv3KG/w
	/olJ9JpTK7k3r6q0Ot9rJ1TWN//xluYffzQjd0xon4sYUT6LhsE4SxFF
X-Gm-Gg: AZFdTZe0qV5qQS757kJFmvCpNzoyQ362dmaRnqSZ9dGa/R7MQUi2uPvuFHd4dd8735v
	b6Mn2bUnJSKRnuUO1z3baE9Y+s95N67Ewq4f4G2T7iYqIdz/7eIJ5T92Nt/Rat07r81OKodvZbX
	+Eo3VLzTiKlDnFNntAMB/vZQpf7TIKUmDnr6eL7AxCiDgABzpSM+MZ1Hy7ywMGgqGj/S08eM2Tf
	m7o048Awc64c6JSLmClPckBdwJI/xMxtPYmYoImiJKsU/d8Hud0u/RU+ZqnLPSRH5xzRL6SmVVS
	v87Ny9AoFNWXbQaWh16ZG68CLcwQ1c5eSc3Qw3phn8CdU4eETAXOD1dJs7ilt2q+sZ8mF+73mok
	OENyHdGtmOiUIsSjXlh2mSeVmhiKYG+QYAShmWT1CtXamI68buzeE8mSU0gezM+E/kQkKona7zS
	lFmVTIg6YRyUG2IerZEMzPr+RQsAmJEP1NVCEVFTc/VqsG9ufx5UKA7Zcs2GTTlljy/kVzTHTV3
	Ekj6gf2GmSj1uWqey+H9P4yc2eE2I7Vnfj6i4VgmYzyLsDez3XylHqfNIMXqBRKgkJ6aG0OVl0s
	+N3u6iiZaep9pWTVUpasiYdLp8wgu5s5yq8K5/RWxEDfAG0nTl30PWsk7zhIFEKHRzHWpvRkD1F
	Nebis0E6BXa0Vkrl4Ol7tdXXE2nQXYGxEgu2qDYCVszQbyDCgMwV+9qa6vVYLPlGqwWi7xRYbiN
	UCYSQOjCNrRgz0yQ/3lcFBgAmkJ2jyw3j5ycHXMp0rdImRJOgdDTLdsywTmuoIilJ07FXtZDGWf
	87Oi/i0O2jizISqd8ty
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr67992575e9.2.1797839118998;
        Sun, 20 Dec 2026 23:45:18 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:18 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 5/6] wifi: mwifiex: finish the disconnect when the firmware does not answer
Date: Mon, 21 Dec 2026 16:45:08 +0900
Message-ID: <20261221074510.27297-6-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When the wifi chip stops answering while the laptop is connected, the
driver resets it and the connection comes back, but the kernel prints a
warning with a call trace.

The driver starts the reset by disconnecting. With host MLME,
mwifiex_deauthenticate() first tells the firmware to stop forwarding
management frames, and returns if that command cannot be sent. By then
the driver has marked the firmware as failed or as being reset and
sends it no command. cfg80211 is thus never told of the disconnect, and
warns in _cfg80211_unregister_wdev() when the interface is removed with
a connection still open. This patch removes that early return, so the
function reaches the disconnect itself, which already reports to
cfg80211 when it fails.

Tested on a Surface Book 2 (PCIe 88W8897) by forcing firmware dumps
while connected: 8 of 12 made the driver reset the chip. Each of the 4
resets without this patch gave the warning, and none of the 4 with it.
Without this patch, the warning also appeared once in normal use, after
"Firmware wakeup failed".

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/join.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/join.c b/drivers/net/wireless/marvell/mwifiex/join.c
index fb844e24f45e..5d49e275cd8d 100644
--- a/drivers/net/wireless/marvell/mwifiex/join.c
+++ b/drivers/net/wireless/marvell/mwifiex/join.c
@@ -1553,7 +1553,6 @@ int mwifiex_deauthenticate(struct mwifiex_private *priv, u8 *mac)
 				     &priv->mgmt_frame_mask, false)) {
 			mwifiex_dbg(priv->adapter, ERROR,
 				    "could not unregister mgmt frame rx\n");
-			return -1;
 		}
 	}
 
-- 
2.56.1

