Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032246;
	b=MQazNVPrD9gKu2w8I5d+QK0CfI/Ov20IZ6RXsGhZnTJJNuv9yc/u9hropeAreI/MXqD+
	 5mtE3hBRsMF57mb7+JS3mvoYJ9hmkNX3JDUBZBwkhfftwOBpQcyuVTOI0nWxSyVcN9IzR
	 0Tfp3F0sYXgt6gx4rNX8hFyTLTiZm06ffjftU7Sr3j77MwoRuqIof1rDm+AN5PIwLP5JC
	 XdBLtBS0aGEGLvo20/pMhMvBcu9XEK3Yku4FjN4JppEw1m20Q9HyTsJ5zMm0lcGlvzBk0
	 staZLZ3ic+XpcFk8bRgX9tTWlGDBVJhRrS/yaCTXL3CNOrrM6n98vPogUoVU4ATeFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=954VlH9Mhn3YFlGvryM7iglv0akZZ5VZjjVF6RKilxE=;
	b=EeTgBFNqXCyCLC5DQBO8S69lzWud7fwQdV2klrlmqbu6ckrasL4qD677j8x8r9/2tDRq
	 wwX7cuxeuB35SptoSRH5nArqKfN4rsPN31hbjIwONpLQuGMLUrROKWlCHwyDyRfMt/iQt
	 tCaQxDGyXLHRV75aMzmaiDaiV9r6kbvmdQtQClU1a1tPWzau3QhKHRe2JP15meZJ4WeIb
	 LumZydp7vClHQB7nNZQUSJzfu0s4ovVUpdaRiOJ0KvozQaXmyoYptNqFxmLwU5BNdrMx8
	 LiRQ/HuxmzEk+UeUxY0rF8V2cEOftfCYx8nuaNAco9Nhil1T9vR7xOsqhEVR7aDa1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2PaaYmJ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B744606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B744606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2PaaYmJ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b467581b98so95643005e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032245; x=1796637045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=954VlH9Mhn3YFlGvryM7iglv0akZZ5VZjjVF6RKilxE=;
        b=s2PaaYmJDbpjuNA2IVtrBetkTa2NKYAVrelHyvBumiZH02CuVSvQUMcBElYH5j4z+H
         CPbc1tz107xyXiVzO2mxFdqapPpUyxfVDgBIxJun3YQvtxKYW3VfJc5joSWiYmj1Q9KP
         tWDGesxei7Xru1OGfFjThkCEWNNyZLpds6URbN/OseB3MSRVt35HSqbcR8wxBNSVNQBj
         iqKnuNXM7KSr7liOp63RNqj+6lC7xiTC905Nudq/AnXnPCufhK8jKAU+mFc3oGtM7G+W
         CESR/nIcvmkhwvYDDhm+BROessuJ6dj/6Zq05t+VVgd9vAr8rzJjLEijhGAA2twkebkr
         UxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032245; x=1796637045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=954VlH9Mhn3YFlGvryM7iglv0akZZ5VZjjVF6RKilxE=;
        b=BLdK0UnMTNP0hE62ZfxDH8fl5XgYAvlnq1mKuz5A05PaHPIZ2/hBxcA3og2gr18Cna
         27YMWY0DM0+jb0qmQvpz8HJd/kqC7ckD1Jco029JikEz4Ae5YhLck/x7nBjcg8+zdQ/a
         DyDN6s4xNb3YLSNDYA4qFH4y5zXg+Ks5jdhx1BgFZM5z/B6qlSQQmy3UWhEuBrF96UK5
         nvtTpBQfE5OYjlQrO2tcJBMS1bWEQmMZJf5zAkPpEeq8eaTmRbaX7ZLsRFW/kOeu+wZx
         JXgIuvzMHD+G6dFYXZvr/dAIuGDKtpvNIlq7w2Ohe9t/j1qAMhNze9U8rWGVFymLwGU2
         m86w==
X-Gm-Message-State: APuU4Z+mLkZU2/A3w/97gBbTK2S88YXMogjXqjckm0W1MB4ID4fwNHj8
	n3zxER0OQ8bMJ5+5SUo+fjOwOUVr7btambtW6zuVuwhunEz0MU28glwT
