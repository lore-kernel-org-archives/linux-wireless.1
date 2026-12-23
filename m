Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028525;
	b=teF0yR1lG/YejTB/08EMSTiBhK5aD1QQ222JUnJ7LZ2NtWQoEYOp5xwx4y3Zb/1IP1NT
	 9UEr+mCbwpbbzG1VtHlrGIsX0XPlNq93JQb5QFqaXe/gC97zrIv+/MThtoIVjZSQrzVc7
	 g8iLJ75NsTqbYZMAFf5ZLcV5EoTuOuZ7uSplCoEfya+oD2C/MSwdxuDa22ZfcCo3aPaGU
	 OJOmJAcTLvu43mW2rhStuRa9Fcbs9LRobfhl33lqzCYJKtmp6GReHYxTQ1n6oU8fFccb6
	 9GXn28J6hKTOlMlIXrfn7IAubp/00iz8R74pKYvCFqqEdkZAtAyZmB/lSu3HBjs55Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
	b=DYr4Di7rDntU/NRJd8pcOLcgAIfvTuDxE5gh6Nx1+3gCXwVTObwu9DsIj1BSIpCTB6Qo
	 owlY874jdqgdopcDQLObZD0eeviBK3hTMUZsfeRLYi2MCWcKdfhKASCHkzb/5xqzImSYq
	 B9N7KrvWXBFp+kmnRukwrkUIRj4sTjsWnNUXHnq0KFuiyuL27fT/mKFU28JhfRWMiTMqI
	 DjTB1ey+tsyBCiofka307JqAC0rndi8Q54z+r3zW5u2Rib1wlfc/PKs+EdalDEfAfFmU0
	 k6M0Zicxg+3nCXhj8XNVnOruL1hFB06ldXiQgNligk8kguKanzg7CVzdEkPBGXYUgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=noEN1dhD;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CCA60A263D
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CCA60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=noEN1dhD
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2180560a12.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028524; x=1798633324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=noEN1dhDD6GfFL0fZiYSIwvCqO+ANqy3A8p6uWgeE/H1mB+YHEu0LUg1n9oh/P2kVB
         R0cSON9nX5ce+lC6s6yKvRGy+oTBeRhuj34ZUnJramk+k54W9vyAzwt6LKMCUeCaym/M
         7fRroqVgnXIJEZBwImoWfm3VrEPplmwjxJ3wTW3sN/LoRU0pp2c6RQAhr6RGNswUTOJM
         Of9IPeDsXOyulw+EWWw9l3i2EfZ8biNWd8wdjgvNZbKk5Ki3J3IsZi+qnYaMPTTcbBPf
         rIqol2DdYThLJucINvwOZwsaUVTT+Dt2Fk47r+cKqoAp63msA9N/U4DoAOAenBMzz0TU
         iVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028524; x=1798633324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=WfhYvzpXfLOgHXt44Lpgld/JZSScO8GGNGiDbUKif0lqu3bMqPsDZ9lif4VnwVF5c9
         PZL7VOPQ+BWyfOfigKhxlcvK6NB1kI4VpNGRR+uqT2THisW381Ceii7FI8kKR2FgqegQ
         b9YXIZS9n3PYtAgd5y7pJp7b41CcFyBDHJ8zHjImSTCPsAuoB7/b7LkM9Rnm7BhTqhC1
         1Ju91zSK+1t5jtz9BuMZMThtX4r5DBmaHGCs6FCIW+8sOftH2PU2ftFA54atiOFq1boC
         3vCR0iIisX0VvpOTpV7ANfGDw4749nVOiQ/WpiAD5SI/5N7W7ydsVbgflamrEAfb/enA
         xjRA==
X-Gm-Message-State: AB4q+uFPAH1jaWLs2+NjV7P8sEZrz8sv391Q3fpmzFPmiroFARgOQ1Xt
	V+tEGEsj57t+TldYWMY1JA2ZC19yyCNJRG6W3MIRZCymcmFYKojz0oycLRb+KpwahQ==
X-Gm-Gg: AZFdTZeNLgQmdm85vaCilgVg14Nr2OmJtAPSIelnzRqzDDVgVdYTF/7qMf9GXqrnMhY
	Pxh1ydh62UI6nZcumWrSOnRaFqJLn6LGlDuQYC0gSXvXmQysAVOUKlQSqL99EFiSiFDyLF/gCaB
	VhwLguoN/ep3cjuOlvwBY31aBqPCYkaDogy0n6WAv07az2T7e5i+QJpbjMw4zLQN2NtoHkdO9QD
	va5ZJay/56UQOXnMWpIw0NOQpJ/ILSJwcQKVc5SMzOjjoDACsriAgzwTu0SoROpAUPQDaDVp3D7
	DxDsf+TcP2QpidVkl5Cy4Yjsrq3w08FTQabcR1ZA2RfIvMQBzCfg3k0kzG84WvPZdeKgwHct1gK
	2WqMnr9phbH5eOSr63ie+qQY9FedJJaPIHXUWrKBixBssS2chvDMPFxlSvgQxdykkwFmsLfQVq9
	WaLE1y00FBMI2/Lq4551aH+mQfKwdvMGwhQhAaCW7cdMIlLkfQSmTknkEa3GYYwtM3uEwRxHOTP
	eLstZOIjCJLKZM6HXF1/ssYlEq5j9+YddJZL66SrhewINUxmC0WsPhjwV/sV7pQJPoqgAWbgis6
	PyvqZPtraWhvN3zdXvWmSUB+LZzgzD7zBrwGBKw6AZvx142jfTelPwlBFNR62iopgsUhgcY4m9n
	ytyI3/X1zGw0wVpi3lmaufH3KFM2qeDljrVkerDW8npGHj1JloGzGgQVlJMOBgu6wCjHZxa3tga
	QQJ1xHAxuSb/3IqGzM9/garmJv0on/ktaRIbTx8e3Mckqas5nSjXiN5udF0xi1GUV83nDnFNswt
	SOQT2Phrf+fan4I2t/QFc1cc2K49AM3QE+yBbYrYxjn/T2nU6clQui9Dy4NJVeFNcWrOmtdTeUG
	CQ01WvzGHGtfYWqiqmUWpWMUVuPcBtXg3g==
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id a640c23a62f3a-c59ea82a1aemr370378666b.34.1798028523665;
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:21:47 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798009677.git.julius@bairaktaris.de>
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

The peer_tx_mgmt_subtype list of the peer control path statistics is
filled from peer_rx_mgmt_subtype, so both lists show the received
frames. Print the counters of the sent ones there.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 1c1a98763537a..6c2e392dae66e 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4148,7 +4148,7 @@ void htt_print_peer_ctrl_path_txrx_stats_tlv(const void *tag_buf,
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
 		len += scnprintf(buf + len, buf_len - len, "%s:%u\n",
 				 mgmt_frm_type[i],
-				 htt_stat_buf->peer_rx_mgmt_subtype[i]);
+				 htt_stat_buf->peer_tx_mgmt_subtype[i]);
 
 	len += scnprintf(buf + len, buf_len - len, "peer_rx_mgmt_subtype:\n");
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
-- 
2.53.0

