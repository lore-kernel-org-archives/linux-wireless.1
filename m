Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028826;
	b=vY/NsnjTaLNnw3XgHl/Wo+DvrQiR35yJr9ClNZF1rDpRL+/n3lmMTWy33exnx2+bAfkv
	 wQr+P+gM/jTW11JAvm2fduckS1u01oMc9WCexKyTyBqzzzxxtKB5KNOW2TOejlZWMbJSa
	 7j4UgpMNB/tOMFwkJK52VKdAGUqCt7+muI9XCV5Ka5W8F9SR1uN1aizhbVS+/wtgKAoGR
	 r7qT0vF9wGQb2FNzwYzRpg+jtxQtdEivnrEPAhbk6sSLrSVeTlyYWN2W9vP2Il0hqVRXy
	 uKJmziKMoU1gRmuEHCCMA/7tNswKOVKT5e8mFuy+VEp/devJo6VcEYAa5FOwDoBzjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
	b=3DgmBd5K9JNrlRVn5EFwV6/E2+U+J/Ulp7jRzNk8jX3xGYDOsG/hymTVrmRBXLdLNyEs
	 WX0rjlE1M63SkFJZWPqoCPWjP5eV8bRazjvFyT4JN5yuLDGTEW/20sYyxSinGzYlDx1Sd
	 N+139N4dvS+L/DD2SeXRYYYq/Sn8Pu3Drfq4jWHa1v8ZeBlCcpU4JG4+1brHAH+fpsokJ
	 S4QLfTKLtWkHR1awRlwAnlSUhX4laR1Ims7scaQPrJVmZpOC5c1RXMG3oOhDnWtopGMIx
	 EX0x69raYWFIS+dOc3xuQ/zA5Ack+7FVtI/2P40ttaQFdLb1mlfx8ysiwPibnDE1S9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HVtY6eEX;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A55F606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A55F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HVtY6eEX
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so228720366b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028824; x=1798633624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=HVtY6eEXOb4e4CI/BSs/Cka0gc+RqqnTqwfU17w630cRt3HAX8sy1vQgeq9KzgZi9O
         uxMWBhMZjJofyJwMVN6xhALj6oitBbXhlsoxMPn901QUTcRy/1pD/puAPIQOrIrCHPWz
         syXdRyTWhT2/f8pmnVez+/zY1r8Ht6FzsdvF5rtRxWGJ6kH4DyI0Tm1PWqXJmMKC4JsQ
         075hH3xB+3A0eXORXWXuZnjNjh/ioG4qQZFNChcYDpM4r6A4Le8o61OldwsS63aP/c1f
         WC7c99IuLOUmy6ZpJPHiKKvVc2Lg/5b7IzpXd0pe/h1KuMH7kSH7s92ep3M8cAV21tKh
         EDmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028824; x=1798633624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=xL9+sgZEWNxdAkaLm/0s7+qdYmuzUUtm7O80b8KkZSjEBg0gQAkpX05GxEFp0o4GuE
         FV26YNuGVpgXW0ZD8toPOcGjV1E3Fy/3CZiC15W4Nsq6uyRhVvlEIvnDK0Uepst/1bFV
         FoqqGCuXwW3EJTya0j2rMhm97Xwc87L9kwYocVJUQHzEysUJuzOO8KXx6CMV0G0/xHO2
         fwxhxkx/fAfqSk9I8FhFDLbIo04HUhD/yAl3qnYzY1efzPh/qKjgp1Gk2Flah9qnYlLF
         YAB5S1tIrvVzs41ZU2HJoE2HdPyk8kJ2Jtb7bFhwUWBC+OdguRlzVn5XYDB9LSVNLWq9
         sSDQ==
X-Gm-Message-State: AB4q+uGRTfMpRye2iYIRLevsZ0LUHWXHJipaB5SN0egdFAOmZxeajBew
	r9qr5tzzCLoMAK33xwfU+KvDeJbYawHd8zzZlIvzAWoJKPNpbsfCFgvMlC0BBMEuJQ==
