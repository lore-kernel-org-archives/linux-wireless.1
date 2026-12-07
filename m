Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635451;
	b=LPBGxnR2QbAjkXcOqDoRPGUfzG8mO6OK0BLu5oA2REkOeXAd2BCUbDSC4RgL3aE7n5dK
	 MrTFMuStfJlC3YMpj1eXsjvLAsKLciRQcno/R1ToO/VrDMukrkRjDCIqnk76nVRQulxnQ
	 8uEoZed83/YcwYQ3N/Vahhr/jJ12XY8izq6FyWFUvuL1OG7S0K3uqrWV/XQZecdwkqgIF
	 oBNbDvqLRLcDxCwmHB/e/xP7uwUOFNgCIzO33GbF2vCP5eAQg9Ds2U5A1TC2OS27RHLbA
	 EgSK81Vc3bDhrq4xsXinXDrjlyxc4C/2G5gxESr35QdTjRxtQ8tEJKF1DD5w0K6xugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
	b=fh0sQK/q90Vtyfejxva2bfUu8u65ZYgqmcy8TOv4RSnio7oiLX6NoBuQkAKggaa+KRRL
	 5hBGM3iplkJ9I0fokkG+G4Az634li4BDEEXkBbvsrRXci1CZi3Q7Xm5Cj6y/HVrMrbG4h
	 LHq8Xp9RMOOsUU/PMDDrKHqdMxCn1nCi7V1bh4P83Z7f6ysTSDtIEFDq5epl12PG+417n
	 HTSHhSRU2s0MqgJfWghxy+4GG1bYbVAB0b7eWKTOJy70NG9I6CDMIKZmqAKdk76SmaAvj
	 JWr+YWo2nuP/7/ZYQ2EqWqmk+V3hCRQ/Rh4KXUmUnuOc8tHNBVsw/S2UmAhtlcR1XXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oQWu0DUf;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB30606A68F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB30606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oQWu0DUf
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3972488a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 01:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635450; x=1797240250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=oQWu0DUfaTveEN+TycGcOvHH9oI4CudXGtmo3fdB6/bv10Q+9jJMIOovPy36SHWpYE
         cfUBv828tYTZQe5CNdYo9wrLIayiYJqfDzXBHY0ToLDX27Dk0qCMBreI108GyShbbhhj
         VpW9Rn+84tJOUE6p/FvsnPcE2+Nke7o5GeH/U+yC4tci8w/JXjYTzb2Ph72s7fQh9vyo
         Bs5iN55UmnisKbAaBQVzNJtH2Pu+r1/zvrau+eITbOHrQnaNFHPk7sWFl3/mBR9f1ubK
         iKAF0uCCJD9TIh6Z9vUINiIhft2UmgBuhs8tWdl6N4Nk2JEb1o7f6I/4JRLEmM51cNY+
         yztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635450; x=1797240250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=lGodeoMuJ9fA1hbfatuZc/RRLQ5LPTx4t8PTm5PNp93QbSVEA12dLjDEG2W0TiuRzx
         kTxJMKj7Cg7rQv35Vx8vMda0CFJ25C1PBvZV+lElELQV/iS1AfWzGHnFT5Z5uTY13Gn0
         nqKDVI9R+y+5sr172PQkAHvtdnhaJZGvgxPH3DOM5Mdzq0c3A+7x6pSEBgIoy0dzifEp
         nXtgnq2vNWs3jfSe8iJPWaWVNFAZlEO5Jvi7vUNhLwFkSexiBJ6ufHqjrZS7R+SC6FF0
         K6NL0j5HMiooKtC4xkb6kgFCa73E5OfuGybJeguVxb+pw2FXXF9p6zIsiaC2ofXURLvR
         Wpag==
X-Forwarded-Encrypted: i=1; AL+hErHehIzdJEDqXflaVaI6mbBDBaHMMe80g/VGNk4FkKT4t55RAYeOIUXutBT4BNYTwOK2SfBUrk8y6LzgormBlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFe0/oBnkllgLj9y4fxFtUrkj7XJEv/EN0c/b4m8Ud6COmfwupq
	XnHC/Zr/geJoswojw0c/+3gFXsY9cVv/QSHKKkM0Zafc+IWA9ausfcx0LZihRBAt6w==
