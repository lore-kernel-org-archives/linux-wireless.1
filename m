Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612481;
	b=vmi2vYKEQh2c8QmdIbgp1VvVG8aMbH0Qklzj8eA1T/g3HRrwRrB3hj5H6kVoCViNiQ3p
	 nuQVj/6aoNoEc3RMpki5XeR38zB+zPAHiyUTvuo75A6+bVpKr4W1JnrohxGpd1dxtTz47
	 uVFR8cJwy4Ew0WqhuyymFklSxYfcj8ldjfXeYqbsepSCZvgC4aa1GImpKkPC3g5G3KPjo
	 rVWzly2jtdgQv+vQfyrG5BNKq/Sf3kEfxLzKskk70Pvb8lxgILElJaaCW7bafhaPG+69q
	 rE2Sv0nV8YR5Tvh4vMMf/OfBquIGoWWS7bn1q2CO05FTPmsckn9QiFEGaAiZgByu2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/O14bPfeQEM13OM2TUC7IoZ0de+RzrvVB185YN5Qls0=;
	b=drH0smI6H2R3F84G3yXIm36BAQrp/dtVq7c/XmIqL5Sn3YKGIIMrsRy3gddzKTzN2Vs0
	 SQB/iGr2+yH/unoUCZuV15t59PikdyN97axHUjZZFMu44+dHg4UMlkKDwfv2ABtABBLv7
	 sIOI/pIf7nqsZNOa90f2iMORfcn9aAwAYNDzZY6CToqeHavC/6w8gpadq3dZMAdRAcNMT
	 az0dyeacf0WQC9UhxNPwVnvLOuvG1+ScvF6bH4l6PnsxKBmfMhbBM3AufU6S7wxcVLOil
	 yBjIc2W0wuxyZszIFul4otes63OvRQoFy7dmNdijtQNAP4DtvCAXxapqKH/EBqXBFjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7pVBh1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A69606A6A3
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7pVBh1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401981F000E4;
	Fri, 18 Dec 2026 16:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612481;
	bh=/O14bPfeQEM13OM2TUC7IoZ0de+RzrvVB185YN5Qls0=;
	h=From:To:Cc:Subject:Date;
	b=V7pVBh1dUquL45S0ofyJ47pJAjnodVZSFKZ04om4WLPfYaUZL7ccuVLFw+8D2G1YU
	 UXU3lnaPsXpW8ckEn9ZS8dgfNQnNNGo4OSv5lTMUcE9q7EUxaMnHEzZx/1HlWDRRm4
	 v3NOtIOKGnQowuGwIJoR+rlmZPNXp6q/86Edsp0xvThXEG2BUs0bQhyzIZYNpVdFOK
	 cfwLS75FuWewjHvx/uX2JC4V3hkogjJanFadH0kz3Aw2gtNwPAd+qTTn/B0PgaS9wK
	 60yA3of88jrtyyLCZNK1wLok6rWoxDkXt1Ci5ctkmGhMk8xranLjMaqMEnI/u/LR39
	 +BrbhUx0wjBug==
From: Sasha Levin <sashal@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: ath6kl: don't take list_lock under ar->lock in tx completion
Date: Fri, 18 Dec 2026 11:48:00 -0500
Message-ID: <20261218164800.3544245-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ath6kl_tx_complete() holds ar->lock while ath6kl_get_vif_by_index() takes
ar->list_lock. ath6kl_wow_suspend(), ath6kl_wow_resume() and
ath6kl_check_ch_switch() hold ar->list_lock while they send WMI commands,
and ath6kl_control_tx() takes ar->lock for each of them. The TX completion
worker and a WoW suspend or resume can deadlock on these two spinlocks,
and lockdep reports the cycle.

Look up the vif with ar->lock dropped, before the per-packet accounting.
Keep BH disabled across the lookup, so the synchronize_net() in netdev
unregister still waits for the loop before the vif can be freed.

Found with slockdep.

Fixes: c4f7863eae6f ("ath6kl: handle concurrent AP-STA channel switches")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath6kl/txrx.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/txrx.c b/drivers/net/wireless/ath/ath6kl/txrx.c
index 609d458ca6c57..3fba643a5136c 100644
--- a/drivers/net/wireless/ath/ath6kl/txrx.c
+++ b/drivers/net/wireless/ath/ath6kl/txrx.c
@@ -730,6 +730,18 @@ void ath6kl_tx_complete(struct htc_target *target,
 			continue;
 		}
 
+		if (eid == ar->ctrl_ep) {
+			if_idx = wmi_cmd_hdr_get_if_idx(
+				(struct wmi_cmd_hdr *) packet->buf);
+		} else {
+			if_idx = wmi_data_hdr_get_if_idx(
+				(struct wmi_data_hdr *) packet->buf);
+		}
+
+		spin_unlock(&ar->lock);
+		vif = ath6kl_get_vif_by_index(ar, if_idx);
+		spin_lock(&ar->lock);
+
 		ar->tx_pending[eid]--;
 
 		if (eid != ar->ctrl_ep)
@@ -743,15 +755,6 @@ void ath6kl_tx_complete(struct htc_target *target,
 				wake_event = true;
 		}
 
-		if (eid == ar->ctrl_ep) {
-			if_idx = wmi_cmd_hdr_get_if_idx(
-				(struct wmi_cmd_hdr *) packet->buf);
-		} else {
-			if_idx = wmi_data_hdr_get_if_idx(
-				(struct wmi_data_hdr *) packet->buf);
-		}
-
-		vif = ath6kl_get_vif_by_index(ar, if_idx);
 		if (!vif) {
 			ath6kl_free_cookie(ar, ath6kl_cookie);
 			continue;
-- 
2.53.0

