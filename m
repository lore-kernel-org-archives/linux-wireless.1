Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925858;
	b=mPf3udkLdAXNFab2ZTmyyqsrSAdR+GLqmHGY/Y14LP8FHKhxi/nHd/komX7+1oaZcKdJ
	 Ug5iSXCijMZmCktAhNtfdJoEFl3YNh+mxSZUwSDNPEVtWna+LeOlYDZzjZdtf0+6W+IEz
	 0uzijaSpkXaUEOWNhcMtYsawNdiRAYN91ArxR6MfalRssrBsd8XkSFuk5vNjBxfnVHyER
	 /jttSEqZs1fz0bnOuNNfVz4q91UhYDiSQnb2pdAj5Qp8tej7f0gBEOQkS5FWvIhEL7eK+
	 22pzB7Rs2JzYlToVuE+GSna3+xOuWxX5wo9RjuIbrRFDgBB7TB9sG5Uw4nJhbn7e12g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EmbZBGghTL+LcEwEJfvzBjxFaCdyitJfhN4FaQiR9Sg=;
	b=uwlS0RkcprNRikfy2DCgxKtDib9uxXa+w2FdM5qo0iOGAUVSow5wEoFRJRZ/96WrzV2w
	 WZNEYkSaGXHO8iCMkqKuOM5jNpj+GJpp66A0lvdtBZvSQLPu2Nx9p9Ca+Fao6qqmbwp3l
	 rmG+OyQzowZmxkljFgJcMH4jRQBj11Kj19BhPOYy100Rhpd7nYQpGlCHBjmyI8c5HmkqF
	 /klEjU/FQl6IMsVR5rREn8APXtdmG/ZQN1TQC+9M9b2Wn4F+r7dYA5L8kyYkyqUP/xPja
	 aDW+AFT0SrWXw5uTg1GLX78bZ94uGDSV+l6DDNrg/oBJ78h8SqOslBSK/eU8oB63j3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDJRaq97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF3E606A32D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDJRaq97
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925858;
	b=t7MG79XL0KGITRt0M6OWTfvFIxYqtZ3DfevYHFWv4LB1bORlrd8Km2pQStVNhCf/YHmV
	 CovnNk3akklqiEmWA/NtBFZ+CYG4pWBEVUuszJGNyHZOunFw5c6+NOqV1tG/x5qhgU+j8
	 HnDbIjgjigrbnIvdCM3xtqVh59PoFmGdEIU8IFNe/Q2NZ5BGH+5M9sMhE/J3dAT34CYgN
	 aq1EJP6vYpjcI8LdLk5aniHpvOcsZF+zW6Msu7+AOdYm05x9BolsUXGD44cTOCkFK+k29
	 e3u40iBSg9BiZbgsCE9SendflCv7fMRMpGXX2SUUaOAbxB4fo0dc8KjtERGPEWsqNhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EmbZBGghTL+LcEwEJfvzBjxFaCdyitJfhN4FaQiR9Sg=;
	b=S53bK4K0JopIKnAO78fWgVOLSFkbngB2AtznCtioEn00MAyJIrDxc1Jp7HKczWhPk9j5
	 JKq1cgDdbGk255vyJ51xBzFYQC4EniDlb4VQcOrKYd7T9DTUBKW0vJ2LqZAZpo+xLsRI0
	 p+SauPX09TIbBu7scxaG8RK2FnChDYG8GfrGfrF3F6ATYdqhjUl+Ct1T8mNjEMeoTD6BD
	 GAkl1XwRIHUOBBkG8/SUJTfUbxznPY/BBA/fhNfFQsf8ynJklPgPZDy7tFWshdLpYlT0k
	 +m2SBQdW6gNlIxu9f4zIHomy9nPgCTLcQGh4lfQpe11bxoEwm2f+YRIcb89QVGhfi+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D385A1F00A14;
	Thu, 10 Dec 2026 18:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925858;
	bh=EmbZBGghTL+LcEwEJfvzBjxFaCdyitJfhN4FaQiR9Sg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gDJRaq97boAFZ3Uo8DcGKYliBTFpyG12i8FjPGrdaG5j5SkxsjIN9fKdBDzuZW+OA
	 r+uq7ktFSlPN5RjSqaTfZXvluO9BzVcwnnawHXft4ImNrnlkt+re+cJKXIU0bi/+yh
	 p8BrME+xeo6vjNxLJhHqXSalE53q9TP3JLJihGXmB7+pqO5VKcrNa+WaOe5diM04Fp
	 +XlCT8bTx7YQys3xY2EDbynr9PMQDO4xBFJjmVr/piVc2gjl1r7LtPkZym5Pn7zCPu
	 p5i9Ni+tO1QVjHOk8fh1ZixSgR8gSOt7qHv/PaCdF0NQlkEcAXcalejNUpKLhOoUaY
	 30l2MUhlO/YLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6493552254;
	Thu, 10 Dec 2026 18:04:17 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:17 -0600
