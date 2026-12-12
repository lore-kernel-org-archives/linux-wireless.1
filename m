Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=KpaEC2f+Qs3oE344iKqbaXhAxK4IjRYEwFCKTUERqI8M64rieGN9fSCuV5XFLlbevBIS
	 45vXZ0ofFpGZHQyQjLBxxHMY1OI1Z+kOpLNyouW7Ygr0XIPhDKN70C7SktJlI94KoGd+2
	 FkJcofFZ+O3wrmAVC8raf+C52XBp8fL1QDydrzBD53QeNhfyg5aK6CLr2pPJvZDXwHQFn
	 xCZbhHQ+6hnecsrG704KhqFMiwzvC1JT8advA3UzglMiQnrtKpXT9n4QACGVQOFU2SZzC
	 F4W1Lk7+mAICOYdL995PB57Mw7nhB/rqMbomdQZ/IYmoZBtkl7eYPBq5xvQYHT7lNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z1w0gKuroZ4lgUqG9RCfXcyqWUABd9Lvm8pXK5uTgIk=;
	b=a7P2JK/bw7fAtnX61jhy2COzYYmOxgLE9NIZjSN3NdQTHYiqi6vGkjNQ7x8gVt0nTywY
	 kPVyJRj8IfvjbIkRVSadK5+2RuaHYzrkSwY8WnHkJN44fg1kMKgNKaCFoUGNpANJqeczQ
	 Vc0q4AuOQJ5e2YqNCrrwIzOkQv2UvhMJRJ/0WHmMPbN2nxWyI1BbJNVRmsalbWrAaq6vJ
	 EJafiiLAcLpIeGOTvDVgRZNbpbnYGdnCXCKHvxwUz0Plr7FwKyPdV3fYHaTtSU8Zif2aY
	 T+sM4tb8L6uBXAZO55EVDy64e+Lw454debGplYOyHqgL4DimaQeNlW6idRXcpqyYcrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=YM9RUZN4;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE80606A6A2
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE80606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=YM9RUZN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=z1w0gKuroZ4lgUqG9RCfXcyqWUABd9Lvm8pXK5uTgIk=; b=YM9RUZN4XePImyxMOzRRVY0huX
	LcaADaBi3Bw9zXncg49A5PNRso3V/ZUWKeGdQ3yqcVuSqNR/U/A64GByJ3IVHKWXkVpPEPzq4/5Su
	gJ9sPm2uhuoA1G01PPbGwSj1G4+dnxEqA2Ll8Ec8hOVNdf4CEcRVybLxKmTY9k3Ymmyw=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-1M
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:42 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 15/18] wifi: mt76: mt7996: release patch semaphore on timeout
Date: Sat, 12 Dec 2026 21:57:35 +0100
Message-ID: <20261212205738.3482172-15-nbd@nbd.name>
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

If the reply to the PATCH_SEM_CONTROL request is lost, the rom may still
have granted the semaphore. Each later attempt to get it then fails with
PATCH_NOT_DL_SEM_FAIL, and the patch download never succeeds.

Release the semaphore on timeout, so that the next attempt can get it
again.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 4b0b99121bb1..7895d8874f80 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -3660,6 +3660,10 @@ static int mt7996_load_patch(struct mt7996_dev *dev)
 		return 0;
 	case PATCH_NOT_DL_SEM_SUCCESS:
 		break;
+	case -ETIMEDOUT:
+		/* rom might have granted the semaphore anyway */
+		mt76_connac_mcu_patch_sem_ctrl(&dev->mt76, false);
+		fallthrough;
 	default:
 		dev_err(dev->mt76.dev, "Failed to get patch semaphore\n");
 		return -EAGAIN;
-- 
2.47.3

