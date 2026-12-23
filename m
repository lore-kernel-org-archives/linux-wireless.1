Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028836;
	b=Ng623rO8pTlyPeoJli9KE8/9p4/f757gqiYwMMA8ihlZSjy8pdQHFScsBuzUkaUe5DKv
	 MOb4ekjSbSEfpU57EPXIrlOj60VtwVLl1N8Mc/wptklMdE6OgeEB0fYb5WwDkEBvpvHkJ
	 YN9bNGDshduitKzIYW4oyxodC3kgGDXL2FaZOeBeJsbIatpxcYj/tLQtdZTF1saegiXao
	 WyutTojgKLfF0nPcSdybapWaVBQM2g99QyuJ/S5FUACvWE7rkth3c8HzVxxi/+zDQ/6jx
	 JtDdlUEbw+RMpLzv5Ef0Ifz3/WjE3c6Kux58y7oeNXAFq9C6Jep+kyGKccYS5FZ5uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
	b=ARQZ3zM1HiZI8QnSMd2q6JZ3Ul+hkCE9I3ZR1nY3HUy897uZWdTyMW09BtSvKBAFcP/x
	 VRmZ1EBK9uXvOBiCUm9YWv1ZKOc7Mq2qOB/eO6QIhoe0mBvDUU5pyU/pLq5ilWob0uq7M
	 ulD1qROKPtVfA8fH2L0WMMaCmxEcfPvnUgNrg6lzFK+BAu/ZJoG7AIOsU3yRZAn9bU4TY
	 XQ82ADaAMbFWJPhiVwetaTPlx9JKIATveZMCNQB+Tw3ANQpY+ko0WT/jQAii1PRMhzJmh
	 3w0GigEHGeH2WzGx0+uJqFkaLwpkty+a88wVpev43m9wWb4cU5dJ/qZMjlE0OL0aF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aj954uZN;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA03D60A2634
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA03D60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aj954uZN
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so277250166b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028834; x=1798633634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=aj954uZNWVMYKkvcufZYAKM8oa+OEVrYRuKeLZbZXXzpC7Ga2dmEEDMP0ETbS6+1j4
         1VK2IG3w9Lugy0leHQzNNgSFHsp4HYKQuPxWaqZ1EfGoH2xm2JB2Pivh3IGwvZM+AI2t
         GteM7nev6opGs5xGpqjo60+C2Q4qITCBVc1WJFv6ePMuyxnFoAzdjZmR8Rg4q4DBe0OG
         JItqRq3zFB7qBlpr1yoEHXho6RaNNQKECrVBU8w1UPPD3m/o5h5XERw6aI9llxHaUsj5
         6an4/3s21w7GMbNY/OuMyyZe91UfGll9NFPBYrcyKL2KtILxr0y3A6Bj66i3WGxSBmUV
         YvEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028834; x=1798633634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=LRIEZHc+JTwAkIL7ZucfFOp5stMTYXcip+S9rWWrduDu+KErDV0xiUyFhqNOqgfT16
         McQD2et+P9Teal62OGp66vQEWqdziG17aZu7+YGNiqBqLpqYg8XuQ3lPUcrBWFqmnrAz
         bIECTnJlWBlt79x+UA6V45uhRL6MB13YhWr9xwF6GSGzeXd6qJ6muquPdXHhyeIABK5U
         RRkksyULmdrIFa4R6heW2zmbWCDLgM9OVAfBV8bkoTe3tWnU8NhuGPBrZC7ZQPrCM7ZA
         LOO+sf/TEgzvLx2+0TVsb51d76mWeT7VwMLg4LcWdtx4A9hbJvhMRzSfNqvRHpRZ5N/s
         rInQ==
X-Gm-Message-State: AB4q+uEzJHqZsTm85+sK/XUIAXt2gc5bzf+uTUr2MWzrSaji4ow9IB9Q
	LhPfdG6yBIXFiZfzaJgowkhzlvxCG08nCllcfHER2Yii1xqCBGudBS5iB8m86UooWA==
X-Gm-Gg: AZFdTZeeW9oDwW549qD9YcNWF8S1FKLY8vX+gvbb5uZr1Kr0mbhFZjWYkY2WKIWBqL6
	hEraFIK+FAXWmu+n2lNjWu+CihmAt8pjpEaJ55WOWXR/rxGlOmB30xNLxMuHZFdJHCOOMm5Uvuc
	yOResjo5TfgQh5AbJK8wYY/2ALIygij/pBKgRdP5qzZs63khgxMVPzc3nPGgi5SbS5o77y2+gec
	7NPQ+tOAPbqBBROnpBsVPV/rBBW7tLV02PjKzr5IJdbjfs2OmAAsXFN13kLYGz6QK7tfU2WipQy
	1iGyU6g9GLJJyx8g2lnwDjYIXYUfI+el77GJGqc6tbv18cUAPtu6bdRGVca2sxn/wa7A9B8wH4r
	ur0vOhHMPgt8WoNUws6ztE9q+qDsxlk3qwKWpBlLeWK7QyMlF7r9IKWOcgCoD6xUQVCehTgpjQy
	VySigZDpfbzQZHLOFttNrpismJPQc1arhNKjVUL5BtVfT3QvE6KXL3LEiV5YA5HAy4LzQajRFI+
	MHSzfW1V7TNEmcfD81vAqd2G9Ltk7KbxOEwMYaSEPUD3cgqvwF30u5JAgWsNkXFDF/M39GYqKP7
	aa8yqVem7J2Z/mO2HldfoDSFWGapnb9JgHUkz+WUjl4sD4WHU/2n9m7CjyrjoHV+hOPQ0iplTQO
	swjeKoyMD0X1Fh9hN5kE1vAc24kj2ux4g8nb/z+0AbjJ0ZHA1t+E9AmD7hAKPga6hheF3vMNBDG
	mNjegicfenmfPGGO4ShiwKezWSCqd47yNUvCRl4Zy7p9bYvA1ka6/HfhBf/EuFZD1mEYWmNieWS
	z8Vb2d4IH8xknOCDfW2HR3OW9UqTCHrSvX0rEj5YHCE2mrjMlYaFfaJ/Zc1EgMKopkPY3Se6CXc
	pfXznkuPSqS2EafV4oOo4BWMdn9FwXQrAA==
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr377067366b.30.1798028834076;
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:26:58 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798028779.git.julius@bairaktaris.de>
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

The line rate_based_dlofdma_probing_count of HTT statistics type 49 is
filled from the counter of the line above it. It repeats how often rate
based downlink OFDMA was disabled, and the probing count is not shown.

Print the probing count.

Fixes: 9fa60c6d4059 ("wifi: ath12k: Support Pdev Scheduled Algorithm Stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 0714e444302d1..4a102a028a44f 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -4396,7 +4396,7 @@ ath12k_htt_print_pdev_sched_algo_ofdma_stats_tlv(const void *tag_buf, u16 tag_le
 				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_probing_count",
-				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
+				  htt_stats_buf->rate_based_dlofdma_probing_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_monitoring_count",
 				  htt_stats_buf->rate_based_dlofdma_monitor_cnt,
-- 
2.53.0

