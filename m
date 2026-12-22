Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971200;
	b=2QNB2qcbwCi1vH7kIdU7aXk+LOHqucHN2AW3XEIges0qr9BneQHfR7TO5Jo0nYTjjiLh
	 T2dhknrcwqWXLt3XBB0HO8mkdQd9pMYRYHmPp3RdCwuFlBABf5+inl2snDFAA3x95xHTB
	 7FbsbhKdcg7U4fbVoXwvp4x9jj8d4Q5eHY8JUIVgs1nXY63LI3TXAQnXrFbp4x1Q2EyGQ
	 kL+HPqYX6ZZcq0m9fb5tKuGoh4w0Ia+1yr1Ms1Fe1kNRiSnX7dOBWZvUyd3Ehi0pgxkKH
	 o0Kkt2Jw+WA+6xJ1kP4bog3dbuo6HqoSNeX3A2caDWLoos3Dg8dAt0PpHMoMhHRi6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qianXP1neZhErHR9VWM+m7O3n+GP7sAE8Xyl2MEVshc=;
	b=pIvJlxwhqnkpqBinXJmDD0mA/stvCSd8nhdpctSm/Xd4DdKF0wBtOUeJU3ppQYVQmug0
	 3GvXKMvXDDtZBB8RDj4BoJYV6SV6/ONyoF/MRx0TDHeSzgDDKY0RNsd1omX/CRxgnr3/b
	 IyLb2shaBZAwVjcLsIqyykOMW7hixDkncX40c0iqoWCvz4wLxCjxvJq77GCLN/eGK1bNc
	 vLxm+qUcuD9octDnHgmVA0tpF5LGZWAeCkWHJFKCHphDPV1BZkWX+sx0GH7vfMqrZh5Gb
	 b5VwKXD5CmbgeAaCekDE1HIP+VngfPbhH/JkRibBhZqU4lXIyQHeCsFTE3YkZDkebKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJw0eGsW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAEC606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJw0eGsW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso11150645e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971198; x=1798575998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qianXP1neZhErHR9VWM+m7O3n+GP7sAE8Xyl2MEVshc=;
        b=RJw0eGsW1GhWZPjD4imcLWIvPeGtJKZNUVk/Y9AyhPcqJMFRHoqJ4k+N+yGlQp+adZ
         Hp2rFjot58yvgQe1rX7S1htxqvCQ7VRHj3sY9ly/TYyrZKPrxgeBo5eXC3koMoAU0Imd
         mssS9X3rhX/HnZctqjkEzLFdYl6kAhHMn5/urW5Fi1dpnF+wCm9Ghz8224G98nvhPiiG
         9fnphF6Eowe3PC3pm/3wWD8tVQTp7spqZYz12K5gYD3uoQcqH5cSDJ8YCspIbV8dK7GF
         JtoAYTvh4ZuX19x48+FUhIgqXfzWJ4Uqk5iFUPv+v8iHITy+h6xO6uyh7BAWblcbCBmk
         HGhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971198; x=1798575998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qianXP1neZhErHR9VWM+m7O3n+GP7sAE8Xyl2MEVshc=;
        b=It6hWVPNNHv3zTby/s6mAoq5AVy1MHuESR4vbXYll1yMuopgedMhZ90csWuWtdS3cn
         zpEQu3iBP+tLZjCTSfyOsY///bswNNhVV+WMdY3x/IEz/1frUOjxgpA+8WtfQOEtOxQg
         f4JR69jhcBX39RORC95Zg0Fqj8EZQazYXmZZGcnEivQul/tPGUlzy3Xc2ZX//3kSBeSs
         kdYXoVhvtCeArXpSotyyRgDx2PpaCnSBLkHbc6l9S4wqyg27LK/ruVRQQhUinKfzHsFU
         dknnuuzzH1Q/fW5YkxLL6SdsHQ8LAJrnSHlVH05mNzXyStfQ5tEa/n7Prji1rEgyjFP4
         5KCQ==
