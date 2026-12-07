Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685172;
	b=FjYVcjShIjx4d0aPj+mlyIvGuRjuILp+Awsa7SbQtE53hoxTngvitpm3zOB/BttQ3Qwm
	 zbGp/glx6Er2voo122pN2zMNq3YaVk/qP91VZNpuWt63amsKB5ACtcrbE/WZSENsDcl/N
	 DzclrY3Ke4OYuAdMvrLyZrhkHvZ5C09V1NbGoM7VBhpFjda4r/8v7PxRd2aS4GRxpAy6K
	 ms71z0KjE3Y/EBm/qCRRXOb6S+CtuERVGXe3CTpkEy+Daws4HpcJhf725ghRaZ1dGuOhm
	 MivxZ9XZ7Q34wGXXTElpVcOPfjvjE13Xaqm1IbPaux4/q7HQsSYsVNMhhrWubBXurow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c9Bw6tGCcx3KDuCrM4WizQvwsnpWTa8Qsb3l8ESUtcA=;
	b=D15u09GcinXmcLWto7I/D1gR3zsWF89v2Vh1nlER8wsyumM+SWA90lywKlEWrVx7jZkW
	 cUMAOkQ09S6Pv/kwaUl1uc7/xj35hgQPFllXanPmGvvB91hwXEIqhYYLdCjtZgucPw8+7
	 a1Rh8JF8Q/vUf1jyxTsLMDo9quibjSr//WrnomyfyJYi+7jW5wga3MoA1TVdMW3uKjBCA
	 Shbp/xhlbkYSyBWe/40JfeCS/jGLRVab4nlC5vLTb9nC0rjlfut7FoVbANOHMMfyeppm/
	 OErDB4+ajO2fkCekKU67d6kbe9819h1w29XRtr9yb+pzRVyftolETxt4ZU/g1iwjIGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPppusUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E6B606A32D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 23:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPppusUv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796685171;
	b=d39kTOwXfafKNUQhEe9ZYa94V0w+mXVtmbaJl8pXL4wyGBohkZ1tsU4stji/dLD/+kZy
	 Cl93MmjLLiGFJ5EE05F7D97EXiF9pFRwubXn6Zm9X9TdRDJyvxVhnmRNs1itMnQOU1Yfy
	 +IS0WX79DDmZziJGCJCri54cmJnpF0f7pnbn6ZmLk3/ZjsSgzKoUHoeXS6TFuawI3XEgH
	 bzWQy8bo1/CH9X3LbVa2ULbY/ODMICIIZj6RjZtqdcLILpLpvb5kz+5zrEDYOlUHNNptZ
	 DGeVG0zWdKXi0QG5P3LkFhe6lbKlx1WnEipKRnCP5+PHdKO8sAQVI0Ve/a/NRbfOg1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796685171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c9Bw6tGCcx3KDuCrM4WizQvwsnpWTa8Qsb3l8ESUtcA=;
	b=KvOsmAilvr9ttui8PnMrDv0G7GlNfyCKTwfgzkgl3UhYfkM/1KBTetzOY5QpyaHaFpKt
	 u9p986JoZT2tks/x+pNcF0Scn/8EjKFMg+yr4Urav0iAAX35ZNvBSNStjMR1RnHT2WEtY
	 0Tz0kqNFvwgBLQdpPTgStG3xiz3raB8sr6eX42G7LxvNXxR0ilieoZ3s/6vbO+d9GLxmO
	 1CP2YdBZdkMfbsF//Qb1NxUTy955iqleMQYBX4nsWf9Yhs02o0ML5CPwoiiVUNBzbMNNE
	 r+iJP9VyE4UlHXSbgtau0yXk8+SqfsaRwTG3vHmYT6Gr0SG+UVGFeXkJRUv0OhQCVGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 556C71F00936;
	Mon,  7 Dec 2026 23:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685171;
	bh=c9Bw6tGCcx3KDuCrM4WizQvwsnpWTa8Qsb3l8ESUtcA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MPppusUvsUuMUvhdtBwF0/tNd/z4HgBpab1+v0hCyjQBcTe5/RCjVD7XnSE/e3Hpu
	 1RgC/0jriytxPDTLzoj846RQjD6HK9VSUpDsZJEqGtcEIr2EwosjIfwbHR52oZ2vsH
	 TmJbIs5HUqlka1HbzUpJDiI6hz5jYnQZR941lTMHr6Rxh2FZ0Ig9x7GddINign6Qm7
	 2OXyBdJF1kOEZWx37wNdKwKQUAPl1H0I8JgZ1KMo5ZekCJ+AatlOfuRaYqz5msGV6k
	 LdxWHogjwe67y5cTDenZF4QBGF5MNAYQiaTjO1W19rsYUxFrzWVBPCZOR+gz8FG4Ax
	 lMVT06n3/eryg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA5DF50F87;
	Mon,  7 Dec 2026 23:12:50 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:12:51 -0600
