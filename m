Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374358;
	b=zhByYplLBQvPi5HRr0DJSV2ZUFZy5vNYT9+wsCdCYCleiI0Trlg7t+wxpJLOp/XRyisi
	 Lp242hHFLHjf2D7R3ITMmrpQccXBdefPO6Om8kLjaUsZJNHjA8ZPQe18pxelfv9CBkFOe
	 q+UhSxPkNGfOKIREt0VqoxEbNW7QygDgiaPOoZdCd2w1EpXFDbWdJne70x4BdqdJm9mf/
	 jvZ+ULmo9jp5ZGDYU9snMmDmdvM+p3UibzJbFMbGvMdxn6I0GOtD18eBbuZ+Qw0ex7e47
	 D5rOp4EWQ5qjcmup4SAo8ud6Dy/amIAAT+JehD+oPkiRRUQWPvm9HZoDHtYOVAkhoWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
	b=yhIFdD/aRe2kZ3thfFsJMEqYVnrzAVUuoqyE92TtyUXdHT8nnpCo+byxhX+IVL20axyD
	 IoPPVzTwGGQqb6YvoiWf0BOYomrc/Q54tqPTfIz/WPDQsNq4ihRw64LmtAsygA4U+8x4c
	 JEz+d+iLgRgFy2hQKdoIy0h9FJQD9JkKFOrdxOc9BJG7zFyy6LsqB1RbgaDovRnCUVwUt
	 W+2OvlAvJf9yuThNVdYa4U2qsGKQBoDDYRz/8K360J7WGqiVTkWwbs43DPRvgxbq6ztQw
	 xgfEGpZVxfmDZU49jOGfRcYPJ32PvRSTAybrVY0kcsGyuL7oRQ+bNY83itj5KBc8vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ka9gGOq9;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03394606A692
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03394606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ka9gGOq9
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1009121f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374356; x=1797979156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
        b=ka9gGOq9QcADnCVQPhuTijHDJ0VHLV4MwI4DKyKxv7UYKSjnoCR15pd0NWyWhN+SIz
         G0j+N+S8Yz4qu3SwCsZMawkCTPExvFsENOOjK0aejNxUD6ilAKwUZPLUiPyQ6T1w764M
         4XGFE0YA8fgw3Ep5UfbJ7EvmXZVT9AhWPDNYQM80kF0PsNxL2HAAD1kVVyFE4FnnpkLM
         rrh1vgkt2kjTbmxzgt7KM26QntHfv8/AXeQBzs0fHvHiWp743Ok8DZLI9ZJYllDN/Flh
         QeHGOEduHdPMkrtMEy29mqIwmHL296Yi9k0JEEsI41ZuMdpx2ZG5WSUh/PsFvr2ET/Es
         3C8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374356; x=1797979156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
        b=DbPzZLbrFRnnInE7FZfUBO0MmergR9Qdj+Lef3bQXwBZGphhGyWR/8Cl3xInQKcnre
         gI+xsUz5hQdbXZyPI4uj5XqhTXXSy6/Z36krwJRsyG4IRgJfT9pc68Niz3acjlLNPPlP
         mw1QYVOjpSiTlxgXYC+J2lwYyGHPWFKGpOWwPdTAAbidMML0QcVz/5KZIC99M2YK8hZe
         3JiQ8+kTS2+nnaN9hHayw0xfN4Yl5oa/M10BrWXzLffgVEHjs8MG7iCXX7XEWieNYTJa
         LcEF3HkmFDDQ8rC35Qz+yTH9zGo+iQY8T4H6xMuxRJxUfFfhYfu6fWFG7JOmirYf4pM8
         5lbA==
X-Gm-Message-State: AB4q+uEHVclclDsNC4N9SsfqCieks/iZaknGDOZVVnTM/VaJ8E8rFALr
	A+oYWp+zuYDl11NYsET18xEAYyURP2cCTC/j+geh64u7bZ/b3eg+kiQro1cYjmFM
X-Gm-Gg: AZFdTZcZmrlBCc5PRK/DYKL+NgPWWDNGcrlkwfs6y8ANM9qvzwJFPeehu8Lw8QUjKgZ
	zcIaikVFUOMZ3w8mlnYLXivAmG1GEMJJNSnHS+cHyK17zUKmvO/6DZcNBykdfjrWGGxlZCfLmP6
	RuH9t+/Om7pdsFLhdTNc0jA53u0gSh5vLBIsTbOBXoGs737Ugz84wu9XlNIJ9sq6e6A3hot/uzB
	XKaoKLREmgYMZDxpKqH59SDwDGDNn4rlzeTPj2oQ2ZYchdTg4zQDlwiwLkWnRkirkpplw4IxV/v
	UUpE6+sHosv6JSVgdfqJEUNbZwE3Px/DUo8MhxH/6it4kCcOZusO+FvKCWxI51tY71rZsblj7iy
	f0NDxpM9lsEGwm5b1nttWHs8DN5yZi9ppfpbXK5vf4rSRkMPeCnWcGvTwdft/ucMOHZ6pjVguq4
	vdLOEFywt2NRTPb7uJzl8mxHpuA6iyNgzzjI+DkfAr1vlEzdit1afypM+IS5Z0kKT86NAVP12aR
	A7AcnpXHCetzwllv2z3rm8XhOuI7dAy6PlLZySiOl/JtclNAJntdNX9/sMIm/wxh5sYLXNguB9p
	igTJlpQCb+KHGkmIpvJ0QpchgJIXLaNmSj57cF1/NenFeyVh
