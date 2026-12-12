Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109063;
	b=lOAOSNIrYyVhv7u/+Fg8MT0F9zt06gtRXd/Ut51v2kqjDiYcZ7oVtarTutNhTS1sQ6+6
	 /cwSQnvogb1l8tq4cs5cNQTG0DfNcHFJVlPPxrUHgHTvNDlMe9XBYRtAailjT4Xop+afC
	 4/FW+YpqTx2SIknVzOoku8ncVB5wRsj/m33ROTq1wl015AIZQWez81bn5hp9PQ4MsaVK0
	 eNbmX0JNEwa5+czczavo+DqaDuLameV/Q+i9ac1VzExy5hzLGkyKB+M4mjnJ5rsnTvfG1
	 TUHOO+t2YkQ+ixTdHtP3aJ5sPO57/6z/c++3oC9HMpDU0MIjy06S548uO0vQSnOppKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109063;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3mrW1EqU6R39iWwwm2zFWcUYD6gbsVidqcNqNfF+x8=;
	b=fIjYHa6SjaUr7JIWj/E5KwXvJUUJXp2v6iH+P9+TYhJ3gJ9oOeUuO/pv5Ti8suabMJzz
	 4yOCsE2wVQ3m9DU0kkqRPwk+0hZYF1KQdwCb5m3kHb2Xzi5QNOXpwY1ThpVDrVI3a6622
	 KKVCzqvQZzXOPCjwoDNZxOPMeEASImdBZ7Mel5xg+JvTeLslj19JLlujqviwhCpK+fJeW
	 m3mWysixuZu08vrczvSKTHWIgrt3BxqsbB3p2lt06P6ljS8JLK+kY4R6VD9vLOzbdebCs
	 SzhxSKr0852iOUJT1KqcpOufS9fQUdtcyFH917kUjTzQ3Qoz1TNkdU4XovTKC/4u+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=eFLH2tI7;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF38606A334
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF38606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=eFLH2tI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=B3mrW1EqU6R39iWwwm2zFWcUYD6gbsVidqcNqNfF+x8=; b=eFLH2tI7JYTgg0NyQdpM6y4Ubu
	ZAL7uZBI4hMaCu542hMX9cVeW7/sodE2KQ7u7kyxK6V2A9+FNLU/7VjGuo0Iua+sdQs863E9Md6rg
	kMYmGEHW1G4Io1Rod3iBu8je6v51vfltED7akOOanQwPvCR7PtUM6oXmrnXt6hzwxiL4=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-0J
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 07/18] wifi: mt76: fix MTD reference leak in mt76_get_of_data_from_mtd()
Date: Sat, 12 Dec 2026 21:57:27 +0100
Message-ID: <20261212205738.3482172-7-nbd@nbd.name>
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

mt76_get_of_data_from_mtd() checks the size of the mediatek,mtd-eeprom
property after get_mtd_device_nm(), and returns on a short property
without put_mtd_device(). The MTD device and its module reference leak.

Check the property size before the MTD device is taken.

Fixes: 17f1de56df05 ("mt76: add common code shared between multiple chipsets")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/eeprom.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index be14c88755c1..2d490e3412cc 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -63,14 +63,14 @@ int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int l
 	if (!part)
 		part = np->name;
 
-	mtd = get_mtd_device_nm(part);
-	if (IS_ERR(mtd)) {
-		ret =  PTR_ERR(mtd);
+	if (size <= sizeof(*list)) {
+		ret = -EINVAL;
 		goto out_put_node;
 	}
 
-	if (size <= sizeof(*list)) {
-		ret = -EINVAL;
+	mtd = get_mtd_device_nm(part);
+	if (IS_ERR(mtd)) {
+		ret =  PTR_ERR(mtd);
 		goto out_put_node;
 	}
 
-- 
2.47.3

