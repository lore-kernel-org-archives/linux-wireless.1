Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161663;
	b=zd3kdn5mjSlu/hpS050W2UiJyUgLBP3uRxW+oLQf9syChqnlDgQkcU/V3V0ItJitk7AW
	 n6gVosTwVhfXmHTdHy7+FrrMExErUIxKj+zISx+TzyT5dQmav/24EzxgTw9OfJiqRPARh
	 XV+23h5JVwIx36GDQ0oBge5awLR5X59j3sbDP3idbl4B+O+V5DkDQf99e4xE9+2QDSWl0
	 K3Vw4UAlqvghojyQmnrPXv/K3JVOOhfe/0Fhp2ENlosw+5kBfwP1hLwPYCINY7nv1Najj
	 EjJhz6uH5aAiFEoDglze46P1UJ7kGlyHVjiwkZVk6U2XpgnuiloQmCALIkJkSK+vIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nBq/3+69ZRwN1mfpBodNrjpIu7vzTwwXR7ZVw5jCMrY=;
	b=R/9dYuJq8CQCeoMG6Zt8+LEBQaG/7YtIhXre+UJCgrvekq47RUMeBQFsCbIhJiw7sMhp
	 XtXul5YaKGcHFPSEKkOVY3ESUCE84biuhY+eBkgeOVs8GP9cq/k8ZykQATgB7VaoAj3bH
	 BlWOV1AE973YXfUE4TI0ScV5CYbaG8njsS2F7k9pPbKKJUOvzESTPVEPbU5n5SQ1xP9HG
	 k2P2TiKYLdlX6P+jsqSVn1SSb6ARCG2pINatkY+3Uxv49X5gxlzE9/TfG0gXInFIGtsrG
	 WwpxW6jHkHn5aJ3mO+badAfUkFq8celNFuMXccEdBHcMQtJ6rW0VccuGZW34nXaqeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRffmCRK;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188DC606A33C
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188DC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRffmCRK
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ceef2408so339759666b.3
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161661; x=1797766461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBq/3+69ZRwN1mfpBodNrjpIu7vzTwwXR7ZVw5jCMrY=;
        b=bRffmCRK0jwoxBu+uA11r0g5M4Doh73T3vwSVo+dR0/JLRAGOeXIIxqeKrY3cSvYNn
         UcALVgCkvVtGgeHBwIFTidT14ec6050U51KDo1cJKFL+mZzKx/DjVdjrSAWS5hfqea7W
         ojKx0xKpZcDQDeu7/Um81Z/LnyWxXdn5OvA3TSOow7HYSRbCID69hdFlUbpE4aYZ5jBQ
         0ooACuMnvE9Q+Lz3TnQX8KbTkeAerXmw3f6wbOmmwvOeKIRmcmSqGAMfxJc0iVn9qqET
         5ZWJ9r4llwWuJut9ek1st2/GZyfmOriAVQse9ycSD6Y8URTXDnX+FHWCyDicD7wCjcnI
         QfaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161661; x=1797766461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nBq/3+69ZRwN1mfpBodNrjpIu7vzTwwXR7ZVw5jCMrY=;
        b=OXeCigwcv9k82XJennt8PaaPKmuC5+0EjuqexR0+Sb/rHpTW5DdxyVB1K/lI1QRNML
         KgFSFdz6xelBMsjjA/4ios7EifPG/b9Ku4AGZ46W5dhPFYyjkFj/9pYgu56NYrT3Mc+w
         wMjKct5tAah4+83cJziLJH17qA5td0+lJ+LVuBvS4urOlikqmXl14Jey0zT6AKlH3OOg
         Xe9dAiYEhFaRCNjBUnaoxjQydAqRQ1ELLAvmHGnFZ6X7XmsZLrSeIZh0Oy/JesSy/cD6
         0LWV3xqqDmm5/CSr79qsABVvcOXSVxDnMKosLTaCCr6ORAbUsh9dlkQnS4H1Hr09ubJl
         laRQ==
X-Gm-Message-State: AB4q+uHyqUolfLhyQ0IxqQTEr4SjgU+H7tQW79pDCmWEkvZd8TZKy1MY
	1/VPMaXN5IlFMBeFqd9Bj/OxSJdXulAQGTPF7d/XvvOeODZuyhO4+vFkcL193353
X-Gm-Gg: AZFdTZff1W802FSIP2yaR9nQ0Ltyyr6IHlLQmyWduHvB+94Fou6CwBunTUpBT2K3y7M
	AtBqzUQ04fSvMgteVe/TjFfR9rmOPdAPf5J1c9DD6BGRyHaUyLZPwTMdSEg1OdBSuor0ZJXZDS/
	yhnUNGzahLhTqB58kaOMEG898OD4UtXSgnX+EeaQlGYQtfu/5x6H+CHNo88BDI2Xmrpq9jH3xzA
	lphAY+XrOud2WBCNRkf6Xzr++zHNa0myTkqRe4cDkejZT1loX4seSz9/nHOHVfZQCbNoSE0MEJM
	V8w8suueh4VyxOMpB1PUHqf2HU8SepPJGgIDPAS7QaqOJLsceK3MG7jclEnsRwnqbSUz43xUJVt
	m0DuYgP81o50AEBfYmqMAPItYMCUQ942+zx8ewOend9Qs4GzEdhbwg/9FcpmjGEuR/nlutki4wY
	WJt7O+kDAOm532F42XpCctuH29kn6blaRcCKD9F6mDu/25wjjZ9UEVwT2oPbv8Mcw37jOyAg6ei
	nbKd7CUqnKSrxRcJ4lujmzJJJkwnuehoZ1/WuoMmFSN0z1yXYJxFpAN2TwwwKT61qBQfhJm9gxz
	lJ3e/UkXvTMP/88wN6OngZcm6Df1
