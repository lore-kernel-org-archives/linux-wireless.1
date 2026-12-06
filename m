Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575463;
	b=w09aTFJgVB0Boz/hDeXh6WAJqqlYMi1VO8RRUJZXjpezNZRs9kajoTCJZOpt1D/FUNnA
	 NgiOjBt1st3SQePn3/OvE/KNJ5OUkM5SfarwoRkDGtI7HqjafdnqOF+yta4tP5FiwPNpO
	 bEQAxnew+3Z7jwz0IXtxhbDI7eKVKlq6o/dQt9JD6ePR/8NoBHqMx4qWGIuajMCWFddic
	 5eiHSzrJsXWPXGl/9WYCkPawrcoPOOwXLEBqJAcAX0I5iSxWd+TjUaPPbyQBJDhAE/w6U
	 25lep26zAWlDXVPSSA2YNEXIW/RVYV0/GeE+i7WFKyzyAgYUVdsp7Wck6sFAzoSABfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=;
	b=4VzO37o1OVnqt1Ow71s04WQqdR8XYIkaJGnv47enY1w8s1kxr4z01aAWWAat8Ve57xLD
	 59CZ4C1FBxVovVDTaSqS6WTv4QJSWnPbbcjYb7dZe6vrPtSbuo4opKDa+rp0/95EHBJzG
	 UpB/i8zgz4I4GD0dART8NzU28avOchs6xq6u5h/qKYsDyjbaCvu6jVyFmgEZmFpKbV97z
	 36L0itqCbhheBPu4i35WEM7ddGpcfzde4uURGjiInRttiMy3M6y/VAbvcuItfETP+Gg9t
	 KKNojXGlo/pKq0+863mFQzDIIINHlt+WGuROcGZnXPFd3yKG2KWXyDorbff44XHclAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ohSuAKce;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BBE606A689
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BBE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ohSuAKce
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2976158a12.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575461; x=1797180261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=;
        b=ohSuAKceZs5Pp3Tcn1oCh8iQGqCuocLQFm/BgbZq0xlRBgP9AX7hRm9btj1KFOGtaO
         arPPZx5ASbSndPyrnXHOHc++uFRso/krDxgTFgMyxCwSlfvBryqHSLEV8+GKCFbMxSIl
         sbdTNDnCLRPDAbaKMmQpLwo5tF6pDXJrqypj0BvAEvArRQGisVZcYBVeIpQ9Bw62SXcv
         vVWSDcwU2skg3Sg7lPAXRl+mHgd/GJUetsol8foqo73HMviA45cL/bC/YnabRChLCF4J
         qpTaBeeccGwix+8uLDnxSpkFn8hFEU169JekfmiUerkAhUtDyo6iCD226lOiLu1FKAlG
         k0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575461; x=1797180261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=;
        b=RnUVVnRc9DYgnHPuFyypmTn4a+2Fa0z0OGv/7NF893qBnjr9Y7FIuOe4iXlbxwDK8E
         BB924Yq0e7G+ezvcCPvJQsJOMRp+Q4N2uY+znICAF2MIZSuKAFHSlClukIum+ymNLRJ3
         u6m/rdtvXEJU7xEeSsUJl8kCXHqecdfOtzbXlARrRFCftsqLQK6lMozmdcvWlHCj9JIj
         bp/Ry2BbatrGBNppRCSvtPEU05UcnZnizev11Typ15LwBT4+R0RD+0BIsqwtDkYLafIv
         B348E25qzMqHnrKM7iXfGQv9l01Vcy8iS84R2tR8vucUCtdYj9EJ8DymO5krLZKEz5S4
         sKVw==
X-Gm-Message-State: AB4q+uGxey3xxBAtr/1hQEtw35wBaSKx3YhgyOcnGX8LBQfNCH5l9IVP
	q+30KCr9jKLtsNwrZuBExlf7uqwv12zNnzJLiAP7nNjHzo2rM8rftIJJoYD+n591ek382ScFOmO
	FnjDWPpMy
