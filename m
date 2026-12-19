Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682922;
	b=ExMDgik0DcIQwbEzuvio7EP0k5yAVRaIZkZUIT2lrUYCxiSSksSU2vgu8mebtFS3LaNE
	 6GMHf1to967XBMwvPFcx4Nz7LO1uoqBKSjOtKuhucUKRK5814f6X1vIADDwZG5tkGBHpJ
	 j/2Pfsj1mgKEU7ON3VlpljcjH9UIM+ShENB3jQwU6kA7w8U1vHnyF/Baqlr4+T/2ujqE9
	 8/3ZhabvQWfKOTuRv870IRkdGb9mYAHp2l0sO4+EOX+2l+JpGkfOLkMTl9ltgbWqF12o/
	 Lz6ZahXjI/bvZvLDFmYpeGo3SLhK7N1UHqFsxtCAyi2nW/oADPwuqpyt6YKrqXZp23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
	b=ZIE7NlvbzfZF+3VZVnknYyaqYs1QBvBQ7ChQSzG9hdzFiqibV3rCgq6sWFIsdA6l9y3i
	 saVvUl9p1zeDJRzXFPT8ojRrVXf4Iqu14x70cpaNZYjQWGfrg1DLvLVj24ozRoQGYC3/b
	 f4vYuef8lhbxAG70nUbEOTg0Dq3ERAk2Es2ePubYPmX4c/cjInohUez6RhuOuiKfTKSjK
	 6MzvtrW9Sq/Zx/a7Kn991kTexZgu3zQ2oWfJ0NPhN0+MriluEyiLqG7XRwjlPhTQvXoid
	 2zAlz/Iv9C46OTYuFGAWQ/2cmgoWqesSFeYTLO+IS2M6vjgfiK6EE+t9BN7uRGqQigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027C2606A68D
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027C2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso25622875e9.1
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682920; x=1798287720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=D9jkToGaxaUPOP2MKWEDEKi2yuMeVeSwvSK4RyNMaW5kKsU+pfZ1oNlflrkq6aGnc5
         jh7PDbQzcqmrBg+zYpQ92NmUICkZnBRvWO3fEz998UYY68o7PINJ1Fs3W7LAe+lU/kvI
         J+gxxSR7WF/5mMIkFX4BfJ8AKuCCx93IXQ3WpQHF2psKDucoQ78m/sJ8UvxsGmGLinfw
         uDx7ePx/+JCfGcwQFd8dseWino8DxYAPrG6nxJgoSW/xjjkIy4HRIJorFuT7nco+tYI5
         eis3q+7vQGTLwQOJdyn+kaIT3mTlED3MNqgTSXXVFmF/W2dUvHt9mT5wwsvm2om9LDSX
         aNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682920; x=1798287720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=CwElmVjhF9eT+ev8G5yV2J7nejl9rKqb9IDIoqRkDklusSiridxG8PK910ZjlSiYn9
         FC9I+WJAEY94ISSSq3AcXxWNfzizp07uItZr4t+MHItFeS2wyJVpKPjBxGFZtCg7uAgR
         BZf14d7qCJG+FCz+QvnvEXoDtYanPXvTSzS46OrTS1Zc9wzHfobjsRxBvl1cQXbGwKf2
         Syi/ird0AHzTEGl6gaOTG+gBcLPIelyg0+V4ITx3xmDTQNmPyrPGEcM++UpBEdsojh97
         ec/Okx9ty8n7BC/axj3RZZTnbTDkTkje+cNkKJyMusuihxId+HPfhi6B+dJztAMXhsYH
         UaBQ==
X-Gm-Message-State: AB4q+uEZK48RuClo5QoQh/7+iOxm8d4xcyNJtwL1LnwN9Oxgk6yzPwBB
	YkWZv+ojjCef09WaAa1Q0RvbfW5A7dWLMcgsuTnVrWBujet66v+LhEE=
