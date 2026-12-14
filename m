Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230663;
	b=w1fvKNScPq+Ve7Kl2uKmvxFBxGClBxJSZoXdJExQXbj9vJ/qOGfz5zJXuKn92aOXqBJr
	 UdWOOLWA/VGVrxnaL9ABqt2gLkNU80PEp2B1nCkAlB/kfOhu4PZ1r2VvStC5kgL/sgmkI
	 FtZZzo9xzCwHC223stLrA28dFHxojV7EUV/Nlr5+ZgDF3vHx6EancbkVEt6LrNnbfbwGt
	 QwEg48MrGaitlcFp+hD7AHGejnefdm0k2y4GuIPD/WgZ3TVm+vISh/BYxwhfWJtu2lwpP
	 XHjc/xgX0d0B9swMnx/Cfe6f+gzMByJxnjp4xTsHxXCMgGHGmh+yvG1xOFONE3lUN7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VPZbyPhLoElmRb/dgqEQEnwfOu9xL2X3GpiqF7/TCdg=;
	b=AcAwnrdMPcZed1BkIVGxUtlgZKlpdlbbwbOl//5ujR+SWHTPHIVuQqLBC/L7FRLkuLI5
	 DFtgndnvzPKtGsIwIc2J4iLOfU1a8qYmOzFGjk9ISDS1RBxRLS3LzZUh6f0mkEdTS+GE8
	 Cwz46fXvi/EWDlaGJTvGXObHHBuFgqzLsgn2gJrM/pLJaPZSD0HAwwcDaVUFjBU6h3jmr
	 y1cm3KD0Dtximl7H83I0UHX+HA81Phc23Fr54Kqximrdm/kJ+3Os+02aTFpGOY4JLhfRJ
	 uq9Caed4OEmqQHGb9jv7ZWTYRHDy2TtfjTGVad5iTonkrylm8IcO7goTj5WEw7XO3/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnFxuDxM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC16B606A327
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnFxuDxM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230663;
	b=e5JZ+xphoJlSOShHBcsNGx85lL8EjMhQE524a4kzV45WWalv8xB9ldjOsmYaRNUSuOvK
	 m1lqrNb297x9zf9sJTkJeWp6HMMgCgFJjRp7Takeh3dNhy7dcMJGsAY0nNmUPAG6vqaTw
	 CmlMBVhCBAPvCNL4MjpHnS9ALnGzc55vsnb3b4T6Dxn3F374aowb+y9mbTkWS/AqsIP+S
	 Uzzffuj9B4LYpQ56lzsmghd+Mty4YAZCEtqUzAyPc9U009HAqEfPucUduucg1ZgOG/SM/
	 sNkakKq96Zf63XLY3XtJExTsWRibuvMMX/toLrqdtN1kPTrvVTfHyKZlGqp6uovZ/qQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VPZbyPhLoElmRb/dgqEQEnwfOu9xL2X3GpiqF7/TCdg=;
	b=jPjnGoUOiEtQ2qnft9aA+blLkin8mgwrM45gus/SFTCg6BXM8rhWforXcWS75EEtWfuh
	 Q7NInvRSkIaOna0aF1oyHkxxVq2nazM9pQqYRoPhzmoGqBr7MsNPRTsIyXifqdBiWfMan
	 jL8mKvuVOtHo1IdzZLcRJa4o0ezAUndI9m7SYLLWFKdDpOdrxcI4wiSbaZ3vricr25l1j
	 a3+USoVQvIJBukb03zsg9XxzP1CXH2eMbGTTtZAOk8KQTKJMjuOUJ8TspLqEWhhC5QrGZ
	 fX9ScZDZQsv42zvE+ZKFSjOiOsP+clhsWlaN3IhyhdAcs4a91S+Jf6WDJa4a3ciqkdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FEFB1F00936;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230663;
	bh=VPZbyPhLoElmRb/dgqEQEnwfOu9xL2X3GpiqF7/TCdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TnFxuDxMhSsqp7P+9ny+5jwfzCflY6BDwHF7cdt2YFU351wNAZt9v/YOp9YRqIXtI
	 sISn95J0/eI0Vo0DNp4g5l64wFxhjmAwXgGJpUgSpFvQ0G3gRciwuhRKU/O0MY9lUn
	 7UW6Cyy6bzl8QBzpPXsfgRLTXTOiaCPa+kwLeQAPAfzTBLppsrLlahomlyUG5VbMBB
	 rNY2nwysjLMCVBx8FsgMqRGzKaChOgpGJfaED4mspVDr6Hc2aaStUvE3nCfJf+WXl3
	 Ex7GvUE0yR985OpKhAuwq7PL7EB2tO4Eb+UqImnKKftVVkywl78dAL7jretDLWot7c
	 a8/glcALnJ+Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAE1453A04;
	Mon, 14 Dec 2026 06:44:22 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:22 +0800
Subject: [PATCH iwlwifi-next 1/4] wifi: iwlwifi: dvm: validate sta_id and
 tid in BA notification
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
Message-Id: <20261214-iwlwifi-dvm-fw-checks-v1-1-b84e12bb9750@gmail.com>
References: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
In-Reply-To: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230661; l=1215;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=ZP6prwNmhtSuVXkyr+6HH/+1Y4rgz7R4SI0mtFSe1H0=;
 b=8tgmWfuOBZXmFYMa6xRJtRVqt19a3HKZ+wQZkGeGXl13ocNRKTyORzoZHcu57LOwI5nM15LI7
 wy6KK1EyXiTDLvV6Ha0i9u20iB4D4AwS4f5k/pLZ4n9+qjovBZr6DxV
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwlagn_rx_reply_compressed_ba() uses the u8 sta_id and tid from the
firmware to index priv->tid_data[16][8] without a check. Larger values
read and can write out of bounds.

Return early on such values, as for scd_flow.

Found with a CodeQL-based static analysis tool.
Reproduced in a userspace harness under UBSan and AddressSanitizer.
Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/dvm/tx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/tx.c b/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
index 8dbc52971e7b..177783cdc7e1 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/tx.c
@@ -1288,6 +1288,10 @@ void iwlagn_rx_reply_compressed_ba(struct iwl_priv *priv,
 
 	sta_id = ba_resp->sta_id;
 	tid = ba_resp->tid;
+	if (sta_id >= IWLAGN_STATION_COUNT || tid >= IWL_MAX_TID_COUNT) {
+		IWL_ERR(priv, "BA for invalid sta_id %d tid %d\n", sta_id, tid);
+		return;
+	}
 	agg = &priv->tid_data[sta_id][tid].agg;
 
 	spin_lock_bh(&priv->sta_lock);

-- 
2.34.1


