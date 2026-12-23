Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028495;
	b=m1VMtT73aY7w3jIWLy9lCN79w24MHzsxPmNy5DIKlrXMK2KEuv64FQQgi6Aa2RhgUVXB
	 Bmvbp6VFlLKh7LSRvqK+4ZQPS3IoebreEGD0KDn6Q5N3pfmYZARg9fbB1RPyhMpNhnpF2
	 AiFSc8Pe3k/yG2mJCJH3LChtZ+6eZNR0rpyILQsWGAAadeW2P+nMqAFSjtzBAG+4UnVMA
	 0BRYtsvOIkyqnQydA+zqurXZjhYkZFez15Di++cLMKZwDuV5xIjIdiPD+DfpPZcdmyyL/
	 N+CalVBDqpfZvhG7FGJbZxSl5f3HUcfRkWNB3y7iuRwvZVFOXHB0wir7LtwBjt28HdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
	b=on6tJrJAcUJBOd47Kl5pYCrvGVhr4qXv0GzT1pjwiaIUcb/iX5XyQKpEqbTmaoSYUQcZ
	 wntx7Hd/1D++ErHfPFjXvNw2l3PxXb7E6wUdB2q3lhLdQBCadR7n+BhtBX7LuLzJcWa1n
	 EKQ7/M7qnNi7WJqcW6niJKSQdW95meXgakMPGUqjt0GwsvfeO+9njpDkcH/6DulV0aUcv
	 uu7XKH4M1zlzNcUXdkmkWequXWLOm0fmRuxHECf5DCC47+Nsk+MWpoVDvvI6XSlHq+O7C
	 0yEgffZYXOBpQg8C8ixk7K3fdcQc5t5AG6gHyaKmeRJUxlQEBoxskJyFJa+Td8y059A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=j8zYrPCR;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A2A60A3801
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A2A60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=j8zYrPCR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3446067a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=j8zYrPCRLbe/lsqacfwV1JLktVolPzhSZdVdVDiB0ech7IQ/hI0RUghI1VBNmCep8q
         XwRHPMWm/4k/fUvLQuKQQqqBPkWcK9SUmLds+lR8xKY8pq9KGTH88t2PbmxXKo2NLnZT
         b0YBFgJSWYNcWBeNX10OP73mwrU5n5Gfx5VTer99Ij49hunh9lfy2jwrxrnWWVuMK+4m
         /B2YWBUw9cJoTbyvOa2kGbeW+dsF+Rz5b5jspqu0RsowPRp+P/4lQ7dhfc2+zt/VcAbM
         iZsY/qjYvJ22H7SdcMPxYtaC0F3IEnoFGlcCTQjvYi37PMCO9hI0UHWrwv/HH1j4XJzu
         aX9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=f5tR5II+jnj7xfZiMHxPpN/gWF288HqBWp9w/mU75WTb5SnjKLDwiAQy3oNqADdUpb
         tz4RIQjDKHcGCe6IQkOpnQJFOixh2oObJ/ieiVa0sAT+F1p8RReS1rAdM/TeP8yhbV8J
         ITxNvMc8jj1msK2UQkMDW8Pc69UjW8zHT4rSiV+GQFhBCoM1lqx9NAx/dZTfPAS2qw/6
         sHXM9q3C9IXX3qiB1XL1xdXnsxuOxhxk2Y0UG9sLvQ4p+5uqL0syn9Pjf7cE6adWt03e
         eO7gRkWUxe2Dx8E1rM4k+gQF/WZ5y+he1HF9Q9IAOt9HSM1ZByiXvSgt8CzLo5CmnzQJ
         sw5A==
X-Gm-Message-State: AB4q+uHbklAhocPTg8dZiPzEY5GXyZpyq9kv2Kez/+wFz7DqAoH974+v
	lFORCbULteS+QmdUFmDf7Rd59oe7Q3GkDjBv5n4dto9jjmEX5AbMz8fSsSEWwRCc/Q==
