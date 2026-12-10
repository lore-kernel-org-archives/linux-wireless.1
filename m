Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925847;
	b=KBmOPqoNErIBwYza2V4yFo/VKM4l/BQSo6GbI58oY+DCcz7oTj2oKlk8X99uEaxaPhV6
	 35HM2Ln0miZluwfE3TQNsUrLT2/fVz9NiMelwn1969lRM2TInxaIrxSU5f5IV5bvd471N
	 2yjFZeYu1Xpc0J49m/laaadX4f+ecHOJvrPNzqwwwQ9wdd3kesNsT0QI5X+7VSBf+fsJy
	 n2tlYGh7zT9nkTotJ9CV8BzzljQ4MnDo1ki31YRwUoL/DuPDd0LHZpvQ5iYEoPZPrBwDp
	 P7wv2GiVC7MzU2KdxNrcvEW0gCamfAwrk4Bucu3u542uA9prrozW6o0mEY+K9qrWBdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=;
	b=4rju5nTnw7cTJ4jjXFTpW/OUv3vZTBJNyqOYx9KwEcqJvLo8+szscuFjJmpBVcUrRSlI
	 XmJsjfp4/RuX8zTYsskGuJI2cbPQ1KTMS7qOTBJWD9RQzYOJ+a/xktVcdbw6wiwbUmuIJ
	 smBkTvfeDYawM+00+z/lnjV0h8tuNMue5NctAGDrcE7aSZRIZVV75Q2VfyvX35OXqKWk9
	 3kiNT/LZkjZ272+d/map4jS0JEGnkgVtOVCcXpmjN6dbdDf78/zINOyDtunFj5OzQB+WG
	 3cAB8kEaPenU29J7BlvMNEz570b59g+WHLjcUk6RE5GOW+T3ZJZNxuER1wxEbau+/Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUMop6js;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBAE606A686
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUMop6js
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925847;
	b=yshF/Bv8mVkvB9Nchly0l0KMoXPCE1k4DvKDJQgzprYzJ9TjY/XIQsM/4pvJpsg0L82e
	 BRcqVA67FWRQCJ1zz05scYAr2Cq3V9W0iMmjHW+JX/So02jELit69j5IVKJsw19ZL8nXz
	 zakXc9zQoEIFF0dbL2fyucU2pIYlchZ9j7dPsI8Axv+OpGrIlTmTl7v9cWt+b3rgBk28D
	 700AmI5jt5y0MKcmWPdm51ZpNZqModUeV28DuJDA1NfZqoFvDrtdYTIJVnQX0m+i407o0
	 z8MH5f4yxtWMfHHk+JGjmGpwAhwU4MqULGim2Q2FwTvMVdLbbSW0o7L15DPhh61ohMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925847;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=;
	b=JPQZCDJc5dJoSftlebqWyDo8+85ALzMh6VC9e4PUbNBHAmvV6JYhpN9veLyhtMDeahcm
	 mgJk0J66VFw5DnfEJzs9/DLGAjS/ta+vo/g3ApG97GpBvrSTJC4l+SwX+W7yiufA4lM/3
	 hDFxQhOEjJo0xXjqKiBRRKuweV7+5g2HBd6XXAXuYAt12dmzgvRSTBZBkPUWyDHCGoic9
	 8HYAE1BRNVaUxMcNsDeX+VDSvyeP1diQC+wlmbgD0VL/lcJARwzIneVTffK3PiBmTrVTP
	 rEm2oc2ljt1HLE2j5F0y92CPxv3A3bFGztolyub3xcEl4HkDSG5OQKJq0SQswPg+87Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1921F00A04;
	Thu, 10 Dec 2026 18:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925847;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hUMop6jsel0xlhNGSCo4GFIFNrfa7+YqeeXg29DLP59ukNCgJX+gB+uf1hXsu0zCO
	 SaryqgK3YtBAGZL/yc/BGtwg1jHmQO+DyUiJ45ucU21k2jDAp6zkIZToV4/Bqc62OB
	 tD9LDVWnmJpd2cb2l23bMryIrP8nADG57xANNGLFKVFkFMw5T7YeBgvhpnzmyRMd2n
	 PzcDplzLZaP6I5ARnNqTExe0SZAG1nFGhFlzyyPbzSj4dccstR7LbwtgEQEFkZDofs
	 ZeITPHVt8SuYBaNxMNxFcbnx/hfMlgYMoCZFvH+mi96qh1THlAdEsOHw4VNxbHFhHX
	 lSs+HIRI2Dfaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAF0152241;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:08 -0600
