Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007865;
	b=q8/7X+VJdVWGJzo3PxmdzFnLa7NyG+MXt8TmS1zxmjMV5grbwoAy+MGkz3uEZCllvLGH
	 NjjbMSVUmqV6AV/JaJ0hsNYyjMSJEgxmLPYFEnyg+EdtQ01Ixkzo892piA6OmjRJZNogf
	 AMMWnj61hDy5yYGL3TJ9tfd+7Fitl3ypMbioigErrtGZdheWK4D+XtEIPYVZ+1G/AYz05
	 kEZ4b4z2mV4c9LFR0y+5ktjE3RVn+3Dmf/rs+Ok4GE/b654pwMhwwKbnz7txLjBtMQs5k
	 IgDfQQi4mL/4ewQUjksmoR62+gm0Bt5fBrWz8wy/bAeGSDLl8eM5uEbZlneLXXYAVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
	b=lz1k36NdTnstt5NDUbjp2CceaDdQVXkBGxikz/cnQKPthX0vtZ7nJ/uTnnbaWp0I0W3q
	 +7zQHgMB7erZE9fFGq/x106LGjEx/9zS1pvZPfN5qeM/3K8ypauvpbhTcJx4Cj9cHymXG
	 7/0EhOdDPQ9FBK7HHIUAXWFT//3hwtoLI/08dHQ0cWOC32BcFZJPSW21Y31Q8HI3njDom
	 Vf3lQ1AA6xioJvS99x1FhblBBFhMm8VKhBcRZv36lo6YygAyT8iX4AfEGOqxO6sr0z1Ga
	 BkdY28mdsAitB8qF0rd/2cp7CbgW8xyliLKFMaNzRYmmU8yAPP1+N3Odp9YGVcmAOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mOlK9MeO;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14F3606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mOlK9MeO
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3031404a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007863; x=1798612663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=mOlK9MeO/6B4BF644oGnkxInjqnKJbYwAg6175PMoW5cgFBLzp79ZO27RF4FTxmdJh
         VFPY4obxLLQEM6/eiBdUdRWl374BOg1Dts/NLM3qVuc3hGoBnnJpWKVNsGnQlTF4GtXR
         DW3CyX07anLrgwq1NOKKWCbSBzxGM4/N3qwG9RhI4by50NSar4Zky1pY9CuyTJN7X33l
         ZHy3JmYELoX2b1ybrdajYXNTSHFiQU/4rV+4MGeSmiOOGWdkDArZ6yIaS7nQD+zAHnrl
         csnsr3RO/Nab7R+dOiSptyX0Lna1bIaBQWVUhE+WzM/PufXu3rqUQNucKR0iSalYBETl
         bfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007863; x=1798612663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=adBXE9zL6VtylPR8VyZV4SXZBCJGlsvXSFUC4V+TdRlLi4dBlvbnPzCB0KiHsmGNq0
         sPF4HNEMCMOAo3vU/mTfLSAV3pvH1GcbSf8bzXHvl+SzIN9jK5t++WNDm/CdgNiodhEw
         ltixiZLy1Gp0Qh36DSNXGYxauYlzoGhEiLvE5LNoA3cGoEIoXYXfFyQCbOo8PKlKN2fR
         4lzoTq20+XRdmxl8onnc/SqTaO741yQWfqvbwn94Vi7h7jmAHXleD6JgMfu/D4fsdZWF
         neGlQnfvAdOZN7FglbAJ5B/qgKxOAh49w2HezlWfjICWcv1sOhqu9XBtIJhDqxxT5vO3
         8VzQ==
X-Gm-Message-State: AB4q+uHfLp4WEEdRz4qtS3bXdSWv9ajbBdEmhRrKoYHrElSwKDxNTfgD
	kOYG9ZA5r/1oXFUNpDNx7OFE3hEzgC0Pcb56DIOOQYd+CtvElN4LbhPk8wnA/GOlOypqBbbD2tv
	FFsTuAFvd