X-Gm-Gg: AZFdTZfBuXfIc8EEFJXVoZRiiZmVMx6xeW6e0lCoJdrX7UEXP+ja6vAIoWKeMZ3ap8S
	WWnH0dw8u2Y17HJrKw96RmVAPlBA3ASPawvvyZWVBAr5fAOpAa1WZ5NHaBXdltX17Bz2GxPWMs8
	V1HQ6TYKrW87vLoHhjcIQQFgDoB3KKBCppw5OKuQ+WtV7knzGXDodB3EVchwwuTR0iHg+NgKXlJ
	3R0wOk2LQcRNdVpxKS9hPO3zTyVhYSTTJgWzocC/NFdGS2qGQkfVslvkkRR2KbF+0YiS4Qes4fC
	+eGKuJ0H6gqgVH33NQqWjCDiUzaxDQ1DEMXMFOdB5LxR141mhyQBzUANg4mW4Ml5/CCQLYjXgK2
	gQjCmdQC7pSgJ1QH9lDHIT7V71eFmReKFp6b/mUGpVSySViU0MDAxUkNCV9ZXWtwBt6HQgaF0ai
	A9V8ZYKrOBzfsEo+skfV2sO9XKJ4RLrCEQtzumImnjO5c7oui/xZMduA5Bos3Bx5bxd3BxkEOge
	RdnZaBOHsp6zlS6/YN62/JEzkBQrpOPCXpE0rVj/I76M+XU6SnfG7fpz8xccmYFPNZ7FdOokZeD
	tbzMkxvRqQfM2CzcBk8w1Md9NK91yqTm2+/a8By/Pb340Jw/DJ/300SWVoDpG6dINp8HYIKgBVs
	w00r+tXXkeLvTlVhMNeDPWKhHtGKpD0HjNC4nxzOpJwTUT2CS/3h0hTF46jG0rUvvhfzGaJmA8Y
	iV2QHkd9UpBBK7EhofMEk9zLuRw1Z4Kjr2ckyexYBPrMO+fgkCPvzJf5keIPOjUfePW3zuxbeT2
	9emioqCHMCYkGYRietnu3gOWD/q2o73Xlc37G+8YQdfcwErFZEVYhd+pqWshtsjSEyU4K9In1j1
	6KQKrKT7MZaSQfjSFIIKbycX++zIOmbhcQ==
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr480410266b.10.1798028493480;
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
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
Subject: [PATCH ath-next 06/11] wifi: ath12k: keep the monitor filter when ext_rx_stats is written
Date: Wed, 23 Dec 2026 13:21:21 +0100
Message-ID: <76413be433ac2329494a1212c17ecd9c09c97002.1798009677.git.julius@bairaktaris.de>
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

The extended RX statistics and a monitor interface share the monitor
destination ring. Writing ext_rx_stats replaces the filter of the ring,
also while a monitor runs. The monitor then gets neither the frames of
other networks nor the TLVs with the data.

Only note the filter in this case. The one of the monitor includes all
TLVs of the statistics, and ath12k_mac_monitor_stop() sets the noted one.

Fixes: 2c4c3aff7362 ("wifi: ath12k: add monitor interface support on QCN9274")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a8..10b5382d7113b 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -862,6 +862,10 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 
 	ar->debug.rx_filter = tlv_filter.rx_filter;
 
+	/* A monitor asks for these TLVs too, and its stop sets rx_filter */
+	if (ar->monitor_started)
+		goto out;
+
 	for (i = 0; i < ar->ab->hw_params->num_rxdma_per_pdev; i++) {
 		ring_id = ar->dp.rxdma_mon_dst_ring[i].ring_id;
 		ret = ath12k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id + i,
@@ -874,6 +878,7 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 		}
 	}
 
+out:
 	ar->debug.extd_rx_stats = !!enable;
 	ret = count;
 exit:
-- 
2.53.0

