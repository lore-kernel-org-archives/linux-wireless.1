Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=BZNHf+C/tk8xn5ydN7Hwpxj5pB2YzSXgbLwlnQS1SSptJQUrYP684atM/uCKubQ6LB77
	 Y4dYppyYAr5jiyfU2sEqJoZ+LPBbrOrOF9vB6IathdglvyRFeM/x8WkSlqJ8BlHEz6sGb
	 xY/zhrNLTmMuwn9HuGBUwUE8zr0S9W4rChgYQt2SocsWYj6i59WL7U7jwRYret38V03js
	 onpAcY3aMEIw6wiOWNFvjtt5plfZ9juP7cbpM0aRQ/PWdPqVW0MEd7Vm+e9ZZI5yI7jgA
	 LDQriUWSrKu1rYilvT0TGpGbMDU4g1VaiPhFl31W2IswRB9lXDRnsPnjtxWkfh2qolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=;
	b=EHfTak/+/C7w+XiuzjoVakaSci8KOAUDfxAua049s++FzvlNFEje8aiKc/vo6TZELetE
	 gIiT1Q+RiuVMQ62zZyZZI+tC6oacVzCIkx6lM9w8JvTB1Kp6c4wITG4leNUVhHgneI5SL
	 Q6rsyHrsi6paAR2JgaHqRez8Lo0NGnFHzlBnywU+1Wgmp8uqKsrxSNIJJJ0KRl04Sj518
	 5IxuJPHgkMJss2ewSpxA5grvysizbu4/EvtikXqiywO6qSEfkD1dKzT7sJkfE3mkhbpoT
	 3HzH9fq8GhelD6X5Y28QkGTY/7UJVaMSIW2dT/mFY8ysBznDpEyY3oAfJigXbgkFX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=svkfNEv8;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C42960A2607
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C42960A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=svkfNEv8
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so3100056a12.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575463; x=1797180263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=;
        b=svkfNEv8mG7ei20xhJT3flVDZ5dKmCLw1M4OaLel2FuPndOUlAnzaJ6Aqigqyo+SyC
         jFqIXTsm6ljV0hRVKVjhS2ZMGTF0Dl9fjs+D3GO2Bp/f9pgEsrFq1ee+HNoR25/tor02
         keVD4QzLGZiuIwZpwCdUvfFZ13y+hQG9moVTWC90MQ+7frw4KVXfxifdDlP399KA0waJ
         nEf9IATE1AgC7QdC2uogdwiVilD4MI5g6jqIuZu9Fg43hupkHFYfT9qFBlPh/MzLooO7
         z9fxbxXsff+br2LkplyjNVA1H8oNvByxotc2An8+sCcpxkxqDgBTNanKN4VEzGZ0t7x/
         NecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575463; x=1797180263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=;
        b=NsODC1F5x5mvOQfWC0hBQ9IXNX0cufZdi4zFqyXz4AqC/xyFBmE0hbjWGc8Aby5laU
         jg8v2DarhKhzY5vc9KAXFNDjvUTNxEXiGKyoav9PYbZPP7xkYUs3NybrIeMiqvwUbceE
         9kiDbJAfP8PubR5GxFoVKlZwWdA9DiL4BJQMO8em/yiNVoOfSJGIHLA3z7MQDCpEeo/k
         kWwL3FUG78S+MbjHD7nwtl16VSEWIRz4tWfgUV3mxvcL6MPIuO6L9UQHgh5XOAprohvK
         3bvZtoa0PsPq8xAdOkukz2pvlOKk23qBIT/GYjDqWP+WQACxvP0ZLwUdBA9UYF3q3vpI
         YjgA==
X-Gm-Message-State: AB4q+uEsDtnWilUjoKJ/fx7mDLwSUpfi12hHanW6yXTtdnf+vDtoP+Fq
	wf3edjvyf3D2XtZyp2t4QC8VdTZt/VBnZMLui1kNzrABzjNFJcwV05hSxem3sTcYrA==
