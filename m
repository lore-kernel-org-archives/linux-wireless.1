Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396589;
	b=rU60jIwmXcm+SoSpWQqpMSiSa6w7b0DtJkfDEg9iJVfOXiyyjZijgqNh2/Rf6D/Odssn
	 rHRSFQog5HdIZa/3oyEeTt+ke2f3HVa0L6eLH8p/FM2t/91upRktdGCGIwvuacZkLnTAP
	 YAwP+Y1uwbBzi6Ojrqc/725NKq5QnMlN6VFKv28x0dm/m/WIS7hGbkbzFfIFf1/kXATxX
	 fFYFdZ0/pdbDWvIF9/9kwFui6MjoSnv4QNbKZS+c+cz9AvViDWynttFaxdX5MUdBaf8VW
	 4rtVHRV4I3MlLUwV+a07x1hAzmNx3RUgB7OWMeUOca6R29bIF95cqwIICPo6+8V5Caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
	b=KXqYiUGkxVB+epdbqkibD8DYP/W/aSexFS6ynTUalcbT963hqeOeMtyxAAfBA1pSU6J/
	 Pz5qy93StBaX2kfjD66nL2vaIstCuHcSs8pMhGciIzk9f7OeWS5dyRB/ZqOAxoviCQV6Y
	 rgGMUESCqArXlWWXRx8SAvXIBFaph5/e9heVGR3XvcNtXKEbRRDLwpv8wZ0ASuUumKpkE
	 NS/+Pr+Zox5sigWIwzwlO1IQcLA4rZSx0kK0zONR1ASOACZWHng1UWPyaRwgy98VMYXGW
	 YdwK6I355bU+JB4A6OWupSIMcYim52xSUBpzXoozdHpII+9BalfJMkdYRHRCdVi1+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usdJIOyE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BF2606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usdJIOyE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so32668645e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396587; x=1799001387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
        b=usdJIOyE+jAvwEPVIzKlOSp2sUnSHfWQnaMp35+AvKt9Ph70KRvKZ0/7E195XemnB1
         NlBNHfYKGP3tMnoMB+8a5hWS6eSIwFYSKxE3J5XuEM6QPMjeuwo0dZ6GWP4S+HtroChM
         gwjHukVmizBheKEEmjOnOBUWAX1EjcYVytOEcyJ2trupwaGUXBnM+nX4fVk2u5xhV0Xn
         Dke4BRbZ3h/CH3ksL+cL+AZONMiqTsxKS3HcOKdqoimUWyn5U8o3DRtSGoLd3i46kPHx
         gebB8nhTPZ0juTSNMro3nOH+il/O5iqcTlROIYSqTh43HAC+kHaFm5oVKtcskG9VjqB5
         kerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396587; x=1799001387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
        b=wl5JRujsaepEJlFCRU7YIs9VTVPl03awwg2j8aAvaxH82MQCiFGUvuVj4Eqssbw1jC
         WuVChCiOHCIL7TLp7PghhKOBtoOVZJh9phY5wcFRtsAs3GOevc1aK8nZG+cAv3YIZlEc
         xbRzUgTrOdlPi31UuDedc6WkrijF14W76qw15KeOAx+tb9bmuK0Und5l1xf5Or3EmB6Y
         mykh150X73KsMrb72RD877se6GFXwmGjhe3mdNh2vR0BSfMJ2e87t9NxRhJLlm0HxNju
         izKBiDFVxAICCIRcbwpAyQC8Wc8QWKSiKV9L60OQg03qcLpFuIqwJaIGJ6Z/t2h1Oy3J
         Mehg==
X-Gm-Message-State: AB4q+uG1YTd3Rkiad+4OlKFIqoFuiJ0M10xAU/UTYb+GWONRjYUwUua7
	9uJ/etffh10PoehdoIeQthkEa+u2Cqgtb1LPBrwZrv1VYig383uvXqlF
