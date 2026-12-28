Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462425;
	b=zSRhNtsJaOFnzptbbjxmQjsV6eixUUBknV+e1Nr2KakGgdkUd6V2olgup8V9+1wHcePe
	 eovhPdJuWQAV531TGryijzEHyXEk3d8SIpwM+zO7mMk2I7/CEimpdYmWZeCU8e9gQloQn
	 Hprp0WCHJZAdes2CsCtisz/KMaomTd5kMcCcd3hGI15y8arpTit9PrQXZc3OR1XDF2oKm
	 7m7pgy4ojIdSqJ75/avVKBb6NzB614pTEr3aJckdMDEGY+WT7/cyODX4JKw2IIYR/1igL
	 MNQlhWMwIaoZye2jabXNAUC7ATaragMUom4Hh61oSiNl36USF2JRvHoPkDX4Q2+Nsrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
	b=kFwMUW6bGa483WEk0ldF4Svom/V6FvRhQVvKNYD5gDjbKxDIk7LP3D/UdVMUB29zfEFI
	 0I+SZm5Z02Sqx4EBeLPpl2wSIkJ1kHWpWEcBr+2YtWB+9eqIZ/SG67QbSPEcf8hQI0J/f
	 NSI7iLxgNSUUJ6vH7yAXXuftfnPpmGk+NmVQEBqYP/qtK6+Mjo9EAB3HMdbhfHPhS+tiz
	 VxiVZjIC+/Tc/JYJYvVKPSEJkueLIl1AARsG8rl14qj5RDxlYVQ03Vb9eLTa6M9hCMluf
	 ifwYu+qaB8Gr5KsfCnV/ZejU2E94Ko6G9kA4UgyEFYK96sKk9r2bOdNNBhsDJ+kHrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkMZfhWm;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13398606A68A
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13398606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkMZfhWm
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so8220041eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 04:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462424; x=1799067224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
        b=gkMZfhWmSHht4oPBbZswieixu8MgrVLGjrkZA1COzmvyzhNzXXDPKeZ+JyNrt/HLVq
         SzB/QLHR607HEi928EL8T6uSd9mdMDyKfF2v/hTyia+8+7seCU1Bl29HW3HJZ8+ZAMik
         BON9eql99onfEIlCRZMYMg7Pwdp4frdNxK4Suf7kVAZjvrNAjRDG8rCwlcbYF0e0Ownv
         dmrN2cnTSLUV4ChfjWRHMgahZpgkj65QN5qFiu0s5VJ2L3irpFEPbRQjAaxebe0SXLj4
         TZisZOr1PI1ZQ7wZbkNSFDM7hv9fdIWVm8QoUL5uxZ9RhNAW7p/2OIC7ZaB5blLkJ7Yd
         POKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462424; x=1799067224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fJW3vQRzY0N/ofI+l+wMIdPtDncsYSi16+wJ+L7Ux4=;
        b=kzryjipzC4yF+Yr/UjU2G+G9GY0HJ9lcpY8b3fXsBZvNbFNCAKYfK1I/Cbvq8YoFEL
         7Zix25VNeQaZ3C4+gCXskymRN818hV02gmtCoORuNZ5CbBYcJcN0Q2EV98GqJilcj9jy
         TqQwFIKSQWTddSYUxD+oTJcQTw4C34HOB4M0lkMDG+rjsIlwa0yDyCMuWMqZo1zNYoHS
         WOx9qfuu/xfxyWRiMxUHJ6PO+xQL1fGdzovv4WW3GhAfNoK6K+8ZPIUITXNiqd3A87nI
         saGo1N2slwtOl642oJnvkj6ujH/3umIMqJOpiIZTxLNnWIifX46i3mm9ZeSbt9kLCtU3
         o2vA==
X-Gm-Message-State: AB4q+uEA1Hp7o6yVy0nJmYNZ8QsWnY5DAMIRcCaALK8iNViVHRSmcNpo
	FWT9Ps9QtW9ew9QhSjC1MV4so8xmLv74rPRK+qTqW1Moi7FyPiQkqsxQdwBkYHQuoUM=
