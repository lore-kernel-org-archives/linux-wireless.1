Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028838;
	b=mC1V8QGl5C4tfO7Nkjcw09VNpmB3Dd+bhDSNLQUXs4/lDGqjWxFEGc5KSdpG/8Z1CRDc
	 AYwmPyeuN+xGql/VmtmpQgGd31/qGX0QUKGkNv7NT861WpfDNfQLAKXRz7Kx9pNhyVBWu
	 q5S00OwrGAFNtasIiO7vhMOhelnisaE2lIpyN2WbOM0LrJQuM6ZS+cl7hm677eQH10m6j
	 ssxFB5qqdCimJJ4gfCbfoBhDPtH3szgnVRNVI9KbdHMnsD5JOrN//7IyA7fWheAN+A6mE
	 S6hAKvJ8ppdmNPpfwnvJm0G5rt/da3CjjKUel0kfwFf5CD0g7wUnFbwKd3+YCoqV99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
	b=z5lF2vzPbAK2io7xWPlZFS8ljwPkKHxQ7Qydg/vIwrmsFZQ7Ar7J3XRyrSaZUzfr8R2i
	 ceNupQRfjGZOpUNqlfXsjrX8Kj1wokZu9q8CaY2hyr9clVTs3zMOwsEgAdvxx0pSRkBz2
	 VtMO+rW0q3F0T3piBcRwSUUEsZhCwZ1cZbQFV4rQ73ZpwfrLzGiIyEeogThNuqVGTQyum
	 1BVuktAf+ZeZjjGURSVEGChCr4KQMYHkxyh6LMolvU6vhAPR2u/cno26FKiyuQHzJnMHI
	 nVVmTd0sSlqdFxgd6kjCO4TWUks69bveU0LtDMbwshlS3Dj7xI8gQMjV16AVZaKNb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nYrzkjTq;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98D360A3802
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98D360A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nYrzkjTq
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5588e01920so333983566b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028836; x=1798633636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=nYrzkjTqN8dTxu4ky8re/FULLS7Uw2u+B5TLHDe7NCrOnGQG+J4xrEcCdN5954ITyv
         ej+1d7Y72wzYbgAAfPUj/Ucrf3H/injX9Luwb052bOI+OwMjWef0BywGhVvHGR2LW/J+
         xW/vdpQkgzvCzp/wmy0h+yHHnfvjkK3jGIbCergpIfeZmivFs7eNJXY4FN6T22DhEjvy
         JBiHKFnoxA/mcijX+BSIt+oUR2O+g9/4FgS9mAAJub1I7uvL73XT4ZG/S+Ick/IBU/si
         kfV8Sem4N1d2sZsW9kDmydWjthq1Z9exv161TdYun3T0cseD0v34eI5kCk11dwL2tFPF
         Ld2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028836; x=1798633636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=vfn2N64JEW8rJTxvjwMX9Ex+GPvTT3yUkk5vZSSHBjnfsRyu2Xn/GOK81P/6noMBSf
         DPtMJQlKNhBBo+TwOh2ae3rX9Ve9kCojvqShbL01/ftsgHDuKUawGLtXd91vlcQRYy0d
         wNyg9hOe9CwE0OzKw9u3z+vvrYEQkOYSDNIxjQ69q3isHUn2Yk/oQ7xEr2w5ncROcgM+
         m84U9VISXUeoZgHv9O5tO7xQ6qK/Wfspt4lzXFub1JKGJzCI7v2lNRrX9s9wWm0Rjk8t
         DQUMqiNsWO5G9T3A2WuQsz4KbG75v/Z7aGx2K7VOf79EfG4qWNCjoB1SbyBp3wJ/lrex
         RwOA==
X-Gm-Message-State: AB4q+uHWNQU+2gnSdLfAw1bXUKrS8ER3nV0xQh9+EDQmPXgKOCfl52nl
	zHyiaMLVaGr3Z7BcDPgfHgOoqjRaoZahhRgHl2C/sFQmjNxqKCY8eXk1RnjeHqHjDw==
X-Gm-Gg: AZFdTZcuEqhSBvK6b7i8E8ZPQ/rRpP/ajULGITR3IVjConkFH944/vJsUKNJ4bV4GeS
	PRlXcv8lkHe3z5iZ4/28tQjPyCM40bET49zEVcOZlGsBpg2/U74pKkm/fgmuyEnLY+2pyFgKaRo
	9O7H1+p8pBi2n9EpCe0k3ftc+yusyjcZ02E0OPAKCgwauBALfvpuzrgd5+vFDytYw0GHXZj3CGN
	fOAq/UOrNTHc5fHt5Ht6JCN70tiuaVrJhgHABKDGnPMPUhfMlqUmer4EnDT5FNFfi5zDIFYTTa5
	d50bRQtVz8xK8sg5PHkExa+SXTPx4FJv059fYGJ8sagAufGBXlK+KEMMHkUiUjpSJBJAAHukeGS
	fbi6zhdJEFFHvBQO+1AoInTfV6Nlv/ukt1nu05NnAbD/36RVRSjfSHt2tazc4t/yJ2PFIuNpNiM
	IvW0Ledjzyiufk2Bz3sIBOaktwMNjEGtvIvmhYkOBhclRp5Ds2453Wix5++yo10clgWDzMxyvxq
	oWSl7dVHgGdjTrdx9PQaszlQyL3qxZ4at5cieBJDCNg4W6wRDhfpjh0GG5AzALtx1o0+IdsxfgD
	1UObdZDE8GuYU7P8N/Rmcj9tvqYQ+wKx1SNgpI9OGFhKpeT02xr4vObwLv5tK0dA3y1jNG/2FHC
	2ArKf17GbSOYRMApYJKBc/uM4UNNpQYTurmhPozt33x43RU3aj6gZyrIbRGFB0kLAaYgp9ozLKt
	V5ygvI+LnAVZmeis3r099r2XlhGT1oJ9j5A46WH/3P8nugZ8vQ84PTPIJu9yqek/PgX5gkaVnzv
	Ev6Xn3p1i8APHDaWFURPbSsDCqLvzJbbqHBwIE1OPDRLgXdcJqXBT4gbk54Ogl8nAZcSppCYIcA
	4/vGEa4jDozLYqdEuEMvQxrwL4BsCyUgIA==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr426539766b.12.1798028836174;
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:27:00 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798028779.git.julius@bairaktaris.de>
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

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0