X-Gm-Gg: AZFdTZf0oel6tTF7Lj0sQDa0R6jeCaZeRSmrmIXOQIZTB9Xj/fI16u1ZiONoOjAIpDx
	6q/Fddvhe72SOFlluKBw6ZpixjR209OTZA4WyhuCH1LegYyS6oHQfsS8P6rUHm6qCmpyJxvklwQ
	k+9/5mFBhQ8C8SIZIFLAMNdkgk5n5jBDe3izFVYIHoImcC2U8KUdmK3TS+23/9uUz6Fvkt0JNWB
	fwN7YGI4Sohm1BVPGOmhvqxusDZ81p9rAbC3HEF1S2b3cL9lJ8/oU30E/pEeW+akbdmPcdFje8f
	ENYSooDMpA2mS9poZBBereAtwdcVfuF2WpzS9lFNCpyYWXJGJd9J97MYikCdATVYUHbtpYeTFn/
	7+lX6nH13sfNxKi4TDsQnw0gsx62zxZcQuo+Qbip8Ng8EMZml0g78Z7M9TJ8URcBN103mXIv8f7
	lU3/J5L1jNUokNWw/r7plShawQkPrT3lJgzA8+4r+Ls4scmDrR2URr3+xp4KQ0L8sQQegecF24b
	pGKDljXLPI6sHaBj05UX5MoAJHNSV0wlehdQqP8Y1ejEtjN1FR/eBv8pu0sYWDWMoiwOAo8WJAD
	9YA4xn3y/glrrenMJZ/rKyaJwjh/KKDeuQkGfXGcQV2foh/zeggfx9zosCcjXmW8TvqEBKKzAw=
	=
X-Received: by 2002:a05:600c:46c9:b0:4bd:d23e:5ad9 with SMTP id 5b1f17b1804b1-4bdd23e5f27mr285238875e9.29.1798396587399;
        Sun, 27 Dec 2026 10:36:27 -0800 (PST)
Received: from fedora.home ([2a01:e11:601e:c0a0:6945:66f6:1100:dae6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm52902446f8f.12.2026.12.27.10.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:36:27 -0800 (PST)
From: Alessandro Vetere <iminelink@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	Helmut Schaa <helmut.schaa@googlemail.com>,
	Ivo van Doorn <IvDoorn@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Alessandro Vetere <iminelink@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: rt2x00: fix TSF sync mode for RT2500USB AP
Date: Sun, 27 Dec 2026 19:33:10 +0100
Message-ID: <20261227183310.22714-1-iminelink@gmail.com>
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

rt2x00lib_config_intf() selects TSF_SYNC_AP_NONE (3) for AP and mesh
interfaces.  This value is valid on rt2800 devices, but the older
RT2500USB hardware only defines values 0-2 in TXRX_CSR19_TSF_SYNC:
0 = disable, 1 = infrastructure, 2 = ad-hoc/master.

Programming 3 into this field leaves the hardware beacon generator
idle, so the AP does not transmit beacons.  Clients can associate and
exchange some frames, but eventually time out waiting for beacons and
disconnect.

Map TSF_SYNC_AP_NONE to TSF_SYNC_ADHOC (master/beacon-generating mode)
in rt2500usb_config_intf().  This restores the behavior used for AP mode
before commit ab8966ddc2f7 ("rt2x00: Add missing TSF sync mode for AP
operation").

Fixes: ab8966ddc2f7 ("rt2x00: Add missing TSF sync mode for AP operation")
Cc: stable@vger.kernel.org
Signed-off-by: Alessandro Vetere <iminelink@gmail.com>
---
 drivers/net/wireless/ralink/rt2x00/rt2500usb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2500usb.c b/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
index 58728df..48d64e3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
@@ -453,7 +453,15 @@ static void rt2500usb_config_intf(struct rt2x00_dev *rt2x00dev,
 		rt2500usb_register_write(rt2x00dev, TXRX_CSR18, reg);
 
 		reg = rt2500usb_register_read(rt2x00dev, TXRX_CSR19);
-		rt2x00_set_field16(&reg, TXRX_CSR19_TSF_SYNC, conf->sync);
+		/*
+		 * TXRX_CSR19 only defines TSF_SYNC values 0-2, where 2 is
+		 * ad-hoc/master mode.  TSF_SYNC_AP_NONE (3) leaves the
+		 * hardware beacon generator idle on RT2570, so map AP mode
+		 * to the master sync mode instead.
+		 */
+		rt2x00_set_field16(&reg, TXRX_CSR19_TSF_SYNC,
+				   conf->sync == TSF_SYNC_AP_NONE ?
+				   TSF_SYNC_ADHOC : conf->sync);
 		rt2500usb_register_write(rt2x00dev, TXRX_CSR19, reg);
 	}
 
-- 
2.98.0

