Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032408;
	b=RklkxohCBsL/Zqw+V2rObrxAFgyPa3wRZQuIpVsNtoMk43kw2qe723tqhcTZ3hSTGLvu
	 NhU4iqOibMoedF/RBplHZQ1FsjRBibuMiqGSEjs8n9isoUqbuIE6WspjrbQdR6Np5hNj6
	 jUV2Xti+/fIv0RO60f4v+XgxDozxS70Tsw5eDy4AOLf5pAYd8eQUAUdw44WtW2s5w9/Ab
	 OgX3pmLwMzAsVL/23HnhMeYHxoFhnICXXOxZVX9eKRwslSZq9d8eyo9ngy+i8SRUkjyq7
	 BolJ+1xZeY1X8YOPnXuvCgDjIUHU5aQ7YTFIB5Hom7MRsn6RWsAQoV3riYEAu7MzVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
	b=KBXZt0/iuXUvPWbTGFMPtQrCYGl+Vev2v1ptfPtk9p0vKsKbqo/+JQIBl5GRqDk01iD/
	 XMfid7p1HnoYILMFzV0h7E3BW/+YWQ/89JS1KzY+FL6GpySd7iPppQ5QZ4JD1j7bPO/eF
	 urlTJBL10C/cKEYcT1aPko+0Ittm5zYWgKE3HyudgOER/DqqrX1EPetRV2iXomNNWlwGc
	 cIuWyl08gdYRH9g4iouUhdw7Ltl/RqcUIMXIjBBxiMNJ90U7EokAI9aZWZmiEoDr7kpTC
	 brrkobLpgbA5t2W8e4bWSCAyLndDWw4t7FvHpZI91kC1j06Hakh6ty3thzWvT0JuNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3wPv8p4;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC2360A2638
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC2360A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3wPv8p4
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59a3761303so299545766b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032405; x=1798637205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=U3wPv8p4RUKt2dijvQ/nXpSL4qjvBkGpFRAkg1uL5B8zZ7Wro8g6Jg6LNVap1jNYLY
         eLIiI/wv2sepnA63uQtJj7qH+78d95OSjmGOUPEvZhKYK/4R4m1XAvymfMF5x7BkN87w
         M2uqmWWZ8Pdu/jAKhLiewF38aLLq1u3r1JPJhmw3f8ZwT+cUWJ1AlLX2FfDMUtYpncx7
         grolu7TSV1TpMxyypOPe1aVJ5kmCLidLWOXK624m3ZEu8FTNxXbcq32QRq5c9XuLteCR
         RFg8YX3UBKxJ7viWoZAOJbX1QSDLDkj+MUYLi5cJ07iBI/W3nAuzyOhqobBaFQbg3H0E
         1rLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032405; x=1798637205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=LYbC6PzOnSvu8pLaP0TMsweFEOrYTi8WXFDCdc+6VNq7/aSgE81AHAkYMKPZYISDNw
         lEws++a2W+ndd77sCAzsRQYOSZivzLQ5Ed+rwbdAsBfAmNdw+tpi5s+qrZhCEXcDn7rv
         jSBznQ00YLHggsG95t4MPlfURYrUGvDkfmu+/Brjnf+4N4F16F010c+5CDQENwhEDPCs
         iy/T/JOHnoQdnxtX3a3gCLuiwXFG94o2V7iH5ZkThswTyX97m1iCAsz2VxdD6DUSomt6
         juDaHXwqxWGae+t6qr6OCPF2W+bqpdypBh/zexhOZegmJ6IH1OIHXZNhPwn7npjle2G4
         YyyQ==
X-Gm-Message-State: AB4q+uFIRRPGN1BR4pVG1rcp/xCe8S9a0tzIeuShrPl5YSj9EHcDJow+
	yszpiOYbtSCyxensZ+sapTI9HvvGFrHH0xKWXUMFo6xVSjMUrD///yGJZOCVk6FZCA==
X-Gm-Gg: AZFdTZfJ7OUM65OHu1WYjvF5KjyhTRCuX1GZhoX2fxxaBmy82pr4ilSnEdd3SPV+tIo
	Do4xub0tYGMvdxmcBiuvSPLb3h0//33VaD4Ldx9u+C2lycC/5utDCQrO4b2of/HdiS5wqSADIaJ
	nCk8z66uOI08t9YzdDljY3mMnzSx4UOuflXuVslmbkx6n8TfF2qEmlbHgk1ZIG8TfL/DA/7GH6i
	5gq6ls1qAyYUf0rYlDJ55VWh1lMkCBZ7ebolpRh3J8sLkWAorJ20TgmyJYO2RI0UXrdB9fVXBnd
	95vJsDGoNVwTvz6gFu/PKmyqd9H7+nceHcODS6no3YneBAFGepFWrSRcESEIPwSf8aB27QHgSoM
	p2mreHAK2CULA6aUMcOFj45/M08HiqREVGfLntPHX5RnnelY/xT8L5/pHPbbfmmiUGtewljIr/C
	koyoKyyhuy4LmkY3vL08FBAWIlC3WuMhrZUvuJ3+2PV+aNIg7PjvkbvkuDVeSqvKd28bvOIoclL
	7K4ZmfcGUhFxZOiBYlyzguIxgUaQsgN7d3RvA1qYAkFVxJ6CLu0K7CK7YnOTobPti754xFZR/gG
	CPjK28n77xx1j/2VLqMsr6ZmeqPd9aqGC/gSyS7EVIes4T09eyQZlZfTOB9KGb+NgzkXE6L/rtQ
	k/Tzr/traoR9xyhldCAZJNpW3xsUYKiTV4uiPnQ44AKwob4XkT/8YJ5cZcaxjOaD40svigB6Z92
	t4F8ednAjBfdcTbmYqIVhMPpqIyHtwbq629jbjTh6hFzKxGcZ+B/kOlMVivEoBKjuuI2G/Kg5ry
	AcrNBA7Mw3/oksFa6e54rMKHGyXkkaMsnebhd+46uPdpb1R3g2gO3/3E/wIHPf6LlPHiUV9QrGO
	Etb0YAye9OZMExwdI7CYMdzqrQTnTQxXzd+CvCZ5CNRprsqb4//Z52A=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr461835966b.10.1798032405529;
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 08/14] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Wed, 23 Dec 2026 14:26:27 +0100
Message-ID: <c38440d5d594d203cd7b7ab35a363e41840df1b5.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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
index 87c9c596a1673..9317ed9278a8c 100644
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

