Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161662;
	b=frmaL0Fhe9EqOQLIjn0xHc1/SQaq1rI83HfuVom7IA0z72NsBnQV0bABmO0rU1tIlXJA
	 Kv6gelAVqe53jBxEk+ljGYSCPQqnhqJg76x2RbaGwNTrpGqxHUycrMJgHhWdAKMexC2qK
	 RVZke+RdGA/GzWzlH3w/xT3bqAgYxEkDATagTANDihhZrnQmfMteT2BhavZrc+u3aMPKa
	 co2dzVNk+J6KxsJDQEjddvgNcafO1mpOqPMETAp7O+n0a7oOLOQn0RAvmxX5J64z8N12V
	 fr8ZNgbSqmY7umxc+IoHdgvbhxx/jomHkZ7JvX1pXsVuqkM90b9fvwd80Lw8ufDe7vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
	b=Inp5nio5tHE1WZrkrGhZNZYMyA7wAcUyc80IAXr34GRjpICfKOQrDQnx2OFr3E/ffXE8
	 Y/sJBGMX8MvlyMymLP3lTsmqBOjZLIQOIlO3X3QxO8FkOxHDoWkALu1NY0YuI4dY9UNbz
	 UxfFJEAcf9SiR3O6g27SIBt9AkRNyjOdPmeqejd012uqbjMEJcVwODj6QCIjpjuFNNbFF
	 u44o344g/JYYm6CrpWluRyREVgIiMTW5EjltQ92NUMBm4RFqRj5/PasRLyd3KgJv3D0m6
	 3dSarMLZLFy0dypAivLaWkodzVgC6shg6XJCdmq2omHvbPH7z5bxBeds704m3tRvRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR4xZk6r;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0310606A32E
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0310606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR4xZk6r
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso355255266b.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161660; x=1797766460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=lR4xZk6rh3H5gVAU5+xtfoEEQy98fo0sX/gjDAW46if4USU0RT3yEhs4E4xGfMsIRx
         NJPQbPMey8YwMjiZdJkXa6Bx3BP/jCGPakbHgolZv/iquDl3+tELoztOefYXC+CgFJ8/
         jxD3bIqhOUBGNoq0pdRs7pVkdk7qpN5gOMRE8Dp7i+nMx483Z4mD56A+88jBpZ63qalI
         bP74d2JFkd7SFFk67LJectksimInZDFCZqRZX1YZC+9qjuMuIUlE5Wr99+T52gFi5c3Q
         1HhZzRK+Pv4rTIDwl+O91H2w2j/5pxf08L1gbgH1HkHjtquhbhCLj7o8RCFDnQYH7rmL
         VX8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161660; x=1797766460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=ULUHeftvegdJ4zgzyxe9uc1MVSKpQ1KD878k4nfu62jUqYmfe5QGuLiKHbE8dh1heM
         GaU9lljr4oIun7NWxR3hKSgns1L5trOAdouBiNvLcZBRgML1EE7BgfawipKEAJN77Y9H
         t+dM7rlhq2aMu+47nvdph3cXqDPJoF8gUHziujBryuN75L4coofZWMM19GFnEDGkPEWd
         DUK8o1KFDLNEuJtfdLG5OuAQxXYc/LKMXhIYaIXWy2KGGcMqgMQRiKe9MkQFvBJ1oqh3
         kAARnw30ZdovlorMsZcmyf/NcepFcY/IGGQ3NfNszpui8ZwV6J1ydLItmfG50eO+4j18
         SO+g==
X-Gm-Message-State: AB4q+uEEa32Xd4lBrjJlGBpgacTg0r3npmcaBBILhH3XxHvK0XNRLY9x
	CuhWl7TIwZ37YzXWbPVifgghotRLupVHSQzq1ouMttjG25LTFbWSOGLNxXSH2y+w
