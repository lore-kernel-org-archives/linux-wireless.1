Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797194335;
	b=1yA3+Za4mDIWchpLkMCiDjCLLpcZgv7cT6GSryhFN8yvGBVuVYqBo/jUBxLnBPrun5hh
	 5wdLonF89Uri+D91n3dNwnhvBx5t9FuI4X9/YS7h69TIbOrhqAlRnHfgygHBKaTQ8kdZ2
	 TtGGvYZka1hRtz+fowrXdFFMt+UVNRN0UPQazCBcBLh4ebk243Td4yCXMyhaMRWol7T1z
	 WlU4CYlEzFr0ACDKMYJvK8bpo18AkgIuhPTRSyKjlOj/2pBrBdv9oXmYv67sm5M5e1cgV
	 YkfSOLQ8wxA/zrk/v2g8yLJEwgXhTKa8apv4fcHQ2y1Km9ymRAV0UYA8kGMhaYw16TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
	b=gyP0YVhOeMa/3Q6qnP3UJ6BXJ9KId+/yIwvry9YuXFe1vpTwmc+gAMckSyH16wUDE9ci
	 qYNQrHnS5BqhD2YQbhCRBy/hZMF4iOhy2nt1MgFMeub5YSZRlxLR/nLsxqJDyM2UVBafm
	 g02nDf3fMalJuX7B9KPhly6pi10pMKwHtVxfHVF42vqdW44wVeJlwFZ4YVq68Zt6rUuWH
	 1ar9gCksq/0ehrbWQqp+6VouVtbLIcJ47CUcToJFpCetDbbl6utBZU9dOXqqrLG/UKdJl
	 x3nJVyc5St45Ed6z3KZmHBZwY78RYN7x5xa/3/ie/zyjVBQb4F3D/+O7nuop1lUS/OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSHXQaEl;
	arc=fail smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDD1606A329
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 20:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDD1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSHXQaEl
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d113bb814eso2354220fac.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 12:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797194333; cv=none;
        d=google.com; s=arc-20260327;
        b=H2J9wqbRF0K97XUyV+xFjPvnjqcNoBB9TZTDAOmTUolSgv0HCHBN6siSmHfMv3L3cl
         6jUjTqp8fv8WNJ/w4HsX5szZp5jGa4rGASD+bDWeJSfrFv5vHrKwEFWekhP84x3iFmUY
         KqyJ1QbGv/LDosRcQmZmvX4jZA595F+ikpFTBEkf/bvXHuIISkZ+ncppSg4Xd9+2ItIY
         xX8TCjI3tbBGefk+FjsLr0m5koA3Iduv5vbQbQ0XB69+RjnmzDcGVHTj6tdEJIgSheX/
         8VYt9USRRKcrrKk0uJLD+9geUsZPbrRy7z87eUMLUfNbuRJrnZ77JJA5065eUWnchKVn
         j6Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        fh=Zgxzye/KRHf/OtUFce8HBLOz85yCRHYv+w6JpJlR7c4=;
        b=rekokxDTcXThRUhQW1/l1CzHmOLtLMje/BpXX1adxohO22DB/BCg25dY6YVW6LxZqK
         oUvGT9vAH2GJrDWPzAslYuKBiQ+vesQUo/vBtWGUrWnNJ8e5+A7GHGVmfFJiv47SY9DD
         ThFwik81/1wCcuaDRXQcZyVXKTgFT6ZMW2Rs24HCQ/NrjZBhe1txcNEhmSAEo1zhOj93
         lIxeMG/tsiebzNN7dOtsC9RW7ymz57FnhItQKrcD7N/cNRW4L8PsCHWBrDiQ0rnr9iRj
         j1jcujUi8N8xR3PFYNnOMko0qOZbP5GA/IYqS/F+DWU+sA0Xu+vQXnSi/XXJxkqO4ycM
         3Yiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797194333; x=1797799133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=qSHXQaElnOarYLJFuXsAViFfvHr1UsBOM0ayce+uhtzQUlnVefcBNpbv6wNITDANDs
         qTddYV1USJykitST1F9CKAYu1CGUa4gryItEPcB8V9AEcfGywK/o80CnBllI6mK8yBkI
         uiz+Rk9baPutFmsKmgpxPjx15eq4aVAXQY9dj0vWcH6KZMnURiZfjdw94Z/X/SjC2u73
         FxTXU0gG17ZPCfzTuro26qgD/Zvyh/QUW/4qoXRS8wcWNfphD3i+Qw7aoLsJBbUjca0i
         +VXNtpAaxHWazItzx3mUzmfs66BfxqMYFqwh4KlSZGA7VtMk4/ibRUNQtBBxNOuDPUgy
         4TyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194333; x=1797799133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YhbDHRcbhN7huWM+BdmZCtRNQCxhuQqX9PzmUgaSADI=;
        b=TQ+X4JTlGeudxOeedw4EU5PTmcR0kftsiI3rjkB+ECL4b4mA2is4QE4jyp3GZDj+xt
         ZlMstrrsR0HV221bxP2yl53pdbKHSTJ2vLadj/lQ741my2i+U11UesxK1cvoaXQ3zd40
         H3Cfai9Z5+s1MunkIYoZEmqGD2lMLht/5SKhwofK6e0iSaz2YemQZeabt1JMWDEO9v7r
         Uzcf4gSOY+Yq7QcFvG3JVbCgkBS69Txr1e4BZh54/RFonLyxqBaWXF233ZCj9gu52uFG
         nxC6INMD0BlZ/OaGyfPxGHmD6LIuL4WRAMV7iR0XF4moBPY7Fz4k/UPLXbbL82LTIkN8
         KcbA==
