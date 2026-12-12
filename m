Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109066;
	b=bK9NJvXm6cFszZmEGjIhKTc7LlF5y7tbPrzksZyJadkjRqZwN2+8PRUkPDfq5g72iBW8
	 43ch+b4ea9HJx47CIlj06plN5yMOZc2SFmmE7gvfoUfa2wgklzf9SLA02rBQ2SRpFa40V
	 5Wrtlt6KfpTbOZeUZbsI0DsDZJBbnn3XOFifUYTXdVWVhlyyKRuTxCC8Lat9EK7jMyzOl
	 2B1R+/la5rYruNZ312Mw5riN8uca0TMQkqNdQwKTTAWEQ6k6Olbiy/Mt75K0upwMbOACg
	 D6uF30OOzzNipTncn9CN61DRgIUK42ssXAEPIwpti1SueG8EGwQNuAs6EbtLJYGdiaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109066;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PqOJV49c6Pz7meO8rsEQK6bAq8q5I8BZXd8SF9IWHXc=;
	b=JGoa479GyRlzIeBQNq/1r10JoPTueOJLP6kapPWPooSwL50hRu1FUfzEDaT2Ao9Ndijv
	 28RH/qxaJVFTISOtEOIPGdVeUiv1DJQTWlmYAb/VejzInWRDr5RWLpKOvL2Xnc5MDELAB
	 XPMmpcIcylSb18I1hfd0aeGxpIV+XyZjpCR/o2GuZnSgTT0QZDkbQR20z1J38yUhPf23m
	 dqumKnQhiK3Z1b1sysbL32BkNrZmfbCs+O4RHGwczZefg7fWGXOiCpHuk6xnfv2Gk+jVW
	 ITq3OmNUhXa5aeowwPYG3EQuNGm9GybNgHy/z9M2l/dnobXmuxuMkn8LIeJlrK1mRMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=FQQugcuJ;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D70606A68F
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D70606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=FQQugcuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=PqOJV49c6Pz7meO8rsEQK6bAq8q5I8BZXd8SF9IWHXc=; b=FQQugcuJ3RIkh4HWlfolIP88R2
	uVzyo5xA6SEyU8TolllxFb08NEJz1793METOdT9kE0lD1IMtBRaTbCFsarGzYLDoCsrkt35HupSuo
	ya8G21CY3HbHRHws4xGYzNvxQywpZ2+vVn8iKFKHA3b+47sDLKEKj1vy9JSgREPBsODg=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-1u
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:42 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 16/18] wifi: mt76: set up the RX PN state of a pairwise key under rx_lock
Date: Sat, 12 Dec 2026 21:57:36 +0100
Message-ID: <20261212205738.3482172-16-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

mt76_wcid_key_setup() writes the RX PN counters of a new pairwise key
without dev->rx_lock. mt76_rx_complete() checks and advances the same
counters under that lock, on another CPU. A frame checked during the
setup can thus see a counter that is half old and half new.

Write the RX PN counters of the key under dev->rx_lock. Every caller
runs in the .set_key path, which can sleep and holds no spinlock.

Fixes: 30ce7f4456ae ("mt76: validate rx CCMP PN")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index bf74e8be128a..16c2793799e4 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1345,12 +1345,16 @@ void mt76_wcid_key_setup(struct mt76_dev *dev, struct mt76_wcid *wcid,
 	if (!key || !mt76_key_has_rx_pn(key))
 		return;
 
+	spin_lock_bh(&dev->rx_lock);
+
 	/* data frame */
 	for (i = 0; i < IEEE80211_NUM_TIDS; i++)
 		mt76_key_rx_pn_get(key, i, wcid->rx_key_pn[i]);
 
 	/* robust management frame */
 	mt76_key_rx_pn_get(key, -1, wcid->rx_key_pn[i]);
+
+	spin_unlock_bh(&dev->rx_lock);
 }
 EXPORT_SYMBOL(mt76_wcid_key_setup);
 
-- 
2.47.3

