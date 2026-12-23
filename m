Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028493;
	b=bAPMJw3guvVYFGmzEpvavrQ5tDxf5zgsCpIDDelq+ZR1ZdDFX03IWVeBKCtjD5/K/G9F
	 zU3w4d2Ep1/XBVIZZACjTHf00FB/wr+mx6t4zGUZ5Dg0mYsMY7fLjDg7ArBzobwyB9+UD
	 3xAfZ97q6TeJ1Lo9PnvI/QqHlGDDuoxppWDUPDQn0R+pjRX+GJ74eW1SoSIH90QUmKecL
	 uHiyFLC+RLYC+wTcO5M3c3pJOuP/Ym0JSPXrD9Dn+XJKtz2aBAPJw3uwgcGxUYMImVcZ4
	 V+QfwwYGliNoD8atWcDNFzUiE6ku51YhvGBs5FWAKeozPUIWVDyvd+iEb/5JZLdYtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
	b=Vqczoptp5fHZ8PChlygtQAFC10RgeGP0uiY7PCKeXcId+BFzmsuMRnAYS158ElqcE6R6
	 vNHYQsS10cELunxr5EvAEwEAvgHv0sICFRmZVW85pGHLauD3p7OxRcl+ybsmC8zRaui70
	 Elt4UBgnecBm3SWtUi5s7IIyjjgIpS7yGZEti8HOWsDesWc6dgcTVlX8bfPF5HO2lbJPW
	 p6spUPekCAtcm6xUZHlN9inBvimjXhaPWsycheNzN3pKgUAkSSgI72fZ0uiswneVQYGCo
	 Pi9jjbQ+zfOtd3YFg13Upj00jfsNmapQMXPwQ/qTXNF1mmBZCdHj3rAp3AIHoHA96JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="MqQq/9SM";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5AE606A68A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5AE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MqQq/9SM
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598e30a5a8so269282866b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028492; x=1798633292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=MqQq/9SMjk3NgYMRqRbzlNOO0PaupvonyREYKNRscwSwmt6Gl9rpxI8enmXqxabyzW
         YLxrjtSLqq1nxAAVXDiMSIhNuVxqSXw6hYxuX15+q4HClSxJsrVqPqGWeWgo2vOahR9G
         v2ZAWoII4XCNdWUfxg1Lq2lfb4mnrOwoySUTZf5UjeT/fZX6JtlU9yA7SZV3tUuaV04v
         mMHthbLov9nqLpoXQ4oxRdt/qbpiN0zlzSp6iHxZ6kpcyXlUH6foC2yiMpgnFtWEUv5N
         LJFprpdo9U06trwEY4djULM899TTZ61kCH584dVrkeY/H7oq2o3AyZhZqjn7JjcuPJcS
         I6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028492; x=1798633292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=gakwlim8bE1rvkBtzCHwu6IJY/OIBegakT+StcZwwauqv0akwm6WUM39ZdNs4BZ5Lv
         yXaHIr63nFPXzX5KzX5ADhgQieDnOB80Dv8taH25oZtFSrtyHLzSIw0vSX8AKIEDZuaP
         tf7r+lbcoH4JmTfqD3Fjk0DlNpny2eVUdRMoDcCN3+5eW3r/5wTFGry808W3Oe/ibFJB
         Fj+4AAs+pBhFzGQLPSRf3KjVzJ5RUb1OuzVLyisE9C1ITLWlk4htxQ25NcbShsjY703l
         Fs+NO9Nhr5nz3qgstQlXRuzsMkKJ4PsVV6v0jSyhr0WXpfUBsyJeaPjanVSTljeIVmVT
         nKPw==
X-Gm-Message-State: AB4q+uHDK0DhrCNQxmMo9bpZ0IySi8HvHeksh30Xi83F2qrgGDYQrMDv
	0LFh4w6LGWGcGXmY5a+8vyjU6inNWGsQBP45H41rE7QWrX9I4JL0aty9IipoDtuQvg==
X-Gm-Gg: AZFdTZe+X37IlUVI+zGADWJfY4tageqCn3fTn9hT4FhuFhNS5EM3hbZ67fCWYyHyBN1
	jnHmG6hHM8hrg/ToqnftFq6EJ1dfOpTh7XBQuVbuRKiSPLwFUy8ES397B1RFPgTS3kJIIndzxcg
	03KEj333RQ7Rf1xv9EMw4wEhiY236Xg1UO9q2PthrOKjAqGOkRKj7nXn4sXQVai9dIj+aQDKDRx
	IfUa85QYsSCkdohPP4bx3jTyLYg/XI7bqX+NmNlC/YESX4QCtPUo/VYZEXD2jt7RiBGCTKzjuBD
	LxE6EZ/6nfkRSZjby9BfTzB4aPmKkXD8T9gIQCzng9TqReEwgHEW4zCYVT6/Dl9vbRWuPF8+K4B
	19qFVmPQxdR2hZBhmgMVrsDYAsobrLOlBtHXIswdRbY310/6LIGRGF9Q+20V0kNmAjpXGnV1Ggs
	DonSQfcufKHeuoYWW5j0mjGGea1ftW4DmEmEJnYdFCivl0CPZTqC7qQAX6TOb/4OIx2LINRAw4n
	bO7rqxEm94HkQvDHkmUkj7eq0zSinQnZdsIfZtMYmGstAZAa+ruze4NbBK9Gl2UkTxOTrn3v0zO
	l6NUNmp0wCu+Qw5gNmriEZf60T3MNfyV/783S2+73SForPc7pEcNASJh9szMrGdn+BnNvLTJ3ha
	3fzSqSUTMJVUgS4fQJ8dLAec3L9lLrCwfx5fS7Ai8xJ6z2tO7qxg0/769UQByjAK8gbz0+VBI9C
	1vPUZ2YfKPMcjBRGA/YBk0oLyHQD5cGa3SSyjedoEevE4PDEnv59MQQzaOdIT/4Dumghf8o/zZw
	VWP27i/dOo+NCY76R3L8OU7g7UYV6oP9NfGskGYWQSN0UWYlDtZtDvSw+94yUbH7APaRJsVeL9c
	4B4ZKFihcYkMuU2kFkKVh1DOlUuEzH+3EA==
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr400057766b.44.1798028491573;
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 04/11] wifi: ath12k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:19 +0100
Message-ID: <6db698b7ff58dd721051c6e658316eb0560c4034.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

WCN7850 has no separate monitor ring and receives a monitor's frames
through the ring for data. When a monitor starts, ath12k opens the filter
of this ring for all frames of all networks and leaves out the TLV
offsets that rxdma_ring_sel_config() sets. Nothing restores either when
the monitor stops, so a station goes on with the filter of the monitor
until the firmware is restarted.

Send the normal configuration of the ring again.

Fixes: 4cd8b48f5d88 ("wifi: ath12k: add ring config for monitor mode on WCN7850")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defde..acccc929a8697 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1286,6 +1286,13 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 				return ret;
 			}
 		}
+	} else {
+		ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+		if (ret) {
+			ath12k_err(ab, "failed to restore filter of the rx buf ring %d\n",
+				   ret);
+			return ret;
+		}
 	}
 
 	for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-- 
2.53.0

