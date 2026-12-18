Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612468;
	b=u5SKVuGQtSBy+0pfZVWQ4geoTzdQ+n8TIjMb4BcdhODMB1X29GuvST+v9dYEcl6Z/U1J
	 YcIj65hwzeHkTIKl22r4wd3ccE/5DOjJCoKfdzpIgMvBpIRl3QnRNgfRNhokXwjBR03gA
	 wOPnVL5PG+mm4dL9Pm33WHpgpMVej+Brp3jHJWneX9hnPojiodE2rCEVYA52XpsOvf2xY
	 2uG/NQgxLrCzHjyCMB69/YNeWBetfCUecexOItVqK69nvoMP+NpPz5SxPnsCV+T7L6Ofd
	 5fF5oMqx3P0ZhL9hR3FRwgEl6nyyPEXtIM9ln+ccU9uZEBM3i9dMeTfCyG/NPE3WMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+REFUIZrnaXlJZhujIJdbaI2nIac82wv0kCLbRZnaLk=;
	b=p/yFHPqwmycgVoE3LlvuEjaepWhRX37nwXgcgb0mIMDyEugmqEEZkIhKmnX+wfW/rnrJ
	 2l8rEmxEi0RjcYgLSe32l2l5ap5knhcsQiBWXvwZg9EarkEfF3o8VIy+g70NpRnorb8gN
	 gE0+Q1a9mB8rCUsdq9uEu+u94kItgbwTYUmw2EI0FQ7jcLzmMfQ0A2yv38QGGxKlb7+hb
	 99gNF8TOJHOdiwVjerOTt7XTMFYcO4ohNgjipo873OquppoeWqbHE+iSDtHmepkA6D64L
	 vEIHQeCZrw+RDgurP3DNFkJaoFMAVApt9fwKxRRxMGhZiS/O1d0DjBtPkQcrd2F+x4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjYtlROM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AFB606A6A6
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjYtlROM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240C21F008B4;
	Fri, 18 Dec 2026 16:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612467;
	bh=+REFUIZrnaXlJZhujIJdbaI2nIac82wv0kCLbRZnaLk=;
	h=From:To:Cc:Subject:Date;
	b=hjYtlROMlcKT5+ezO6/G8RTDdAhKPNenOLEFLThdxk8OfXi1bf2DNF3xpyEMKUylE
	 ZvTHLkD/dEcrVF7snl5gmcU+/Kke0HHWwSktGj/21DxJTpV62YosPewhGcjYlzJPgh
	 mbdtM/KDOpuVwHylA31qtW7ATO6fkKVISdPVm5OFNJ+j4tdhCJq19l9r7FC5sfp8w9
	 I03KKqhZ/F6PCJSsiXZ9clbl/A9nZ9S0UIQPiqsVSmKCs1m9oGZyvp7U7tjlGni1rm
	 lVRm6bPkMjsS8/zTJ7O2lSRp/pa82Xt63KEyn/eqXJMsgibUZmpqFo4VYnUhXRn1wA
	 Qp96B5Z89kNTw==
From: Sasha Levin <sashal@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org
Subject: [PATCH] wifi: ath12k: fix deadlock in hw group create error path
Date: Fri, 18 Dec 2026 11:47:46 -0500
Message-ID: <20261218164746.3544038-1-sashal@kernel.org>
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

When ath12k_core_soc_create() fails for a later device of a hardware
group, ath12k_core_hw_group_create() takes ab->core_lock of each earlier
device and calls ath12k_core_soc_destroy() on it. That calls
ath12k_reg_free(), which takes the same ab->core_lock again, so the
probe deadlocks on itself.

Call ath12k_core_soc_destroy() without the lock, as
ath12k_core_hw_group_destroy() already does. ath12k_reg_free() takes it
where it's needed.

Found with slockdep.

Fixes: 088a099690e4 ("wifi: ath12k: fix error handling in creating hardware group")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/core.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 353fb9c5a69d6..1fadb2c935bdf 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -2194,9 +2194,7 @@ static int ath12k_core_hw_group_create(struct ath12k_hw_group *ag)
 		if (!ab)
 			continue;
 
-		mutex_lock(&ab->core_lock);
 		ath12k_core_soc_destroy(ab);
-		mutex_unlock(&ab->core_lock);
 	}
 
 	return ret;
-- 
2.53.0