X-Gm-Gg: AZFdTZeiRNfLk/rjpidwnFL3bYphzDPzDENHOsmeARQV3woQtRSE/o4tXej7Kvx0e4o
	GQs7QnhehnAnyiuEOkjbY34g6/UKSqcr0jZR6C50eufGpbpFFPxik/CCqsCCLxjGEFsIQBa5mZc
	T4PSWp+2NN7qxndAKjtzB1k8VqNsbExPyb4GlIebzH9TATr2k3jpv64BZjxxVoyv+RG8YMqELfJ
	UM6wWD6A0zAJ0refDKxG1JF5746DFhzVFTzNy2pqYnuH+GyHHlGWdiwUn1AQ3rYo+VFH1UIRu33
	K/s0SWpmKh1jdIvWi4Gn2/+E20wPLxxP9PueDLqIofsDRSzK5AMxDgGx3IpnzLdL9/qrz0FefI+
	LXDtYmxq3Pe2FWEtkjy/twzXAkEDdyOl3Z9kW1y84AJSBTY8QbMtiPwzPbchLza9E6xNhyfWHab
	AXm0LI7KBdFVBnSNOdngiZ4GHFLGXiXI4XljFCVotf/am4khQ/bCiVBLNhAo8VZO5b2zBZdcy9q
	UMSehyjjTw1xir2akHq4c74DKPv9ZWAQa9Ug29GFkRbHRCXZTUh6ygPjYsyz4ZWURFRSqINrbxp
	QYb3NiZfWefLsrlQ80vowu2PKIRdFMTzQST3r6cAXDMoNUhArHfP//Umd+MA4ZNuJlqzMuhYZvj
	ktda7lb07bxb5fnPbvvkzGnYg3UAmmh/RlduvSurfBhpqCnQeIFSIdWKoQsaCfm7otX1g3M5SpU
	41pe0CWTjHwQmqeXR5WCvbGoDG8bNQjrRsVFDgYoxXpEFk3rq3BU8e
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr657080385e9.2.1796032244742;
        Mon, 30 Nov 2026 01:50:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:44 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 0/9] wifi: ath6kl: add AR6006 hw1.1 (QCA6006) support
Date: Mon, 30 Nov 2026 10:50:33 +0100
Message-ID: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series adds the AR6006 hw1.1 (QCA6006, USB 0cf3:9372) to ath6kl.
The chip is the third radio of the Xiaomi AIoT AC2350 router and its
second 2.4 GHz radio. The router runs OpenWrt on a big-endian QCA9563.

It depends on the big-endian fixes sent earlier:
https://lore.kernel.org/r/20261129154710.86640-1-pepe.schlehofer@gmail.com

The series ran on that router with OpenWrt 25.12, backported to its
backports 6.18.55 tree. The MAC address and the 2.4 GHz limit came
from the device tree, added at runtime to the existing node of the
USB port. The firmware booted, station mode joined a WPA2 network and
got a DHCP lease, and AP mode associated a WPA2 client with unicast
data both ways. Further runs took the MAC address from an nvmem cell,
went through a deferred probe and let the firmware connect on a
channel outside the limit, which the driver rejected. I only had one
ath6kl device available, so I could not test two devices at the same
time. Suspend/resume and firmware recovery were not tested either.

Patch 4 gives every device its own band and channel copies, so the
device tree limit in patch 8 does not touch other ath6kl devices.
Patches 5, 6 and 8 add a device tree binding, the MAC address from the
device tree and ieee80211-freq-limit. Patch 7 fixes an old NULL
dereference for a connection on a frequency that has no channel, which
a dropped band makes more likely. The USB ID comes last, so no bisect
point binds the driver to the chip early.

HT is not advertised to cfg80211 because this firmware does not
provide RSN-CAP-OVERRIDE. The firmware nevertheless selected HT
rates in station mode, while the AP ran without HT. The vendor
driver sets the RSN capabilities with a separate command, which
could be added later.

The firmware is not in linux-firmware. I asked Qualcomm about it here:
https://lore.kernel.org/r/20261129142154.53536-1-pepe.schlehofer@gmail.com

The binding passes dt_binding_check. All patches build without
warnings with W=1 and sparse for big- and little-endian MIPS.

Josef Schlehofer (9):
  wifi: ath6kl: add AR6006 hw1.1 support
  wifi: ath6kl: handle the AR6006 WMI layout
  wifi: ath6kl: ignore AR6006 regulatory domain events
  wifi: ath6kl: use per-device band and channel copies
  dt-bindings: net: wireless: add QCA6006 binding
  wifi: ath6kl: take the AR6006 MAC address from DT
  wifi: ath6kl: handle unsupported connection frequencies
  wifi: ath6kl: honour ieee80211-freq-limit from DT
  wifi: ath6kl: add QCA6006 USB ID

 .../bindings/net/wireless/qcom,qca6006.yaml   |  56 ++++++++
 MAINTAINERS                                   |   1 +
 drivers/net/wireless/ath/ath6kl/Kconfig       |   4 +-
 drivers/net/wireless/ath/ath6kl/bmi.h         |   1 +
 drivers/net/wireless/ath/ath6kl/cfg80211.c    | 102 +++++++++++---
 drivers/net/wireless/ath/ath6kl/core.c        |  13 ++
 drivers/net/wireless/ath/ath6kl/core.h        |  26 ++++
 drivers/net/wireless/ath/ath6kl/init.c        | 128 ++++++++++++++++--
 drivers/net/wireless/ath/ath6kl/main.c        |  39 +++++-
 drivers/net/wireless/ath/ath6kl/target.h      |   8 +-
 drivers/net/wireless/ath/ath6kl/usb.c         |   6 +-
 drivers/net/wireless/ath/ath6kl/wmi.c         |  88 ++++++++++--
 drivers/net/wireless/ath/ath6kl/wmi.h         |  51 +++++++
 13 files changed, 475 insertions(+), 48 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-patch-id: 89962941e5e2bec4646eadeb25f7429dec473b24
prerequisite-patch-id: 8ef8976331b491b95bde120d4e16f11bb2201feb
prerequisite-patch-id: fce0da8f0fbbba34b79af8437b3842d93af001b6
-- 
2.54.0 (Apple Git-157)