X-Gm-Message-State: APuU4Z/zaMCWeIsxD9Q5GjzJNFxaQnousClDbHs0M66S1mNRgjqxmysk
	iKXxe0KAbg4qq8BEt0dENf5nCyLLm+ffl4AvbB+gcYQXSVUM0qaRJbvHSr7UCLOqYBzp+UElwo8
	f7k6GyGPbopQLBNofM66MaAT2iv7ND9A=
X-Gm-Gg: AZFdTZcj6jhZ5uxMfIOUz3iHZkW6dRylWXUDZ0KWE/uanYXGv+grWTKp8PCxfhnDOL7
	zzrzte9sNWf7vrgM/Pk/oUdx1A+30WdJjvXIpYCMyYjUu3RjtK03f4Y+gXKWDrWh3/q4V6Lskqf
	7IL2h5IGHkJSfz5HOHd7hH/c6/drFnE7IafCjVvnGHYNL1jLO8mYfJA46Z8c1v60X+Zn1qj5fOO
	BORiJmI4FAAS/9XmnQCQTFc1Mwy1f4+i8IT9L0a/ludhRV9yalIuv1IByM1M0tpSTbBqst13BKE
	uzExDLG5Y8a4xqWOgDy07LF+ZZ0wVDbatylo2l7W+Nj78rUIBu7OPgtEBDiw1Tww546qsew9ZoL
	6XaICVvZFGIcENNsFNyvYo+5MxVUVkNeWBemFdH+UVfcM3E5l2BKTjU6ILM65NIe8G8nHxYb8CP
	a4JDY/uu6sxVryOR1eGqZyquPP/6yJnM0HDMKjHSGarDxL//A=
X-Received: by 2002:a05:6871:331c:b0:4a7:20e8:8d1c with SMTP id
 586e51a60fabf-4fda8dd6b9amr4684744fac.27.1797194333509; Sun, 13 Dec 2026
 12:38:53 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com>
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 12:38:17 -0800
X-Gm-Features: Aa3M54pMmz8f2KgOIol09ARlmo0exh1LOuV-NH6vZ_In9QUdDlArCqQCjoT95_I
Message-ID: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 13 Dec 2026 at 12:33, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
> cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
> in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
> 5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
> embedded bcma bus. There is no firmware CPU, the host runs the MAC
> like brcmsmac does. The vendor uses the closed wl.ko.
> I wrote the driver from reverse engineering of the vendor wl.ko
> (disassembly) and from register dumps of the running vendor driver on
I have something similar, but completely clean room, not sure if
disassembly is going to be a problem.
> the same board. No vendor source code was used.
Very big patch, recommend splitting it into:

