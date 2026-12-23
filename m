Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028489;
	b=K3wpmWqEsX7mAgKT6khxlcRzi9AMxXyfSBotWh6NKCIgRQ4Jp8zsIYV9dUPvFHG577tX
	 MDoL+hyoZ53yqPzVWL7549PywQErqUHT+7omgK4tXrF3qYU4e+iMSeyTOx1oj7MS7+Ae6
	 IQfNnHEWaww+YVJMPWpA96WM9ZSvwvZa5mrSWqgriswrjqAkuJxgJa58JpYU7tanoGFuS
	 8jurRB3fihessD+9F4bkQAyVQbqFFfMyiKOL1kY+cPtVTXm86TpdKL70JEcYTY/L3nz2H
	 24k07MLpi+wME1zxdAZtu16Hz1ISL0TRMZZ5cWiuFc8XXYZwmoa2jDQtLdMwTgASwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
	b=D3/sank1Y/u9vMcuE1w0ZMQiokNqmED/dLA8Ta1aYtOl/0AWGF/CN8jXqP8u9yPkEiF3
	 q0Zf0ezvohHMhgQODH67Jd5EHjUco6JhSBVm7LeGjZhbKlbQfaDHPhr5/NuR6TYAv8y6B
	 RxhglmBUCsmaFHt5XJFto2A4tRpdzm4wDM4s3iT4zA4FyxoNi9RfXmSkn7CV1hPr2mgSA
	 zYShn6aJSzExbpsapLNyb65sbNZWXp1GaXMtHBthdecIrwq5cOttqqHLUgAquKfHDx/kl
	 BpY4TC0oO7gqteJvH/9Jd2aWc5ImWs4DKt8aG4q0LBwjhCs6tRivc6yWibWGzX8y3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vvdMHtT2;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F992606A6B2
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F992606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vvdMHtT2
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56bf0629c1so348768366b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028488; x=1798633288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=vvdMHtT2vXU+/sIwUctZhPrm7nGFK8IAFFBPumP0C0QIpukodDPf03nKzz5uRLymoV
         efZNQTX9m+X3RAtBo84S/jROghn9TwFrk9PcgryWg0J+aIl+Gpj1cDIE9DsYEaGpt2zm
         ToNpRB7yf0AFv+QnWI9UZpOLH8wwXrUdKEH6htyF663ABR7iDZ1Ir5/81UYTtdrzVYCU
         mNhfyDDugGacAj0JnoeQd+3tQpKqJaKGd9Slg4sjz37kb3G/UhenoKwiIlcmYLG9jyMN
         kvqXHzP2iqCG8qj/FD+NWaFjE4+PrTo8b9xSxHkM1dnxfK1HeqCaCdenEuyxGUkc1ExE
         X12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028488; x=1798633288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=pjuxeay22m1t0Sap8DcZZcyAY3cCnpc8N/oyTLSu1PLfCDUzgaSWspH4R+wE4aWHn5
         fGkZ16Co+RJxSawa5TspC+6LWMuwXun4BdK4CMiLRUp60QxvKYUFNernPVslH8vnHU4k
         E/WlurcZluTSM4TYkJZvPC8OVlHMiPk4bM+e9DM69M3XlOfqh2Q7TDlldEw0SRO7mARa
         CO9Y7xAhFmOgQDPiX/5TuAJcMZsHLor/6fVbGNQTIG10/yyvIn/x48XGUgwcm8D4n6EJ
         8czQSVpUijXp88NCdj8aMRSlgw3c5a9zeJHSSDbkdXn6pybHP4YfWwBV7LxOuqcEu9l/
         zrhA==
X-Gm-Message-State: AB4q+uEXKd84NaiEAnjnj1L1M+jJtytXegFyrsD3T+W33SoLfYAUAjMj
	8dZia5qr4dSXVGhqxuUOT8CNtEE06eB1kIv17O/WUxQpTS/dx1/dZlwbKkw6hsRkEw==
