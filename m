Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113069;
	b=wNlE8aK+TPp2ovaHe1l8aznjAhnTV0iFJ4DI2D9m0sFeYfXJngSc7SR/z8knK9WnsTWU
	 wXz3JuUNJd5v56F16RWcLX3ktkbNIqdYj+Sp9Yj6k7Hw2pTiLJYJsEXufb5neStOVxPue
	 k8O/TwqLcK0bdOdvcvOVpbqhkn+oeWjRICdrH7t/1hsMCgJN0JXwQjsEHb/Rp+EPbVOks
	 yCnrhPP6pQ80v7tzgvFA91+oK+Qnoe/wloQc2JMwJgxHfLfDqca3hX41R4P3VaE4P9cBh
	 fEVmaHQoPrAiR8dMnfQYVHfKdFok5l6Mi8kNuUaSa76wiBM/9/nr4jf5IIdP2MsqN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
	b=uHF659yIfA3H0pRx7oxTRAsewRQSH1T/rZhwqvjrh14f1I64WBvj0juzqsMhxRNftby1
	 9XoDT2TNVmJcCsC7baEvj24IwwjsMYTVnV7ObFXyYsN7E5ZJTIlo/+2l3DzZMpcNNATAm
	 z15Weg4I3FMUHzcqY1venlZHpLkbEkPtxZ30ZdIAwS074pYJ9FvwZQ0dJnim7epbPaMBq
	 4eMZTp/z64vEkTypR7ymiu1p1xuyM4aZQcbRmWEAAEzK5OsVpNFJl499cKYglpf5zVThG
	 jaJWG7n2AVsLYJgVwUSRv5hXVybZmqmGshBvm8mtmhuENc5cplOl0IvTx5C12RcyhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SATQJd+F;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2A1606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 22:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SATQJd+F
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921df8ee95bso23027016d6.3
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 14:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797113068; x=1797717868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
        b=SATQJd+FxJD8TOa03qyAWpxT8esMrS3/6qu7gStEmin1WjqkOtgWbXGJ2oeWaIUzw4
         vcg3ZEsWy6qB7CSyVfpAUJfLx3oiyeosJyUVltBFH7UDsSf8gfSAPaxmAAZu34mp/VAG
         QqCA1iBFe6BA5pF/AxWpxLOQ+qBdSxkesXvMV+P4zFeaedRoUxMZujwZfFDQV1Jq48tu
         eOqpUh7mps3HZXZKIVRHEA1ia8L64xO05ttA1KJOSmZpohno1MGFEWogvLbz3dqAHbPm
         CuwkKtPLPRMxMk5VmgLNPCfXjE+Tfn+8/M30a/PO2xrv0a8Y+TU2ITv/Np358Gxl/OuZ
         yDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113068; x=1797717868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
        b=kuQu4YGopiPCqafhyfjC3+Ixs7hPPnaOVwuXWlT8ETh09gyR4m9MJFgZZjLiF5ocw+
         6KQ2k8GMblBydUjkugFz3eFZ4i7PRZFlbSXv31OcVUcjL6QQ3MqL+EwScRttIyfqqMGl
         a4t7KFNxCRUkEskKhKYxjWGZRs94v2Y7LBsETggXACHRkN9aj+lMUbF8XojNwongwIJs
         arZZEFroMUrpvVkMnDHZT1L3mQ2amfTMN39ebFhMQSH6FsGA739Y9OP90WVrQRH1FYME
         J/gFJtIYABEVLqtVZPb4s0C2mLlwnWAvav1kxJGKGAVv3wW7wUL0qzLEd+WnmjVWXPQP
         IiMQ==
X-Gm-Message-State: AB4q+uFmm4ErFWkqNvdmp1wfhXEVtCEw0VkjYswFbnQlXJxzqDcwtZj8
	oP6hDXUvVh28UjQB91rHplOHWVx47lfrf3OdQtwiNKf8I0BV74Ti5Cu9nCxtQjPYD5Y=
X-Gm-Gg: AZFdTZdl9XVXPl34DJnsRmHHOjV/gAsYuXIlBj0CyVbzS5jjCKFh79FAWrB7Prl0Rh4
	M5kTJmXPrETHPD7APKSnMX+CzAjFmqXpd3F4IuHM+KrzNEI/5GDafM1Ly6/OZqOQsPm9LFqUnSU
	CoBy/nyeZpctb6SzPcNy3JjmRu2mBIzuoQesJV/FEUibu8Q9nEndciXHOUZ08FVvE5RQeemH+05
	Dxa61Yurb22rcorHXpVmbdRg7Z9XBKF2Ls64ECMitzaAGqhWPi82GwnGXVYj5Gon/3RlZJzjSUw
	NyV1KykHY7bKMDpblaUehdX/IbbIDwaC7fmyPjTSWa0x3uWiYOjl6+cnAt8kHmT5k+dScVdcZ+5
	fU5EvXn4FwjaO+mYQTyX+bQAtbAAk3J2UYwIbOzfum1BWs97b811GDSuebmQCdyvJMmmYW973V6
	jHKSOrxKbgPGoqUlPkmPX09Y7IwiT/Wiok498PVzrjLoVYmb+pKUKs6jH0YNXDJNz8q6bWTpl9x
	E7hbc1zYIlDLQRgQLG8GzcOYRcVORoo87T2k0DYRB8AqJWGBujCCRoJe16gAOIQgtT27tHLfvnD
	kM5LkDAMQxI3vMUxFnpTNYN7F11bGywxlu+O4bVbTBtmQqtMWtU7R3d6fRIBaprQh8fOKiTpOtX
	VgP4AEbqAg9UMJWfNxzO7EqJUVd9+/IkFuet8rrISrw==
