Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575457;
	b=E0FXv6Y003Xhh/MxAl8C+vBIO6MlQghaAXgO7094Gq+OKButELJVxqXG/YvgBwOR9rt4
	 59RbUMAWLtYBg0cQ+WH5KuG4G5FmjDH4IROfr0ghHZ6WafbGYsvuBtpsr7rBsAmfanbnf
	 M7fuhZgUZvOPqIfMMR/VbinKYYt3r4oYHZj97QQ2EEILhoUm2FXPjI2kl4zE29mKF42AW
	 U5+kJXnUd+hgTFj+BzMhDIfqZECf0ByGKms0Y3fECKK4lm+ZpIWEbF6o4ATfPC/RSLl6w
	 1oRKJ0xxUmbLOd0wCVAk1ooKM8/UmrAS4RcSNWAOHLKWh+fiQj/0uDr7fF7bmosmgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
	b=vE4eHRJnugAeLo8yzNd4E+O2vz1EGAolG8GFCB0/vqt9Ayo4fjgz/Hz+VLnta91g49AU
	 Czewv2Fau0XJRQBfvf96v5OLzPxzzIEfeiReo7F6QENNPWljsIwBcPO7pDEBxACdIT67S
	 f4bLTvMTm+K9iMlQYRQPy8aLZ2sbdvNSVQn6jtreJjzyXzaCAMkwg5bzIAmo+qay04xT7
	 mNMx5/EceAcCHFQgMNL2qEiali7zNKEp41yEgox85+dSnWCQ4cmpQjpJifAJVZIJEvoUI
	 GiFkdqrM7x0uFm0MebnAgeTqwMLCBoeMRIjspvbPrVScHDPth8FbBPc5W9qs3FNehGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=A1wF7vzi;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27759606A326
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27759606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=A1wF7vzi
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so2489871a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575454; x=1797180254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=A1wF7vziQxigPcOnID86mGuaRulbo8Jzu7I2NWCm0wdhCqJCC8r6sWSbBCuEF282iy
         sc430I18iVn+cC5L7nqL/GhaslafubOUh60qJjctWLgAzkE2/CajwBL0UCSbc6mSsBNt
         GRflbGadwxCL9HWg8sfFYLHi9oWbAQ/sZaBeiAggl6GZzBR0Ka8YNO12c4+8jVEtrEqv
         vGAPPZ+Yilqj4nyHqofrSP01/RbPrnzyE0BpxjNXvFivTjIxmV+nssGo7WkDnNtt0GRp
         tCjpGtVkeOzH9NqDPKX4OgPlo/+MP98iYieNsBf1qmsEmNKFRPVk4fxwhqmdkuK93WTu
         RjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575454; x=1797180254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=cOlx1/vd0XRV3fHwvbeUeEHmKx6385DSux3z/1iEwPhIHvDBd3mRoSDUsDZGhfXDeF
         AnVEFcofkJMnR/cdOBsia4szdVqbmUlE10bsYriXE3WhLvMkL1zY4x/wcR5zDeAZtqEv
         Jr1dyWGUn5/Gaf9aNP8yyrQW26FDmjAVLVJKQxnbN/7mt604s8a3oxCY35AZbZxSunxH
         RJb1lRXxJeFRiPSbTfUCl0Al3bFcQ/ZgbdzYZmeYhFzDWsxr1HkByAF/atrfWrSCPLuQ
         Rnmcp1PbR4NtFoWnweAtIHGGUSlZtIKbyWdl3qyO1BYVls3Z/adHuKrvl3CrrWdomKO5
         4q0w==
X-Gm-Message-State: AB4q+uE8oUP2iGCdRvP+dkmWTzYsdN8V3Ja9HRgK3K3sG+gRk8aKv72t
	JXP7O5U6VLVJsZWHZhom3R7FSVprdwBm6FtBCJtu6kpriQN3vR+nKmTmwBalgttw5w==
