Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374351;
	b=PvzDAGe5nizOtET/OcwwwIvQpYAY4YE7aFAkhynsEGj2T6348zYNZg5mM3hBkYKTpqvR
	 W0gqeiwTfpVpNYFkjDSr/V9w51srkxaPzTiQgz95aFXkaMMAWF1cBgweQBUQ7bPzuj194
	 FRDbj1Fmtcw/Mzb7pMm9qwevdQprHFru4EawR2S2GtYvwyywz75AmwbVrMWQk9EGS4B+K
	 qQq1NwQx139phfi5qCdyk6Ylc4SZvbTHPJd5G1/JqwioNl7WAPzXxpqb+dgkzozSG+s7z
	 eG51xO2HKJ+o+3AN0yWjk9L/iONNSjfoYgnklZeaUWHKy8a1KMA7+/GSERCLV3hlYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
	b=KTFVsyaU9UkSJwib+PZSUrE7fA1kX44HVO/7U14RxB47s73i9Rwd0NvfNRmU+RMpgl2C
	 b1rgHAL+gvqg1ZhBKaAO2imPVQ+0A5uhT9EW7dhU+x7Utb7/IdRrcTWYCyZ4+eFc0WdcZ
	 i1SjNhjpnxc3biFHlrbMVCGj/qxuVGLf8EQ0if1kZqX7DEQ1Mu9RkSJVYOkHxL5s6NHgd
	 SzkJRxaBUMl9B8FhbB2/RTpzzMkO0SwjWESoSZYG7bze182W71Jtb2FsqEPDwFm1L7ym2
	 ZwaNe3zQE7f6/gypoR5pqcvapk5qO8zYNtrKzvOu2kJs9tk24SE+1EqZmYIzDxUc9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7871C606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7871C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so8322585e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374349; x=1797979149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=GJjyVb5Sl2mx8BqnWkn3f1jRIwGsEKJAKM7DvtMB/iG7NVJPLvX1MqludinSmubS1S
         +IWq+vhgqrvIaCqJgfe5ZgwqwoxTInzdPB5bkS2OrCchZvDOTdzlVYflDQZ6usljX/qV
         hBdPt/PnOBbwnklqWJtNB/xPze6ZEcGP3PODXQoR6IRMx9Tnph5lBpudJbEdNqqt7IWW
         GEt7rKhv8AzKTQsLkagYg3VMjwVyJcWumUV5R2yha5h3Y0ImTQxWFa+wuoGBGTr/Sopf
         f+ZQ+6kmFGCykZJJt6OOjyK2q19SA3vQuwHQ4Lc4EwWbK5SKH+7aljnr5NM+fzdZPbra
         rbvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374349; x=1797979149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=12LZJ9zFQ87w7A9v8PuPM9MKRoUCqla9JcgQP0Xh2fATCI/QRiDuxa3zirCz34L6ii
         7HpctpTXzcdSk4YuQd+u0VGFrrqrn6oYkuzQZ45xa0CULkS3NOLemhWjBUUPplePGzew
         a44j/ADWo1FkOpD7hDWneD1nRd643ylQJCJMLpbGzt/hX5zzJslFFd2tac4xvVvPP5ge
         DXJEvgqCtR7r9AIy26lRon4NXI+Mi3l4K+WrGe+jfh+edeUNLTLyVah+4rvmggy2UxPI
         QfJGy8gfWN5vh9qSvg7NyzewGt9epcsQYk0y861hwfx2QLL3gORyWBpfCx8/FkfIfBX0
         0HnA==
X-Gm-Message-State: AB4q+uERurrvoTohcSENHDbfyWTg0hkG4WY/0HNLHUTODUePOSMuW74/
	ipp+EhpXFw8yyQbkgHmZZI09BM47/HAHXN8RQ/5imK6nVdeLUi+JYUtvNEdpdldK
