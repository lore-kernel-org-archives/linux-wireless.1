Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216324;
	b=FV2PRCuE/SK2r48qBlm1gASy8dWP6Irtgc6MhSn4RW2r9Kaqafya1mRuW6iNoZAKVvPc
	 KfOprBFApIB5OR71OLXYNf1uNWmcz2FgEyaA6fBi4FpQ4PYq+dB8ysH7zgohoEqvImWqq
	 OLWuNsPdcGcpYZEcPxvqxDUrf9mLUQuLqhh+Wac+YCEu2vtMQoJMAWTunK+xlXgdaxlxM
	 gYbik6kADsLpCs50CLmhaDASiZwYVYwJO2lBtYb0floxlS9Hv9m7jaTniWxbUbJWhM5zr
	 IPBNmD6diyZmm9ZUa6M+HsK0XpxYT9sJ4bdOh/0K9y0s/NdYw9RjxDZQcpJra4TQdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216324;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g71wH4i7Cxj/J5cTcqYvOJpP3ZQc2FcNgOf2jNvE61E=;
	b=Aid1fLNjSYIo5dXDTF2Rxex7XemaAaYCY/KPf3jcAvDYIdPdqplj7mzaSE1b8/OJRvG/
	 Hg3ucIsAE0zeahnjP+832miHeX6P6l9dQm5UvEnvKmES0s+mDv0F3QhXH5db0LHMAzQ+D
	 xDTTiS339T5GjD9lSjPPq4OKHm7H+Vk5hLJP6r1wyNuEhFJlnvDbIkWdbNizuqrh80AM8
	 +Mu3IkNG7PCo57+EyFX3LBLAOT9aRfiQZQGJLLvlEXx7CcDbkfjaKMKRGGHX1TUOaQfLJ
	 CMA8xkJB9nxCshO44BITyq42GqdU0wHynFziOmK9haGhEUuipaeJX6Zz5ELSs3WVjEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vgxQGRdp;
	arc=none smtp.remote-ip=95.215.58.21
Received: from out-21.mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854D1606A33A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854D1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vgxQGRdp
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qaddhsh2murgZPjFqsp3Dephl0cj3nL7QFUckdkRXjU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216321; v=1; x=1798821121;
 b=vgxQGRdp7q37HZLVbLJdR61y7MG2k7Xi2CFzcECxw6dYI/0XxA8KVat3JTDUZcZmyPj+T1Zl
 U4WT1FDEwOcVXibadRFlEG3ZPNuL5vbtZnEm56IFIkvKLsqYkzW2K7kY23CxK1yojX80BTaDo/F
 lma3oWGbHzOB0CguJYTjaWTw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e10d8cd977b0b18;
	Fri, 25 Dec 2026 16:32:01 +0000
X-Mizu-Trace-ID: 0e10d8cd977b0b18
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 15/15] MAINTAINERS: Add BCM4390 maintainers
Date: Fri, 25 Dec 2026 17:31:03 +0100
Message-ID: <20261225163108.685822-16-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Trijal Saha <trijalsaha2012@gmail.com>

Add maintainers for BCM4390 support in brcmfmac to handle device
specific reviews, bug reports and ongoing maintenance.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Arend, would you agree to have submaintainers for the BCM4390 in this
driver? You would stay the maintainer of brcmfmac as a whole and we would
review the patches for this chip and handle its bug reports and etc.

The entry uses a keyword instead of files, because the support for this
chip is in files that all chips share. If you prefer another arrangement,
e.g. R: entries in the existing section, we can change it.

 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..d5f2f799d057 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5360,6 +5360,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM4390 WIRELESS SUPPORT
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Marcus Ramberg <marcus@means.no>
+L:	linux-wireless@vger.kernel.org
+L:	brcm80211@lists.linux.dev
+S:	Maintained
+K:	(?i)\b(bcm4390|brcmfmac4390\w*|brcm_(cc|pcie)_4390_\w+)\b
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
-- 
2.56.1

