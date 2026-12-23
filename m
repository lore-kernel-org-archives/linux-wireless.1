Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028504;
	b=2jL2MTJPCPnlMLb9lIrxZ/XuChUjTLw06DBnBluLS4/o9lOOTzTeldzoKauYcO9kyhJ9
	 0MYJZyyieHHR8wLkSfTEZxL7B8aTmM3GoRcPisYJ+XrKLaGqjBj2ZD0THzi+VBvIBSAtB
	 YYaEGqbeEHIQ5CpQfXoO46cwQL8WzPAEze+5C8haEuTr0UzPAgXJDarc3SSZcdttJPA1T
	 mfp5DYxZpnZjveQVSmiVLc9R/oDlUd/CY5Md6Er0ZkS1adVGMe0u+nP8u7w7gIVQcrGiZ
	 wqLegXMUy+uXyRPbI5vVSJgQFz2zK34XGfiWa91eeHxZNhIzzm3MbO61WAKqgehvzWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
	b=jfYIkgMULahDHKE8ULe/SQGzTNysGFScZpzqAWAgCjBMp4UD3vxkC1ia+i2KrD6HRG2+
	 1MzIlO+GnaXPVqbskb25nclAu5G0/HxXiVrFYgFmRe9AkQd1HUIdFV66KGxAED1ymuVcQ
	 tE4T5evJvWkcuVcZjDXkSNXcJbaCmjWOSO6miAhyJ+sWSKeCbsDkl1n0UZ3GbelayMowy
	 fc6T9puGTgQmox4PcoFQyMrUxAUwK0L0QiIc8EpfGstRZYhL1WHSsSFd+M6nxQ3RKzl1x
	 LKURcjjL3Yo6TdJgY3jJekqsh+eyzeuECEOi2ENIe0h7Ln4MMRaFEQ1B5sA3ktq172A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KjKehyZZ;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47677606B203
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47677606B203
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KjKehyZZ
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1966343a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028503; x=1798633303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=KjKehyZZz76ANniRv+v/O0E39ZOf/yiEwS2w/JXL7+3LpbrTb3B03beBPtPa1kObgd
         rM3pTxwknUILzHD7ngjCcgO1GEdkt75SMKXmwJzU1TLuFP2AizW7Lu0rsd1PxUxKo7Um
         oKiT3Zk4avcId2NJxPq7T9sEws+2iYAJxXeS6Tklnjm2Daje9Y4Ak/5EPRERR+CclmiG
         jQ0LxND6NkjXiqCKiucQyipKi7e3+Pvd8007G7XvLQOf50nRIEPPpZgm+rAe7BPNbZrT
         eMI/1Nk9Zyl7/3V7ey5dHZQTtIl55QfaayqYqhPQnmCPzk9rXp6ztlx81stwXoJ4oBDV
         f4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028503; x=1798633303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=Zy3gWTYOnnxyBLGYHUUCmiapRipmFYfVDTsJBt2ickstiuo1+7d9Rw8FR9GNc+PQbh
         9X0fLuL5fR3CrFCev8Q//b35h3XmSXdc3IkYKiN0p+CJoLhcfhflMLPmd9W8hBHMIUPJ
         dJSKzxIsvHlt0i2QmD4N9TjERmnFM4++60wJGL5FbIl+hwdN2XvH4kmgmmc1R3fgwL6m
         Cps8qzJOPqxEE9/xdtMpiAH5l2HfBLEe4cGpjhVnfRhgUsXYhE/pPe6dNZhugYu9Z3hE
         CbxqlnIH5+UQ9NrgK1zzi7Ek6Rg2u5JN10iElaKZa2RF9LOJNHrEYR8ls/0SxFxzvdUv
         b5aA==
X-Gm-Message-State: AB4q+uHXxuvHzJUJzckpydX51eQ492fjrkDezPZEoTFFAMZiN2cJC17Q
	7FzT5BQLWVj8Vsav/dy4krwSohQLsWPbHvpKk/h2+QC9vKbg6KtwAHhSPeFD/64rGw==
X-Gm-Gg: AZFdTZfHiJviRlaODdvOkUlj0CSyaquMAOEBVdgeHsTOxPKzU+LyZikAXkRXJhPnpk4
	f4lmUVWAENpzEUh8Z6DjOlyEsAu7vm2XhshwEGYkeZCVW68W56iiQ/sgfRdATMgayyyQl6+P6Ow
	vg98gamUlB2x4nHXL9mHJDXD2jQJziqqdyRL9r0ai0oo4nBVVwkbMPb4e4TGTOSoL3ORj2mPcP+
	hT6ZAEB4TnfnPT+tg4cOGjkIOqBthOuW6DviBY3OtmUVZs+9u4k/fwcgxtqhv5vuOZLN/H2xxK6
	i8UOVKmzCDe3B5yfiUUFRKlRSLWQs2Z1naQgO/HarwFeiCNidOOyk/7UaBcc0aeOG4HWLU1UlDS
	Q2rnKpC5VOgrPOiexo1V0f3FlvmKaz2a8J2zi9p8SzC0Pt5p0+34RNPZ311sXZTkMsbfIOkUfnI
	dt54mIHPTZNBC4kd7t3z0ValOrmw/oWzksbyC0YebgK9w1/Yu4oQi9xtamcpNwNZh8jwunkCCKi
	fNpraNH1jpHNM4eFf6M7x/bb57bLvmBd4QBn3ptlC+VZwUOuia1HstdV6yhyxx8pzUOyDb0dDTX
	YGcXj8dmfAWMo8pndipgDDYOCohSC+3oLj3j9QOp9b7ziIym28wh1NEyHYvxchVv51MRP54xhX5
	0LzR05OiXKLJrGkj2p8174sfAeK9OxF8Dqa/dYz0llB/xKJPAwaEJjf/YWAYG9we9vuJANm1nBR
	lk4HlxRGHsFFXSNJLGWhJAyUIAvdmbGl09PN19KT4xR+bajukkj3dWMbL5NsdMWAdmi6PsvSWpE
	jCcv+yhotzJu8aqtBXW0eVKUheg5DuCbzAbBTq/qQT+wZIGECGOdSV3/4IyRLu75Z8WAKwDQBHC
	gvsgzIovNEo8R7hGmoTp64SbPRHcjwH/Gw==
X-Received: by 2002:a05:6402:1955:b0:6d3:f4b6:ad6b with SMTP id 4fb4d7f45d1cf-6d3f4b6b0f7mr1963340a12.31.1798028502662;
        Wed, 23 Dec 2026 04:21:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 2/6] wifi: ath12k: use the receive chains for the HE receive MCS maps
Date: Wed, 23 Dec 2026 13:21:34 +0100
Message-ID: <27cc25a9611b8d909c8a649fc1f46f5ec1cb4b73.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

The HE receive MCS map for 160 MHz is made from the mask of the transmit
chains. After "iw phy phy0 set antenna 1 3", a radio that can use all its
chains at 160 MHz announces that it receives one spatial stream there,
although two chains listen.

The map for 80 MHz has the right mask but shifts it by the position of
the first transmit chain.

Fixes: 5ab7479a063d ("wifi: ath12k: generate rx and tx mcs maps for supported HE mcs")
Fixes: a82ce08775bc ("wifi: ath12k: add extended NSS bandwidth support for 160 MHz")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..ccc5e2d5e24a1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8991,7 +8991,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
@@ -9003,7 +9003,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < maxrxnss_160 &&
-		    (ar->cfg_tx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map_160 |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0

