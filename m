Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925847;
	b=ilb+4weaB6h6HuYvNOQgixfgmhHUBLpZv1SFC1ZmuOhB3PYpt52pTCC9ExzCSi3xXTSn
	 sneWAzZgMYciQxe8P7Qj5z8/KqC1quMMDpTfkTiFqBCx2U3VdkAgjW50pHDDQCIQF0W3G
	 mhpuXrnxStX11LhyipQscHVOOrVwa3NzkDArkfa5BREwhbbtIKt71QgS1IO+bEJa/qZgY
	 +hFOl2rzRZaC8QFmyu5bGzvSY7EheGllN5OdvtIs77LDJ1fG15pSrqQoCx1koZyiZGkEd
	 7+K/koipjLNiS02WhVgrxN/eVJw6e4x4/k0ikOJ63XWpN1MYrCsXlcOV0PF3LNKXizA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tDQZO7D7O7Yp9SqCi9XVqs6cU3n06wfZi8O6PW7R9Ak=;
	b=oGF/qbDjriWwgB1OEDfGzEdJIm2oL212lxbsyHicUFt06h4wILWt6n88UrLns/VYfO24
	 xdu5xIZZTvhfl7/b8pacguglat4wP9wl77NIHGUBtKqDowogjCmx0W1JponQdmi4Yfwo0
	 pf9tzhf0hzO9f3wt7igu+tWpokF00lclZVDbCDLTdlLYdusZh0adMiy4qcbA4KLiiaeqS
	 BZ/XkmfF/4ud39B0LQSPLtF920JJvrZJFxGiNk6VDQ56fNflnTCO65P16Z1OoOaZ4Vp9t
	 +a+2D+N1b0+oQJTiZMZjSv8OnTxEVhNgSGDGjyOuqoSeuoJwf4lBEvQAClNEh61R2PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fez+AlXW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA8E606A32F
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fez+AlXW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925846;
	b=Oh1jd+0LTwbL73o/xsMdIXDfuJEGDYzw+FzZ2RwGddXIHx5bInEwQ1ZDsSwIX0J1EnkT
	 r5/M9PkCage21IcXQdKOQErsVOjBkxY8F7+ZgmtkJcm1+wayLEIMzFcpmpxv0RmsWISRA
	 kN/oPt4cuKWLL70tWGlzzp3u0WofzuKtgQFEqdcje9AJhoOZdu3wTWJisCyntssNhEZWH
	 XVgwqu27vldWBzmW/Xac9PnyIgSSXF3vPWti1QEdhtLZwvmWZPiLsdnFHBgmwpPF08UcR
	 nguCftX0FI9lT5rALJrO5ml2d5RFqDXuAAJ5pBUueVQFp1qSqLSLLQ/HwqkYcLCMMsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tDQZO7D7O7Yp9SqCi9XVqs6cU3n06wfZi8O6PW7R9Ak=;
	b=HY3PRs/SLpPBKD6o8mA6Cp0imBcOtm+WZQeJPtN6+i6cHuukNP2CuZHcUXWDgo6/Q/TI
	 T1hsfqdO9bpuQLF8nCRTWJ0fe8TLoCnJ/vaueFLuTAslgJsL8zAV/Pi/aksRvr8XhLFK6
	 CExAlUA4Ti2NuJQALsRT00GO+CzvDvWqyC00MoZSGUrFaZL/TBf6fPbsNiqTikuP1WFmy
	 aaiI7ZKZeyGwiLSH7XTfonnrUZXCO/jjcrLezU3Nx50lrZT5mCEpAjCV/5Cr8Z+Uff0mn
	 iFaNiP33smkNrueLXBsgWp6uhNuInKGiJCAmUFOWRhsPc1Y+WfMfyFTEvxxUCAwk/tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD4C31F00A07;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925846;
	bh=tDQZO7D7O7Yp9SqCi9XVqs6cU3n06wfZi8O6PW7R9Ak=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fez+AlXWcksq2AAgO6uF9yBxv9GiPtL88WZAKfFkYGqe4HysRYK/xSyb5i4j95InY
	 DoYFx3oEzQ3qCK3k+WcnVeOBCzQhW7FQtwEzT3tXn6jkI7DmVqkm0cHqGgXTHHNMAH
	 OG+wie+XoR5fhly5eOe2Y5oReDxvEgben/eBW9kukMO4IPyD4sGEaCQXHHSKWZzIaG
	 50kE2qjW92L/FUTey2cvz++dJRUOYQnny/176Qrv/yEodBUTiUfrPNzdEFavOWHV4+
	 daSwAAeCChWWD3OEkALfaHziuV3X95dFyebWQeeflgNnU2wRND0Ip9mAVOZ5piMfpy
	 0aHkSEL1zbchQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59A4D52239;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:06 -0600
