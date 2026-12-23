Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007867;
	b=HP0nvZS0jNiTWlaeExytmCLD+wGPyNAJ69AP8rTIU4SXdRffrZL6NjmNWIEe/I9W4Wib
	 O1++JzrF35+2fEk+t/uwYAhB1NqkejMYHklcTvF0SNGm6035cZKvg7JpR1U0fL4jzvnh4
	 p0JKQ6v/vm8EcK0EB6ruJCAzOBnxBLOrNCvgSKsGBuPVYMbgn5+Ots/Nu9Vh82qatAMQ9
	 ARlOEm2cPm/wPV1J2TPbLnRHbUfd+VmgGvavAW5g6Egxmn+pxVQu98k1bpRI22Y3XuVJT
	 WzufpURwO0TdnyX2v/8xDuQULJtRrH+vSMuiollaGrdCn4viUeynk9+l9w/fzLZQB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
	b=SKZ4JDoWPfEgiuZOqgnoCk2nTRvP5U09gD+rXLpb6nU1FeT/b+Du4+sEFtzLdzlm8RxM
	 tXnG0n4qEakUMhv8YScJ7vbiAIzXmHzY0hlrf/DYMJbc+kBrkL2OaVRKV6+64h1caSrdF
	 NKt6Iszjy3mKIaKGz77c9e1KSkd+tUmZwndKMfxxnFA+sO0YBVWM6xaAsRmOBLYZzS2ih
	 FkRQEULJKTXZG5yRi8nLqVZN1xokGrGRx9g+gi120AEw/Q34y9Sj3tu9rqK8OG7H2boVQ
	 nHwqUEbCHAM9Njx6YgxZYhXENm/QahruhCoMc3M0Nt+4XHyGA3kGe5MGUmDASniwUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnJ5Tj8l;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71E6606A689
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71E6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnJ5Tj8l
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so1100337a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007865; x=1798612665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=DnJ5Tj8lsNY95sIZEGYZc/sDp1H9N764JlbidUFMQwikLk7JVY9QuAeHxTwCo+ns5i
         LE4l7FeW6smucH0JUOpRxMD5vVWhbGPtE5M70uCgpUngmuuyHBnWtMhirJ40hE3VnFNO
         pEf3tr99dj/1ttYdoQKmAEqcmPhr7knQNiNHfGhqnt7ehANZtBQateWy37KnjyZlkguA
         7DoC7aBLovu5KyG+pyYhkrtWwIjCuZt4+RhznnzP907+DZGsMHr+aty+8rBlqrtU1LIO
         DwyDBj9/9MpYT8Xiq5scKIVB55N5saiu8532C9H8n2mK/Z7tYYVdeUFeCPY80IcsY0Ly
         RYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007865; x=1798612665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=bC0nIlGv2Y1M3fl3vrD1/PayzHUbt9FDCyFrm6/vMInBnd5osR8ubqbNzSdsmn4tyk
         vm7LvKcDnuqSvHgTcqiAhTXG6peg8DdQ5TkNBg/WSLGKVmoBJmjeAFvfecehzL9MgjyC
         by8+7DjLWChP33ZTyjZUEmaKcyGcPFKEZMSPI8f98DZ+z54zasIDvE2CxxMeLzJZIfMI
         nG/n1ow7MjQTgbk8m2lYNLySV7JktI95oEZk/3JN9lJ9Rn83+b+c0oGZan3XPqavcLyE
         A/KXxl69rbxOPJk5Ltmu2iRYMptGI2Ppy/KFmCsNulljX/j6Jgn2GQtxNSu2r7fjtr4v
         0wEg==
X-Gm-Message-State: AB4q+uE4Pp9Ae1t+WLG8dNTfbMhSXuyh23pDgfS08vT1Dqz2yJRFNKcs
	5O05JCxeWRd3jcArtO6pcXqzHLH7XJUwoCc2PYjXDOCciIwGlYGY+l8L18vnpkLDrA==