X-Gm-Gg: AZFdTZfQJ8HVdtKhho2TgGEUwVLD3iKcx+q3GZSEWtSPoWaYu7puWzAKIzUfnNTRLiA
	aiK2f61xwwsqKRImr45ufjpu6nwynidwOU3KkblkE6kqtJ0PtLGky3CZBeCCd/UAZ94cAj4BvEg
	eBAM1eLc0yTSmjkDyJ3FfrxIHxvqWeo+kdPELnSm8e5ZX+2ges/eeK54WVKH4JH9JXjQ4CjmjMU
	zr2EwuM5bjtcpLLiGWupmy2bhFTG76THH1Roe8hu54vavAgp2IK4r1KiBYrVgZXkjkMQN8hkpXn
	sMZyJRLflAcr8P8r2nxYZ4hZOTTvzKy6vqDZkN//4/oZIzZESdVX/tZiA3JK7/WaJ8Q1R2aMemC
	n6hhxPNYbhYnNEKl8oHefVDYMgcE+eaEh4n26YyA+Z/jXzFSfSkxqIZULDpgSVOQsdrGfbdUpxk
	D4yeGnl+nZNTLe951SjfZTY6LBCsG3FXtk8KqlBGJkQWIQm03wZnlP54kdx/pjG81jdn9NimoTs
	SHbd82RxGpay+U1P/zH5NaoLBzhFYWLE1s0QaMQDeXCE6dfNp1nwOzqZ2AV6Zdw3YtqwtQZk+SD
	RJ5CerQvzPd3m2tdSjMSe55oYXhuza6tpnnrt8X3n4D7O3hKhVtKe+HMARbzXVUuMKWOulp7+2e
	jX6ZG/QjlbNG2OVMUgEPfzx22hdnHixEwBrTQHeDzIsuAilDKq7HOpgRclCGzHtHqgYZ0HvnApe
	ak99lXkxwrM21PfDrNEgf7BRngxVuQ9ieQVAiD94s6znQtiKSW/nuYpDRUlrtYa/V3uNdeBQzdp
	nBIIHLqTRdWM9HBGC0a+iTQkWYMYdr6EV7yrlXFPZwMBow7GWvr/PZCh+O1Gg6PAD6jUnYg0FU4
	7NDQmCp4//a+NaaIndh54o+3Rc7lCtmsyQ==
X-Received: by 2002:a17:907:d310:b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c59ea5d4c59mr387343266b.2.1798028487747;
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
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
Subject: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
Date: Wed, 23 Dec 2026 13:21:15 +0100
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

1/11 to 8/11 are fixes. The users of the monitor status ring overwrite
each other's filter, and the chips that receive a monitor's frames through
the data ring keep the filter of the monitor after it stops. When an AP
switches its channel, the monitor beside it stays on the old one, and the
radio divides its time between the two (7/11, 8/11).

9/11 and 10/11 let the hardware leave out what the flags of a monitor
interface exclude. 11/11 shows a monitor on an ath11k access point the
frames that the firmware sends by itself, such as beacons.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an AP with a monitor that goes
from channel 36 to 44 sends its beacons every 102 ms after the switch, and
every 204.8 ms without 7/11. A monitor without flags captures 87 frames in
the time in which one with otherbss captures 88, control 111, and both
together 347.

I found the bugs in a code review with an LLM (Claude), except the one of
7/11 and 8/11, which I saw in a capture.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (11):
  wifi: ath11k: do not warn about a vdev without an interface
  wifi: ath11k: tell the firmware the real size of the RX buffers in
    monitor mode
  wifi: ath11k: restore the filter of the data ring after monitor mode
  wifi: ath12k: restore the filter of the data ring after monitor mode
  wifi: ath11k: set the filter of the status ring for all its users
    together
  wifi: ath12k: keep the monitor filter when ext_rx_stats is written
  wifi: ath11k: move the monitor to the new channel on a channel switch
  wifi: ath12k: move the monitor to the new channel on a channel switch
  wifi: ath11k: give a monitor only the frames it asked for
  wifi: ath12k: give a monitor only the frames it asked for
  wifi: ath11k: show a monitor the frames of the firmware

 drivers/net/wireless/ath/ath11k/core.h        |   1 -
 drivers/net/wireless/ath/ath11k/debugfs.c     | 133 +++----------
 drivers/net/wireless/ath/ath11k/debugfs.h     |  18 +-
 drivers/net/wireless/ath/ath11k/dp.h          |  17 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c       |  76 ++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c       | 177 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.h       |   4 +-
 drivers/net/wireless/ath/ath11k/mac.c         |  82 ++++----
 drivers/net/wireless/ath/ath12k/debugfs.c     |   5 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  56 ++++--
 drivers/net/wireless/ath/ath12k/mac.c         |  48 +++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |   7 +
 12 files changed, 378 insertions(+), 246 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

