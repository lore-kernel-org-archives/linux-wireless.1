Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=3kXT4NGtcAUwoPLVXrHaTLVF1fG0rlHH8eZiXqbHk5aLl8M5AHq/gNl5jmJJNeFfeS1d
	 kn7zupdmfzFVcsa5+zLYqMZ8zNZWH1AxGvsl9Fm8x64k7/R2pmvz1d6+x2Af9vcoKlvCa
	 5AN+THs4GUc4W1kKMMdVdS5Z2s5VGl2cIinfadcALrrT7bO080bwdiD49rZqY5s43mnO8
	 G5QiLOxgFusbb+cakFgZxPnv2dyaAhMqeuJqNeOT7JD74HsymiUGt3t759uXO3Q61KnTT
	 8UV4ITKIPXpcwxOmQGaO2pMrqZ61GQTpVASOUZHPBboNIfK91af4VyiH0Dgcs/hxptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
	b=vG8BQcBeswDRvLjnTY477lsFyvd5rneWcC+POtbKpRZMYs4VDLEPKiA9v6Mb8FEAhn3K
	 OUDuzJkVcppDXK5Eofh/dAntqf4s7esxjiLddRSfYacLe8jqvKc8hvgbXNEEapd9wXDxW
	 U2j1NBZIq2No4hUxTsHLsWtqHniABodqxijy1ekFj2SeoOD31iYSFnwrrLCxkfHfoPnmJ
	 OwJILsH6/qZHHZBdXRM3iubrxVZC+Q6qAXjmR493RjdrFVXMVPulzT7lII62ZKKRHhytO
	 4JvvJIhU5EQFw8PcDSLJAg7dmhr641SkJamQgaUzvL/0ahpg/P9/QJVupmWR6KSmK5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F50606A69E
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F50606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so145967385e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114392; x=1796719192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=ei6eOnUiaPE2Ombt6QVFXYCOimKj3X5TPj/winkAnmL4EX0JJbdj/vyr3rBiY6v9o2
         xhT0A17XScC5UL3XxERPGLMmj3zGFyvEKSk5X4GdNmKY/qmBcTbvC4NxNkknox0kybDU
         gM7N64JI5d5UaL3AxVfYUzQIqVOG51r9PxAb7SxOnFULCS26GkzL7Txt+jkXY/wqPzXu
         OEZbWRfZ+aJCO+55Phq5iXpt9Pr+pe0NdLlxucPApSywzpI1qyz+Ts5onEOjQPTwnE5r
         MCV92rSmwzf8Pu8uRZqtaWJ5i6gijzJB/dM2lelvwt8ZT4ib/g6qM5851lqbR4FQ2kBu
         lXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114392; x=1796719192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=W/fmqx6pZ/Z1TW+t+w344Z6URDi8Yz58OdFCEeMVO6c3fWFR93UlvVDGMVYOJDMnsY
         bLNROA9lOKR2Ry8Okq9y794GlZv7TQBpHJbg+uHaqWvtRYsMszXG9AOISk8VqI6quxcj
         DeFwuRdSaL3Z4SPLjcsiC2Or3HIWbWAgOTjJfPU5bVClkZzP0olPpM/9lGb+Km8uxKiU
         piYXvLGssHeWRUweVxzry3BTvz4gonjWM0EMZGccnJuzMgnKuI67LE8BpuXXrj5QfJMA
         gNBHpg1Us8KZMn20b5yx4HK0YEwN6RKTmICElS4TDwpVxMyPYWSVDtEO4VG6APLzOmXU
         HapQ==
X-Gm-Message-State: APuU4Z+n7fa0azk36W1AVe6L6MaXbXMgSNkPuvGBvXddDg//Vt45u1IF
	MR31XSo1qKZ5Sl8npyRLO9CvRf02xrKy0DiypSa7FOpRMvUd5ylY4J0w9vZzU/oeYvPRf2JWcBj
	38uP0hMo=
X-Gm-Gg: AZFdTZfo3HNyrFaMLvxcgKumOOY5K6ZAlh6w43gVim4lRZKPxO5mvW21M6/4ICyfNlF
	j80w7Y9UkflTlpxsTOX57vVw3tfAGUSLn6P8zSkam1ZQZ7EqSB43giQbX6fxXEoCydqVfyZSCx0
	hVmmAjrigkrM2B4R2ibZKULw8D9Eu2U5d6HqxZe03+AlF5B8aPKrUNyzsjcxd9AdqjQRRtbhAZj
	Wof90a4Azt8R1RP6W5Y0242tIAZMytCmVMc7gAsAJWe+W+giSq0uIK245VIhnstR6btSlhnQqbd
	tAKfrXH62eQ/e8WaZW3a7msR+5A1bf6Hf22AMJaQzpH+FLtbFzCN0pLh7JpCZEowgSKqn15cav1
	d97LQ0Xc4zkAO25t0H9WnU/UCcVkANT1dxUA0zO64kkhM82RX4H7DWV9Fjbtntgqng/tkRhljVd
	63jMAdQq5JjOeO/uXJCOapO4gLUm2nGRmtQQbH/jjuYXdSPWJ2gpZewi0GCnlTKdz3d70ZXyjI7
	rorS8ZlmYo6tOh0f45O+/3RNNPGM6Nmk1OxTGc0jy893H+9Nn7efigMLYdJhkxKFJb7iO0p3re3
	w9WsRUUwzSXY59Q1fblDy1RzrJLbvx4sNG+VGtAMDWicyNbfeteP8hhWqcwu2fuOvAJJwvYqhdx
	C75DzwL/0zQOTFWsn51RvcVznku8Ng8ts+tIXORtQR7jTwrzRVfXd4LfcSLBB1gnmizb/HL7tyH
	G7bfrkzOvk0TmGSMwyPySDJoGZde1PLUxqLDSMHM1UO77K5na2B+8WZyKf/VtdMXPzPA==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr715170315e9.10.1796114391646;
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm335063725e9.4.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Tue,  1 Dec 2026 09:39:39 +0100
Message-ID: <20261201083948.2283803-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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
2.56.0

