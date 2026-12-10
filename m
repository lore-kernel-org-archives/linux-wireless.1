Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861807;
	b=46ffiaP31Czy38CI//xouT20K6YFDAQ7xI0VkIDYEIS1B73KpgDu1TuQ5IFunwfX5CXq
	 sapjggPQP2jY3XW7NjuNT3rnPhV/EXf337ey0OxY0g2KjesPCdoPVoTq5o6fAQ5zn7DE8
	 l6g7I3PhtvwY7/QIG3IuE72wMuo3P68oVnMoOZe996ZPa4d3PBhFsbrxx7O/Xcis5iOYH
	 1dDRPsv+HUI/KoZei7B7ttGlL79+ATv6fZmkS4YIMTY8HyHKoW7zY/cdU1bBar6SMM63T
	 2ZoS66lxPu6MbSu1Le7F4T0juAD3pSOZreprjkCjygIdAIBwaYLSg2kueXmTFDyxSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
	b=MxHo1xZScm1hA4/8whhZi4M+hkeDAeQBHVRV1u8yRZSGhunBdOi2Pue/QNdIeM94r8Wk
	 TAKhrTnuRa5tSyPItF8KaGe0Dm3wPVl+HwWFc+YtC+D/QJGqiiXdEO6J++r2+xUGBaSQL
	 PxIbtRLcDYOwnMyQfZ7DIbD9lfyl4zCktn3m8O5KCB1YAuKDHsvvwxxPa2bq5sAyUTL+o
	 EhDWbaq+x3QGabFfwwNl1mR2evB72aKcVDH370r0qcGRVi5XOWLs3eVauJWxcy9vN1X8F
	 8UBQ2Psh8qdPKXfYuEARoGAOLCdmSGVRLPZhwXExnaAtYdM2RENUFH862yCbdwIf52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSTgeBT0;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E92606A699
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E92606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSTgeBT0
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387609bc451so388576eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861807; x=1797466607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=CSTgeBT0TNYRipC8G+3GgzNjKtiqdUsXv73+DhzvyJYIK1GJAxJxs9shs0bqWspAMU
         WDrrzjJ1pstOeyogoQcqEPohLh0uqiwtVXQtUu+K4rutCGlDPduh/ECuwUx7SWZwjfcs
         /BwUW1x2xJUDlujCm7AJC2bbvMsIq5oYUCJ8hPgHebWpasbpPAIUB0J6HbLAXWMR3PAP
         Ybdnsbpi+GqxWMDQF7eIbGHjQ5excLIKpmpQPxSjcuMM3DNVOUsdvOY2K7juNOx5xuoI
         Pe0elbsGFQ0oPWYqIqkg8WNBDVmplPjVJifAjbdA2aWDwWVqgCwJS9pdsm/MX9tSatY6
         bayg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861807; x=1797466607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yC6NoFnVjj5sKxv7n8qfYhHzHPjAuoOKjfCjjXp2TlM=;
        b=TWPclq1px7dCd6v5E+ADPQXk1HyDxgnsKQ/ouEenw9+MHr9PdzaeM6raklVnlXWKRl
         lUfZVCF6ytzj9yc2WVHDF7Ed2JCHk/o2Xgdoxs5tT5J1UuUMntyhUNd6UbcVO2oiXv1T
         ihXmKV0CTFUj+YbrJ3C1gWpKDBJWM+nyy94ReBtWD47MrKy19hrxpbjlNhVtkNtvC6yx
         zbm1awiLF4UB4SFH/GAcJHSVE0oSceNGjoJjxyyj9+b4bRBO8kSF3dzB32qGnL5IKFCB
         4mvE8Pm9VluO0xwBz/qTPd//dC3fzpOOZImwAmCDVB9gUUSmrtqQSdFr0i2uyhsWXXbW
         x+/Q==
X-Forwarded-Encrypted: i=1; AL+hErGFzLgCpQdXlx/RfDqEH6IlXqIM8/CvE2Ty61CnHPvdXVWIeEbr0GIi9r00bPUN53ojtLLc9JNUZn+cZXE/hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMIIHnw2P54qc/TzXnWI49dGMtQXXM1CZJTHP4hML9m8S4G8dL
	5TjBc+F/g+h2iXkK2phPS6g3y/ZyFZwVxUvYqDJuBp36/VONylnM3J/O
X-Gm-Gg: AZFdTZeIScq9bribZSiyzHhz8km18qTnyYPub6skXc8z9yLwAWjAN/DSR8ZkFfhip27
	MCmF8Q9pCu122qfVvhTwyNNtKd383O9+ICcQ2p+pC3a+gauPiRxI0KldnWu5ejijraLAk7WnmNg
	tn7eczFgA02EjjQyJahyvsfZM6v8M1Iv1ayJs6u29Mue7ZGHKEZTv4jP1Pae9lB2X/FKcgoz7SV
	MxH7c3vUrQ5jiahSJqy7bmt77372aU13qLF83NT/Z1qCLpdl2qA4ZkY8F6RsyzvHA04ZoKM60KZ
	Um9rTKPOpIWA5Bg0b+wUcBldwzEF236CJNSH09bW1zwo80jH2hAlO+ME2yMhWAYyE4qLjNCO9Z1
	aZ+Aft0cNawa82c1XKQCgMFxPWD/U3fp7DXrrl6r5oDh2F0QaPQZ+z6gAN5xwGqlyhF7htPTXPH
	7HGcjP9FJs2HxShekE1UWeRFLQXLi9TRWqc3IBWIeWKPHuP3e/qHn7aBfne1vwskdYcCVYbbYgF
	qASJnl+SWqU1QFKF1CzDLfqUsBtrguRjEHsYMWpx21GEtp3RgCPZ06HgjqTM3wGtYvL+1/DAQng
	Cxbezw811kMWwktajz0Ebv3SaonKY0310GhtbhHmc7HQfK6+kHtydLwC7jKl7xZIU+XxBB3c31V
	iZNS18NWJ4N6Acc1eq4iNRZ1sq61+ET1FdkQOqOvWz3+uDikwJVV8jtVbHboWyvoFFoROE3uOv8
	sJZAQWRhVlESuWjzumMJlHrpA=
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr1499722eec.7.1796861806509;
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 5/9] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Wed,  9 Dec 2026 16:16:15 -0800
Message-ID: <20261210001619.110708-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the txq when skipping it. ieee80211_next_txq() doesn't hand out
the same txq twice in one scheduling round, so this can't loop, and the
tx worker that __mt76_set_channel() schedules after the channel switch
finds it again.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to 0.88 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..306b00d596b9 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -592,8 +592,15 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule:
+			 * put it back, or the frames it holds wait for the
+			 * next frame queued to it once the phy is back on its
+			 * channel.
+			 */
+			ieee80211_return_txq(phy->hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
-- 
2.56.1

