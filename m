Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197957;
	b=1GnbKLCjk6PAt39MolB6iRlY00/6qd/QJfNG1Ufx5tR3hFew00gYUDo4tyvrXVEmZS/y
	 OkcIzRnjQKYn6V3BBtn1vayEyLrVl1isKNsFSG+dtlvb1Mi63dtQOSpQlaK4PdqDdhhTz
	 s3P41TJrHrLxLPRc6kN+eVFf1li1F6NUIYq6FYxwI4vJSdXrQT/T2U3p3tOngxqcj0vyM
	 xT2kUjsl5/Wsj3jHw7VtZBoW8IWhpwCSUL3wPs9DwQj2yNA6eZDgdM6I4nI7n6InSR/Gn
	 6RJd2QCRX32JvHQntiIUk4nCR/nlRYKlzN6fpU6SG42npq962SmD8EMKBnFyVyoG4hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197957;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3FDPTOkHKE3XfALIoiajEH3iOcqGalKGK6ZwJ2lj98=;
	b=pgpRl5o+4vUvRuBqlUeXfy/WRZha9abEq6bk/4meAnzSNDgKLqxoilTn5A3TRrIoFj4E
	 TSyqKRK0jt2GTOHLb7CegyIEMcxjliqHPAyYQtUPFBIJs+TxtFTcdhxw0bZVsFNsAMxfl
	 STM2c92Gr/Glp/ugzK3QtpfqUH+eHHBdB7liZMoP+0G5V/o0OKfUqumjDLYSPrE15YFIA
	 zgifo4AZq9zRhqZZBOsFWO5ZcCN3DFHtYq/RJAsZik+2gK0KJuxcCImJ0ddwkaJCalti2
	 x6rh6+DAgE80TGisRokOnUwOs4qTaTEyhcTqaU/yVvJ+qip5dWi6uDnEpxe4UNn9Ucg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1lxL3Ai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E330606A331
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1lxL3Ai
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796197956;
	b=atPVMyx1SRzrWkzI9d/MaYcIbtQluV6WKGkKHJ+LFcARksZ04Y3V8habZbKZKjW0XKao
	 rGv+A0WLM0PA+N1yXLR4hXelVc88ljRWZzPMkZt8ZrwnoawBWNkqWRvNpibPPK6iLATXL
	 Fw6Jy0AiyfTgQdBTKzTRgZM0yrJeZ1/EcELifLMb4pA/LRyk3hoYjJE6aNlhtAwr0QCjh
	 hGIKyTnvoaWVnFDZ8XHmiV9tUN+cXHtMPIH3LIZmyNDhTzJXOMT4aFsnuX8XpH8n88uve
	 N3Mo2YDyVgcDcUjOm4zhGsvNMyuwk10TE1pWAyYP4d42CsD0loNp4xbax4KiHY18Qtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796197956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3FDPTOkHKE3XfALIoiajEH3iOcqGalKGK6ZwJ2lj98=;
	b=OHuwII4xILXi/EHkswCZxOR1Lu7yjGrk7rflSW7PaaNUWeLJd+AfCaQudrHltrWNYfPz
	 +Hmq1vTWwcAzstQwVkPUIUOAaseUuPwgh/FxOfdwlm8007kGVoZaNUGD3kpJWJqbNGaL9
	 raohDeZDU8hgfFVbw92RFtFuBLx+jiR+vB+0iPIUQZX1/8ykP2ys3CoU04JZd724l31+u
	 U9aP1PHEBcq/eTXVnwNZ9spYPeAB8KzhUMmWLGf7t9HxfJabwzVKApdXkLRjTbuaU+MIH
	 HW2YgNry3SllaNV7J8Uge1m0pbliCAg85dIeE7qyznN4MYpan17sJcQ3sqtJ53yqYTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9D7D1F00924;
	Wed,  2 Dec 2026 07:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796197956;
	bh=S3FDPTOkHKE3XfALIoiajEH3iOcqGalKGK6ZwJ2lj98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1lxL3Ai2crc5kOPOeLch+PmcQpUw30xAklS0HfEoV1+Q1jhrqEs2kGRzhGz4PPXI
	 I2Bkq448i/dWjyIQjFs069iVLM1EGSikzGX1EwvTwRudibKUtNalY4DXM/wDH3EZog
	 02yiXr6IsquGOSN1cs5YpHuWxtwtjtkXIDXyUn0NS733ruAltHMaNIYfkGATdS03Hf
	 vzD0bbUO3t0678FeiHB1io/1O42RFN4lsT4mVrQ4rh+LP32ATsRcoaSMz51SYOgxbN
	 VD+3vpBQqrPNls9+VCOnK6QUziNavaoLBwUncvCHUm8mceAuO50rp49mRCko1gybCH
	 d6bm37FaSl54Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57E494F2E4;
	Wed,  2 Dec 2026 07:52:35 +0000 (UTC)
