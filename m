Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028526;
	b=fTh0ot5bEpkJH2cZj9rvtXDz6RrpzTebUagV/b7FMkwr1FybCvYmeF+KZ3aR26fuEze7
	 5dGaTOPS32Ycm492c1q5TauEFWrQX4q+A3ct9FNNhx1gN3j35F/eGGHxYU6m+q4OrsBip
	 l1qRFYDIbWHANLc16mCt7o4NMmKsJftvbIWAMbWLVDcwSlTCNDt6wKwb0V6KiqI/RnPZh
	 T2h5zanO55FlOZI0J2Y33zPPRGpnVzNYhNb1j2ASV6dHJRRFCdqS2caDof+hUu3O/59oY
	 daHpOhFGZ1dP37NAOBSVv9V7T+Tv3hr1cqTfebQg4895mnBhxH4iURHl6hqmedcUuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
	b=Qmx3HDiydZPztbfLOInXlDa2xwmEWPFFWniNCWamV8RnKGlq6YaFQt2FRVZncqzWmVDU
	 wBDZws61wpm8lPj/FnKqJGm+zmRUScWKBuGseBo6kECKazm1lcqhExvZztoVUCd7mRHV/
	 Qa0x9W/kgv6ITwp1OTo+GutH3/gO05jKNczFju/EUHQNq8HxpJ1JuncL7O10IlWyoKErS
	 dImIBieATcMf7PUoo+cNjgHLur7uqHMwss2ZqXlSOue/dWXGIGRcbgpSVSwYblaPJgVqZ
	 kIKbN+i5g9WoTiALlEq78KMEWJoMsxJ2Tuo3YzMxSggZgECBahonw9CyDY0B4I7IwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yCBkxj22;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E9A60A6F5F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E9A60A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yCBkxj22
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so294341366b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028525; x=1798633325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=yCBkxj22fdJ1CDRILayR8lhF0zngtEUT0u7/w8YFufTGLE7M4rrmG9/3/w6+//NEom
         NsGL16kRqGo/UDOEfWUIqopQ3tB6fl5XO9i97YhjEjR4JIzwJpasbsHFc0/s8MlUSa0c
         Y6JwJOM9FHWF/3sGHanTdkS8pjQAMd0ZoQvkKqmp7lWQ/Xq6+I+yELyGklCRXFvo8FGM
         0fUt9wgQb7Qyuw/5/ipYwdK6o2/OkGHJAYyJRyxGbL1Gj9rMrISPmfcYbG1duZL3hTm1
         0sbj025TmkaKHfiIRWD59P+/9f1pCEiyqjSPCUKskUS1hJGNwUUf+WDhAGOo+INB/xZP
         hfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028525; x=1798633325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=slY5e94Ana3N61AZtQX4spvxDolOkbscgLmTcsn2SvQs0FiIq4pjlwQRctMBU35Zbg
         eA3YHxFebbvd3NOvy+nQ8wGARtujg6ZpL2Q2qtXu/PyM247RFfOdfdLUZoPFeQRKNZKY
         ZAB16ShwsnNXWd66aLGh7YZglDy/O4FSXwOGrfnWnqC0ZzJ+80iFkA8Iixu/PtI+DZEi
         XBZJ+47SyfkloIEO6NIyh2sbCCxFQtaO3kQsrkZonhSqkaFlSpBM3ROzg27ZU7QC7jDo
         EOOMnKnV2hqy6f7Yjiz/vIHoXLNhoSQzRleY6xOS87XIwS+R8dbGPoF3Y4a16LBZuZDH
         XMtg==
X-Gm-Message-State: AB4q+uH6SX1LIQV5wg7bcyiDQ+UJbzdsg1ZgldWdaHhW8+rw1BUsbdcB
	91nQYg3w35IWnsFaPy5ZOcehnNbRfYj2s2oGNuTs6nzazrqSCqGOq2bbmxOvj2P4zw==
X-Gm-Gg: AZFdTZdoJxZ2dQaw7OJK+cLZOsABrKncDzDIULLOQkXV3D69bAna+CgU2Ftif1OSvL3
	0QxTW+KPeVDLHI7bP6NZ0dbCqVdFfZgNipenADleei748zZYY0/7/BVLwiKPe8jkEdGZV/NiBS2
	wQSUYxS4LHV2PmkQgav7RkB57p38qTBIgYqc5TMH+Kl0IA3V+mH0jvqI0jxsNLx47ybeCm0gJRX
	O7XB3JMR3zuhQ6aeMuSDQQzYaH5S3d/essmiNfRkVjdmg8Tc760G75QLh9B3lkuMpW95VPNOiWS
	6wAXbByj9m3MMEiiJFFqFUiZ7WKr4UeC34Tj30Gxot6Y0+2ftJIQMP4HtCOZcwqSKxdy/mgnGIj
	QRFdy0XHXz+ceJ3QkECjBDvTxmjd2uvQkSSQhArUThRq8a7Y+PV/iXUpNY/YB2hWiGD1pPla9OH
	9IhMxqzHiWn7BCmjkl6xUwwIJqGaLOLuFzE5I6mMZqOaEncjf5hFId+4t8c45uNWhAaR3b8KUQh
	+XZRuyD2+pT7iMW9dj4hviF1BWRLT2HIR3+n7DBDTt6q4Nip87dVZDbQDKu4cXS7QouI4UZP5GX
	eSo9RHIjNKc+c7r53FbF2h754je7zKnSg0tM0PqBbERbIgoU3wsEbrpozRvkDwNADayXkDuajpj
	vN5MfLKdMrCtjaUCNUuInlGakXLdiCAPovJU9ffVLzx1HfHNrE9kuzzbfABIu8CcQlLznIXbO5Q
	iN2XGC8cPfU+C5L1An1wtG4X2T6Q0CLlwO2/aQO5FsAGNt1EsLx+YVAqnustidtU9U83a+FNsx0
	Yzk7ITokLl7Et0EGNpep4UB/TqX4+X1LBYjVAH3tPk0LqyTED/9YlvtT+wqYt4k9hKIxTIUK3sf
	djyLLmfZL7QFI6QvwAAgCPBNWW9u+VoKgw==
X-Received: by 2002:a17:907:7b8e:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c59ea805c37mr447088366b.27.1798028524786;
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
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
Subject: [PATCH ath-next 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:21:48 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798009677.git.julius@bairaktaris.de>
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