X-Gm-Gg: AZFdTZccrCYHWX4EcyXNgIBhu2p4kFCq4N9luKhZlYPrbnR8a075HXEFdByDF3NSAqn
	RDXe0Eq/WmcWJjmMxvlIws3GWNlxHDJOuBml9aqytFej0Jq1o1SoMrGsEZBDnEZJ8FiqEpeJTdQ
	QK57UgaGPAHwXkxrgZuMUC5WzU+WjVc5U2CpvSeAhVthgm6xhnJLIXhcEjGgpRl6eks7SRL9onA
	Vjj5nkX1ca0wgrMWgM54f2VE47QCRrWcK4XbrK/qQyUtoG5PyfRt3zw6yP/Bvob+NR373tpXCnJ
	0LGcDiU0hWwwI9HGHj+a4KYt3xo+HqizeEtixeXHPzGChTUHJZCThSMjaAeLfHlctkXu+lcMX2Y
	pJygrJ9iIsFA70DbfVahm935aJhUVat4BQOkS6sx9a/TeNLq1F3JOO3pXmI3gv4JXLohEGv50Z9
	gAcYqMEzGSkqlymFeF6aUXA0HHA8gWBpMRB5qwMjRifBkEa1eEDiKFeoWUxUNy0wXiEtL0tflja
	Pxt1WQh9iOwo2vs3WDlj4wcW0BvzUuVlzhqbWZnGx1gxYW4tNc2+p3V6TZ8FFBA5OtEzE1Q6SJk
	v42su8hc9UrGP8i/VnJO0S+4FWirsrHLy44RHm4/QFRzOD3S7ujAzAoR8hPMbLVU1E71vIRAX+5
	Z/lbOpQO59I2cuvQCbbCwSJ6Q7TZiVVinOR+/NisWmu9X4t3qLjUchUyoNuhW09h3vr3hKZ5ExE
	QuBxDGIOIqzGNMzEAYhPtm7fK2pHzAZTw0G1PbFtzQ4FGPjZjeBifBpIJZHa4yipJ3KDdjcjwjh
	m64VWTVlm6xa6l+rRwqCPy75DEPq8bJZ+Jhm4CV9YBvisF/wfLywYAmnb33ZzU2YMCmhwyG6+OL
	R8r/mi9/0j7iPuk27U//x2rNGzYprcmf7PTJbIjY9Pxww+RX8WuajAeDzlu0UO0H
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id 4fb4d7f45d1cf-6bcc213d29cmr4173199a12.45.1796575462813;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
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
Subject: [PATCH ath-next v4 06/14] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:04 +0100
Message-ID: <20261206164412.2654357-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

Since commit c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023
type in Rx path"), ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the
receive status that ath12k_wifi7_dp_rx_process_received_packets()
keeps for all MSDUs of a REO reap. Before, ath12k_dp_rx_deliver_msdu()
set it in the copy it hands to mac80211. Nothing clears it, so every
MSDU after the first one delivered as 802.3 reaches mac80211 with
RX_FLAG_8023, including those that carry an 802.11 header:
ath12k_dp_rx_h_undecap() rebuilds one for EAPOL frames, for decrypted
group-addressed frames and for frames from a 3-address peer with both
DS bits set, and native Wi-Fi decap delivers one.

mac80211 hands such a frame to __ieee80211_rx_handle_8023(), which
drops it when the station has no fast-RX state, as before its 4-way
handshake completes, and otherwise handles it as an Ethernet frame
whose addresses and EtherType are bytes of the 802.11 header. An EAPOL
frame that follows a data frame of any station in the same reap is lost
this way, and so is a decrypted group-addressed frame.

Clear RX_FLAG_8023 with the other per-MPDU flags in
ath12k_wifi7_dp_rx_h_mpdu(), before ath12k_dp_rx_h_undecap() sets it.

Found by an LLM review (Claude) of the code.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index e373534457496..b74ffcd94a876 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -417,7 +417,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

