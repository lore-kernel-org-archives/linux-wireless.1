Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682920;
	b=aUyPi8Wj+sF7aSqiheXqzPCwTPYOshph9LdhEhrK00i9Ze+SmJSJG+lzr0LhnHM3i351
	 uXNWMA+Qa2gSP2Iuj9vjz1bpa66RxyEBfpLPpo0a96GOjEeJJ8yx1nWzTYJ6WBdoiYeC8
	 2095vq/4+acEu9PDEoLbj+VcfzgoG+WHSWtWm7GTPiKh2SyZ3tCkeW9puk1Qx/M6ujGwJ
	 6BFL2nnS6iFnb5INBJLETYBiZONQYjyjdxHOcXbJvJ0gMXteb9jBjGyzk/u/Q5nBHaBt5
	 H2TKhd8EkD4gx96E88ByEiE71lubEvYptkjdYCdVLC8e0v0gupVdqmNqxboXjDxTzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
	b=15+vzR5eK385lWk89KCTizIeL1faF1JAlJDip4ZIfA5he09amO8DfhsRiFlYvQ7uTN1z
	 l5DmEyZwwQ7aX1/xKfTzCAETJXOUYh/Xq41vKQ/9MOCMq2ryVBU4QFnoKUntURRlqI8R1
	 xO4wqDNRVEu8upSZZ3g9UT+uTaEu6W6uFP1CPJ0Bh4yisB15KuFU/rucAfGbGhFalhPWs
	 h9MbR64HskKRqr7Fff6KlhJCNkULDH5DvQGJY1puCgYeGJG/6nzscDeZY3WPyBbBq7I0w
	 c0R0RBboCARq7jLi7SpChfZ2Fn1CoWqTNMq1LJktq06cOVyuFNho6gB4J1LFrs80P1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D70606A697
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D70606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so16059545e9.0
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682918; x=1798287718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=Mfc1jaPQJBFRf8M6Jq+xS+lcatZc2wMNRUzrhxEigwi6fHd0g0HqP2/Tb46MrBCz+r
         scnHQe5J8O5b8KCBjnGcqGc1oU4fxzwJh71MZ7F3SqspSRttL7qsgiWmgI8isPalrihQ
         7al/iybqHy7V1G139ia2EAVGWXQcImOR5i+Xh69duloFk+6PE2SRV5AcVIrjZ1lgHXVc
         VOj9SjuY4vgk3cQrABB0b7aSE8s104ox2w3hYp9qE77tdS0OMWVd3l4SZorr5pFNsNOL
         tz3BH/kiadwoFaqYh9tqlfqxdVKF2WRkN/X4c1YFNxgxUmYvG0VKylEJQZXygc7ZPAUa
         oXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682918; x=1798287718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=pMWfca2CaB2H2l1wXVx0Wme1ujJJJug8TgZ/0BKRs4pOGqeLMBNYj8Lyryw60EYm7O
         Bfa7/GDx3qdB2rrgB7/zXGYohll0XEz78CqlJh3BXUxFljnTbDdYyrIaCYSki+hd1WTF
         zHPbwOReGO9mpEaiMXmhq/PxKOWK/+VqfeGUT6SX87pJ9/P2gKnYGGUVVmq09UjPG58+
         Wf7VapDBxybVgFbURRG2+3x9Fk0mbJEz7/E2iL9fNA+z7tIeTeEMSoWpwu+1OErA0CQ8
         bquBBxfv4r2WeM1vSbXWJkBgj3JMOXk4MGFGKkbFSRtoE7O3zC0ZmcyBky1Psv+ZvDXR
         qORQ==
X-Gm-Message-State: AB4q+uHEU/MP6kEZaiWULN+ek58M0WW4YrZG1+sQF14BaemUypHiZWZh
	MdglkIC/kHTMjEoINFs0J8WDzxY/bfDs58hNdcXuPbHk3slRf2Cwo94=
