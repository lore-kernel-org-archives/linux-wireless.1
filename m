Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161686;
	b=lKOsW69T1Qe4OjB1JRW2JxRoVAxhqwHKtVdGMQMB/4MFJXoasdjBL/F8n+aMqyVZZZGT
	 eWcqTFmCyJXdVjVc+EzC2NQsB0bLH0RmBypOodlsVpNU30im//ISgr0MBKg7/AFdpX4uA
	 iadd0nmVyaPp8m7Ln33QK25MFY/Nzsq3AUtItOsNNqbYKpLP1EszthtrDef57TDeZE8mc
	 Dsax3fZwe8WssxV8hlVqvtKksaQ81U+CduXs1g4X7/chr8LdHlixhvoyAfZlQ8pO+5x4i
	 OH0awmoJ4fQt6eTdWS1KiTvpzrg1bgQSp2zhm8MiAG+ogxeW7I9zvMn4WpxSOmRdJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
	b=BTFz9E55yCV3JkEclUEEYBwTTaju1j0BshdqYndNFJKnOcgaD7HxlilRgd15Ywq4WSGG
	 AqV0KyVNWMscjgNLBniEs5d0ezVuNE9gHTD6Fqws3qTCuix+7sm7cX8bfHZL0tarXSiwD
	 vJpOpwWo1ckSwM0LIqX5Uqj3a8B77xjQeKQF5/BVyPclCEeZx5GH9SSHAHKkyCwY7OfkV
	 dvKMrJG3nB2SqPjXv+5GgwPvhflnwY0ZDaxeMwBb1TQGTflq3eZzNutSZH4bgOwSK6fnK
	 jvZ9XcD5Go2kn4ERaI7HGPkLNmk9R/o76fhL6pGOATVJzXx1aWEgXl6NUC/6ZlT9aCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NWU4G/Vz";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2BE60A5BC4
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2BE60A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWU4G/Vz
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2569932a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161684; x=1797766484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=NWU4G/VzLfuyIPDBA6i7v4q4Uf/8ysUSmeeRaJmNMK+Et4zlC9n7WqBBdBEVALsQ0y
         RSLKM1h7FeP1AVWsXGW9KiFCVG4NKWXRnhznfmmmIzpESmqpUCRWWZXqcjk5zVJYcBXL
         ldtsVIFYwuqkLag4IQAL0YyJXEcPZvbny8Y8gZW2Qw0lwyGObdb4wfv1SaTHLWEY0h0G
         wBdhheVuEoWLyD+mRXBBx2dz7N3Vti9ZqAjgtUDdRn9RFUzvFrgmOpeO5zA5UAJmh1eE
         UP7BX0XT6PEV7mcRNwDIt2YrXKx8CzCRo/dLxdaWEKg2sANgXgvFHdlKM63fRJ2pNx6R
         loeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161684; x=1797766484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=15JDs+WtBif4nf+owz8ZmS4+/TMleRQOGDGQcel9ChtYNBXBmRtBf5joh7Rm1xnmSy
         8XHeJK9dk+1nbck8aApqLNprr2voLzhktwsMMtOUZRS4ltPtEd/+pFA3HedRF8O/+AnU
         IB/nHvvgc1WsUymdQUKAgOIesZ5Ro19rQ1vTmsnJahh2jIusCp+2eMTUvBw4fs/gtJ+L
         8CISMAlELa3HBQtjFp0f1GG/EpeAiGPi0IojQ+J47fO6sXm+rFN8Rtjo38QKAoiPbwBU
         iR1eKb2V/jo2v5Cjd0rodDTXuws/tFJfEKHgCx6WD1jeTABVDz8XzCwo/E7vXH4cKv5w
         x+nQ==
X-Gm-Message-State: AB4q+uGW4DJSySJdp3Iyy2QJH4zcRUwloZCC0cCY9mJliTG9nFyBIKJt
	zzUfYUx+nmGIduxhlYz84gRhCrK4hi7gKr4KsYvpZyuQZsKxQLaAQqJs2gvhDyhR
X-Gm-Gg: AZFdTZd85s58/qI3JTLeGmtc2TZt3PboW6o9LA7GN6yisq3YZpQGQOPOmh5hFE4E8Oj
	Y5D9d94m8+FnFxM097aq9yFjR+q4C/deRfoWvKYHlURpbTvrE5Rqn/p+I/FKJl8eu+a0luZ6EdJ
	j3NPmjfyeYG/o0HlDQm8LXgMDZC5OkZQIeeluZzTUx3SHGrmmQuJecrDI7lClPQaBOoK+0GIyVl
	F9YGZ5VVPcnQWRcTqoYRSKPke3iFWCSSORAqEIFWzgCZW5nihNSqkZoAAQOV7T273QKKe9DBLbo
	AStvsxqxqm2IIhUAlSqdnZQ9fPfdieWP9I6+ydP2nOKpNyI9Ifu01uSzzRyyNN9BkMxiMzLGq3k
	TV1rAKNx9gsk59A1qdROtvE2YWMoN6KziGvRNljLvlc3eNnsAjPpIArwnvWUHlyphcD3cs1NJWm
	pnCIwnQETaeu5ROO7hmBBov+lcDgxbz+x/ly+ylabVp8YHmiZx0S8adXEtnRJYVgU/452Bh5HGc
	MGk9zgz2rVkzmLj1MilynzLe2VITuZ4a4yOLMnns8bxT3RipmGDbkaj/8RoNfCMvH/BLstGr6/W
	Mb+uA+/03RzAvuMwgVOk0Gc6oQ==
X-Received: by 2002:a05:6402:440b:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6c44db914damr1080769a12.18.1797161684007;
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1032954a12.1.2026.12.13.03.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:43 -0800 (PST)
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
Subject: [RFC PATCH 15/25] ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
Date: Sun, 13 Dec 2026 12:33:50 +0100
Message-ID: <20261213113411.2139181-16-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add the PMB power controller and the two WLAN slices as bcma buses,
with their power domain and the D11 MAC interrupt. Enable both on the
RT-AX56U.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 37 +++++++++++++++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |  8 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 4e9fc2a85b26..760cf136e084 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/soc/bcm-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -102,6 +103,12 @@ psci {
 		method = "smc";
 	};
 
+	pmb: power-controller@80320100 {
+		compatible = "brcm,bcm47622-pmb";
+		reg = <0x80320100 0x20>;
+		#power-domain-cells = <1>;
+	};
+
 	mdio: mdio@80411300 {
 		compatible = "brcm,unimac-mdio";
 		reg = <0x80411300 0x10>;
@@ -129,6 +136,36 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	wlan0_axi: axi@85000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x85000000 0x1000>;
+		ranges = <0x84000000 0x85000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN0>;
+		status = "disabled";
+	};
+
+	wlan1_axi: axi@86000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x86000000 0x1000>;
+		ranges = <0x84000000 0x86000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN1>;
+		status = "disabled";
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
index 329b79bbcb1c..d36a574d6b1a 100644
--- a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -148,3 +148,11 @@ partition@f700000 {
 		};
 	};
 };
+
+&wlan0_axi {
+	status = "okay";
+};
+
+&wlan1_axi {
+	status = "okay";
+};
-- 
2.56.1