X-Gm-Gg: AZFdTZcKsOHAy8aIwVVRPjXEvya1++2T9PeY0CGOw3BRvRNsMg/tcHKbEAtw/axAQ5g
	x3GVqtDOmnEQjynusDyAGJR5LNFNe8AbTnj49PcqRCH5qL/wX8eAvcpgCQP3sqixUVs08Ta+oSr
	EEl1piviuyCX7wa2FM/vlCsKOAzwhil1E0O3MCODPIfzjhTM63aW82QijGxrgRCeMmVXUAf2H/C
	yKf5KIjpSmb/VbpLDhnPg0q3g11wnhPoPhIxKkQjb63rYb0Wz5pbpahS9UDhYdzGR301KpXG6sO
	DgmSjJ5Mmr9nV8vJcmrLxSFxwGAQsp8BnX/agL9inJHnMq3fyDVPCm5lQXdNWRhO+POvM+Iawz9
	S+iLsNlF9Kit1Fuq4NPFoj3/QKeo0T4H88QjhpphSTYYvOIYj2ZmGfPwfwnSN07CporvB6DzZTo
	f8Toy/L9ZtyXC68JeuLupNF9htlczknuKMWXE+ORACBs28TRJ4OzwxgVfKe8hBykg3oUwzZigU8
	eyWh92Z0Vfby2wnE79oCYbAMe6qJEacL7z68nPaS9SbrpTx7Zj+JMKar7DRqz5D6QmsiIId0+HR
	fIocyxZk+p3Yu1FWlwHMgg/VhJZ0l6QbDPhCyjpG5VE3aAPAN0/Ug1Vdb72Au0CiZhVP3ZpTvSl
	RWLoKAIgrfj3U4CYQhuR0v7ki7rrbRawBjWdL1EW0VUzoS5fFJTQ3wnq6hKOVpqFXWw==
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr20011595e9.4.1797682920317;
        Sat, 19 Dec 2026 04:22:00 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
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
Subject: [PATCH ath-next 5/7] wifi: ath9k: check all tx queues with two multi-reads
Date: Sat, 19 Dec 2026 14:21:43 +0200
Message-ID: <20261219122145.2089392-6-nerijus.bendziunas@gmail.com>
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

ath9k_hw_channel_change() asks ath9k_hw_numtxpending() about each of
the 10 queues, up to 20 register reads, and on the USB devices each
read is a WMI round trip.

Read the 10 queue status registers and AR_Q_TXE with two
REG_READ_MULTI() calls instead. A failed read counts as pending, so the
caller falls back to a full reset. The debug message no longer names
the queue. On PCI the multi-read is a loop of single reads.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 38 +++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4519f7246332..4dd042b45e7b 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1540,6 +1540,34 @@ static bool ath9k_hw_chip_reset(struct ath_hw *ah,
 	return true;
 }
 
+static bool ath9k_hw_any_txpending(struct ath_hw *ah)
+{
+	u32 addr[AR_NUM_QCU + 1];
+	u32 val[AR_NUM_QCU + 1];
+	u32 q, txe, done = 0;
+
+	for (q = 0; q < AR_NUM_QCU; q++)
+		addr[q] = AR_QSTS(q);
+	addr[AR_NUM_QCU] = AR_Q_TXE;
+
+	while (done < ARRAY_SIZE(addr)) {
+		u32 count = min_t(u32, ARRAY_SIZE(addr) - done,
+				  ATH9K_MULTI_READ_MAX);
+
+		if (REG_READ_MULTI(ah, addr + done, val + done, count))
+			return true;
+		done += count;
+	}
+
+	txe = val[AR_NUM_QCU];
+	for (q = 0; q < AR_NUM_QCU; q++) {
+		if ((val[q] & AR_Q_STS_PEND_FR_CNT) || (txe & BIT(q)))
+			return true;
+	}
+
+	return false;
+}
+
 static bool ath9k_hw_channel_change(struct ath_hw *ah,
 				    struct ath9k_channel *chan)
 {
@@ -1547,7 +1575,6 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 	struct ath9k_hw_capabilities *pCap = &ah->caps;
 	bool band_switch = false, mode_diff = false;
 	u8 ini_reloaded = 0;
-	u32 qnum;
 	int r;
 
 	if (pCap->hw_caps & ATH9K_HW_CAP_FCC_BAND_SWITCH) {
@@ -1556,12 +1583,9 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 		mode_diff = !!(flags_diff & ~CHANNEL_HT);
 	}
 
-	for (qnum = 0; qnum < AR_NUM_QCU; qnum++) {
-		if (ath9k_hw_numtxpending(ah, qnum)) {
-			ath_dbg(common, QUEUE,
-				"Transmit frames pending on queue %d\n", qnum);
-			return false;
-		}
+	if (ath9k_hw_any_txpending(ah)) {
+		ath_dbg(common, QUEUE, "Transmit frames pending\n");
+		return false;
 	}
 
 	if (!ath9k_hw_rfbus_req(ah)) {
-- 
2.56.1

