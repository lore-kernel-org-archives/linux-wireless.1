Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028830;
	b=bRM8M69fu646gm9bUz/97k3sOGQdXZEyHcEu6qwhex+l+pXSGRW0T/EXz1Dj0gGgMlNX
	 AssNVL+pb4GouCqKOzijol5FMz+YNrwJpKWJu57OZHyI3ewDUfeFWH59qb95LT6QjjFgJ
	 EUMgRmuFTcC2SCZrkinVVnvXIAuRBqon3SUYMtVrQ0SitaUyu5tKqnuLvD1bvHxCXBqtv
	 Fu3kb0xvOqxkSH4lmHLJixn14pSScKAY0/7jtkLlqlvva8N/SzpVFnFeMgT3d5XRwQSZF
	 GISFvOkcCPks0WlCON8eweho//OBQ7Vf9IQzhsjWLDTqu4vWSKzGmq5Piahc8+n2Jqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
	b=vg03bD5zCXNVVGuiA3jLDVEZFdlSNQ/8VdSo0E6pgym6wiwjna3FGf2AiRoHYK8/Lq66
	 rFGAyQxliR1K2UK3augUI81tuoA+otHNsm9S6uUs37QWuCibX6U9ejzHQQ/dO80Oz5S1r
	 4WxKCGFGReR4ZB/Ujp8MpRGcKuHL4k/Qe4mzf6IJtjEz+NuO7pj+uxAviJ5awnsXUCurU
	 CuFfom8NOllOBhu27QiZksAYACeN3esQFNOQFr9CpXFzeYq8yKW1MorenliFbLcJ6NMf2
	 xmJwVpp5ulHR7UaHPACwY4Z4n62/joPJzIxvb8DFhcYitBuwKw5DfOhhjAAEQT3RuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wpqBHgFh;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F27E606A695
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F27E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wpqBHgFh
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso267538466b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028827; x=1798633627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=wpqBHgFh6WPEIER3b/+mP0NwW1AGBXNaTnVWljOcuv/hr7V5e2krj11j8SSmJPC2ma
         3r30n//5X3gMa+mshNQYHtao34kKorbVhbhQXcTdMnhlFJEFTUPpFMwpqJSJsExgJ0+K
         7unyF5X3aRI0rIFanUOgq7wqfyfahsoQ+sQK1Hn2PGwKGitAkL2mP4HNx642oHh1EJIe
         ZBIOy4jXWPOdWNTP4xjsLxujHqmwYK00Do7fqGn+6ovplToFRd65qTYMzVjsFsxcWv7P
         VP+ntcSza3ENuI74+LDKjF9flobSyA5Q2tGFrUS2M3tS7zk9mhWtYezleHbpKqUzGCp2
         L7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028827; x=1798633627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=M4ZLg1tRb2WEKrpCu2RYVxmcTuUdWpvmsBr6ZjnevB6TnY7triuZtwDPDrou0rp6Ma
         FvJMNNPSXO3trPNsPL9LIkHwKrXo+LaRX5cDnXoNRMT/e0FPBRp4o1dAUzSD68BJ4oUt
         rfpoFE7zYwo/D4C1VApqlkqa+Tvwl7gZ3SLu1GlshqE1nQmUlV/ciz6Z40xhg5YwXFeX
         heOv4dApqUGhnX490AZXP3ELAYvCIMwLM+Ket214WlRmCcz45rw0hzsLy2+z6BHg9+3i
         bNygJcT5bkYJd+/90CPnZusfDv0AdZSic7CQBmiR7J6kjOVs1RpBytk0VuFTD8ttH0qz
         wBoQ==
X-Gm-Message-State: AB4q+uFD/g/QFxM7iyioqTvwpdqxHzEZdweD0xhnNpBMsH1wHTtxbBX0
	xQoWO31DzYQc95xTG54CF2ne73XH4pjkAm0tv1kFebA98nIV3YWIdCuySbkT2djzOg==
X-Gm-Gg: AZFdTZd/o7vo9PH2ikumf+4A2gCi/gc8KfqgWXwgNnmfRx6UGDkRkxxOTz8zkQEeSYw
	7mAfcpApdprtiP6nA4jHkhGmwaieLDY35RJt2Ttwb7KXoITKWVzBW/F9E64k4oZEImU+UKWIw+X
	HBb4H33I/B21/Zb14Xe8v32p5JlhGclAsb6Y8zNfyAaO/6IhkfZICEgGJtu2L5EnNES2A7ktYk0
	AGTt8yHn2TU4Ao/fooFBJtFs3UNHIRUrSlQU9TJHqhdRrUjFaQHoVoTdfqnYkCMHVm9RSt54SI+
	QYM93lZqVgZ7CmS2hhNBw0wR+zsaek5Yx2kg3hJV/WNImrGkx5Xi0PXHwknMpxEwiZTjjVJCnZg
	bz2X0y9UxK6vjwvPtu/HBTXrD76wWebwMBXCXB6CtKu1xxCJwUyMMt9djoDkaodfvUxSsHhIWh4
	+5csAJzGj1GMrc8O61o1I6h7lUqu44Pjj+4sOYYJzFn4+c7t2GSmiTR2vbJUKvhLGLEs8sdyG+B
	cZ0tDWJX/rEGRRk1RBWyb76+G24e9Wgw4Tyy4i5Pes0s0mcIrjsUAl9O/y3drhHIsHl0Nv5gTub
	gWZg4RMUwMjo/PbxDlRlAS5mbr3Bpdget8lCKVJXZoj94Q0mSUlMOyHJ6xg/j2kpj8zdDIylsU4
	SO294Qz0Rv9wz9HOtAL0aKO0c1BJNDuLgr7L1I/YHEjsRYO0f7Iz9MQ3WRwu77qWs70AYSebCvA
	UuG5yVAg65FnMZMgxhCmr4e5gbZE2426aZz+fTs75mCwXsW4F3au8OaoCmS/zGslwC3cILeaemt
	YtKqThrXgI4XB79nCKHE7P/aydhLUr2GmyWSRwiaQQbGZoNnW58n4aptImGR0szu+L8yjbfUstF
	B5TJZiXHTqQtgx97jA9WjDRrjcIE5+v5AyfT8etOdrA6CMT5AMV+Z9Q=
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr384623266b.22.1798028826857;
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:26:52 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0