X-Gm-Gg: AZFdTZfYvGtffakFxhL1eAOGns6w77y2xR6VkJEfbVEGd6qykE9RGp+N5S1l167GdYe
	mBvUjVO8RpRcX9Kb6JzVAnBrKLrvvfJZun2FA4vNykfBa1hU1/2vDmTFc+J4epM/7XB3FWCg0Q/
	TcT5KeYAx7jcQ0cf4IxW8WPtCIB1Jq2PrdM3of8TYh+m12kt1CaS2tdfdmkEDdZLmUyfICdIm6b
	QNptITnDhL8qhBTozx3OOafKH2YqXtB+CLxh7pJK90//xZi5WOJBnAJNLbXhioY+kQBK3biverS
	RPQWIrUvqrEkt7oiF2/gW+Kvt6v101aDKuk/uKv3V1zAN/gTNQ/BAsIqsmIKASJepJfp7W/7yiN
	IrzyxsTnFITNb96CWbuTsZ1qpD8/gF0jgy7R+X26QqTG5rlKQvmTWF46PE8Psb8rXoJBkMM1S7M
	bc1DwrF4TKXsBVUR0/OW+soWAQatjHMiPRLmczWhU73TripqJqzb2MkbnGSXcoPsv5nP5wviacM
	aaW/pr0mlA0PsTPTb40bjHGIEAMQ7HYLl8/Czmb39xTSLhi1jMJM8yDuZnu6c5jR1CKY9mlNWvw
	FBFzK6GXWruwY2ZEL3TdxncN+sq0PqS4dKvREYsHEbKUlT5gWjgcH9p9sJzOXBN7CQQ3H17k1xN
	aPdyWCMH1Qq3sFuw50dL16Oo7j3j/JCynOVQdmq945bbrn98cZ9Rj7HmZyHlwYkALC3wsyhXoRB
	DJzUPblLf2PhXhkuwk6A16/OMMmwdRoPDyxr46CPBmH9m1IFXsupUlUzPtGrIsjygsaxfrWi+gq
	vPyRcy0A54Kp8xjq9Vgy9I0SuhEFN5MTomzQIumJCmZ4lMjwJyiEi/V//gaFSxPWsk/OktpijDX
	2600rWP/M14=
X-Received: by 2002:a05:6402:24a2:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6bcc213ef31mr5241067a12.26.1796635449788;
        Mon, 07 Dec 2026 01:24:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 2/3] wifi: mac80211: tell a driver the netdev a station's 802.3 frames reach
Date: Mon,  7 Dec 2026 10:24:03 +0100
Message-ID: <20261207092404.3302929-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092404.3302929-1-julius@bairaktaris.de>
References: <20261207092404.3302929-1-julius@bairaktaris.de>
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

A driver that merges the received frames of a station as GRO on the
netdev would has to know that netdev: whether GRO is on there, whether
it builds frame lists, and which host sockets it looks up. The netdev
is not the vif's for a station on an AP_VLAN interface, and only
mac80211 knows which one the frames reach: the device of the station's
fast_rx, which __ieee80211_rx_handle_8023() delivers them to and drops
them without.

Add ieee80211_sta_rx_netdev(), which returns that device under RCU, or
NULL while the station has no fast_rx.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change since the RFC.

 include/net/mac80211.h | 17 +++++++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ee13014adf7c9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,23 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * A frame the driver hands over with %RX_FLAG_8023 for @sta enters the stack
+ * on this netdev: the station's AP_VLAN interface if it is on one, else the
+ * interface of its vif. A driver that prepares such frames for the receive
+ * path of the netdev, as merging them the way its GRO would, reads the
+ * netdev's settings from it.
+ *
+ * Must be called under RCU; the netdev may be used until the read side
+ * critical section ends.
+ *
+ * Return: the netdev, or %NULL while frames of @sta take no 802.3 path.
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 69e7114517825..223ab77d4607f 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5345,6 +5345,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
 	return true;
 }
 
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *pubsta)
+{
+	struct sta_info *sta = container_of(pubsta, struct sta_info, sta);
+	struct ieee80211_fast_rx *fast_rx = rcu_dereference(sta->fast_rx);
+
+	return fast_rx ? fast_rx->dev : NULL;
+}
+EXPORT_SYMBOL(ieee80211_sta_rx_netdev);
+
 static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct ieee80211_link_sta *link_pubsta,
 				       struct sk_buff *skb,
-- 
2.53.0