X-Gm-Gg: AZFdTZekKJ/KtB+bhYVFJl70mIykuJ0qHbk6w8z2xA4Y57bgNGOuAgDklDn96lscFrA
	CegZngfOw849Zoju/nHkVmbxO/vbnECGRZ48tvvdu3BgGJjBYkvvkngl8hMv8vez3G9tmP8UkPo
	KtvjD4ke168ZPATAdgGSvYaygoJz5cb10hrIKeSg1FJls7OkpDy+Y9dl8CCQl7HAB4OPFPdnFOI
	rxojrCzGim0u24ZGChkvSM+fZmez02KsjmsA2abar4+saPzoZYdK5yMmqd6HN2FtLaRzcJ80X7k
	ngSw7J0EclMlThK3pOzF3+GVmRWo0gSar58BfsrD/oQBMAzFyQJzEIM/cpNcaLiOpnq9MvH+Le8
	qPT+ZxxzizAWZFdFrcgI/0XGHSfPg8zHZQsDvVddqN3QiLj/a2i1T6+tSZfzqapaQiq7L2ZzQ3G
	LANln9Qol+IGGcngFa5zlOxqEFdeB+4b8pdrfsQkf6FPP2Elo+bW+8DPGnRnLX4p05wHNcUlEgX
	Vmv9WdUKojMcVHiR6PuX473l8H+c4wTCyJmhbpfdVMjGd8dEOgx3xrVKMfSt9N9nkkAujfWpChG
	bC5eL9Ou6ZoQwxxOBuKxlRd0B7yozTY2WVs+hQvmdyE9/vNZF/KZOuW1aPge0RWrkE7HQnozzz6
	j96QCXxd6v6nBC04H9yXQx4/bqvr8trDZE81tiW6m/lxZBsKTAwfDFlJnn74Z4oHzag==
X-Received: by 2002:a05:600c:c173:b0:4bd:c5d:7dc1 with SMTP id 5b1f17b1804b1-4bdb2556c0fmr24051565e9.14.1797682918060;
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:57 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 3/7] wifi: ath9k_htc: count length-discarded frames in the RX stats
Date: Sat, 19 Dec 2026 14:21:41 +0200
Message-ID: <20261219122145.2089392-4-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_rx_prepare() drops short and malformed frames with a log message
only. The recv debugfs file prints rx_len_err, but nothing increments
it on ath9k_htc.

Count the three length drops there.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc.h          | 2 ++
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 6fc681ae3edb..1b8d7c3853f8 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -325,6 +325,7 @@ static inline struct ath9k_htc_tx_ctl *HTC_SKB_CB(struct sk_buff *skb)
 #ifdef CONFIG_ATH9K_HTC_DEBUGFS
 #define __STAT_SAFE(hif_dev, expr)	do { ((hif_dev)->htc_handle->drv_priv ? (expr) : 0); } while (0)
 #define CAB_STAT_INC(priv)		do { ((priv)->debug.tx_stats.cab_queued++); } while (0)
+#define RX_LEN_ERR_INC(priv)		((priv)->debug.rx_stats.rx_len_err++)
 #define TX_QSTAT_INC(priv, q)		do { ((priv)->debug.tx_stats.queue_stats[q]++); } while (0)
 
 #define TX_STAT_INC(hif_dev, c) \
@@ -380,6 +381,7 @@ void ath9k_htc_get_et_stats(struct ieee80211_hw *hw,
 #define RX_STAT_ADD(hif_dev, c, a)	do { } while (0)
 
 #define CAB_STAT_INC(priv)
+#define RX_LEN_ERR_INC(priv)
 #define TX_QSTAT_INC(priv, c)
 
 static inline void ath9k_htc_err_stat_rx(struct ath9k_htc_priv *priv,
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index f22a6c1bc417..64875a7567f1 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -1012,6 +1012,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 	if (skb->len < HTC_RX_FRAME_HEADER_SIZE) {
 		ath_err(common, "Corrupted RX frame, dropping (len: %d)\n",
 			skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1023,6 +1024,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_err(common,
 			"Corrupted RX data len, dropping (dlen: %d, skblen: %d)\n",
 			rs_datalen, skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1035,6 +1037,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_dbg(common, ANY,
 			"Short RX data len, dropping (dlen: %d)\n",
 			rs_datalen);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
-- 
2.56.1

