Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594779;
	b=P9/431E+HiEq/AisqNmrj/D3pLW93FgnYBfDpzK3tt+npvONq5jDXSAwImZCUOJcqNvH
	 gZRVJyAC48k3SbVuhj+HhmA4txNFWEZduxseXz1EUK70rdti88yp0zUeQAOktdIO7qDLk
	 1KdkFGBLs8JNK2A4mHNkYQWnK2+rHR1dEjhyiDcikq0VsV/UNMSMWV3qA8Ol45ELG2QnL
	 z7p+tDlaaAsa5IKuJ4AD5PCKpwb5yzt6ilWz4Gle+bSpzwd3g4lXepEuqLqgDksp3ZugI
	 zvAnXhJFZlStRwwncHJ6ARi+OuamGB1gDkFquThintKZxlwl1wpIA22K7eMZImGZtNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
	b=cnDZpl7uqc8CUUJy2rh/2FOSQHUD8S6jWjPsKtcomR4DIX1f7V70xeZhzVoVYc/fLB3D
	 nz3mq2OAqOYFU2vynSMpqfJNVtQaIAyAaZP/o7+bf46/zmLVjPTMrhS4LSISJfdqs9PDt
	 an97JoT7iwdNo6RzezgShJtHMUiZNsBJ5ImtolCZhrITXAL2uD3d9La5cbJavNXkDSLFc
	 fEkVlEi35ME4sMTBeyTF/nMBr3ME8FgsMK4qGVrykMsZvUTigD0TOkmzb+8Ie+yRzsh3v
	 u4HrULlYHbNJ0Oiu98Vnn5zwNuwCJsQV6Scz1m2niZ7GRw6Pf0oAKfPtZbJpuQy2tZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MyyOkLz5;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED21606A6B9
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED21606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MyyOkLz5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598afac7ebso17726366b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594777; x=1798199577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=MyyOkLz5O/2fMN75Dc2EkXxhBPKXkFKlkDdbVZJmrWxMBfeeLkEufXldxc1bi8bvpI
         VELyzI4h1my9YJnvMnYVqyxMzo/Lg7ysT5LBrM1IUL++YGnRAAIXSXRV0utaPaSJCzjq
         HVu3RHwxU+Qfu/40WCGrxTJz7owZ4RhuN+nBjxYMyH+ZYL2c9r+fHHy30alD1l7VUXAK
         aCbauc61i2grLxsP7j2WqVXhJG19N7UTtd3c0Fwl3hZGGOjcwGtj11/7RyKBlDETGCdC
         NvGCqOncZdwKW0dPMlmcjtIaRzQtCgKiClemENvSIy/Oco8bXVfMp0KIMXnpuaG6BWiW
         4A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594777; x=1798199577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=aAT59mmtn+rIbD2aUqI2Adr48Pk5HiYB8TJmpdz0r0+OUq036CBuKLrerlcG2yml3K
         B7yPCnsChI0tZJUXW/1rImMIHTvY1qJ7ipeAb4VnG5RGJdEA/U1zlEQ+EWiVvgiA49LD
         b4ZAVqvGaIFPnrfxhMZtkny6jXzra9La9FvmT72eL43m9EFnu4bMx9n+2wY4vq+w+95s
         6KuVDlAEIlQ5JLvo/D2NFEhxnE3Y+eLy+ga08qrQtPCsHtsCASu8rOc0j0mn3Ig45bzv
         INyAaqaR7h/qsgqN2B3vHrhLNeon+YawWofX7dWrCBRRNyg0bhn05ZaQUPZYPgwrryQ/
         0ETQ==
X-Gm-Message-State: AB4q+uGyFp29Df8vtVo3rSFS50AX4ydEFHebwgpUZDi598ZMGfmT2r7G
	hiPnXl2i97ZfIAU3Ydsp2isThCQd7DM4ZY99g7buAO3zC+xeF0SofFzkHZ3lwK9Phg==
