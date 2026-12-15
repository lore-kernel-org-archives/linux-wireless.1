Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374361;
	b=QO0H+lEJYXbTl2fyQA7mVPkoKujpv8sUQ0/X1Jz71iFkja2k0FNGT8Mvxd1/6jQN9zG8
	 N6mISvl1g49v+or+qFXI7TxUgS6GxvBfiS8j+m9jbUSBw78m5+oVZ2b5jm9hBbH8RPiLS
	 sfLtKeVIyUxZNieh5VMJNShx/tOYbBhL3+KtbZ3hSr5UDtPegq3FfoF/3d9w/IzzzWvqs
	 3hbuh+/n62X6HjXe5fUswzowE3cuBuIOeAs/8Wohd5GjAM6qk//eOrFRa/fsP0PPrCjyG
	 ige7BfsZ1vqrMQd4jgqv28BATy4j5vAvMtHstQk9k2TAbsD4naFJuKJ5l4sxN145LlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
	b=AQlfOpI6hZ2XUOZS1CbPsgAEotpx09xE2nYTaYrowSTrsEt6aQN6+yPbueWnGP5DKypv
	 8bl2bAKQ/tZEXGgeWap806wotlbEdCOcfKgs7zD+czk+75Hac+Hpp8ch7vQw8WnOGdDzx
	 A4b/Ra/bsN6UOKRCA/M9cT8ZA7c+qBczkU42x3Aq/ADnpYmWZQFocqqq7ow1wc5SfmcSk
	 0JpCrYnhNG9otzKM+V9+SxO4Zcr+vFgVdMZUp1cm2vmA2R9cEONgo7AlLsmlcoga/Bu6k
	 17eZYTDDtxr2/DoHQCG1hPw4CnFQIO7LjzXU5ailvIlSjpjnQSupdf8R1ADxGyO8pCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2A860A2611
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2A860A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9881025e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374358; x=1797979158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=oGrZDA1ozt73fKlDocFrtbQJhBZUbSTntyBoVJ/mcDqsTKuEvxFyPSTTS/w3zbfdVf
         XeQj6pjsCKZTZyUPlCeSYIC31KvyVzt6RFu3lSMOl/u4BwXCLkZmNVhOTwQxApKwwIIi
         lxF3d13mlBnpl2/H/2xvjgJrxNLQeqLALeWcdkoGhjj2aimRCvM1RDtxfgOKdonB2NK2
         29Swlsk/gMf83rx6Ml087qAh+t4Z5aNvUcs7F0XqNcNkRRpbpgJRP+7QCA2PeSBh9MeS
         ULg5R6izW8WSnETpVD2Mhep5I0PCwGPu3yUC/PpoSmJQRJkagm8ZdsCKhuXZMV841lyn
         8PbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374358; x=1797979158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=u20DWexX8ZAzlt74Y3oZDt2vmK1jRMLwKVp+x3nakBwum9XIPUFQVFI5v5MJG3gmRQ
         PHf54/OS8IlReA9w4WABuKAHUhtjS2UB8jzuTNw9soBh0CM7ZpjgDdNjOHO3Dcw4CGLh
         yka2UQDOIng0fe+9ll6+TTRBQEDoPrxentpYg6wyRVZd7AZyR1OdZgoDXaW8MbNkQYaq
         RQaSatbBo59cKE+LnMwiXkledUhm24cr4NE1eJ96Q4M15hGoPmi7XPQhDaMn+fKIRiH+
         KVKLz0KY9F6jrdLaS/ePmbd84+TlXb7dI8QMerqgX1qVivPitcxRYQot7DfLnG76s+ry
         e3mg==
X-Gm-Message-State: AB4q+uE1SFlXNyBkyxo99rQSvIzzPwDKio3pwE9saOSZ8nLj/Us+cqZC
	wNO1UFG5BsrX+wnUN3kiAvNCVNy7X0JUs4uL8i/qiWiuYdTBAgWC0NfcmyYrobAM
X-Gm-Gg: AZFdTZdA+5E9XDfDVqP/1LHlscGOED6ixcpv5L7B5vZwJ3Q7IiO4DTBl4hkr/GgoJ6s
	WwybG/Zasp0typdAwka+2C5bsVMnV0yug7tCTeZ4HnZUQGaii7Wm3MVotBAhMy860V2xQUZVADs
	54A7w69Ugxiw6W/UrmhIjNW/zITWqBWQW3L3JE0VCzqRee/cJjktP+DyyJ4F4+8VmFAkF3foE+6
	W505GC7os+jwPvc61DKAjbU6CR8cDXGZ9B5LIbijmoqCWu7kqPqqcJKnITxbXtf7U0oPulSoSL5
	uKmRLLmasjoKBCjPWWnctHNHQXUVYubQrkF5/ZmrXc9BNylvrzqSt2GuemOyysdwb23oRGzrdYd
	su7OUD+K52OnkCfEEVSbdfg3acjlugGgXc8oHdRUuqMMzGPOB4zOlmU9Wd7t7PvG9lqLeqC1GTj
	YolB0QIM0mNrFSkGLMfHm99KLbA5KFLTu1155ouQyE5BAlJdONGyZWnex5Qmtvx57RvHohB0JJY
	3mBqrPY/SnbS7I3eTVorHAHoWllRoiiDaejXs3iJfLy3pdppUh4oLPH2vz3+3S13fwvcWi9gtJ6
	WSWASQLEIIQkG7XEH3zBpd0cYG9bOQUabjct3u9595HA53we
X-Received: by 2002:a05:600c:3e8d:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bd9349ad72mr7762775e9.15.1797374358378;
        Tue, 15 Dec 2026 14:39:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm70506405e9.9.2026.12.15.14.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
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
Subject: [PATCH wireless-next v2 06/10] bcma: scan: Skip cores with slave port at address 0
Date: Tue, 15 Dec 2026 23:39:03 +0100
Message-ID: <20261215223908.177979-7-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 8b00b0d142cf..1a771c2cc966 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -390,7 +390,15 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 * the main register space for the core
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
-	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+	if (tmp == 0) {
+		/*
+		 * A slave port at address 0 is not a register block (e.g. the
+		 * BCM47622 UBUS bridge), skip it.
+		 */
+		bcma_erom_skip_component(bus, eromptr);
+		return -ENXIO;
+	}
+	if (IS_ERR_VALUE_U32(tmp)) {
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
-- 
2.56.1

