Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=JIW2t8sdykWbGpvDH8ijEcd5/UuG3/ZwD/DljvQLbegxqXkoVO528AYCMgK1CLE6x85e
	 95RRfO0PcywaJzoS5q9Fzv0d7upOis62S/d3+dZtTLiBxgQfC290q2ZRwZlFAb4yMWXyF
	 gq283KYnL9ALLZBojJy7b0xByydMqVVU2ItIK7uzPZjEQJl/uedOn+ngtoIc9cYNjFCk2
	 7db6shw35ZOR0xy5ROcpl3hV9w8ynIAWz+UUn+ZM0SrHsqVL4UPGEwvccPBZVqBUEvymG
	 37UVuawnfaM8WhA34tI/Xv2Ax8B4cWROn38tHWWUb5S8ou0Gq5wrZQ6DUr/m6WTorJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
	b=mHWCX98xTxX1qUfapKfyp7esHSAp4NDF/Njfm1fdu7kZeBYTTHU9mkfjno/nUUFVfLNK
	 gazOxMPwHWqNK54TYsPtQ2fd+4dp1NXp5mzh7Pg4RbckZTvITG1iGDeX/PcRVPQ+jAqkA
	 PwMVlQ7y+OUGGmEjM3TQY8HlcmTCaAWfCIScYxmtuOS21xXZxafLlHqUUp7wBRq1OB+k5
	 XR+6Q1oByFQ3QLeUGpnTpRAwlP+4DCm/XHvQg5dBum4LzffkjDBRAVkm6zbwfmQZYbSvW
	 1hCS1Wg74l3CBXfW5tX7c7u69xYLltDL1ceUAZVS5zrPXn6nW1KBoCbOBIcJQX3VT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sp3pYrgR;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772D360A5BD4
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772D360A5BD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sp3pYrgR
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1243492a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955711; x=1798560511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=Sp3pYrgR1yXqDnbZiGuRghtJZtjx0/SLCw2565+JkSnzIl5Dwlsxq7ZeopVxOPEYLn
         pJDlEF52rIFfqucYFRpxBEwPqaetYnly3ZYAnzCwD1w9YOsPP0y7GwOm2/US8/IJBmwx
         4KK3A7fUwkToDmCYQIO5OhPEXJ/IQSLK5NOiNWVC4Jh5iirTQYWPjjt1QfcW3i3+kFyK
         5wMb0qOAe3rmK5ZrShRsXKTY+xhIOebMRBVOexoGTL1inE2rrsfpmuIlTx//F3YO0e+l
         kxD8BUt94IcxYkdiTPkgfcpJCw/chibwNLqmbcXjOQx0Tr35MdTmoO9S3ZelGk1VLCYW
         xXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955711; x=1798560511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=icEAzDUuhvmMwtVwFHZyceQjXogxsCvJCkQjSPO8sMvTdGiEEEr50/RoetVJyP7YJL
         67DjneVM60pXEMsB8S4nP5tczOD8xUxi2lkLW19qTvJVmR02iJ+gC7vR1/4VALHlkaQL
         o8/vsiGnEUK9fBwYH7HmI5AGchuIqUQ5PpTALn6LnvnHOrvzplU3JuFowSyZ4hmDtF5i
         kW8o4zDyPWUVFqbF37GAaW64i/ujC4PhJIOIeTpdRSOMn3wmT541uoviw/tiBQ9f8pZp
         DhIV6+MsA4PtKWDLZ+H/9JelHE4efjC0ubbGLOlxE05lnYwa/23gJFhMnuEmVW4rZc+H
         lVqQ==
X-Gm-Message-State: AB4q+uGXiX96XCnpuW5u0Cm/vidDbhCzdrRGmpe3CcgEfprU77lkD/LD
	0V8WtsldezKBFnGH+WTFw4berEmGCsN0HJsynClfCzEAet1bsNYR0++YahtlKO2fsJk=