X-Received: by 2002:ad4:5f4f:0:b0:921:3446:7a2e with SMTP id 6a1803df08f44-923fc19e31bmr39543776d6.16.1797113067615;
        Sat, 12 Dec 2026 14:04:27 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a5e6sm282926d6.5.2026.12.12.14.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:04:26 -0800 (PST)
From: Spencer0187 <sviatoslavsvii@gmail.com>
X-Google-Original-From: Spencer0187 <Sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw] wifi: rtw89: fix firmware offload masked write values
Date: Sat, 12 Dec 2026 17:03:16 -0500
Message-ID: <20261212220316.2818674-1-Sviatoslavsvii@gmail.com>
X-Mailer: git-send-email 2.56.1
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

During packed MAC initialization on RTL8852CU, the masked I/O
callbacks receive data already positioned within the register mask.
The raw I/O callbacks consume that representation, but firmware
command offload expects field-relative values, consistent with the
existing unmasked MAC byte write path.

For example, configuring RX_MPDU_MAX_LEN with mask 0x003f0000 and
value 23 queues 0x00170000. The firmware positions the value again,
producing zero in the target field.

Normalize the value using the final command mask after byte/halfword
alignment. Preserve the original data for the raw I/O fallback and
guard only the shift for empty masks, retaining existing dispatch.

Tested on RTL8852CU (USB 28de:2432, CV1) on Fedora 44, kernel
7.3.8-200.fc44.x86_64, using a private rtw89 backport with diagnostic
options enabled. Associate with the AP and read MAC registers using
USB vendor IN requests without claiming the interface. For example,
0xce20[21:16] reads 0 instead of 23 and 0xda24[22,10] reads 0
instead of 1 in each bit. Both checks match their intended values
after the correction.

With firmware 0.27.56.14, 0.27.122.0, 0.27.129.4 and 0.27.138.1,
11 selected field checks read zero without the fix and match the
driver's requested values with it. Three controls are unchanged
within each pair. All eight configurations associate and exchange
five ICMP echo packets. Older firmware selection was forced for
the comparison; natural fallback was not tested.

With 0.27.138.1, reversing the culprit commit on the same backport
changes nine of these fields: eight match the driver target and
one reads 5 instead of 7; two remain zero. This isolates a
register-programming regression, not its user-visible consequences.
Historical upstream kernels were not booted.

A further readback comparison on 0.27.138.1 checks seven more
fields at six registers, including a 16-bit masked write at 0xc340
and the upper byte at 0xce4b. All seven match driver targets with
the culprit reverted, are zero with it present, and match with the
fix. Across the expanded audit, all 18 affected field checks
match their requested values with the correction. All three
controls are unchanged. These extra checks were not performed on
the older firmware versions.

An independent compiled test of the actual wrappers and callbacks
with mocked enqueue and register I/O found 601,656 mismatches in
1,256,370 nonempty cases before the fix and none after, assuming
field-relative firmware semantics. Both versions passed forced
fallback and direct empty-mask dispatch checks. This is not a
firmware or hardware test.

Compile-tested with W=1 on x86_64 against rtw at 2e57a53c00d8,
both with RTL8852CU/CE enabled and with all rtw89 PCI/USB device
variants enabled as modules. No kernel selftests or concurrent
Bluetooth traffic tests were performed.

Tool-generated contribution disclosure: Codex GPT-6.3 Astra
identified the defect during a wireless adapter malfunction
investigation, drafted the experimental correction and performed
initial hardware validation. ChatGPT GPT-6.2 (Sol) verified the
upstream source, revised zero-mask handling, performed further
firmware and register comparisons, and drafted the submission.
Independent Astra reviews checked the correction using public
driver source, compiled callback tests, live register readbacks
and independent builds.

Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
Signed-off-by: Spencer0187 <Sviatoslavsvii@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/fw.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 21b548c63..baf302572 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -13363,6 +13363,10 @@ void rtw89_fw_cmd_ofld_write32(struct rtw89_dev *rtwdev, u32 addr, u32 data)
 		rtw89_raw_io.write32(rtwdev, addr, data);
 }
 
+/*
+ * Masked MAC offload writes expect values relative to the lowest set bit
+ * of the final mask. Keep the original positioned data for raw I/O fallback.
+ */
 static void
 rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 			      u8 data)
@@ -13378,6 +13382,9 @@ rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write8_mask(rtwdev, addr, mask, data);
@@ -13398,6 +13405,9 @@ rtw89_fw_cmd_ofld_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write16_mask(rtwdev, addr, mask, data);
@@ -13416,6 +13426,9 @@ rtw89_fw_cmd_ofld_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write32_mask(rtwdev, addr, mask, data);

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

