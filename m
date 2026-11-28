Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909245;
	b=DkuYrGGuojozpPCiAdzONGhHFheubYOJmf7mWb2MsTyR/8lQHK0FFNGD+bwwGHziqYrq
	 J5irgUdRzatMKJ1cLvxeDsqBzGGz/uUyja0kG/QJfBbF6FZry3BiYl4i35vOSWn+3/z7z
	 IzkEtkdG1mYThc5IDPs319rxpqC9Lu9nC5WLrF76bgL+F9n9F2xAxK9BrycltcyWVyGNY
	 r8422Ezbptgw5GbZlqcUOnWTbOr361WsXPKpbdUD6isGSBSllg1Gt0b3nHQdUfElr7gcn
	 kwJ3DYZDGRDyEcSPHdU9Ts9lO8sDZZkuDdECKBKv8dlB5YMVPZNOO5/2jwec8t6Ax7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
	b=TqUOeHOytGcmt1XPaYNrKA/M1k8PansZNrBn3HmTKfjxSqdKVblwG+VFXtjUiwSGHjDP
	 HvGKn3KwrKka+OJXphfcajKlNjVSbtE9UJiksFJaDBQBMSVgbvPvGNPAIsKDkpj6IrdC4
	 RduJ94L1CaJzyDpWr5Jjzid7Akfj0brP6qRHB5qzzJoa7no92orhjRbXj15LS8VkdJT0x
	 XMOl4obUjk1b+MUyrjBBVoXesVNWWWF5ulD0vgjXTiHVMg2UjVQGrSgGZ3ylno4oWYb23
	 ctxi8XFEqMNMXWPNSeYFNjUpGshXPnuK7jUORaWKzFRuX9ab1a1zqRRO9dBBYcshA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pwSjt7wa;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01B360A2600
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01B360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pwSjt7wa
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so14459497a12.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909243; x=1796514043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=pwSjt7wa4qctBEoz3n6hNfKj4C1jiizrUGLqmaM0WyuVdw14K0qvqyil0ORIhCBfO8
         zBEt+7QcjmQnJmHzJMQGR+yID1YICJr6UsujYwruzHRgJF0SgyWUpF+t4X0vINhfkVWq
         Pd4Eips+Y3oFZfptOvzTdU1/fLtwSez3uDtOYbOVbbyVtsUCIu5vHAT+znWQ+qVM+i+l
         rTGeTEfp+prK53M1McPV9wb91GwwjdNBYp7Inl+vs9RD6Xzc1CImxU69H3so6IY6/KqN
         MyHWj8ZlgPeBDIe0yRgoKNSI9UcRfnHiUo7S1Fqwt8W7bRl0Z3VicdedXEZwmxHLwGPc
         jWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909243; x=1796514043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=YN4uO1/PWsuAWojBK9pqh0uG0srB05GZ4NCPMCpi9Ue4eOckeEORVBM8ulhglFXmbr
         lLHhsw6luM/DV5J4T+yvf4vNDGe2p/R0dyLWhGVrh8JsO9pLA97b4ikXG0Kk/Qc0G9nB
         xIleZjgDYQhjL3l4f7dRbWu3BJMX9QLkIIAyHsA43mG7PvjqijUFSjw9MfvmJgbGWPtb
         SlU2ZgBp5QncOEAxZ+45O7jBH7TYQZulS85mfCIkqVdiLyjaplGYjR3De7Ga2XYWWqxG
         3P9Cqwr+ih14mYP3snRF+G+OKJgzsGXiMqvkCh/1a8PMHwD1ZiR3U/ii0jWQ/Im67+28
         mJuQ==
X-Gm-Message-State: APuU4Z8+5TFkyDwK+GxmTH3jAzKTaW8nA9xrB/SPy0gsaPX9Ukca/4VD
	Y0irSrYAe6huYqri5dmJ/LK9sZjLlk+HpIlSHkJnU5Y0akVTPAL+9cDdDQnS/AQ8MQ==
X-Gm-Gg: AZFdTZeXA1DbgnHmHDfOI3BOlgW8fzcbg97etftPoryqXKAF7k8nUwL96gBJP2Tm8Rx
	eQQSLAhiSaaifGZQHqyaqKlNwteYJ4fCzBFELePoUr8nXgKCo23B7M9o7GtX+qML855sZZ0o2+R
	yth9BuBgCSPMx50LydqWF1XNBslOjL8EZ2zmR06nNsnk46sgjCG/ImYHk1c0nEUD/EV4gEit6Vh
	q6Zjs6joKGvYmaS1JK8OyGEaC59H01eYgckAzm4nMzS1lUY27r+zPolYy660xFhrD2FVeB6Bv7U
	qbZY8r9tHR0Yqs/D0l5PtMZ2NkM7/LryYbatRVtcJWDKcl33m8YUPHQX5+1MNx7MJWJ3Nh46gSt
	CVdXVFstOUW+fLmlrj7ngwmc3SDVtfMq0Lp/56BNrKGX2h1Un/QWKQnnYyqlkyLSZ6dHj7HCXZY
	9lbyP+40QBK3N78wXCCBx8sWemXSAC3ORz1tStw5K020fjPGi26qTPzcDpEbMGW3+4X+KeSWBUB
	Py0nwdHFgWnj/JI/ftPRXBmkwrXpWXQJ8GOkIcoStMUCE8XkaPxyb7KPAC8fkADQybUHnkNSyqG
	qucqilrpQtukbuJr3J5ftNrFMztbxad0KkwqTynInDhKD3WnhU/H0IHmEGS1sMjzUzJKCEKdnhP
	kBH0B/mDQuSauBALuChnc8vRzDmpUixRAQLT/piZDxwxDeSKxiJnOFtamqefJlWksOyaRm0xOQ6
	cXzUJCwtKuw680CUGGdcazcEJMZJCK5UllAb7S1TBDoo6JP9GLYj9SRDYWzfN+iF0nu32PBgJKu
	n27ZN3r8koIb87JX75+IxBT3DYh2E/CaZqndbSR+AJJfv0G0K4V+pR+yDKOeN5ybInmVB3EBbLk
	kwKW6nggntb8VQ==
X-Received: by 2002:a17:906:8316:b0:c40:b59:f with SMTP id a640c23a62f3a-c513ab2c7admr1751338866b.47.1795909243405;
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 04/10] wifi: ath11k: report the pending tx MSDU count in soc_dp_stats
Date: Sun, 29 Nov 2026 00:40:33 +0100
Message-ID: <20261128234039.2255455-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

Nothing shows ar->dp.num_tx_pending, the MSDUs the hardware has not
completed. Print it per radio in soc_dp_stats. Divided into the pending
airtime in a station's aql file, it gives the airtime AQL charges per
MSDU.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/debugfs.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..ffe1f466aefb6 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -714,6 +714,16 @@ static ssize_t ath11k_debugfs_dump_soc_dp_stats(struct file *file,
 			 "\nMisc Transmit Failures: %d\n",
 			 atomic_read(&soc_stats->tx_err.misc_fail));
 
+	/* Descriptors the hardware has not completed. */
+	len += scnprintf(buf + len, size - len, "\nPending Tx MSDUs:\n");
+	for (i = 0; i < ab->num_radios; i++) {
+		struct ath11k *ar = ab->pdevs[i].ar;
+
+		if (ar)
+			len += scnprintf(buf + len, size - len, "radio%d: %d\n",
+					 i, atomic_read(&ar->dp.num_tx_pending));
+	}
+
 	len += ath11k_debugfs_dump_soc_ring_bp_stats(ab, buf + len, size - len);
 
 	if (len > size)
-- 
2.53.0