X-Forwarded-Encrypted: i=1; AL+hErFR7nAwbf/yJulePAWUXbmUYK8zhFSXjB9+/45TCuIVRuWBSmBoroVYR/JJaYqRVEaHeKCButyXUTSgcGhKVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn+xyXsNQowGpFhdKE3dc7XqjVGcTmqHo0DrBSSbD3Js3EBPcQ
	AKwGqSqFl4p84PzP2w1dveT6aoUkXINtSmNqJNZ7snQwPESVBhJZquGv
X-Gm-Gg: AZFdTZcQPsxf8brIBRTcPswBPDAlRqzbvLL6Nu9pWWzeffQTj1hxiQ+HQKAbjiPj3Fg
	fJOa3XR8paBdsDqu1T0/YiDe3o26eD0F92Ud+8L8VJhAU3lfzsZwY8nq2yjDARhBbb6wEGfdMdN
	cvIwZKtwE2b0d9tNlRMtPIxls1jKp/liPJAp4GdhzMfUFZ8lIVcg+FERbZwfhDrEtWExrDO4i21
	6JVPqdVaBFdpfP92kS0SLN66grOGRmfBXJdTd2DiAAZShZt0Nom04fasnHqVNIZUiQ5opM6lnJz
	oQPH4X9D3GovgDLivRdwWqwunEo8pD5G+ro+KTcjYDfZv/cVhL8R8BXOyOZxBYUTMqv+n/Veyhw
	q0iO0sN5EGNkUXIVTp79hBzsbXeQqrQwaF5ny3W+4xmc3J2IuAjOdIcwNZyv8lJXY6B3OVazXAI
	8o/ntOgw4Mtplo8XntiocEcDOL3mOOQtb9QC9b8LvBoiC8MGQBpAuxhpbRDMhTj27PlBYAc8gu4
	HYNc+UhUbJfsvn1AItxYbECh6EroxY6/u/BrUHhyqNzro/BX4jXAHH1RulIUmqAxmB/a1j/fQrX
	1CJVqfBxS2iWUlp9Q7drY6LuMCnR/YA7hBWd/Izd5AR7fbn2wVAqrveBb6nR8GvBSoS16vZzc8Z
	pcHF3JGASR/0CeoP7svmvByk9Yt9ovXdD2Bz4tjNrtmALMHnL2IvHN2unBrLzQ+0gTPL/juGuqA
	COjIEsh6qAjmNmF0qylMnDRNnv7YQggKP4nvCguWZ1l7h0H+uFp1521V2WS0bnnsMSHmw=
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr59027105e9.2.1797971198309;
        Tue, 22 Dec 2026 12:26:38 -0800 (PST)