Subject: [PATCH ath-next 1/2] wifi: ath12k: do not put a bank profile after
 a failed recovery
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
Message-Id: <20261210-b4-ath12k-failed-recovery-v1-1-397dbb30dd20@gmail.com>
References: <20261210-b4-ath12k-failed-recovery-v1-0-397dbb30dd20@gmail.com>
In-Reply-To: <20261210-b4-ath12k-failed-recovery-v1-0-397dbb30dd20@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 P Praneesh <praneesh.p@oss.qualcomm.com>, 
 Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
 Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, linux-wireless@vger.kernel.org, 
 ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925856; l=3260;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=QDekwhUyxnVsoeHDlp3jlB28XcI/IcBZqGaM20MKClo=;
 b=VGpm8Mzsf/NzxW5kUp3TqOhvOkbBFK5m1ziYiFRc/u2us8vNrY0FpWxhEf/GFdkB5W/4VTEpz
 ZutJ+Oq06sSCIlwYpjrN4TODIKB2ZPdi2A4vTZ9LoYfmLtpAWk+BWF8
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

A firmware recovery frees the TX bank profiles with the rest of the DP
state: ath12k_core_reconfigure_on_crash() calls
ath12k_dp_cmn_device_deinit(), and ath12k_dp_cmn_device_init()
allocates them again once the new firmware is started. If the recovery
fails, before that point or after it, where the error path of
ath12k_core_qmi_firmware_ready() frees them once more,
dp->bank_profiles stays NULL.

mac80211 is not told of the failure. The interfaces of before the
crash are still there, with arvif->is_created set, and when one of
them is removed ath12k_mac_vdev_delete() runs for it. The vdev delete
command fails, and at its label err_vdev_del the function gives the
bank profile of the interface back. The kernel reports a read from
unreadable memory at virtual address 0000000000000004:

 pc : ath12k_dp_tx_put_bank_profile+0x64/0xb4 [ath12k]
 lr : ath12k_mac_11d_scan_stop+0x3ac/0x500 [ath12k]
 Call trace:
  ath12k_dp_tx_put_bank_profile+0x64/0xb4 [ath12k] (P)
  ath12k_mac_11d_scan_stop+0x3ac/0x500 [ath12k]
  ath12k_mac_op_remove_interface+0x80/0x1cc [ath12k]
  drv_remove_interface+0xb0/0xc0 [mac80211]
  ieee80211_del_virtual_monitor+0x6a0/0xb38 [mac80211]
  ieee80211_stop+0x80/0x140 [mac80211]
  __dev_close_many+0xc4/0x1e0
  netif_close_many+0xa8/0x184
  netif_close+0x3c/0x7c
  dev_close+0x68/0xa0
  nl80211_del_interface+0x40/0x84 [cfg80211]
 Kernel panic - not syncing: Oops: Fatal exception in interrupt

The modules have no symbols for their static functions here: the
second frame is the call in ath12k_mac_vdev_delete(), the fifth is
ieee80211_do_stop().

That address is num_users of bank 0 in an array at NULL, and the
decrement is done under spin_lock_bh(), so the fault ends in a panic.
Seen on QCN9274 when hostapd removed its AP interfaces on an AP with
two cards whose recoveries had failed 740 and 194 seconds before,
with "failed to receive wmi unified ready event: -110".

Leave the count alone when there are no profiles. With that the same
removal went through 39 seconds after a failed recovery, and the
interfaces of the card were gone.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9a..34a6eeaaaaa49 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -391,7 +391,11 @@ static int ath12k_dp_tx_get_bank_profile(struct ath12k_base *ab,
 void ath12k_dp_tx_put_bank_profile(struct ath12k_dp *dp, u8 bank_id)
 {
 	spin_lock_bh(&dp->tx_bank_lock);
-	dp->bank_profiles[bank_id].num_users--;
+	/* A firmware recovery frees the profiles. If it fails they stay
+	 * freed, and the interfaces of before the crash are still there.
+	 */
+	if (dp->bank_profiles)
+		dp->bank_profiles[bank_id].num_users--;
 	spin_unlock_bh(&dp->tx_bank_lock);
 }
 

-- 
2.43.0