X-Received: by 2002:a17:906:ef0b:b0:c3f:dce3:20c5 with SMTP id a640c23a62f3a-c55f3c00073mr197011966b.44.1797161661371;
        Sun, 13 Dec 2026 03:34:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d83sm58355066b.35.2026.12.13.03.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:21 -0800 (PST)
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
Subject: [RFC PATCH 01/25] pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
Date: Sun, 13 Dec 2026 12:33:36 +0100
Message-ID: <20261213113411.2139181-2-wafgo01@gmail.com>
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

Newer SoCs like the BCM47622 use a different PMB access path and a
different BPCM register layout. Put the domain table, the access
functions and the layout offsets into one match data struct, so a
second backend can be added.

No functional change.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 98 ++++++++++++++++++++++++----------
 1 file changed, 70 insertions(+), 28 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index a72ba26ecf9d..7d6b73e7514b 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -66,13 +66,7 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
-struct bcm_pmb {
-	struct device *dev;
-	void __iomem *base;
-	spinlock_t lock;
-	bool little_endian;
-	struct genpd_onecell_data genpd_onecell_data;
-};
+struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
 	const char * const name;
@@ -81,40 +75,71 @@ struct bcm_pmb_pd_data {
 	u8 device;
 };
 
+struct bcm_pmb_data {
+	const struct bcm_pmb_pd_data *domains;
+	int (*read)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 *val);
+	int (*write)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 val);
+	u16 zone0;		/* byte offset of zone 0 control */
+	u16 zone_size;		/* bytes per zone */
+	u16 sr_control;		/* byte offset of SR control */
+};
+
+struct bcm_pmb {
+	struct device *dev;
+	void __iomem *base;
+	spinlock_t lock;
+	bool little_endian;
+	const struct bcm_pmb_data *data;
+	struct genpd_onecell_data genpd_onecell_data;
+};
+
 struct bcm_pmb_pm_domain {
 	struct bcm_pmb *pmb;
 	const struct bcm_pmb_pd_data *data;
 	struct generic_pm_domain genpd;
 };
 
+static int bcm_pmb_legacy_read(struct bcm_pmb *pmb, int bus, u8 device,
+			       int offset, u32 *val)
+{
+	int err;
+
+	err = bpcm_rd(pmb->base + bus * 0x20, device, offset, val);
+	if (!err)
+		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
+
+	return err;
+}
+
+static int bcm_pmb_legacy_write(struct bcm_pmb *pmb, int bus, u8 device,
+				int offset, u32 val)
+{
+	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
+
+	return bpcm_wr(pmb->base + bus * 0x20, device, offset, val);
+}
+
 static int bcm_pmb_bpcm_read(struct bcm_pmb *pmb, int bus, u8 device,
 			     int offset, u32 *val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_rd(base, device, offset, val);
+	err = pmb->data->read(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
-	if (!err)
-		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
-
 	return err;
 }
 
 static int bcm_pmb_bpcm_write(struct bcm_pmb *pmb, int bus, u8 device,
 			      int offset, u32 val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
-	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
-
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_wr(base, device, offset, val);
+	err = pmb->data->write(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
 	return err;
@@ -127,7 +152,7 @@ static int bcm_pmb_power_off_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -148,7 +173,7 @@ static int bcm_pmb_power_on_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -174,7 +199,7 @@ static int bcm_pmb_power_off_device(struct bcm_pmb *pmb, int bus, u8 device)
 	int err;
 
 	/* Entire device can be powered off by powering off the 0th zone */
-	offset = BPCM_ZONE0 + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -221,11 +246,11 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0xffffffff);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0xffffffff);
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0);
 
 	return err;
 }
@@ -273,7 +298,6 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 static int bcm_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	const struct bcm_pmb_pd_data *table;
 	const struct bcm_pmb_pd_data *e;
 	struct bcm_pmb *pmb;
 	int max_id;
@@ -293,12 +317,12 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 
 	pmb->little_endian = !of_device_is_big_endian(dev->of_node);
 
-	table = of_device_get_match_data(dev);
-	if (!table)
+	pmb->data = of_device_get_match_data(dev);
+	if (!pmb->data)
 		return -EINVAL;
 
 	max_id = 0;
-	for (e = table; e->name; e++)
+	for (e = pmb->data->domains; e->name; e++)
 		max_id = max(max_id, e->id);
 
 	pmb->genpd_onecell_data.num_domains = max_id + 1;
@@ -308,7 +332,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	if (!pmb->genpd_onecell_data.domains)
 		return -ENOMEM;
 
-	for (e = table; e->name; e++) {
+	for (e = pmb->data->domains; e->name; e++) {
 		struct bcm_pmb_pm_domain *pd = devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
 
 		if (!pd)
@@ -333,7 +357,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ .name = "pcie2", .id = BCM_PMB_PCIE2, .bus = 0, .device = 2, },
 	{ .name = "pcie0", .id = BCM_PMB_PCIE0, .bus = 1, .device = 14, },
 	{ .name = "pcie1", .id = BCM_PMB_PCIE1, .bus = 1, .device = 15, },
@@ -341,11 +365,29 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
 	{ },
 };
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
+	.domains = bcm_pmb_bcm4908_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
+static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
+	.domains = bcm_pmb_bcm63138_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
-- 
2.56.1