X-Gm-Gg: AZFdTZdrnxmGS3fqYnppuVjhgCrRb/UBMdFtGPiESJ1dPEE5ELUKFNzo5Fm3hOJGTpo
	sw9CTU+S7uM5T7W05UiQw6F8rgmtZ8aTkDgyYvT8QyqhFnS61kbs5emYyU/3WJg9/4mxjD5crxA
	uB3N/Vhvl9ojz5tov1ENqxzQ6Weup/shAx6nwcWvgdRoGvRgYBt2CZzBjBLD2Sd7UZOIlUf9o7D
	d3ozP7jw5HUfUIvuY7LV39nDcuOqW0ZsQBOLREmEF3i+Yei7oWkgEbbcbcFZiVsiVrDAY7jSAHk
	oCPJCZB4MFyolutHj0MXpcZZT1z0K12tmIwWAHvgC3PqpK1DTNnr9nzLq3yqCPLim4ildmZezKl
	+VaXnBYKSSX6pGeA8Si2CbArgNpI1yOb7b0KrobBEKOuOtOSS+FtRYTNgYhVWKkInLSMiA3pka+
	JbhvRRKTz+pGCkzEM+lu86ukCimEZp53paLAI2qAiM5GAlpgPlQNDwEXAtg//Wpa/xXzIPRMF7v
	nde+5wYXAhPt5IcKfkE6G49K7JFO9A21widK829dXp6qzQ5NrX2SLBRmucGbpP9/2d4R432ZIfw
	BWFtbUtqgFOKraaRskq7IJ7BMjq/sxN32mKb/CsCbo4VbytmkD0XSKBP3ue4GnOhFrToBBr1rHp
	StlNzzWXEki39wVmfLVXV8QbM7bSB504JwFUE9oAICANNwoeQsdDUatew4B2fhlmoIOHZwoM+Oa
	7rzBbYmvkws4u1kpTp1iG6pwQYu7UstLPiYGg4sdfRTRQzxvaD+6uTaLrG3KGEZGm9M7egyq5Vf
	M37iQXq2s9aSJYxQESPKq2dhb7SMu+cD5gbiVaryjhJ+dCoE6qHyWH/rVOmvfjTzWzL2nIhZYGT
	H5bkjQf4X/IosUBYUAN8gcYwNEkUTD0VuZTqpnAJ+XA=
X-Received: by 2002:a05:6402:1ecb:b0:6b4:2806:b057 with SMTP id 4fb4d7f45d1cf-6bcc22520d8mr4228898a12.35.1796575461011;
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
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
Subject: [PATCH ath-next v4 04/14] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:02 +0100
Message-ID: <20261206164412.2654357-5-julius@bairaktaris.de>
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

ath11k_dp_rx_process_received_packets() keeps one ieee80211_rx_status
for all MSDUs of a radio that a REO reap returns, and
ath11k_dp_rx_h_mpdu() fills it for each of them. It clears
RX_FLAG_DECRYPTED, RX_FLAG_IV_STRIPPED and RX_FLAG_MMIC_STRIPPED of the
MSDU before, but not the other flags it sets for a decrypted MSDU:
RX_FLAG_MIC_STRIPPED and RX_FLAG_ICV_STRIPPED for a group-addressed
one, RX_FLAG_PN_VALIDATED for a unicast one.

A decrypted group-addressed MSDU that follows a decrypted unicast MSDU
of the same radio in one reap would therefore reach mac80211 with
RX_FLAG_PN_VALIDATED, although the hardware checks the PN of unicast
frames only. ieee80211_crypto_ccmp_decrypt() and
ieee80211_crypto_gcmp_decrypt() then skip the replay check of the
group key.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460 this is not reachable: the
firmware releases group-addressed MSDUs through the REO error path,
with error code DESC_ADDR_ZERO, and ath11k_dp_rx_wbm_err() gives each
of them a receive status of its own, so no reap carries the flags of a
unicast MSDU into a group-addressed one. An ath11k station under
unicast load received 29011 group-addressed MSDUs there, and none of
them entered ath11k_dp_rx_h_mpdu() with RX_FLAG_PN_VALIDATED already
set. If a chip or firmware delivers group-addressed MSDUs through the
REO destination ring, a radio in range that recorded a group-addressed
data frame of the network could send it again, without any key, while
the receiver gets unicast data, and the station or mesh point would
accept the copy.

Clear the three flags with the other per-MPDU flags.

Found by an LLM review (Claude) of the code.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 516856c531a98..9f6872f2c8e1b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2376,7 +2376,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & DP_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