X-Gm-Gg: AZFdTZdYPJiC/DsV6pwKCARtF2FIVr7Q7l9fC5Bem0x6OKSjjr0CwriGqhKO2IchcvW
	on+ts2/9+9xwPbcJleiljZx//Y9gUYghmzGsKUxiwOTfrgme8+rqw33PlbIQN4hRi0FmWJgqb62
	RO8SBgSOn8v8Rrh4bifP/ZJB3zIsonYTgFvWzEVymEsEwt3j0JrVSeRCHXhrGlOSQZ3ZlxKp5/G
	vbVw1SzIQyz/bq0gRJWvn/U2V740fMgHOsS96Q8sXR5UIa1XmirywsEXAMooV05Awcs3+Fko/fv
	5C+1//Nk3t1IiXOdxKMU4xRlfYFuhVR2Q2IpKtcW/UJ7ccg7tjs6x0KBpns0qKg8NCAGMidrM04
	kwN7hMr7EQu6w+ewfPTRs/0CPHVaI9gbPPjEpevNg+7ODBS+wrEs2fPjdGUM4tWd17rPj6jEZi7
	NABzFjIR3qoA9+K3HB29K69Fp5IpnRsXDOeR+txaeZSExsTOjTdNkKggq/fVJYxc79B0ZrJdGPc
	CGIr5cI9hnmkqx1yjmBifezIZNCJf9CHBApgYRkS9wM1gor60xO8XM/7QTWxsHvWSbZG0LvIVOa
	/tQFJFdQtywPbya4S7vmM9Ig3cvSY/yIpRivG3Zbw2Hq9kXDroR5oxXWNfWNPOmzG/mIvtWA1uz
	iK2zAJeUuI1zUiNUXn13VLoneKsn6AR7GKt6hN2K2epgTFd0XnoDJzad9LRTDmjvzD5V7u0iNJR
	wW830/lwZ8qnveRgUHNsUxuCZyLgN9oBZQG+dnBIupdrKzSuaxIK6ataEpZZjTabHYkqnibwcpS
	FDLnXvbR4nLdxsexgm7nVuJq69CVnC3S2Qq1KLBJbeUJnFRkQRfVYpvvgUdSOfuJdYsKVRIEDtX
	Uz8lTyNSAaxyG+FA6+rSDu7SdCjSwL5RJQ==
X-Received: by 2002:a05:6402:c193:b0:6d4:f0cb:68fe with SMTP id 4fb4d7f45d1cf-6d4f0dab6ddmr195004a12.15.1798007862974;
        Tue, 22 Dec 2026 22:37:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:41 -0800 (PST)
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
Subject: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
Date: Wed, 23 Dec 2026 07:37:34 +0100
Message-ID: <cover.1798007841.git.julius@bairaktaris.de>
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

These are RX fixes for ath11k and ath12k on top of "wifi: ath11k,
ath12k: RX fixes" v5 [1]. I found 1/5 to 3/5 in a code review with an LLM
(Claude), and the TKIP bug while testing AP_VLAN interfaces.

1/5: ath11k reads the RX descriptor from freed memory when an MSDU
does not fit its first buffer.

2/5: ath12k does not return the link descriptor of a fragment it drops,
the ath12k side of 9/15 in [1].

3/5: an EAPOL frame inside an A-MSDU reaches mac80211 with an 802.11
header the sender wrote.

4/5 and 5/5: with frame_mode=2 a TKIP station connects, but none of its
data frames arrive. With 4/5 they do on IPQ8074: 10 of 10 pings from the
station get through, before none did. The frames to such a station have a
bug of their own in this mode, which "wifi: ath11k: give an Ethernet mode
vdev Ethernet frames" fixes in the AP_VLAN series I send next.

[1] https://lore.kernel.org/r/cover.1797994596.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (5):
  wifi: ath11k: find the RX descriptor again after growing the MSDU
  wifi: ath12k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
  wifi: ath11k: give mac80211 802.11 frames of a station without decap
    offload
  wifi: ath12k: give mac80211 802.11 frames of a station without decap
    offload

 drivers/net/wireless/ath/ath11k/core.h        |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 12 +++++++
 drivers/net/wireless/ath/ath11k/mac.c         | 13 +++++++
 drivers/net/wireless/ath/ath12k/core.h        |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 25 ++++++++++++-
 drivers/net/wireless/ath/ath12k/mac.c         | 12 +++++++
 drivers/net/wireless/ath/ath12k/mac.h         |  3 ++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 35 ++++++++++---------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |  1 +
 9 files changed, 86 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
prerequisite-message-id: <cover.1797994596.git.julius@bairaktaris.de>
-- 
2.53.0