Subject: [PATCH ath-next] wifi: ath9k: refuse beaconing interfaces when no
 beacon buffer is left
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
Message-Id: <20261207-kbug-l2482-v1-1-a289f9097abc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHI9F2sC/yWMwQ6CMBAFf4W8s5uUDVr0VwwHFldYNdW0xZAQ/
 t2qx8lkZkXSaJpwqlZEfVuyZyhQ7yoMUx9GJbsUBjs+1Ow83WUe6cFNy9TK0e+lcV5EUIJX1Ks
 tv9kZfZ4o6JLR/U2a5aZD/r6wbR/ObnYHeAAAAA==
X-Change-ID: 20261207-kbug-l2482-8b975b407bbb
To: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Felix Fietkau <nbd@openwrt.org>, linux-wireless@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796685170; l=2318;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=Qbu2dPJe1/6NppX+sB+KtD2SDPY71sCp8/uChUrIvxo=;
 b=30g8YqhFt1xtjdtktjCMAdZ4nHZba5fiVwO58onBFF41bw5Z3+n+B56Dj/7lOSEhISgMk+iIy
 6X4YEGEzqR4CcXmc268FNKRMawMk4spbWkjO/WUu5ToRVGk5VHxQlia
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

ath9k has ATH_BCBUF (8) beacon buffers, but the interface combination
allows eight AP/mesh interfaces plus a P2P GO, which mac80211 adds as
an AP vif. For the ninth one, ath9k_beacon_assign_slot() takes the
head of the empty sc->beacon.bbuf list as its ath_buf, corrupting the
list and struct ath_softc and overwriting another vif's beacon slot.

Return -ENOBUFS from ath9k_add_interface() when no beacon buffer is
free, and from ath9k_change_interface() when a vif changes to a
beaconing type and none is free.

Found by a static analysis tool.

Fixes: 95ae4812461b ("ath9k: support only one P2P interface")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
If you prefer, I can also stop advertising 8 AP/mesh + P2P GO in if_comb.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ath/ath9k/main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ath/ath9k/main.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 740a6fc7b067..85dbdb08f93f 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -1336,6 +1336,11 @@ static int ath9k_add_interface(struct ieee80211_hw *hw,
 	struct ath_node *an = &avp->mcast_node;
 
 	mutex_lock(&sc->mutex);
+	if (ath9k_uses_beacons(vif->type) && list_empty(&sc->beacon.bbuf)) {
+		mutex_unlock(&sc->mutex);
+		return -ENOBUFS;
+	}
+
 	if (IS_ENABLED(CONFIG_ATH9K_TX99)) {
 		if (sc->cur_chan->nvifs >= 1) {
 			mutex_unlock(&sc->mutex);
@@ -1391,6 +1396,12 @@ static int ath9k_change_interface(struct ieee80211_hw *hw,
 		return -EOPNOTSUPP;
 	}
 
+	if (!ath9k_uses_beacons(vif->type) && ath9k_uses_beacons(new_type) &&
+	    list_empty(&sc->beacon.bbuf)) {
+		mutex_unlock(&sc->mutex);
+		return -ENOBUFS;
+	}
+
 	ath_dbg(common, CONFIG, "Change Interface\n");
 
 	if (ath9k_uses_beacons(vif->type))

---
base-commit: 5a8133e555325daad4cb4638887a5dc55e9e7ed8
change-id: 20261207-kbug-l2482-8b975b407bbb

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