From: Zichao-xu via B4 Relay <devnull+xvzichao2333.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 16:52:34 +0900
Subject: [PATCH RFC 1/3] wifi: mt76: limit non-AQL frames queued for a
 sleeping station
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
Message-Id: <20261202-rfc-v1-1-eff86f0bf9e6@gmail.com>
References: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
In-Reply-To: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Zichao-xu <xvzichao2333@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796197954; l=1996;
 i=xvzichao2333@gmail.com; s=20261202; h=from:subject:message-id;
 bh=wApTSm7XSBtPKgsqjtlDgTbl70TEEgBQlqEJYDE8iI8=;
 b=7A0VZbL9HDkoikV0MBYT0nc4XQEkoXH/0TbLBy09zag6TzMh+BD+augP9cSpQ8gNzMiy6CtRk
 6eu13cSvw+oC658au4MiKJK5JB9mpt9NBrZ/UmyzVvYdFFDlPG8uZB6
X-Developer-Key: i=xvzichao2333@gmail.com; a=ed25519;
 pk=4y2PCqVVaZTmU/wzky/gd6WColWnjFznkFN8fXd+GMI=
X-Endpoint-Received: by B4 Relay for xvzichao2333@gmail.com/20261202 with
 auth_id=1717
X-Original-From: Zichao-xu <xvzichao2333@gmail.com>
Reply-To: xvzichao2333@gmail.com
Content-Transfer-Encoding: 7bit

From: Zichao-xu <xvzichao2333@gmail.com>

Frames without an airtime estimate, such as those of an MLO station, get
past the AQL check in mt76_txq_send_burst() while the station is in power
save. They stay in the firmware until the station wakes up and count
against MT_MAX_NON_AQL_PKT meanwhile. That limit is shared by all links of
an MLO station, so frames parked on a link the station dozes on can use it
up and stop TX to the station on its other links as well.

Only queue up to MT_MAX_PS_NON_AQL_PKT (4) such frames while the station
is in power save.

Signed-off-by: Zichao-xu <xvzichao2333@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h | 1 +
 drivers/net/wireless/mediatek/mt76/tx.c   | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 21a04b8..455f0f1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -30,6 +30,7 @@
 #define MT_SKB_HEAD_LEN		256
 
 #define MT_MAX_NON_AQL_PKT	16
+#define MT_MAX_PS_NON_AQL_PKT	4
 #define MT_TXQ_FREE_THR		32
 
 #define MT76_TOKEN_FREE_THR	64
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index bd5ad68..7446cdb 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -550,6 +550,15 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 			return 0;
 		if (ieee80211_txq_aql_pending(phy->hw, txq))
 			return 0;
+		/*
+		 * Frames without an airtime estimate (e.g. those of an MLO
+		 * peer) get past the AQL check above. They stay in the
+		 * firmware until the peer wakes up and count against the
+		 * non-AQL limit of the peer meanwhile, so only park a few.
+		 */
+		if (atomic_read(&mt76_wcid_primary(wcid)->non_aql_packets) >=
+		    MT_MAX_PS_NON_AQL_PKT)
+			return 0;
 	}
 
 	if (atomic_read(&mt76_wcid_primary(wcid)->non_aql_packets) >=

-- 
Git-157)


