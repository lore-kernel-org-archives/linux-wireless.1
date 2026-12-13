Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=zpeHmOcsOPF2N2+hutUUf2pgak6qVZbjfDeyalBHNQ9qpcYbrD2itBR9QoFU1t1nqC6H
	 pfxraCAjTpY9U+9+iSmpa9I033cSpGlyi2QPlHTJ9SuCZW+NPpUTa5Pjcc0T47FZCKLjo
	 KT2WFvM1tpb5mZggTvAATT/SzyqlfmJEyLScsJilaY5GuFoSZRcZASfKZr4iFoZ5nKHFO
	 48vHj8hwEDVk8RKmiMmakZQ7h/YyZ2HOqhr8aHM58UNRPFnQcXCV124rqxC5hOks/uahW
	 pafjB+8kmJX8wfUzdKfkwDDTsdSEyUe8iGgAEoDN97bpw2X0zy0M/FqYXvPyEJC7QDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
	b=Emf02n6nv8g5E9pimwuU87oNRADTSq5pVKZLElOyMhnn+3oAJqt1UAlAwQ8LkxFoQtdh
	 H2w0S2DTF5HLV0/QZOu9TRY6z5Bx4/adV7zHlqVyDaWL5HovpID7Y6urBDxVpJ7GiTGRb
	 1bCC6/ES9Zw534ymwSBDlQxvhr2s8Wvh41gSwGZgNGVgvKx0pAKQbqxHsUAO/zkj7nJTy
	 Uzpm8cfAwYmL92pcRPgEfvYsSI7EImSjMC8LIFly1yzOIbppmCnLK3ETvt81DpVAIEMsD
	 aRsJ+ZG3nx+a51a4DjLDerCAvMXbTTMRczJ6s+johQFqnhvyNqc6JKJtrPecNuhFhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AAF606A68A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AAF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527383d51eso355958666b.0
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=kKLiO0WoEVDpegcmS9IWBVV9D42DKn4MAfH/fHp1MJSVPf6aT0UY/lP+RSljgNA+1l
         9p2H0PIBFwQEF8WL64eR6dcwytgynp6BPzAMimxUi+ErK054OJ44HXCXi/wuiQSZQoSt
         D4D+7DXy7bYPaZYuLgQ7RjtNHBEIL3CJPYSYt311+YngBvLD/Q9suWOtzDUg5V3j8t86
         K//itl5wZEIL6DGg7Zp4TEux1fVmW1Tm5Cg1Re9i0m9QfFZfMXL15OLQQKrVD1y3rIWZ
         wn4KjxN7CpJWe2ZYrxRJFwn31dQ7xx/TKd2vL9ywioHQ4zjOAq9PzvWR5Ia9pb2MLk+m
         24ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=nTAyFYyLuHvWU6fz5SPMVN3/V3Nzs+IDMaduJPAxvQGsI12BP5e99uaFNdaonFo3G+
         2E5LfMitJGL/cdPV1+uK8ZtEmeVUl47lUtJzcHYfFbEYPxkDEHChTdib3AGB7K7SlO/t
         CkLlU9czuuvGG9EwYrWoPN4OTiwnPITnz9rvn87F9HRhT6LoGzkRZYZsuf4jjNH65Sig
         b9oosmPx/RjvYNmpB6rFUYp0/X6zukhRLHC1+PYakZR7FVU7NJrzwMlu9YSa6InGe+x0
         CvQ2UnOzCbXolILOes3z4RqMC4izz/SmKn5Df46h3MukICfczT9t2/tI+r3WXmaU7I+w
         r6iA==
X-Gm-Message-State: AB4q+uGzDdEhsI5UDvS2PbFXGJuMk5+IqAUk8p/O6JPAHbv4aHVe6pqJ
	QVU0dnkzwX4QEKuYv2UsEyeLMvG1p4b5jes9ReK0JDQj6yb4ySvX6g+U5H5fULJv
X-Gm-Gg: AZFdTZfoHpdyGDMSCHhvrlALnwyoN43+A8ddLbCOYtGMsBFxiUt/7TaFp5iptXO+XdV
	RtDh/w+vut5EmbW398qD3tRFGCYrBiar2HBor0QUYnHVh7SSdbOg0yNIyqR87iwXz/doNvUMe4w
	+lj8Tn8h/MZkh9uGAOjTyPkVBnEN3RTJfIF8y/dysTvL0JAzpeWqD7NA3X85RVkQROp3O2Vnnsi
	Ykklux3Cjfq/PwSOzTrQmwBElyaPlSXZnetmv24lDZrF2h5ugJH9n2uJLGlLzLYpQVHCfdnc5nW
	W0XQY4+p1nYe/FgwCNIDpglEb4zQQGbApzgt5/mvqoQZa+vFBhxlcKSscj5fVUZimyhY+vxQSi5
	pzQQYGLcZ6nz/LaGhfMJyd5/WdyPWhjr3K17UjJULywiTQQBjk50KocdTBGabtPN2P/bBXby92V
	+1WLe+H+mavlGlejkmZPCXq4SBUH163XiRz3tQez6lWGul2gGbgK4FqMtp2Sp111cUaob7imkgL
	C5+ck5T+6hzrKYpBeGJZnCxPD51NYBaOwnoUhroLZ19VW2gA/l1FJPaXZ8qIIRyNogvKNhDU/Pa
	Xaj4A8Dt+6r8lM1A07X4XZKodxU=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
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
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