X-Gm-Gg: AZFdTZdbq5bjkuTbHXbCoEyJaFSJIV9lMjb/+0Oz8fB0ZP+h3xxMEdgT4+wC+sdhEwm
	nbZ9LagKiyS/8Lfjh9JluOqet8NGkUWdEX0BzAf3Hr1oYqYuCgad9vJ6MExshwW3UQvyje1xDov
	ciFrurw76i7ameYXXxnO7dbgpUSutq+HNdYEfyVioLv3B9Vx2GztdWZt0a1J28D/VIUnYT6OY3f
	2qAEJMkXZyKFzNSzrpp3+DqmbM00BLc258seRoTw/iWNmbH1NAV1/jMNinmyILtLiF+Q/d3wfYf
	pUJK0mXJtvAC4YizR6aRiT/9zcs/SBrQ7J92lgOuhqm2dOy53jq1Tha+i7ylftcHs10eVAzqUO2
	KFTUiZ9702T0SEwNIY8u5+sensJsLC2lYbnz5RNQnJsJVzA09CoBlMVWyDPcWK99NuScEJiXXra
	9jCHf++ZjIN9d2ww6hvIH8vYwceY9/F6LA2Voa8kLbW4H//AK3xbd3kLZm/qxPtMBO5Ybh4BoUQ
	Q11SdJGTlWtnSRvqYfZBL7W4wrx1ySqe0ad7NpN9xgeSraN5eCLSmPcKhnk3yfDlcZsRqo4R0tc
	6Y+jPhjEyteuFfP6g+wIVCTQ9cU=
X-Received: by 2002:a05:600c:8582:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd92d0cdf7mr9947325e9.9.1797374348853;
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm70770315e9.5.2026.12.15.14.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 00/10] bcma: Support the BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:38:57 +0100
Message-ID: <20261215223908.177979-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a bcma bus seen through
a 16 MiB window (0x85000000 and 0x86000000), but the enumeration ROM
uses the internal addresses from 0x84000000. The cores have revisions
of 128 and above, there is a core with a slave port at address 0, and
the 802.11 core has two master wrappers and needs an FGC pulse around
the reset release.

This series converts the brcm,bus-axi binding to DT schema, adds the
BCM47622 WLAN compatible, and fixes bcma for all of the above. The
ChipCommon of this bus has no flash, GPIO or SPROM for us, so bcma
skips them.

I tested it on the ASUS RT-AX56U (BCM6755): bcma finds both buses
(chip 63178), the WLAN driver from my RFC binds and runs on both
slices, rebind works.

The DT nodes come with the WLAN driver series; the power domains are
in my bcm-pmb series. Jie has similar bcma fixes in OpenWrt; we talk
about which version goes upstream in the RFC thread.

Changes in v2:
- binding examples: gic stubs without compatible, no pmb node, fix
  the order in the required list
- out of window extra slave ports are dropped, not the whole core
- interrupt-map uses the bus address, like ranges
- more checks on ranges and EROM base, window check includes the core
  size
- slave port at address 0: skip at once, do not try it as bridge
- bcma_core_is_enabled() checks the second wrapper too
- readback after the FGC write
- BCM47622 match data under CONFIG_OF
- Fixes tag on the revision fix
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (10):
  dt-bindings: bus: Convert brcm,bus-axi to DT schema
  dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  bcma: host_soc: Add support for an embedded WLAN bus
  bcma: Translate core addresses through the bus ranges
  bcma: scan: Fix core revisions of 128 and above
  bcma: scan: Skip cores with slave port at address 0
  bcma: Add BCM63178 chip ID
  bcma: Reset the second master wrapper
  bcma: core: Pulse FGC after reset on d11 rev 128 to 132
  bcma: host_soc: Add BCM47622 WLAN bus

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 152 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           | 108 ++++++++++---
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  51 ++++++
 drivers/bcma/main.c                           |  37 +++--
 drivers/bcma/scan.c                           |  79 ++++++++-
 include/linux/bcma/bcma.h                     |  15 ++
 11 files changed, 416 insertions(+), 94 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

