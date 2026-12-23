Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028833;
	b=QvbknB8Iuh4rybx+M1j5Et4eFMphve3p+retrc+LoNe8dzRUvnNQfzDuTNiWOZ5P91Rt
	 cWw6mV42uUTrL5icJC8uBIIAJ1PDs8dhVuNHPkKV6z6uyWvwtOnnEhbda7GoFmYDRPlh2
	 87asu3j6JSxAewqqwNYEPt/5CgdohQTcgeW36W4oTxwxlCsuqoXm95sNkFAC22brUIYML
	 X1cPeksDyM57qwLOAIDBbEBU8d5YFsyuEvb/TMQUED+veSLcudPzbLvUyogcs2V/Wwaw4
	 CfjrTiEmLzjgptivawmQWM0dJNGc24d5s7pzHHS5ENhJuqo4p+ihn3/+1XFcyOMbqWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
	b=LJp2HRcpY8/aSfbFlGofzszNmxNaEBHEidDrJuog5lNz8RRbHvyDdsTaOAVj8+GE5jV6
	 g3lzXkbnZ352LdxuRQo4rcOyT+vJpDC7WVDD9+SqnKifnqH22uCUH8y30gfX7zKPi24nH
	 Pq3JsCrNZuo87+KrsZiYUQ/oY5GWrDDvoT/S+s3R5NWVtb3oDkp4qRiRJHFflmgP5Vhga
	 CmfXn8/1YqaQYYq6ZO10zbkh0Dt/9hMDChkPvNzIA2/AUGEG8dmUX6ptMGeWegThoM03R
	 NJadZPMHPpZYTMRbJ1SZTLau/KXMIXPcRo9S8fSW3uH8ApHpEMYQqRqoglm5aA5bQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pnq7cE46;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47E960A260B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47E960A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pnq7cE46
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso286872766b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028831; x=1798633631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=pnq7cE46p84Il4rsH2OP7X9xPNiO2KDY52sxP/O+K7juY5CaY2HbJbIzbibhOTv06K
         +wqU5Ne9nnRWkYwGnWJVFrp0xJ/ThqH6bByZLO7Osj4p7iziHyGsKpVZ9ZxkubeZsu93
         WJbSrNGt4ULLprIlQIL1W2Sp4fcfQRGmT3z2YBM6N5i6qxJGpDix3pxmoBouI1mKxaRb
         HH2UQ8AmJJABK9lATu4CrLpZqJFV1uli4Wz9zFXCev+sJNHJR0tXfJNg2ROiE+oCb9D5
         BwO1Z0E4wFnJEUCMBWWypTBGHCewHdden8NDixR20tKzx+JO3duxEPLhccecfQcVO630
         iFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028831; x=1798633631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=MEptK8rAO/SJgPVC4J54IVuLCIeMnsVLQEHn3w9upmz9j0lDsoJ1GGfdQddkEJL0D9
         8cYIZ9Ne2Vkv9Oesj23Kq9GZoMDpV4nojgr/vMeo710iEX7UGxlAxBU52wpfp+ccMM2N
         TVhoVceVHkH1PSnHqSpdTArhbr0Yn9aISy6rm18QrwG5TiWjZ6eovVM6V7xjWdWu2SJY
         a2ouY2+bvKq3AHD/Ns7aYSBqa719lmwHFDhpczndKc9+2Grtz8JgMQrX8aJsTqAAF6+R
         iKeVAkhjP123nXAfFetTdT6ZnllqWyCFr1Tw73jGcQWJl6Eo/L3ePIjPqmwHtgyBPgUg
         Ie/Q==
X-Gm-Message-State: AB4q+uHzx2HdmejyRPov7NFGYg+ioZsIqOTkavW2Kb1v3E4609y/m5Er
	QILuxamice1h2kT8wBPyij5VMcY9IH2WD8qS8cKZXvcnpuVQKdq0VtBS/Y+6lsAO3g==
X-Gm-Gg: AZFdTZeVIAEQAr51wdrlIVaRWk+VkDZlny3CSS9OZ+PUYjpGjtGuh/KXQgvo9gdM2HL
	ysq9fyQcre/H9+o3lA/aM4y1hKSXBIOz0gcW0mYO929C1ykU7T+/v8HN0tdaS69BfUZhKZuCI2h
	z++K5YfDC+l6wbxr06092ocGA/oH06FgqTEhVBUfyjK/uqOLGecQYLFpWGBCgiADfdzBpFCrYVl
	ohLmqwxXwMrv2uSak5ge9aeW5zAcZ8QYcAxkHmbbzuvTBFfptcyFKeqLUDZ+nO4xHHt8pmgfQk6
	gajto6AbGuJ+aFftH9La2hv/QeQn8b14zqqgCWr9klWS1ThpfVHwrcCbJ2fNgjkomAuerHUy6LZ
	/w77SSC7aGHUVy3NMTbXB7VG3ngOUG2tnQMA3Lv3QkGNObmYOAiOvvf2cWaP67kHGRp5vwSWT5f
	HRLZuBlIoHgWmIBIM8xCMJRhbVsIPAriNt9smnymSVcWk+J12Kc0MF5nnAkZrdbVQDYlHAosCr8
	TU/sCzZbmP2w9YHHpl7KLVAwcp6cPrrow1ohcrXqc+/W7bfS38gh1naf2j9Xhp/sObP2TP5WE5T
	r62yuwItnSBxTQnRHJ/evZdAFSyQILTPF55UvLieUOFRPu85r1jlygKXmGzxqeQXOeyf3M4THed
	FljvxZJl6bti+SDhw4Uo4MUNUsFi1UOd93SKyEUy3j/tyylTZ7aFySZkKCsKYr3Wu4aumYLJHoC
	bKpimjQTrwjmBt9MHPUcdyo9kI9AdcLyX3YE+5mc4jvxvu4GX7sgw8j3CIgIRvS2iF73f7gEXRi
	xGTt/OYPmKUL621p1DhymRVJT1Jw2GbA4990/mn3kJURav6Yl13T432d/e1WtJu0TlqpLaHv1nk
	Aa+wvW0dstGZ/NO1I5FdtuddIH7SSzhilg==
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr366203766b.32.1798028831276;
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:26:56 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798028779.git.julius@bairaktaris.de>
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

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0

