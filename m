Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028518;
	b=a+6a81Ng0/Xldxh2xn1pWpHsSSb+AfRdJ4nLt6bPkS5CzjGyJeQfSVQpuRnTC/rRNEpp
	 rgyTykNbrj8uGnZdq3TpDmbrXYIYgiozzpxl987HEe4bDuKexu3Tb/RAtV/VNH2ctiBne
	 bCbpkova3fvKURfZFmE7aO2dpfrCrDztwKZOwdImudS2GXxIPWDlKsMpjjgpcCBfp/z5J
	 /qHNCTRz30/yP+POmQjUn8aBPcZnyqqFdaaXV0avrspNLupIldA27f/BDqhYli/VUtS0E
	 MrLtoinuzr4JDlCrv3INHKKqcIH2JZOR7tFuAuQiZK34g/k+pI7SxQHyViJeuxmhufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
	b=cE1/zbCr3/WcQr3lEqgwI/DDNsnCKgOkciZ2RWpUS4s1ufoRkftZaWaB4Hz7GcuHjxvz
	 opjISB5VB813XnKQPajjwvaJJpVjFebzRySZ8Hlgi2YYsf14mI1F6BHq4L4PNyi0o0mII
	 qYzIZLhAKF7KWN4tdoj65R2mt8l44LmgwC40tLu7E47Ou3P98WItKH2db54s3ioi6MbUp
	 cor1ipkjF4GS3gf0kuMOPPHKcEg5YVy4Y5f7eCjYrX4knw8FK/e5QAzm86FcSHy7QfcnW
	 F81L8kwDwMp8Zmfa2XTK5sKxYyJfhw0qITH/3O5R3GtARbaQ3uWpoeB4AI+9RiFqbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lMFXQPHV;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2AF60A3813
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2AF60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lMFXQPHV
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5588e01920so333259566b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028516; x=1798633316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=lMFXQPHVcr6jWjnSpWwI88c0/hglaosyh331iZfS4Gzg93V2j7jYx7DgNak3ha7LWN
         3MoDt0I6R3/hkkYHhNVX9uV5m5SRBCe3f+5c/0CsgFgxhznn4VZs3AUDWoQpPsjbxYB8
         k11X4T14/HQGFrVoS8gprjBeaZ3aFuhsPBcBg+TAKbj5nNXIFYNDfdR6SL4BxverXtDO
         MrFC2FGhOhzOBCRQj/J7dIqReNq6+Vf5JJdvLXPm/EN3Y2x+bUdAS8sbgt/3KbB7ThS3
         luZELQLyD2kcUPjnB0nP0SB5/OoVt0lEaPoAm0WvmI99FS1bTKk/YiyHa6ViI/nXjrvN
         srdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028516; x=1798633316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=cWp65I/wS1mLM5SzUiGt9wcO6UmSdXPXhD9OHDGq59X1zwIE1hU5dG/B3/a4MqM8+U
         FZxN489pzyBdOmNtyvBE/Knu4Lhxr9jo5ii/QvnL/1sd2oxTBM4pFdaiL5ORgWm27zNi
         XAQYvxe9A/SsoCYLb2DyjDhmOAG6swYASWWJk7878DxZ2FBr/xdiJhhStLcTQuWi5e5c
         UhEMerq55TPxMRyE1Jrhoxtb730OzEKdCU58jfsJbZL7RDPsaeWH8PdJgd0i2f+nP0jV
         KHb8hE0cafHx4kaU4BJ2zRDteHMctzsQsfyuPQLA0IkDlojszYC8FxcBOJoApwXCLiKS
         d63w==
X-Gm-Message-State: AB4q+uHLh6z4zbASC7CnDlNEzF7dW//J1HAS73xctiDSq8M6jErz4LF3
	WtnYmy+juVLICs0P8DQHpmcLCK7I/Zv1pvFMcQmw7fXXymmoMX0xH/Cguba+fbyyTw==
X-Gm-Gg: AZFdTZeFh+89rEpM9aNha9QMBszxA1mMyQaqSK8W4+q59TVQ+PmNvfhNqvdwOtXgrKS
	wV7lvTneVh1M4VH4zoLgSX66e1ktIgs3c6P6gqrGH09b7Y+kgKNb9EBl58bsrKf+IrwBjO7+AZy
	xgA1a71S02VPqfAwrw856uIUdmi94rtdpYqZVCENL1nK/JYc6ttTY8C1NxPfv8YXQVLyilFqgAq
	Rz3vstmu6k71DirlIJFRroLjamAwOtdL/wiqGFSeUMs/w9L2rvO+Zd2nSz8L+X4ODWYxd5Y/N9T
	yv1WGLHPoQyHuqjMHE0S09E5ZADgnsX+xGboDtGNoPfS7efLT3EJGS5mAInJpUo3wAfSVrLWi1Q
	/o2y2ExKrsFfxL8eGHQddpbe24gAu8oN12jGr0X3kuNdduvf9kqD6h7BBr0TpZcioq6Z9FRcKFj
	dBUlm6TK/Tp1PnTVAmYi8ARPJSlkE1CN2kIWb2UtQWoRd0+H3WNVIFugT5uZ04FsoNRifdiU745
	dmSrvw+REGKxyQ9IhLS0jjtJYpyxnRbEnCjudEFm7Rr27U7TA6FOMWpoC2J3ei97t0eG7MwZTuS
	+Q8mjKlY5suY+3Ec0cXyuWQc7phFydpCONIz0NOFmo3I4sEOH6i44PlIBpBn324DODcX0A0wpQO
	yJcb12Gd/9I9KjiwdnzI+get0wJtTKWj/4jdBw15h9UV+n05EP5gNwAyulVczVVkcJJ6DzRx1O6
	l5JJiKy571LkFFG1n6K1AovGUfJo6IfUg/bjrmY8u3kc5FSZrZg1xu0EeUc8VND5xLxF69dclby
	eSr8rBaUSTD2h/6AAtoV+kuO4bq7Vdge5jytnEH6Y6zQ7cPnNKpscNN9DonNmy1RY8NaYtHmfxX
	kyZZg8xHw6JJuCFl0Fi2hes+QvwYk9lFpw==
X-Received: by 2002:a17:907:9495:b0:c59:9c9d:56c with SMTP id a640c23a62f3a-c59ea825a4emr401562766b.19.1798028515877;
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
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
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:21:40 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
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
Message-ID: <20261223122140.YiyXtqF6LxuunxquWCbrdwYzSbtXtb8fNwn0MLhvMW0@z>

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