X-Gm-Gg: AZFdTZe4eSPx3M5zRntOcvTCqJM3C96pNSM7C+fX10YRjDjczGNELK1jy10q5NNz5o8
	wCfnTfsfbKpx+JgAr5lH2PgGtaxpfsFNGDfFN/sSEQLEQPkacT0Ur2pwKP7yknKxCnAZDALavWy
	WV4AMn5BNivCuNsdQ/kuBhiXtWP70DLUDj/ZqeROcHY7brmXoB5jW4IVjHoM8U8Q6Sr827COyzQ
	LgLcR+jFy/T39nfOngRvWTWBpdE65MKLNlkOwmS32GzenmiPj8aP6Vv1vGMR+bM7qNhsRYEuQWy
	Ylh6BcdlTuo/l8EAlt7OX5xyaiADSh7wrUk1ljNdy5m+zv3sIGol7+17KHiYiM96OLWrf7hIvAJ
	/hrtqVCczcBQtMQSyLveNsnrHFbODbdI38XqKvWmuaGTNT75BUqfx6hTuUjLdR9OCIb7EBpm6dz
	Ns1mKUI0SHvLrfZiBsOPqN2nJBLAQZRLtX9GPchggEmoJxwrvLSJNTYFUnFHVD6BH8F+sqABZGw
	GO/qVCyjSppyvWBZVFmsrKtwN1YZbCcLc70ilsf7ie4Z3mYogwyB/iaYXffge7JLG3xpq9tEmav
	PNzmKaDUpa3wcNj/tSEYj3t3Ra01+DM1LlARZdooeEkhOXodqOFVbiJtNIXlaOh2CAnK8tX00PB
	sMV3V8KvPzm1fNFf2m36fg9T1dWdRrCSmjZ1gTrC6G5EVvdasQm6uO9gDcrz5YoHYJtcYujnRYB
	8wKKP0fQm7GFh6lP10nrk3d8/FrVJFdYCWkDKGzqHa1oK+EVIUr0a9o02ScBLYXtlVFSVMaTILO
	6yfX56R/dK2adVtitiRB9sEU9HmzlLyQGvZHOM4yfUcXC+tQzy75XekluLLWx2nz7LyyBeIXdZr
	Nntk3X2FQH1ZEr1lc2SveX0XSGaLPSl+5V1ZvywdWR8=
X-Received: by 2002:aa7:d7ca:0:b0:6bd:2ed4:d0e6 with SMTP id 4fb4d7f45d1cf-6bd2ed4d290mr132572a12.39.1796575454385;
        Sun, 06 Dec 2026 08:44:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 00/14] wifi: ath11k, ath12k: RX fixes
Date: Sun,  6 Dec 2026 17:43:58 +0100
Message-ID: <20261206164412.2654357-1-julius@bairaktaris.de>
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

RX fixes for ath11k and ath12k. "The hardware" below is an IPQ8074
hw2.0 with firmware WLAN.HK.2.12-01460. All of them were found by an
LLM review (Claude) of the code; 3/14 was then reproduced, and the
result for 1/14 below was measured on the hardware.

1/14, 2/14: the RX checksum is trusted for frames the hardware did not
check (ICMP and ICMPv6, IP fragments, 802.11 fragments). For 1/14, on
the hardware with OpenWrt's ath11k, 50 frames per case: with ath-next's
rule the AP answered 50 of 50 ICMP echo requests and 50 of 50
fragmented UDP datagrams with a wrong checksum; with this series it
answered none and counted 50 checksum errors each.

3/14: with frame_mode=2 (Ethernet decap), a station that turns on
4-address mode on its own side gets data frames with any source address
delivered. An ath10k station sent 200 broadcasts with a forged source,
and all 200 reached the AP's bridge, which learned the forged address
on the Wi-Fi port.

4/14 to 6/14: both drivers keep one receive status for all MSDUs of a
REO reap. A group-addressed MSDU behind a decrypted unicast one skips
mac80211's replay check (4/14, 5/14), and ath12k sends EAPOL and
decrypted group frames after an Ethernet-decapped frame down the 802.3
path (6/14). On the hardware the firmware releases group-addressed
MSDUs through the REO error path, so 4/14 is not reachable there.

7/14 to 14/14 are new in this version, all for ath11k:
- 7/14, 9/14: RX buffers leaked when a reap ends inside an MSDU, and
  when an MSDU's length ends before its last buffer.
- 8/14, 11/14: a pdev id and error codes from the hardware used as
  array indexes without a bound check.
- 10/14: a reinjected fragment buffer is mapped DMA_TO_DEVICE and
  unmapped DMA_FROM_DEVICE.
- 12/14: the peer address read after the lock is dropped, for a debug
  message.
- 13/14: a raw MPDU that comes in several MSDUs is decapped as if it
  were one.
- 14/14: the monitor reap timer is armed without being set up on
  IPQ8074, IPQ6018, QCN9074 and IPQ5018.
8/14, 9/14, 11/14 and 13/14 act on values the firmware or the hardware
supplies; no released firmware is known to deliver the input that
triggers them.

I used Claude (Anthropic) to help write these patches.

Changes in v4:
- 7/14 to 14/14: new (a v3 was not sent).
- 1/14 to 6/14: unchanged; rebased onto ath-next.
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (14):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs
  wifi: ath11k: set up the monitor reap timer on every target

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 335 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 9 files changed, 318 insertions(+), 96 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0