X-Gm-Gg: AZFdTZcomRmnBcHq+Fr1erbE/9o5MUP02sD2XPOHOo5nWlhjiU9GPCBWd4CsOWizuCc
	L2wy5qygEde8UYigZ8x2AbL6ewhVclrWLmjmnHAS9J7zdl4BOj1qMjw2cXPFXmo2fiMpFzj/cOM
	GQ8mPTU16ay8wxJHOY9htnyUnkVcFD0wH96MhQ72k3p4Nb67zMuUB3xyccdNO6+uQLnBr99UU7B
	+Pd46SNdApRb6K6gGIvEsyii+hcxiRL+3WsSLE4SBVBCaKiMASZoXGupOc1pmhRD6B/HdLjGEa/
	KLvKS5NfuVeXuEgJPmHdooq6ZuZcgpfZ8xEfamwrf8ZZjeECT9iDR4+6amnAuEnI0DdZAYQjnHQ
	9ybo2VQoLdo3tRoge6cYEpG42WW0GUibi9vaYokZXjLZgNVMi+BIhY1xOHChNiB7ObGRZnOXD0n
	6ONklhzAYYRDDT19+GNFbBjY/qAprEWTYknXPUGzJdZyR8Fw0kMdNzU6rv6/B/xjcQYA0RsIYAU
	HyRYiQLpqvP3uzeAyeyH8uFp8JLUOCQ+4eQHr7KRBM9GzzmIkVY3/gl6M9uD3O4hTp8bFxW+lqw
	iAXY2s9Xv1dPMNe1FkBwl7JYi6/EMHmqxOd2Lj1pmfpFz3dqZjrcTyvsyxtmEDBbStNi
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr31810899eec.11.1798462424154;
        Mon, 28 Dec 2026 04:53:44 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm59474900eec.1.2026.12.28.04.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:53:43 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hans de Goede <hansg@kernel.org>
Subject: [PATCH wireless-next 2/2] wifi: brcmfmac: Add DMI nvram filename quirk for Mobile Demand Flex10
Date: Mon, 28 Dec 2026 08:53:33 -0400
Message-ID: <20261228125333.2845252-2-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228125333.2845252-1-mateusseiboth@gmail.com>
References: <20261228125333.2845252-1-mateusseiboth@gmail.com>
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

The first Mobile Demand Flex10 is a rugged Bay Trail tablet with a
BCM43241B4 SDIO Wi-Fi chip. It has no nvram in an EFI variable and its
DMI strings are all "To be filled by O.E.M." / "Aptio CRB", so
brcmfmac finds no nvram file and the firmware load fails with
"HT Avail timeout".

The Advantech MICA-071 rugged tablet has the same chip with the same
37.4 MHz crystal, and its nvram is already in linux-firmware. With
that nvram, Wi-Fi on the Flex10 is detected and connects. Add a DMI
quirk that points the Flex10 at it. The sys_vendor and board_name
strings are generic, so also match on the BIOS version and date; the
entry is only used for a BCM43241 rev 5, as brcmfmac also checks the
chip id and revision.

Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/407
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---

Notes:
    Tested by the reporter on the Flex10 (Wi-Fi is detected and works) with
    a downstream 7.2.15 based kernel that carries this change. On linux-next
    itself the change was only compile checked.

 .../broadcom/brcm80211/brcmfmac/dmi.c         | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
index 0169dd6fc..a35c08a00 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
@@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
 };
 
+/* The first Mobile Demand Flex10 has a BCM43241B4 with a 37.4 MHz crystal,
+ * like the Advantech MICA-071 rugged tablet, whose nvram is already in
+ * linux-firmware, so use that.
+ */
+static const struct brcmf_dmi_data mobiledemand_flex10_data = {
+	BRCM_CC_43241_CHIP_ID, 5, "Advantech-MICA-071"
+};
+
 /* The Mobile Demand Flex10A uses the exact same nvram file as the
  * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
  * already in linux-firmware we just point to that here.
@@ -170,6 +178,17 @@ static const struct dmi_system_id dmi_platform_data[] = {
 		},
 		.driver_data = (void *)&meegopad_t08_data,
 	},
+	{
+		/* Mobile Demand Flex10 rugged tablet, first (Bay Trail) model */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "To be filled by O.E.M."),
+			DMI_MATCH(DMI_BOARD_NAME, "Aptio CRB"),
+			/* Above strings are too generic, also match on BIOS version and date */
+			DMI_MATCH(DMI_BIOS_VERSION, "5.6.5"),
+			DMI_MATCH(DMI_BIOS_DATE, "03/28/2014"),
+		},
+		.driver_data = (void *)&mobiledemand_flex10_data,
+	},
 	{
 		/* Mobile Demand Flex10A rugged tablet */
 		.matches = {
-- 
2.56.1