X-Gm-Gg: AZFdTZeSV70Bdhk2AHJVPW8w9MWgKQiWi4khedCugibTyaXxPFQzmEx7DM1bH+CAHtL
	2jH8Etc5mzqOQfZgnSW+bmAke0cLWcRq9bCbloUx1Rq1dBRnPWb7neBEUQu+SXkPVGWhmXCecTA
	nUIena6ExflzC0EWRVYia88QEAnr3xixT8xGlZ6ZPIm9tMPkbbfMCzHI6uZCmVt928CK65vAnx+
	C7D4NIFdaSuNz+8dPIUJj7kKZRrZVyXcM53zBE6k5f6AHoSya7CPyauWsCU0TGEKoxyk0KXlsL7
	9YWa1/FsH1KT4XGMZZ6TP00JhpgL/pA743tsnczBk3t4D6hxGmfztLuL+o/BGGQevgGIGj5Z2B7
	Psc6xPKfEbi1Uf3dU08feorBzhq2QoWQ+ksAbXove6G8RUWTxfq1T2wHoOZnZ+CLyBYRtqNZtpt
	r3m3W28E12nACqp/M5kJHNk+ycA8q4srW2+QrNdZgm0Xwp8MveFVMFq+KwR7FuUA3UbkJ/ETn/D
	NMmfvvCQOrs/WF0+fGVwX0EI0hT/dsvFxJ6FuOPxTlLzvr8yk0lbKAP6yiTpNOo+0dwlGFdIv7D
	CceE5k5ZYwiZf72nLRwCu7ieBaT3vl+y8EtnZEtbBiCNcy1k6nHEMPj97hPN4DERCh5D2vAIAlB
	d6uyGmhVXlSADaezp6nIMq5lLznk12tci6ZuN7PrBUYsYuGuhOCRQ0ofxI1jBmI9r6pSFSXnGtJ
	mYtOaWrwoT0pq0vKU8vA5A4xI/bU9iISFy3Vywx9zUuIxBNRo/OQ/7WliU4nMBc83nLLa88jiu9
	aFc6axQL697Ia9AH5k5bqzztDSSF3yMDvopF76dzl2lPV7VQdHEWXUqiMlkp9lOncd6jKTA5EK1
	iHSnaDpCLtsJb/0cf1DoQ+3os1WxxfHQ2g==
X-Received: by 2002:a17:907:3f8d:b0:c55:f01a:d12 with SMTP id a640c23a62f3a-c59ea829f2bmr384397966b.30.1798028824006;
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:03 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:26:50 +0100
Message-ID: <cover.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Resent without changes. The first cover letter had the Message-ID of
another series, and patchwork split this one into single patches. Please
ignore the first posting.

Fixes for the statistics and packet log messages of the firmware. I found
them in a code review with an LLM (Claude), while adding more statistics.

3/12 and 4/12 fix a use-after-free when the firmware answers a statistics
request after three seconds. 5/12 to 12/12 correct what is shown.

1/12 and 2/12 check the length the firmware gives. They are hardening: I
know of no firmware that sends a wrong one, except that the one of the
IPQ8074 counts four bytes too many for a control frame, which 1/12 allows.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, 26 statistics types give an
answer, and none of them trips the new length checks. A reset of type 37
no longer clears type 5.

The ath12k half of 5/12 is posted by Goran Sustek:
https://lore.kernel.org/r/20261111204823.88785-1-gsustek@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: check the payload length of HTT statistics messages
  wifi: ath12k: count the header in the length check of the HTT stats
  wifi: ath11k: fix use-after-free of the HTT stats request
  wifi: ath12k: fix use-after-free of the HTT stats request
  wifi: ath11k: count the last user of a full MU PPDU
  wifi: ath11k: reset the HTT stats types above 31
  wifi: ath11k: print the sent management frames in the peer stats
  wifi: ath12k: print the probing count of the DL OFDMA scheduler
  wifi: ath11k: trace the whole packet log message
  wifi: ath11k: trace the whole PPDU statistics message
  wifi: ath11k: print vdev and parameter in the right order
  wifi: ath12k: print vdev and parameter in the right order

 drivers/net/wireless/ath/ath11k/debugfs.h     | 10 ---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 82 ++++++++++---------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 19 +++--
 drivers/net/wireless/ath/ath11k/mac.c         |  2 +-
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 79 +++++++++---------
 drivers/net/wireless/ath/ath12k/mac.c         |  2 +-
 8 files changed, 102 insertions(+), 109 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