X-Gm-Gg: AZFdTZcWVAkZ1G3cpRO9R01RNEQdAsIzjq0nCq8bvM8ZVvd+Vo6sbYwOcIrHm0/nbE8
	z23Cq94yQ23AE57N/49WcRD/FWxcb7lwhGVFWCmTAsMBwlc8kG2fKtQXmbZlGcrXquWtbOoIvMF
	WbQ9nToGGSEHnfmHMlL1nADiaabnbuKuG6ZBurwAfC2cULEDgIh7TAUQmMsEt7lkB6+qDa11qyv
	4ezKxpQ7rsvWX3aRraHNRAOwSmqqI8CGrXGHmWq6X7Jw8OCBp1ZAS4RXl6u/32i8dFdkGyACa2z
	UJ+iniFXeOpG7klgUNkL5Y0cRFYUTmbr52qBPjBjsshpwP0ldppKbKNlqyH2TKuT1EtlbzD9uRF
	US/x4AxBDEZIe0vL+EVNPs+Tjo3ut7uyONRZBsO6PJ2qf9aEcobfugu3IvAMsTpWtJgMvRnAqzG
	Pite4bLAQM7AuEf2bT/Wpdl/Q7gmI9dvaPBui0UfvhS6gdrHX+sL9H5F1xHI+sFnKfEFRZOwQgH
	Nd97LWeAvHsAYbOdzrT7evYNDrPvRFbBTZXSQKXqScXVO9u6i55jVhwo8miM/Cf2TMvhsA4nhXX
	6CTKM22WWt5O28I16TvGRggLarFv7+oaz64ke5EUZPnwLAJSdWLljG6T/QOdfWtEDWoq87UQjbo
	T
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr1310632a12.39.1797955710831;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 13/13] wifi: brcmfmac: pcie: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:16 +0100
Message-ID: <20261222160816.946121-14-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

Everything the BCM43684 needs is in place now, so add it to the device
table. Both radios of the TP-Link Archer AX6000 v1 have this device id.
Broadcom's driver knows others that depend on the band, which I have not
seen.

The driver needs the firmware as brcmfmac43684-pcie.bin and the NVRAM file
of the board as brcmfmac43684-pcie.txt.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index cc4bde5236b5..40986c83764d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -71,6 +71,7 @@ BRCMF_FW_DEF(4365C, "brcmfmac4365c-pcie");
 BRCMF_FW_DEF(4366B, "brcmfmac4366b-pcie");
 BRCMF_FW_DEF(4366C, "brcmfmac4366c-pcie");
 BRCMF_FW_DEF(4371, "brcmfmac4371-pcie");
+BRCMF_FW_DEF(43684, "brcmfmac43684-pcie");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-pcie");
 BRCMF_FW_CLM_DEF(4377B3, "brcmfmac4377b3-pcie");
 BRCMF_FW_CLM_DEF(4378B1, "brcmfmac4378b1-pcie");
@@ -115,6 +116,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_43664_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_43666_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_4371_CHIP_ID, 0xFFFFFFFF, 4371),
+	BRCMF_FW_ENTRY(BRCM_CC_43684_CHIP_ID, 0xFFFFFFFF, 43684),
 	BRCMF_FW_ENTRY(BRCM_CC_43752_CHIP_ID, 0xFFFFFFFF, 43752),
 	BRCMF_FW_ENTRY(BRCM_CC_4377_CHIP_ID, 0xFFFFFFFF, 4377B3), /* revision ID 4 */
 	BRCMF_FW_ENTRY(BRCM_CC_4378_CHIP_ID, 0x0000000F, 4378B1), /* revision ID 3 */
@@ -3642,6 +3644,7 @@ static const struct pci_device_id brcmf_pcie_devid_table[] = {
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_2G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_5G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4371_DEVICE_ID, WCC),
+	BRCMF_PCIE_DEVICE(BRCM_PCIE_43684_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_43596_DEVICE_ID, CYW),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4377_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4378_DEVICE_ID, WCC_SEED),
-- 
2.56.1