X-Gm-Gg: AZFdTZeNtZWSbSEnSKu7uiqyJNdA7SnPDIIvxGbLtjfn0UovWS354zEsYe/N9wL80RE
	G0DyP+lSAWrY3e1zn4Sx/VUk1LCVlJk1Zw5Txzq9thd+3SWyj9/32nqGtiyt/GRET/8QZc4ZGyR
	hVyrrRXwJhp2R154zst3/bSqij9jsM5MNcVGFvC2dpSLuigQQJVilYRAk+VAoyYMMdR6zGqyrCr
	2SO68xYEWQcu0c7FPQ/O1Q+59lxnxlnAvxKX0K//hXm9Pbadfb92aaImpSbdp5nGkqqlu7jNmZv
	EUBHPdU+ee/4kTypKdy+8rnHhSthXeUY8/+BBFnQGKTjY5/0X5OhO1LfrwcfHDleDRJ1uJem0o3
	Yd5r4cQu/9g/0cyj/xyPtI9osVuRjUAuKpIQTQmt60OcRnHFqbKmYYUM0/bjstJWTP2b8IxYvUS
	vij7Xm/S2gzhdRgQZqasWYG9PjRFVqIoLv2HhgFge0DdKO21TbW0AcHhWw7Ox/SU6rXWFDBsvVg
	B16Jzqf0656ETkTdvRWHINr2/Po7ok/Ko0oc4UbJhCbeYEWoQKQs6bSKMLqDKCihWBM71tHylbn
	FjIJgUV1sII0xpTZypsw+P9WN0JYADZIAzlsRO2ij/pZKZg=
X-Received: by 2002:a17:907:9494:b0:c55:a19e:e2b8 with SMTP id a640c23a62f3a-c55edd851f6mr235775066b.40.1797161660131;
        Sun, 13 Dec 2026 03:34:20 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm58122666b.13.2026.12.13.03.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Sun, 13 Dec 2026 12:33:35 +0100
Message-ID: <20261213113411.2139181-1-wafgo01@gmail.com>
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

This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
embedded bcma bus. There is no firmware CPU, the host runs the MAC
like brcmsmac does. The vendor uses the closed wl.ko.
I wrote the driver from reverse engineering of the vendor wl.ko
(disassembly) and from register dumps of the running vendor driver on
the same board. No vendor source code was used.

What works on both slices:
- AP mode with hardware beacons and station mode (one interface per
  slice)
- HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
- A-MPDU TX, RX block ack, one TX fifo per access category
- hardware CCMP keys, multicast after the DTIM beacon
- channel change inside the band
- hardware TX power control with the mac80211 power limit
- monitor mode with the signal per frame

Not done: HE and power save as a station, MU-MIMO, OFDMA,
beamforming, radar detection, scan of the other band (each slice has
one fixed band).

I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
rebind and kmemleak loops are clean.

Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
microcode and initvals from the vendor wl.ko and the PHY and radio
init data of the vendor driver (as op lists for a small interpreter,
not as C tables). The format is described in ucode.c. I build the
file with my own scripts from the RT-AX56U firmware, but I can not
share it. Arend, would Broadcom be open to put it into linux-firmware?

Questions for this RFC:
- Is a new driver below brcm80211/ fine, and the name brcmax?
- Is it ok to keep the PHY init data in the firmware file?

Structure:
- 1-3: bcm-pmb power domains for the two WLAN slices
- 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
- 6-13: bcma support for the embedded WLAN bus and d11 rev 130
- 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
  BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
  The other patches also apply to net-next.
- 16-25: the driver, split by file to make the review easier. It
  builds with the last patch.

Wadim Mueller (25):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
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
  ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
  ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
  wifi: brcmax: add headers for the BCM47622 802.11ax driver
  wifi: brcmax: add core, firmware and microcode loading
  wifi: brcmax: add PHY and 20704 radio init
  wifi: brcmax: add RX calibrations and noise measurement
  wifi: brcmax: add TX power control
  wifi: brcmax: add DMA, buffer memory and RX status ring
  wifi: brcmax: add MAC control, beacons and keys
  wifi: brcmax: add TX path and rate entries
  wifi: brcmax: add mac80211 support and debugfs
  wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 MAINTAINERS                                   |   7 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           |  91 +-
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  50 +
 drivers/bcma/main.c                           |  30 +-
 drivers/bcma/scan.c                           |  79 +-
 drivers/net/wireless/broadcom/Makefile        |   1 +
 .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
 .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
 .../broadcom/brcm80211/brcmax/Makefile        |   6 +
 .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
 .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
 .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
 .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
 .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
 .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
 .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
 .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
 .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
 .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
 .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
 .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
 .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
 .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
 .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
 .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
 .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
 .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
 .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
 .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
 .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
 drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 include/linux/bcma/bcma.h                     |  15 +
 44 files changed, 9097 insertions(+), 118 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
-- 
2.56.1