Subject: [PATCH ath-next 2/4] wifi: ath12k: keep CRASH_FLUSH set until the
 CE rings are set up again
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
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-2-013c29fd2719@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=4358;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=rOhHaRwsoWtsAgpgFy3lZzqZgTQqw/TLObT/PbBE88I=;
 b=6Ggf1jwzE0t4eR3Mbf//+6ddCGK4+StDKQFeS++uI97JlASLjLOAtRFPYW4GYXwBlaLFSht9p
 nQcd6LZk0tbBYSkrr6FcQHNoTge5oaR19jtJUiB2Gj3giRN9UNiyP8D
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

After a firmware crash ath12k_core_reconfigure_on_crash() frees the
HAL memory with ath12k_hal_srng_deinit(), allocates it again with
ath12k_hal_srng_init() and clears ATH12K_FLAG_CRASH_FLUSH. The CE
rings get their new pointers later, in ath12k_ce_init_pipes(), which
ath12k_core_qmi_firmware_ready() calls once the firmware has been
started. Until then a CE source ring keeps the tp_addr that
ath12k_hal_srng_setup() gave it before the crash:

	srng->u.src_ring.tp_addr = (void *)(hal->rdp.vaddr + ring_id);

and hal->rdp.vaddr is the memory that was freed. CRASH_FLUSH is what
makes ath12k_ce_send() leave the rings alone, so with the flag clear
a sender reads the ring's tail pointer through the stale address.
That is the fault shown in the previous patch:

 Unable to handle kernel paging request at virtual address ffffffc08271510c
 pc : ath12k_hal_srng_access_begin+0x8/0x30 [ath12k]
 lr : ath12k_ce_send+0x10c/0x300 [ath12k]

The page offset 0x10c is 4 * 67, and ring 67 is
HAL_SRNG_RING_ID_CE0_SRC + 3: the source ring of CE 3, the pipe for
WMI commands to the target. On this arm64 system the block was
remapped and its mapping is gone, so the read faults; with a direct
mapping it reads freed memory. Seen from ath12k_mac_op_get_survey()
and from ath12k_mac_op_hw_scan(), both times with this page offset.

The previous patch keeps WMI commands out of that window. HTT
messages do not pass ath12k_wmi_cmd_send(): they go to
ath12k_htc_send() directly, and a write to the htt_stats_reset
debugfs file, for one, sends such a message without a look at the
device state. No fault was seen from a sender of that kind.

Clear the flag in ath12k_core_qmi_firmware_ready(), right after
ath12k_ce_init_pipes(), instead. ath12k_core_start_firmware(), which
runs in between, talks to the firmware over QMI and needs no CE send.

The FW_READY handler in qmi.c cleared the flag as well, before it
called that function for a device that was not up. That is also the
path of a device that is powered up again after a recovery that
failed, with the HAL memory freed and not allocated again. Before the
previous patch a beacon update got to ath12k_ce_send() there, 0.15 s
after the firmware had reported its version, and faulted on the same
page offset. Drop that clear, so that the one after
ath12k_ce_init_pipes() is the only one.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 8 ++++++--
 drivers/net/wireless/ath/ath12k/qmi.c  | 2 --
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..e4f78a8edf5a0 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1431,6 +1431,12 @@ int ath12k_core_qmi_firmware_ready(struct ath12k_base *ab)
 		goto err_firmware_stop;
 	}
 
+	/* After a firmware crash the CE rings kept pointing into the HAL
+	 * memory that ath12k_hal_srng_deinit() freed. They are valid again
+	 * from here on, so ath12k_ce_send() may use them.
+	 */
+	clear_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags);
+
 	ret = ath12k_dp_cmn_device_init(ath12k_ab_to_dp(ab));
 	if (ret) {
 		ath12k_err(ab, "failed to init DP: %d\n", ret);
@@ -1510,8 +1516,6 @@ static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 	if (ret)
 		return ret;
 
-	clear_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags);
-
 	ret = ath12k_core_qmi_firmware_ready(ab);
 	if (ret)
 		goto err_hal_srng_deinit;
diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index 3b60d624b0aa5..e9b98182c5dac 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -4534,8 +4534,6 @@ static void ath12k_qmi_driver_event_work(struct work_struct *work)
 				break;
 			}
 
-			clear_bit(ATH12K_FLAG_CRASH_FLUSH,
-				  &ab->dev_flags);
 			ret = ath12k_core_qmi_firmware_ready(ab);
 			if (!ret)
 				set_bit(ATH12K_FLAG_QMI_FW_READY_COMPLETE,

-- 
2.43.0