X-Gm-Gg: AZFdTZdhqvS70vzzZGgg7QdG7AqVJrtiwTNvbY0QpQLZ8i3gJV/BH1BQzuLfvS14G5z
	2O6qayR/sDxRei8ly5uMjdI+3ffj+BrDjS3C6Ikk5zxpsiTSuYmAxTq7jlvgBheVMZ/c4KbJCd5
	L8NZWG/dU8URkr9ZOyTz9C+svfplS0NGO/+kg9pm8SAJcEf7O7NIT7K+cgVKGAjcPpnOihoC4zB
	02EwpqsqwxnVTTUugiDKLWctpUdkNvPS7MU6cj4/aILKtHgCoqbywr+gVFBcKp4CcGqYwwfQCxM
	y9+kBrYAYYto9lY+BSemVdDiqwnXJUYqM5EHgmw5JY3l0Ex0dYQMhcmSCSnMwzGbG8nJxxwf4Z+
	w3jXpPLVpMNZmGaeCcoWcUhLeYADMNjlwX21F7wo04j+sbyASD4c+xoAocxTxM14oic6mc/eteK
	7gruxu5k9fU2MyRjXH70mzna0N1GeItctWREk5xAXYeoMGkP0XcwgqjWHAsALS9FWIx4D4Dc0/4
	QY3Qdj0glSTDBru/DzZn2opfznD3zZZuT7MOYo58rIvzSv+wYXmXbPyC20mB/1Uls6kgDJiqKvC
	WGhu/nQk0zljXoqhk4hsJgs8uGpFmvc6G+87dL3l3Z5mMXrJ4/bCBynrXvULbC/d/I9rd2p6uPW
	VTEa88D2PIXDX9BCLoilgwZNy0gb/GfC1mN1ltJyEJ61c27GNghMMg7zxQd567S+pamfQqozvtA
	M6iqJDxUa5UGextWdy45MKfFb8/BfO6LfU0RJPGIopqsavGS6TORRxr5kRAdDBZyHaY7DkE3ueF
	JoIY06xGGpuZ0aRlJJp3qxn4a+yGG5+GTV9a1rrn5B93HHyoBD1NkwgfCQnD3w5vvMpipdrylMt
	z/h7kTlZ7eqIkoC8wl6WWEGPkeSAIGoC1Q==
X-Received: by 2002:a05:6402:1f0b:b0:6d0:af82:896e with SMTP id 4fb4d7f45d1cf-6d268370da5mr3460462a12.21.1798007865292;
        Tue, 22 Dec 2026 22:37:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 1/5] wifi: ath11k: find the RX descriptor again after growing the MSDU
Date: Wed, 23 Dec 2026 07:37:35 +0100
Message-ID: <58f58cb2392e0c792bfebe622ac0e085afa5f0e5.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

When an MSDU spans several RX buffers and does not fit the tailroom of
the first one, ath11k_dp_rx_msdu_coalesce() calls pskb_expand_head(),
which moves the data and frees the old head. The RX descriptor sits in
the headroom of that buffer, but ath11k_dp_rx_process_msdu() and
rxcb->rx_desc keep pointing into the old head, and the rest of the RX
path reads the decap type, the rate, the encryption and the attention
bits from freed memory.

Point both at the copy in the new head.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9bb86a1a368b4..6008629ffe6a7 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1824,6 +1824,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
+	rxcb->rx_desc = (struct hal_rx_desc *)(first->data - buf_first_hdr_len);
 
 	rem_len = msdu_len - buf_first_len;
 	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
@@ -2742,6 +2743,7 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 				    "failed to coalesce msdu rx buffer%d\n", ret);
 			goto free_out;
 		}
+		rx_desc = rxcb->rx_desc;
 	}
 
 	if (unlikely(!ath11k_dp_rx_check_nwifi_hdr_len_valid(ab, rx_desc, msdu))) {
-- 
2.53.0