1. pmb support
2. bcma support
- I have set of patches in
https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
3. small wifi driver.

Naming wise, it doesn't use brcmutil and the structure looks very
b43-like, recommend putting it out of brcm80211, and beside b43, maybe
change the name to b67 like b43?

> What works on both slices:
> - AP mode with hardware beacons and station mode (one interface per
>   slice)
> - HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
> - A-MPDU TX, RX block ack, one TX fifo per access category
> - hardware CCMP keys, multicast after the DTIM beacon
> - channel change inside the band
> - hardware TX power control with the mac80211 power limit
> - monitor mode with the signal per frame
>
> Not done: HE and power save as a station, MU-MIMO, OFDMA,
> beamforming, radar detection, scan of the other band (each slice has
> one fixed band).
>
> I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
> WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
> 275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
> rebind and kmemleak loops are clean.
>
> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?
>
> Questions for this RFC:
> - Is a new driver below brcm80211/ fine, and the name brcmax?
> - Is it ok to keep the PHY init data in the firmware file?
>
> Structure:
> - 1-3: bcm-pmb power domains for the two WLAN slices
> - 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
> - 6-13: bcma support for the embedded WLAN bus and d11 rev 130
> - 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
>   BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
>   The other patches also apply to net-next.
> - 16-25: the driver, split by file to make the review easier. It
>   builds with the last patch.
>
> Wadim Mueller (25):
>   pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
>   dt-bindings: power: brcm,bcm-pmb: Add BCM47622
>   pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
>   dt-bindings: bus: Convert brcm,bus-axi to DT schema
>   dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
>   bcma: host_soc: Add support for an embedded WLAN bus
>   bcma: Translate core addresses through the bus ranges
>   bcma: scan: Fix core revisions of 128 and above
>   bcma: scan: Skip cores with slave port at address 0
>   bcma: Add BCM63178 chip ID
>   bcma: Reset the second master wrapper
>   bcma: core: Pulse FGC after reset on d11 rev 128 to 132
>   bcma: host_soc: Add BCM47622 WLAN bus
>   ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
>   ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
>   wifi: brcmax: add headers for the BCM47622 802.11ax driver
>   wifi: brcmax: add core, firmware and microcode loading
>   wifi: brcmax: add PHY and 20704 radio init
>   wifi: brcmax: add RX calibrations and noise measurement
>   wifi: brcmax: add TX power control
>   wifi: brcmax: add DMA, buffer memory and RX status ring
>   wifi: brcmax: add MAC control, beacons and keys
>   wifi: brcmax: add TX path and rate entries
>   wifi: brcmax: add mac80211 support and debugfs
>   wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
>
>  .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
>  .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
>  .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
>  MAINTAINERS                                   |   7 +
>  arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
>  .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
>  drivers/bcma/Kconfig                          |   4 +-
>  drivers/bcma/core.c                           |  91 +-
>  drivers/bcma/driver_chipcommon.c              |   7 +-
>  drivers/bcma/driver_chipcommon_pmu.c          |   3 +
>  drivers/bcma/host_soc.c                       |  50 +
>  drivers/bcma/main.c                           |  30 +-
>  drivers/bcma/scan.c                           |  79 +-
>  drivers/net/wireless/broadcom/Makefile        |   1 +
>  .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
>  .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
>  .../broadcom/brcm80211/brcmax/Makefile        |   6 +
>  .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
>  .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
>  .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
>  .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
>  .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
>  .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
>  .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
>  .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
>  .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
>  .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
>  .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
>  .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
>  .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
>  .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
>  .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
>  .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
>  .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
>  .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
>  .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
>  drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
>  include/dt-bindings/soc/bcm-pmb.h             |   2 +
>  include/linux/bcma/bcma.h                     |  15 +
>  44 files changed, 9097 insertions(+), 118 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
>  create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
>
>
> base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
> prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
> prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
> prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
> --
> 2.56.1
>
>
