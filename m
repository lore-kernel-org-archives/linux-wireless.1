Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=gRx73CEQ9fRDoFGlWd4p9FyZ3ZaCiViLRCbeosaTSwtWFEHKW4Qc6bk6psV+stE9Ly0d
	 XT1efVWsvNWSalz703avKakCSFTpK+0aVh+Jdg3yfrUaxPtn5OKiY/LzfQVWTDxX/2ufV
	 P4XQZ0+fM16eKgpA6K+a9Je+IuaS9YN/al/+OGIP+MsJzaZc0KbBPQxkejy4xqEcvcv+R
	 QHyNKzxhDo5WO8bu7P/ICdftOSjALVrao4TEos9k81le3+tTU0n37+MYTcU2rpfJ8nmbd
	 dTrj1KzwrpidXSWcdLa+AO/fShVEuuxXvFcU22d7cGmCp9e0HR1YVTwutqcn1MTW18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Im2kPAn6V1gp5rOodRQnVXOyt/awStA6dzXTzcVxVxA=;
	b=Szm1sb3iXdqifC++Ve52v+6juWPXx7zsDSHE+pYwNL1iGFB4bRTGUJu7DZh58p3qXaNa
	 hSyO/XpOc0wFRMZnaJa9KrveqOtDLswDOqIyUCm54B2UXA0PZQF1WeVWhmH6X5h+P88zl
	 FFWOomON/fmODXFhXuT1s5sWxFhJYn3Gs3capc0X7STuJYV4TPNIagSyWDFToAXb4wVFG
	 JTJLwz/XrSXYLhhnshzoo2N3pxzG1A1Ovps7Sp0C3NPoC27Z79YFsO7f4gmFxhDBr0nPT
	 IgeABmM323h0L7t4kPEcOtvXwkhLD1AErsXnVTkysLU6AlMasuKCn/qVg22u9Egznjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=ovvsELYB;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF1C606A690
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF1C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=ovvsELYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Im2kPAn6V1gp5rOodRQnVXOyt/awStA6dzXTzcVxVxA=; b=ovvsELYBHvw42Q+WwnvJHpGpG9
	VNl7vaPrUO6X9Ry0MxOwaognBQUSEIOx21JhGKsrXUtemN5Th9jXmXXIqALtDBLUYlK6kxKRBORDk
	h19cMKU2uBpP0evxmHFftOe/4vwPFpXszU+KtPOKY6F5Ow78hDRoa2bDZHIU8nPhTAJQ=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-2U
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 11/18] wifi: mt76: mt7996: keep the power save time of an MLD on its deflink
Date: Sat, 12 Dec 2026 21:57:31 +0100
Message-ID: <20261212205738.3482172-11-nbd@nbd.name>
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

mt76 takes the power save time of a station from its primary wcid,
which is the deflink of an MLD. mt76_sta_ps_transition() sets that time
for the deflink alone, so an MLD whose deflink dozes counts as dozing
while another link is awake, and an MLD whose other link dozes last
counts from the earlier doze of the deflink.

Keep the time of the whole station on the deflink: it starts when the
last link dozes and is cleared while a link is awake, like the in-flight
limit of a dozing station.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index ae41d573e99e..1b7f4733d119 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2521,6 +2521,8 @@ mt7996_mac_reset_sta_iter(void *data, struct ieee80211_sta *sta)
 
 void mt7996_mac_sta_ps_update(struct mt7996_dev *dev, struct mt7996_sta *msta)
 {
+	struct mt76_wcid *wcid = &msta->deflink.wcid;
+	unsigned long ps_start = 0;
 	bool dozing = false;
 	unsigned int link_id;
 
@@ -2538,8 +2540,11 @@ void mt7996_mac_sta_ps_update(struct mt7996_dev *dev, struct mt7996_sta *msta)
 	}
 	rcu_read_unlock();
 
-	mt76_wcid_tx_limit_set(&dev->mt76, &msta->deflink.wcid,
-			       dozing ? MT_PS_TX_LIMIT : 0);
+	if (dozing)
+		ps_start = READ_ONCE(wcid->ps_start) ?: jiffies | 1;
+	WRITE_ONCE(wcid->ps_start, ps_start);
+
+	mt76_wcid_tx_limit_set(&dev->mt76, wcid, dozing ? MT_PS_TX_LIMIT : 0);
 }
 
 void mt7996_mac_sta_ps_set(struct mt7996_dev *dev, struct mt76_wcid *wcid,
-- 
2.47.3

