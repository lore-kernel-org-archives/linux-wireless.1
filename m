Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427398;
	b=corLxDo53faIxnrjG3Fhbkm+ZuvBl/ZFms1IqldGy46tDGzorqnwlN0reFrRSbkSyafa
	 zfFht0AGQNgGGU39stCBHcL4YzQzr3k5iWho/H6ySt373DYvfUXJXCFScliL3DOoQLXaK
	 zLH1N1lFVHtNsyJIgSf1OMpR5SKfMSNohpeFlitn3glL90KyUrcg6eBgQO8x+1fcJliEg
	 4d/8iAcbVl4FVEOBYy/egpSozkhc5hszhsCT9iUSmHMkdd3tLkWarwtIR0BOcw+zyYWTq
	 yscNff5pfc+FILPwBt23Pq00Cagr4FOQg1Q0J1noGrNKdSEMTHETiQ6X7vCLDrBF3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
	b=zAOa2hE44AFuFZ8RouWDNK/u1DrUESGvPJ4YDUv5d1bPxokSFF0r4M0RMqyITabTlzkS
	 m/lOL3iK3Tugg0QRgI+LOPTrqOEjPgjjN20NLk7rpE/6nMNHq1Zdz7tj+gfRNljn8iXPz
	 vEuoi8RhwUYTObFOFJZ3KWSPdTO8B6eZ+UCI6+JVOJI/pfA1jmIj4ztdP96KPE5iP+wD7
	 b1MpqEahoz3B1pIlmaMJXOo8q8aa3Rm2RUfjy0l4IoTHAX+g2QPqyaud4ndoBL7n8xQdQ
	 fshZomaMQnsy74AqypddycnY4nO76014nwoiWVBxRTuzkRhLp8O5ssfPVkLC5WoWtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Ror8u3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D3D606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 23:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Ror8u3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso1972592eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 15:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796427397; x=1797032197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
        b=s3Ror8u3wXMpw3GUCR38r0AjgvcojKDhFq859Roa4Lv/6sYj9OmthstPBwrj/6mKgn
         w5DbyAgHw6xCctypbIHJDFKQf46WVYPk7DWFPISKYgTRwXC1Emb+QtXPSJrWwL5ZQeKh
         8ltcN+Gfqq/KMIK9yfhVrCyMbDVOVXGcb+vdCSsWe4qrqfVtUQ8ZbOkySDFbGRt0xiHR
         l5+JxsLT2VhQewt2x/tfmxGDvtOULVri/RvfpOBGxBcqsDqA1weP78nBzMJkMm7UENHp
         lZZULk+PVB3w7xhwLx8iLbSNhtnFYHR5tE/vsu9NaA4MPUQZhqccwGM1fXZNttQBx4hu
         KjHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427397; x=1797032197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
        b=nDg9SkyDNhmfjZg8eO54+W32xS0Ng+ezqwqJeD3wejkoHzUtIb2SVH4mtF2HWfvnwh
         lW/R/ZHlQ+FWbTJC5IeMFUeCsYpZoCo4SiUw/BIdmDdjVPjY5POS1EDpxzLkFHMS4V86
         Xp0ECEoSBfAnPitY/DtF6cSs7434DIASCX72PPnOe+gygiVnEvoN4HLi8qSUeu8+5A0x
         oxv9mj+AvIMg0At+QMDjrIARb0gJj+kOXRortXaJEGf8T7s/nTRmHbMRk06SksWIIzSQ
         TPKVwSuOj5GasHF6SpIKkJHfY4cSOCVCbJdF74xU8Td9InPZpWW2VYetL7q9+uRXupwO
         lHLA==
X-Gm-Message-State: AB4q+uEcDdKZkeJLEHFl4/+lFroGMLlPUuiO7rR1/nZ7zvGClckugRHy
	CZkACkvxCz+PsXpavJNK/qW1NI/NOt0LJ5bY1Gv2WPZUvPGt6zCiDQTU
X-Gm-Gg: AZFdTZf47wXPU0zWfnv/nS/gcvUvQBGUD7TbawxUaD0ykFYqepxd9I023ssRVNQItWi
	qAvhRMIEEePvh2fhuPCl3N82kUpeTDBy6fQUsWx66G2DjOdiu+h6iUhcoKOddd6JoQ1tkyUqXC5
	+xMTkRbx1m8ERgz9jRIH8M3PSH15UcuUwymS9ee5ngGG4NESTApDTY+P5CAkp59CLrhFSqzmBLv
	TzSTGmPKEpdz1e0GHBhsHIjyTgZqTYjMwbbTtsIRmnqj2RvEcmvf56HwDTtPzuL7Jg0dYHImYZW
	43K3ixUFey4GYzjD03m/jkAja+fG4jsKFbR9tE+BmLy+df/+8kd3/cofgk3nHhmKCcvgHfT6GL6
	inXvXYWjnriItDb1QMWKwWIa1LjoB8cBNXOU1ZbQ1Pe+O3aBy0A4f48OnrwvZ/YFu+XPFB01hUn
	fJ3rwX06V55RH4suziQPCqEi/uyVt+F01PlHCdXXRdRlUOsG4Nib2QprrNN7lOCXxAz4BzepC5d
	CaZVxeyWzxUu2mQCWRE208BfVkpm1ot/hnHxsziuRe7fWSqmJpGNS/P2L/PURezpWHwEH8ezm7q
	HaDPPZwmWw9/JCgOYNCipw==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr3283474eec.21.1796427397013;
        Fri, 04 Dec 2026 15:36:37 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:bf02:eff9::31f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm10476150eec.17.2026.12.04.15.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:36 -0800 (PST)
From: Augusto Carneiro <gutoohk@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Augusto Carneiro <gutoohk@gmail.com>
Subject: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Fri,  4 Dec 2026 20:36:11 -0300
Message-ID: <20261204233611.3062683-1-gutoohk@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the HP Laptop 17-by4xxx with an RTL8821CE, the firmware repeatedly
fails to leave deep LPS, logging the following every 2-4 seconds:

  rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state

Each failure briefly stalls traffic, which shows up as audible dropouts
in real-time audio such as video calls. On the affected machine about
19,000 of these messages were logged in 24 hours, with good signal
(-37 dBm on 5 GHz).

Setting rtw88_core.disable_lps_deep=y and rtw88_pci.disable_aspm=y
makes the errors stop, so add a DMI quirk that applies both
automatically, as is already done for other HP models.

Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, RTL8821CE, firmware
24.11.0) running 7.2.11 with this change applied: with no module
options set, both parameters read Y after probe, and no "failed to
leave lps state" messages were logged in 45 minutes of use. Only the
combination of both quirks was tested, not each one alone.

The problem was diagnosed and this patch prepared with the help of an
AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
reviewed and tested it.

Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d612a6b3a..5e0ef0edf 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1810,6 +1810,16 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "HP Laptop 17-by4xxx",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 17-by4xxx"),
+		},
+		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
+					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
+	},
 	{
 		.callback = rtw_pci_disable_caps,
 		.ident = "ASUS TUF Gaming A15 FA506II",
-- 
2.56.0