X-Received: by 2002:a05:6000:240a:b0:487:27f9:844 with SMTP id ffacd0b85a97d-4ea5d283609mr1304279f8f.57.1797374356338;
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e78cbsm1392834f8f.55.2026.12.15.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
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
Subject: [PATCH wireless-next v2 04/10] bcma: Translate core addresses through the bus ranges
Date: Tue, 15 Dec 2026 23:39:01 +0100
Message-ID: <20261215223908.177979-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus the enumeration ROM gives addresses of the
internal bus (0x84000000), but the CPU sees the slice at 0x85000000 or
0x86000000. Read the first ranges entry for this bus and translate the
ROM, core and wrapper addresses before they are mapped. A core outside
of the window is skipped.

Other buses are not changed. Northstar also has ranges, but there the
ROM already gives CPU addresses.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c   | 36 ++++++++++++++++++++++++++++++
 drivers/bcma/main.c       |  7 +++++-
 drivers/bcma/scan.c       | 47 +++++++++++++++++++++++++++++++++++++++
 include/linux/bcma/bcma.h |  7 ++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index c2562f177331..bfa533305588 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -205,6 +205,34 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
+				      struct device_node *np)
+{
+	struct of_range_parser parser;
+	struct of_range range;
+	int err;
+
+	err = of_range_parser_init(&parser, np);
+	if (err)
+		return err;
+
+	/* Only the first entry maps the bus window */
+	if (!of_pci_range_parser_one(&parser, &range))
+		return -EINVAL;
+
+	if (range.cpu_addr == OF_BAD_ADDR || !range.cpu_addr ||
+	    range.cpu_addr > U32_MAX || range.bus_addr > U32_MAX ||
+	    range.size < BCMA_CORE_SIZE || range.size > U32_MAX ||
+	    range.cpu_addr + range.size - 1 > U32_MAX)
+		return -EINVAL;
+
+	bus->range_bus = range.bus_addr;
+	bus->range_cpu = range.cpu_addr;
+	bus->range_size = range.size;
+
+	return 0;
+}
+
 static int bcma_host_soc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -233,6 +261,14 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	if (data)
 		bus->embedded_wlan = data->embedded_wlan;
 
+	if (bus->embedded_wlan) {
+		err = bcma_host_soc_parse_ranges(bus, np);
+		if (err) {
+			dev_err(dev, "invalid ranges: %d\n", err);
+			goto err_unmap_mmio;
+		}
+	}
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..98a3a01762ae 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -161,7 +161,9 @@ static int bcma_of_irq_parse(struct device *parent,
 			     struct bcma_device *core,
 			     struct of_phandle_args *out_irq, int num)
 {
+	struct bcma_bus *bus = core->bus;
 	__be32 laddr[1];
+	u32 addr = core->addr;
 	int rc;
 
 	if (core->dev.of_node) {
@@ -174,7 +176,10 @@ static int bcma_of_irq_parse(struct device *parent,
 	out_irq->args_count = 1;
 	out_irq->args[0] = num;
 
-	laddr[0] = cpu_to_be32(core->addr);
+	/* interrupt-map uses the bus address, like ranges */
+	if (bus->range_size)
+		addr = addr - bus->range_cpu + bus->range_bus;
+	laddr[0] = cpu_to_be32(addr);
 	return of_irq_parse_raw(laddr, out_irq);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..5bbc70dbdc47 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -153,6 +153,43 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 				       addr);
 }
 
+/* Returns the CPU address, or 0 if addr is outside the bus window */
+static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
+{
+	if (!bus->range_size)
+		return addr;
+	if (addr < bus->range_bus ||
+	    addr - bus->range_bus > bus->range_size - BCMA_CORE_SIZE)
+		return 0;
+	return addr - bus->range_bus + bus->range_cpu;
+}
+
+static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
+{
+	int i;
+
+	core->addr = bcma_scan_xlate(bus, core->addr);
+	if (!core->addr)
+		goto out;
+
+	/* Extra slave ports outside the window are not used, just drop them */
+	for (i = 0; i < ARRAY_SIZE(core->addr_s); i++)
+		if (core->addr_s[i])
+			core->addr_s[i] = bcma_scan_xlate(bus, core->addr_s[i]);
+
+	if (core->wrap) {
+		core->wrap = bcma_scan_xlate(bus, core->wrap);
+		if (!core->wrap)
+			goto out;
+	}
+
+	return 0;
+out:
+	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
+		  core->id.id);
+	return -ENXIO;
+}
+
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
 	u32 ent = readl(*eromptr);
@@ -419,6 +456,11 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		}
 	}
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		int err = bcma_scan_xlate_core(bus, core);
+
+		if (err)
+			return err;
+
 		core->io_addr = ioremap(core->addr, BCMA_CORE_SIZE);
 		if (!core->io_addr)
 			return -ENOMEM;
@@ -466,6 +508,11 @@ int bcma_bus_scan(struct bcma_bus *bus)
 
 	erombase = bcma_scan_read32(bus, BCMA_CC_EROM);
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		if (!erombase)
+			return -EINVAL;
+		erombase = bcma_scan_xlate(bus, erombase);
+		if (!erombase)
+			return -EINVAL;
 		eromptr = ioremap(erombase, BCMA_CORE_SIZE);
 		if (!eromptr)
 			return -ENOMEM;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index f71e96b53121..b7e79176dd3b 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -348,6 +348,13 @@ struct bcma_bus {
 	 */
 	bool embedded_wlan;
 
+	/* BCMA_HOSTTYPE_SOC only: window to map EROM addresses to CPU
+	 * addresses, unused if range_size is 0.
+	 */
+	u32 range_bus;
+	u32 range_cpu;
+	u32 range_size;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

