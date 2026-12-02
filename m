Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=dOecF/yldcSRvJVw2x0GIxS3wXfG3ub9eTKYQp7mjkF2kFMVV24SWqIUVT5dpfdQq03t
	 oUUCxjOAkgOi0++LK/fmkR6KH2pUfCn9YCElJE07QJ8c+lqYg8BVP3cOoHDz2g1sUMW9t
	 5ygLe3/XuBCA8bsgyjOHZV0z249mUmB/EFL2BLtW8+WiZ8JAr1dRkQgJSgNzBV8gupZ19
	 urLhFtoZSz/hM38xG46Gqt4KQRUn5f6KQzqyNHZ6CaKhZ22wp5OULLwko3bekOykGA7cX
	 sYApqwB58Dcm0o2PL3sDS5WoiyIb0eA8mNrpfsROdhFPDlr64/zUsJOwATR9GJzbjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
	b=K2tBeeiO0bpUGkMOgRumEPILWzX/pmZe/rh09myX7oIGLvfDMmUT0kZYVi9M6sJA/6C5
	 +Bgqf+SikX09zbOkoCZ/ZqLtuD0uEEvkT86pdLfuj7LuB08SGRzCrTUXeZDQSPF64byoJ
	 f1A8AT5MPt7JStSGW84E98aq/R5XJG7CDd1NUnTZw8Ki60ZJs4cWXUYLbRqBfScgmTxVa
	 iqLuDdt86SxhWiI7hX0rMDihp1xBHWipZo0EItEf7dS6+iwEu2pc2tMjgbtMSuvls2PMC
	 Out43aGhNSlAo2Km3/Pu2PO5zDy5eDyPNyEl9927qAlqdwwFcWiGkO58B9wkkyCmk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F0D606A68F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F0D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1474699f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=f1FNIF7sj3dbpR4qoVKGHEVpi9mViOuJaqfLeREGBfkitwocLbB4zDu44CxB1QdY2T
         2KKkCNruXxz8uZCDQHUPKkvHywiTWZoO8cEGUseBvmEkGpq/oi1KyG3ikn3EmHZ8IheC
         1aFd17FsuI9q3FALoSeIlPG5dUiNp5oHxtasTIoaRuBFpSrY9iqTGTYFbxYlmdiWpTTq
         +RoGWOzNTSCyI6KUbH5bLkAc3vf9LeQC5xGtkKRRa+gRvKYaQlrJTZ8B0f9FZoRlUh1m
         OUFigunT/W9N/CTvEPsoVB/LmpjEn/NzyMNTk3SUx18YSv1jUcrq1+MdNNWGGWgXbxim
         EFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=XMNXLG1iHliJsJnGyMdDzqEPWtd78f9Ys9opZ2opq70dEPc5swB4/A39YF2vPuiSpW
         qEI8+f1cuD65hfaKb5AyclZvm5PY+YuuS4IidPJVizmnJlsw+KMUAB2HuxFjgi4tlqxi
         3hTbs+nJ+8InC5SHFlYmAzdECu6tPrcO4zduqEjheBqyIjsSTEF2gUu+jr+JqTQVkPiG
         aFLijireeuq4fQsMvR4VH+Yddq9c+Q81Yved1/OWlIRe/CnNBF6DC85vna5YJZ5UMjGn
         WG2uGdLP5qyR7RUekAmu4aciIyqrDWsB0zu1Y95upNlyhAjMEgb1nUvHClHe7dRrAov1
         tXjQ==
X-Gm-Message-State: APuU4Z+MSSi4xG0AEA1mq2sa/NFF7B+b2467Ns1UOdTZLRn4VDEnohAV
	ctz2Lr+G2F+TC78OK37lbZZKoTuuYW2RXCXnabsJrRCfUSkpmZdyaX3QRR+K/E53JiYxXY1gWDn
	ftVhMptA=
X-Gm-Gg: AZFdTZcgDhBAL4q35nqAzn+1etrUWyyTcNaYPMpqEJysoXUB2i4oj5zbRks7iV5xLq2
	oLeu7G+ENp1kivztaXueXBMfgx2Gj18HIfCIZ55JTJKgFVmwh+Hv0eqGkzwsCTNPY0jqneP32AB
	UMLTWcsgFr89ksATwHcmM2zvMAVB0571ULy2bn8I3SD+fwo5a3yERPbo2+vZKOQMBNxPnqArjpI
	q3plw423LcGaM+O4ympFakjRu4bGzvs4SapXKHqmcXMj+ugHxgVODXsMZOP5GHVakRRDMZgp7ns
	w0RTQE2+LB7BvwaYi3AOzfUT9HEfKsQV/NvA3mwEID32auSdt3gfj+gh+tzzPHjX1U9OnG0ocdu
	X/THln/wS93KbWMJIVynMJAf2hIi6txzlOqYmc0nUpK8s3R8Rk7zZ1U7ZS/MOQocsWbnOM1srzF
	9ae2AtUjQaqlT//t/pAxGt5rMYv6MMT4+EBkmgOjkVDTSEOrqI4VUVIRpK2LtFPqls+1UaFJ61b
	o56WIwzuYA680DZYgHNA871EWR5kDOmpgOJ6MHuXYCsE2SbpltyYsJ/Qxg7BHmsimsiyw89NpZn
	vmJHAtF2S4BFZ0h3Cw0H0cmF2dQkMuk0sFfOEFgVgXclf2brtLUYqMya56nyfW19nWsZnUTOes8
	4+wbUTNoXS11zNUFD11Y7dFT3PY3twAqfLKmO17xgXTGXr1Hf1EcWbWwCG+W7fPbrNJPUypD9F0
	y/o9bAJ93acNGuuCg2zmch+t/dAWZxp38ZvS+a7xBGulDLyrd6kfye1FtqerQ4MTJBzw==
X-Received: by 2002:a5d:6f1b:0:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4b915d146fbmr46820663f8f.5.1796207674351;
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm72763697f8f.47.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Wed,  2 Dec 2026 11:34:22 +0100
Message-ID: <20261202103431.3727508-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Register accesses pass stack words to sdio_memcpy_fromio() and
sdio_memcpy_toio(). Use a heap buffer for stack and non-linear
addresses; keep the direct path for ordinary packet buffers.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 35 ++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2b6afe221268..1894359ee9b4 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -10,6 +10,9 @@
 #include <linux/interrupt.h>
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
+#include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/sched/task_stack.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/mmc/card.h>
@@ -61,14 +64,42 @@ static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
 				     unsigned int addr,
 				     void *dst, int count)
 {
-	return sdio_memcpy_fromio(self->func, dst, addr, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(dst) && !object_is_on_stack(dst))
+		return sdio_memcpy_fromio(self->func, dst, addr, count);
+
+	bounce = kmalloc(count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_fromio(self->func, bounce, addr, count);
+	if (!ret)
+		memcpy(dst, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static int cw1200_sdio_memcpy_toio(struct hwbus_priv *self,
 				   unsigned int addr,
 				   const void *src, int count)
 {
-	return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(src) && !object_is_on_stack(src))
+		return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+
+	bounce = kmemdup(src, count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_toio(self->func, addr, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static void cw1200_sdio_lock(struct hwbus_priv *self)
-- 
2.56.1