X-Gm-Gg: AZFdTZdvUa0QYI6f5t895Xdjg18Bq7UraLejsFNLzjv5MRiLv4MIDW34hwW8weJzH4G
	oRHjtMOYGL10kBQrCJ7gxl1iF/ALieHZHsbnDj4Uhq+jmx8e4MVD88d8zlNLYOEpwYFalcl40Pl
	CXXcfsNNbnGwp33YCjKW+q2yWUr2ziz6eDR6i127cAv3+KaNf2PFGqrKVvJEp55vAwqRVjCc2Ho
	7blYjXgEhuCWbYFgWeaFvjLnH7W5dhNFwbnammdrBwA1QU/L9xNFLb30Pm4Kbyc50U6+wQgn8mx
	8FLZNXpwaYDFX1Z3cME6pC28NLCcpGzTJeDgi/kaL6FAuLIgltXVVFFF3PjIQX7OG3A15luSdXa
	1W9tctdDNjVtp4rwlxxNmO25PzNSvH/fXYgvY6WtU9MwnYKep/T7ZF6sZad+FWDmZPFy4K8gn1r
	wQfkAvDKvbQ+BDiacMqs1H3oEndgNDD7gbfwKHwiTL2ytdwDO31vZbL6eT7jsmUj7EXpr4JyRuK
	MZpXCSgCJ/9yNGHxzp05+qNjYfm+7dVWlGwVjKj4KJKqYy4kMqDdeaoBjFgVhLLpy0Nu+nnFrFM
	JWeCz10Gg3eqlnlTHG8z3huvaQUhsLi0WvqNcAIMUEIEXkttvwvbY8vDJ/6ot8fwAx2fio5TwQs
	OTKmjtS1A8CDuBmza4xAEk+e5IhkudBxuZXJsAshwzVXKef9jMhLLLdL/dNF0t79r9kGvAhRVWH
	KGPltEQ6AcA1yGeMv2ZVwgJUMAbsrvU+3Y+V1fcg0U3SoDuDeY0vCMG8kvS8KiLKOp46wUw5vNT
	V9fqfWEoNhD8VIef2so12FMbvUasDirIWi+Z9dSyrsi2h9voS7337sjoTBrZAman4C/W+x2pvSL
	Gx7ACzHUFXyEmQA78I4vql87muxzenpOoc4=
X-Received: by 2002:a17:907:2d87:b0:c55:90dd:4aa6 with SMTP id a640c23a62f3a-c56a327905amr340977766b.6.1797594777028;
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 5/8] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Fri, 18 Dec 2026 12:52:48 +0100
Message-ID: <20261218115251.1475297-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

On chips with hw_params.vdev_start_delay (QCA6390, WCN6855, WCN6750,
QCA2066, QCA6698AQ), ath11k_mac_station_add() starts the vdev of a
non-AP interface after ath11k_dp_peer_setup(). When that start fails it
jumps to free_tx_stats and deletes the peer, but never calls
ath11k_dp_peer_cleanup(). The REO queue of every TID that
ath11k_dp_peer_setup() set up stays allocated and DMA mapped, and its
fragment timers stay set up, after ath11k_peer_unmap_event() has freed
the peer that holds them.

Clean up the data path before the peer is deleted on that path, as
ath11k_mac_station_remove() does.

Fixes: e7495035286a ("ath11k: delay vdev_start for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 09fc64755154d..2ca26381c5265 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9893,13 +9893,15 @@ static int ath11k_mac_station_add(struct ath11k *ar,
 		ret = ath11k_mac_start_vdev_delay(ar->hw, vif);
 		if (ret) {
 			ath11k_warn(ab, "failed to delay vdev start: %d\n", ret);
-			goto free_tx_stats;
+			goto free_dp_peer;
 		}
 	}
 
 	ewma_avg_rssi_init(&arsta->avg_rssi);
 	return 0;
 
+free_dp_peer:
+	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 free_tx_stats:
 	kfree(arsta->tx_stats);
 	arsta->tx_stats = NULL;
-- 
2.53.0