Received: from localhost.localdomain (90-154-202-172.ip.btc-net.bg. [90.154.202.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm2928855e9.4.2026.12.22.12.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:37 -0800 (PST)
From: Georgi Valkov <gvalkov@gmail.com>
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	kees+treewide@kernel.org,
	flynnnchen@tencent.com,
	festevam@nabladev.com,
	linux-wireless@vger.kernel.org,
	gvalkov@gmail.com
Subject: [PATCH 1/2] wifi: mwifiex: sdio: fix NULL dereference and deadlock in mwifiex_sdio_work()
Date: Tue, 22 Dec 2026 22:25:50 +0200
Message-ID: <20261222202551.89637-1-gvalkov@gmail.com>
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

When a firmware command times out during initialization (seen on
88W8887 with a FUNC_INIT command), mwifiex_cmd_timeout_func() requests
both a device dump and a card reset. Both are handled by the same
work item, mwifiex_sdio_work(), which first runs the (slow) firmware
dump and afterwards the card reset.

At the same time the failed command wakes up _mwifiex_fw_dpc(), which
takes its error path and calls mwifiex_unregister_dev(). That sets
card->adapter to NULL while the work is still running the dump. The
work then re-reads card->adapter for the card reset and passes NULL to
mwifiex_sdio_card_reset_work(), which dereferences adapter->card:

  Unable to handle kernel NULL pointer dereference at virtual address
    00000068
  PC is at mwifiex_sdio_work+0x1d4/0x88c [mwifiex_sdio]
  Workqueue: events mwifiex_sdio_work [mwifiex_sdio]
  Kernel panic - not syncing: Fatal exception

If the dump finishes before mwifiex_unregister_dev() runs, the work
reaches mwifiex_shutdown_sw() with a valid adapter instead, and blocks
in wait_for_completion(adapter->fw_done). That completion is only
signalled at the very end of _mwifiex_fw_dpc(), after mwifiex_unregister()
has called cancel_work_sync() on this same work, so both sides wait
for each other forever.

Fix both by reading card->adapter only once in the work, and by waiting
for fw_done in short slices, giving up as soon as the device has been
unregistered. Also clear a pending card reset request in
mwifiex_unregister_dev().

Using the adapter pointer after it has been read is safe because the
adapter is only freed after mwifiex_cleanup_sdio() has called
cancel_work_sync() on this work.

Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/sdio.c | 50 ++++++++++++++++++---
 1 file changed, 45 insertions(+), 5 deletions(-)

This patch was created with Claude code. My experience with Linux drivers
is poor, so please inspect the changes carefuly and let me know if any
changes are needed. I used a custom build of OpenWrt main for WRT3200ACM,
during development and testing. The timeout which triggers card reset and
kernel panic is addressed separately in another PR:
wifi: mwifiex: sdio: add extra delay for firmware ready on SD8887
https://lore.kernel.org/linux-wireless/20261222202033.89553-1-gvalkov@gmail.com/T/#u

Logs for kernel panic, disassembly and deadlock are provided below:

kernel panic:
Unable to handle kernel NULL pointer dereference at virtual address 00000068 when read
CPU: 1 UID: 0 PID: 23 Comm: kworker/1:0 Tainted: G           O        6.18.66 #0 NONE
Tainted: [O]=OOT_MODULE
Hardware name: Marvell Armada 380/385 (Device Tree)
Workqueue: events mwifiex_sdio_work [mwifiex_sdio]
PC is at mwifiex_sdio_work+0x1d4/0x88c [mwifiex_sdio]
LR is at mwifiex_sdio_work+0x30/0x88c [mwifiex_sdio]
pc : [<bf728208>]    lr : [<bf728064>]    psr: 20000013
sp : c14a9ed0  ip : 00000000  fp : dfb5dc9c
r10: dfb5dc60  r9 : 00000000  r8 : cd27ccd0
r7 : dfb5dc40  r6 : cd27cce0  r5 : 00000000  r4 : cd27cc40
r3 : 00000002  r2 : 00000000  r1 : cd27cce0  r0 : 00000000
Flags: nzCv  IRQs on  FIQs on  Mode SVC_32  ISA ARM  Segment user
Control: 10c5387d  Table: 03a3c04a  DAC: 00000055
Register r0 information: NULL pointer
Register r1 information: slab kmalloc-256 start cd27cc00 pointer offset 224 size 256
Register r2 information: NULL pointer
Register r3 information: non-paged memory
Register r4 information: slab kmalloc-256 start cd27cc00 pointer offset 64 size 256
Register r5 information: NULL pointer
Register r6 information: slab kmalloc-256 start cd27cc00 pointer offset 224 size 256
Register r7 information: non-slab/vmalloc memory
Register r8 information: slab kmalloc-256 start cd27cc00 pointer offset 208 size 256
Register r9 information: NULL pointer
Register r10 information: non-slab/vmalloc memory
Register r11 information: non-slab/vmalloc memory
Register r12 information: NULL pointer
Process kworker/1:0 (pid: 23, stack limit = 0x7ae8e5ba)
Stack: (0xc14a9ed0 to 0xc14aa000)
9ec0:                                     00000000 c1474c80 dfb5e300 00000000
9ee0: c1477700 c2a9d2c0 c142f5ac c1477700 00000000 c0a002dc 00000000 c142f580
9f00: cd27ccd0 c140a500 dfb5dc40 00c00000 c140a505 dfb5dc60 dfb5dc9c c014a618
9f20: c0f03d40 c1477700 dfb5dc40 c0f03d40 cd27ccd0 00000000 c142f580 dfb5dc40
9f40: c0f03d40 dfb5dc60 c1477700 c142f5ac dfb5dc60 c014b1bc c142f580 c0f03d40
9f60: c1443e08 c142b640 c1477700 c014b040 c142f580 c142f900 c1443e08 00000000
9f80: 00000000 c015419c 00000000 00000000 00000000 c142b640 c01540b0 00000000
9fa0: 00000000 00000000 00000000 c010013c 00000000 00000000 00000000 00000000
9fc0: 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
9fe0: 00000000 00000000 00000000 00000000 00000013 00000000 00000000 00000000
Call trace:
 mwifiex_sdio_work [mwifiex_sdio] from process_one_work+0x1a0/0x348
 process_one_work from worker_thread+0x17c/0x344
 worker_thread from kthread+0xec/0x25c
 kthread from ret_from_fork+0x14/0x38
Exception stack(0xc14a9fb0 to 0xc14a9ff8)
9fa0:                                     00000000 00000000 00000000 00000000
9fc0: 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
9fe0: 00000000 00000000 00000000 00000000 00000013 00000000
Code: ebfebdcb eaffff95 e518508c e1a00005 (e5954068)

disassembly:
00001d90 <mwifiex_sdio_work> + 1d4 = 1f64 <mwifiex_sdio_disable_host_int>
	struct sdio_mmc_card *card = adapter->card; // adapter is NULL
	struct sdio_func *func = card->func;
    1f64:	e5954068 	ldr	r4, [r5, #104]	@ 0x68 // r5 is NULL
    1f68:	e49460a0 	ldr	r6, [r4], #160	@ 0xa0

deadlock:
sysrq: Show Blocked State
task:kworker/0:2  state:D stack:0  pid:90  tgid:90  ppid:2  task_flags:0x4208060 flags:0x00000000
Workqueue: events mwifiex_sdio_work [mwifiex_sdio]
Call trace:
 __schedule from schedule+0x20/0xe0
 schedule from schedule_timeout+0x80/0xbc
 schedule_timeout from wait_for_completion+0x68/0x16c
 wait_for_completion from mwifiex_shutdown_sw+0x18/0x78 [mwifiex]
 mwifiex_shutdown_sw [mwifiex] from mwifiex_sdio_work+0x1e0/0x88c [mwifiex_sdio]
 mwifiex_sdio_work [mwifiex_sdio] from process_one_work+0x1a0/0x348
 process_one_work from worker_thread+0x17c/0x344
 worker_thread from kthread+0xec/0x25c
 kthread from ret_from_fork+0x14/0x38
Exception stack(0xc1c45fb0 to 0xc1c45ff8)
5fa0:                                     00000000 00000000 00000000 00000000
5fc0: 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
5fe0: 00000000 00000000 00000000 00000000 00000013 00000000
task:kworker/0:4  state:D stack:0  pid:100 tgid:100 ppid:2  task_flags:0x4208160 flags:0x00000000
Workqueue: events request_firmware_work_func
Call trace:
 __schedule from schedule+0x20/0xe0
 schedule from schedule_timeout+0x80/0xbc
 schedule_timeout from wait_for_completion+0x68/0x16c
 wait_for_completion from __flush_work+0x1e8/0x46c
 __flush_work from cancel_work_sync+0x60/0x98
 cancel_work_sync from mwifiex_cleanup_sdio+0x10/0x34 [mwifiex_sdio]
 mwifiex_cleanup_sdio [mwifiex_sdio] from mwifiex_close+0x1d4/0x288 [mwifiex]
 mwifiex_close [mwifiex] from mwifiex_remove_card+0x378/0x4d8 [mwifiex]
 mwifiex_remove_card [mwifiex] from request_firmware_work_func+0x4c/0x100
 request_firmware_work_func from process_one_work+0x1a0/0x348
 process_one_work from worker_thread+0x17c/0x344
 worker_thread from kthread+0xec/0x25c
 kthread from ret_from_fork+0x14/0x38
Exception stack(0xc1c73fb0 to 0xc1c73ff8)
3fa0:                                     00000000 00000000 00000000 00000000
3fc0: 00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
3fe0: 00000000 00000000 00000000 00000000 00000013 00000000


diff --git a/drivers/net/wireless/marvell/mwifiex/sdio.c b/drivers/net/wireless/marvell/mwifiex/sdio.c
index 417dc2649b99..98c58ec4eb00 100644
--- a/drivers/net/wireless/marvell/mwifiex/sdio.c
+++ b/drivers/net/wireless/marvell/mwifiex/sdio.c
@@ -2468,7 +2468,16 @@ mwifiex_unregister_dev(struct mwifiex_adapter *adapter)
 	struct sdio_mmc_card *card = adapter->card;
 
 	if (adapter->card) {
-		card->adapter = NULL;
+		/*
+		 * mwifiex_sdio_work() may be running or queued at this point
+		 * (e.g. started by the command timeout handler while the
+		 * firmware init is failing). Tell it that the adapter is gone.
+		 * The adapter itself stays allocated until cleanup_if() has
+		 * returned from cancel_work_sync(), so a pointer the work has
+		 * already read remains valid.
+		 */
+		clear_bit(MWIFIEX_IFACE_WORK_CARD_RESET, &card->work_flags);
+		WRITE_ONCE(card->adapter, NULL);
 		sdio_claim_host(card->func);
 		sdio_disable_func(card->func);
 		sdio_release_host(card->func);
@@ -3020,13 +3029,44 @@ static void mwifiex_sdio_work(struct work_struct *work)
 {
 	struct sdio_mmc_card *card =
 		container_of(work, struct sdio_mmc_card, work);
+	struct mwifiex_adapter *adapter;
+
+	/*
+	 * card->adapter is cleared by mwifiex_unregister_dev() when the
+	 * firmware init fails or the device is removed, which can happen
+	 * at any time while this work runs. Read it only once and bail out
+	 * if the adapter is already gone.
+	 */
+	adapter = READ_ONCE(card->adapter);
+	if (!adapter)
+		return;
 
 	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_DEVICE_DUMP,
 			       &card->work_flags))
-		mwifiex_sdio_device_dump_work(card->adapter);
-	if (test_and_clear_bit(MWIFIEX_IFACE_WORK_CARD_RESET,
-			       &card->work_flags))
-		mwifiex_sdio_card_reset_work(card->adapter);
+		mwifiex_sdio_device_dump_work(adapter);
+
+	if (!test_and_clear_bit(MWIFIEX_IFACE_WORK_CARD_RESET,
+				&card->work_flags))
+		return;
+
+	/*
+	 * mwifiex_shutdown_sw() waits for the firmware init to finish. If
+	 * the init failed, _mwifiex_fw_dpc() only completes fw_done after
+	 * mwifiex_unregister() has called cancel_work_sync() on this work,
+	 * so waiting unconditionally would deadlock. Wait in slices and give
+	 * up once the device has been unregistered: the adapter is about to
+	 * be freed, so there is nothing left to reset.
+	 */
+	while (!wait_for_completion_timeout(adapter->fw_done,
+					    msecs_to_jiffies(100))) {
+		if (!READ_ONCE(card->adapter))
+			return;
+	}
+
+	if (!READ_ONCE(card->adapter))
+		return;
+
+	mwifiex_sdio_card_reset_work(adapter);
 }
 
 /* This function resets the card */
-- 
2.56.1