Subject: [PATCH ath-next 4/4] wifi: ath12k: check the firmware state again
 after waiting for a reset
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-4-013c29fd2719@gmail.com>
References: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
In-Reply-To: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 Jose Ignacio Tornos Martinez <jtornosm@redhat.com>, 
 Runyu Xiao <runyu.xiao@seu.edu.cn>, 
 P Praneesh <praneesh.p@oss.qualcomm.com>, 
 Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
 Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, linux-wireless@vger.kernel.org, 
 ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=3248;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=rugxT9ryFxlKRgrsBqT7x3/NyYXPq6/ixtoF7LaCIDM=;
 b=MbIIKMlunlRilz8lJnQKBsXjF/+M3ael3qjlQzdvkrYdFbx4lj6gvInb5J2e+qXpuVwJ1Ramb
 AFQKNpoiRaoBWr5M3XHIZe1TOGZe24r4WIVywnDrb4+h101VaPObiPb
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

ath12k_core_reset() does nothing unless
ATH12K_FLAG_QMI_FW_READY_COMPLETE is set. If another reset is still in
progress, it then waits up to 20 seconds for that one to complete and
goes on with its own reset when it does not.

The recovery it waits for can fail in that time. When
ath12k_core_qmi_firmware_ready() returns an error to
ath12k_core_reconfigure_on_crash(), ath12k_qmi_firmware_stop() has
cleared the flag and ath12k_hal_srng_deinit() frees the HAL memory.
The waiting worker runs into its timeout, resets the device and powers
it up. The FW_READY event that follows finds the flag clear and takes
the path of a first start, which calls
ath12k_core_qmi_firmware_ready() without ath12k_hal_srng_init(), and
ath12k_hal_srng_setup() reads hal->srng_config, which is NULL (fault
address 0x104):

 pc : ath12k_wifi7_hal_srng_get_ring_id+0x10/0x80 [ath12k_wifi7]
 lr : ath12k_hal_srng_setup+0x5c/0x28c [ath12k]
 Call trace:
  ath12k_wifi7_hal_srng_get_ring_id+0x10/0x80 [ath12k_wifi7] (P)
  ath12k_ce_init_pipes+0x5c/0x1b8 [ath12k]
  ath12k_core_qmi_firmware_ready+0x50/0x784 [ath12k]
  ath12k_qmi_driver_event_work+0x26c/0x2b8 [ath12k]
  process_one_work+0x170/0x300
 Kernel panic - not syncing: Oops: Fatal exception

Seen on QCN9274 each time the firmware crashed again while
ath12k_core_start() was bringing it up after a crash: the second crash
queues the second reset worker while the flag is still set, and the
recovery fails a few seconds into its wait. Once the same sequence
ended in ath12k_ce_send() instead, on the stale ring pointer of the
first patch: a beacon update came between the FW_READY event and
ath12k_ce_init_pipes().

Test the flag again after the wait and leave the device alone when it
is clear, as the function does for a reset that is queued later. The
radio stays down, like after any other failed recovery.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index e4f78a8edf5a0..f74222a03ace3 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1829,6 +1829,17 @@ static void ath12k_core_reset(struct work_struct *work)
 			return;
 		}
 
+		/* The recovery this worker waited for may have failed in the
+		 * meantime. Then it has shut the firmware down and freed the
+		 * HAL memory, and the device cannot be reset from that state.
+		 */
+		if (!test_bit(ATH12K_FLAG_QMI_FW_READY_COMPLETE, &ab->dev_flags)) {
+			ath12k_warn(ab, "ignore reset dev flags 0x%lx\n",
+				    ab->dev_flags);
+			atomic_dec(&ab->reset_count);
+			return;
+		}
+
 		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
 		/* Record the continuous recovery fail count when recovery failed*/
 		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);

-- 
2.43.0


