Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594778;
	b=f+9B/OBPR19AmP7IDzSAbsz2yBg1HGr8SrjBlAlqkyn+BVyLyd2PcmyDfRsKzpHXQKx3
	 jDiTJEqfQmcBOC2/iNkC0NYpgh+3uadL18mmbWgERniZHXlLBhpyf65pq7H7wa+DxWxwI
	 Gh4gWRwQJkj8igP7GG+Jxzas3WTJsJGuTJ5oxydaIIy1ff2bKZiMX2TvsbDPF0Cuvq9hn
	 srW+R5JPNdjYgOHspT2FON1SgxCeXPjYsoVOtJfs923mGFe13pnjV3hzl+axn75HtS2I5
	 vtUU1noHl9XIvJ/fj3l0zbxLkVRvUZ7hYaXNfpnZ27PkZ5YV0gvPl9oqTse1RctR7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
	b=afkcJofXZ8ApjBn6l/UZPu+x8XXfir2q5TWLUIhdM0XrNgbxA5VR/j4eYNYPWiZ41kBw
	 YYxkzHxg52Yh9Qi2UWoGQciVmWzr5HOgfusxXv4+C5tBNdktPd5RLXpk49BW94d/vcrl1
	 fnjdDpm/I9eYnZnqpfdPz2iVaguMAYLwjH8ryVOG2E+Lka32fF5OzYap6cU3lgGD39JjN
	 nhd7501gXbnJE6eLSBDAhwty74kKCMNSKoTUx7Cyij7uuFRaGK6tzIiIR9FnCpOXC+xp0
	 FS/yPTA+t97T1kkQTdKYh1Ejo+9KRhE5irAwaOURV47F8L5ICiT5seSqsPLwboWSmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLdUBRL5;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9BA606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLdUBRL5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598e30a5a8so2418266b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594776; x=1798199576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=QLdUBRL5NFuokQoKbhpXhW1nqvMSub0a3E9mqB5UDonasdQEGAAMngJ0cSvfk5j2LV
         RM8wt0CtWE8Nz2dkLuSUw+Ak0my1yjMLATl5m97TLzlV0IxTi7Rj4jf/MhNDKNfzhn8q
         RVKvvhG0xmKULH0BGBntaQlZK0V92AcqCxeHNF4f16GPx2OHjwbiM4gAIjsxBJtkJHsY
         EQWcQJUBtXxdbjSOPI0n8mcKmJUfc6Avt5z3m+vk+NCE5G71JNVLphTGE0A3EiIDYYUt
         PUPzoWrSHnKLvexEl6Xkv6wNTaW/pSOgPrcSFD6u7wvUED7LqYnqBFcZU4ALapkkR3hv
         DD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594776; x=1798199576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=B6uALoqzbHvsWXIfZoQcnyNuCF3EGMFEuiIfiEFy4JPJTMa8FfqVsgr1FC/2BkBRGk
         3pJC/cDM7urtRz1u7lE5TE39O8h2KCCbDbyV/+/5LV1GkT5I8gw42ACGaCxSfQw+Eep5
         TB7jPoq4E2Zn7icbRr7HMCH3ibefPoi/EswieJPKFSq3UpG3urrxxewHcOTui/QY8aH9
         s0XHW8fdtCGW6tcPDvUIS5P08QDMgOmM3rSthMmd68Cz/X7Fy0RSdUK15GkI/6RRpX5d
         J268MKXvNjokDXUXPAoQ3QQIDpSNviPq/SfuGbO1x30R1v4ByFgQzNfnv+Zv13bxKfd6
         hJKg==
X-Gm-Message-State: AB4q+uEE7YPxwYQupvgyiinKP3PXEPxXf/x5PBY7/H7TwtrOuwXxznK8
	S2A2Ti1fNZu5u7ELdxf9rmxmsdpjjfI77X99frfvEp3rC71YY28EdqImF3oSSmMCfg==
X-Gm-Gg: AZFdTZeOA1u53ppvXXU75m366uwUOUeAGfkARN2GDl66+oTczzO07QP0oU2F7iq0bUU
	SSJwQFgazQ3iyi4dRXdqsGN4JInvc4r+gVXHK0Z4fqHJwn0A2IfWfmdsKCRbzVC5Mxlwq0HM+Pk
	l0UQ34ZAcN+FSIX5yzTqx5INqPCkZC/gY0tLcKCXHJdUwPiEEox85nBjoY78FX8daxjWc661bwE
	Fv4RFS/FzfFKt4vFHBacUxiq1hcn1cZ/8iQI/MZgzJAqDsvcRS3wqwYGctux8k16IV1de/rOWfU
	J366NtJtrNxlmytn+moT2od1io7pganDlbZ/jFa3UjEsFNG8svQ2xLEMlYfWWAV5vKyQEV415OA
	WQ3IN4a5Nu7L5aVYOkTtRdxSBKdYo7Rg93QUgvfGHZjyrAIJA5OiyAY8jIB3kW1SP0BPS//w8aF
	7qm98exwv2Odh49w3h2u+h5IjXsqvbEiKkF5n9LMnNI5WcIuUSCtnYheQJNJgmBjXn8tFPhMmbj
	FhYDVixwRlRuqzyKUcnigTuani4esG7KKhzZuutrmJ6tFvCk+2AT62eBXqE8FGjJYTKOFC8fmSx
	GHOJV9VRDGgfgilqj5t/aOYPSTPq1e6G5SVN+kF3SnHodDJvkkKNlq+MQPc46wijbBEDtuJopnO
	Dyd2VkWxwPK7KCA2WxBSpuKZYOZzUXKZH9bQ1ZFST8jkmzm542rblNzN5b25Vnh7/WBsKRbDJO9
	F/QmMGaCpxntCS8JRN0a4nf7+o/BKqTgq4E4HTFV1+PFVlSdZoAEBNodQ48tpbtK2nHOMHIEerK
	GrWmZl9ghssqTF5q6AUYdBJzmZlq+GcXT/NAFiCcF9dTCT20b61dUTwEdHgQ43AVK5mEIMgJk9d
	X8YHfrWBABhp4qXcNnaC/pvu+GXemWN2WRE=
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr361692066b.38.1797594775924;
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 4/8] wifi: ath11k: wait for the data path before a station is freed
Date: Fri, 18 Dec 2026 12:52:47 +0100
Message-ID: <20261218115251.1475297-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

The RX and TX completion paths take the station of a frame from
peer->sta under base_lock and use it after the unlock:
ath11k_dp_rx_deliver_msdu() passes it to ieee80211_rx_napi(),
ath11k_dp_tx_htt_tx_complete_buf() and ath11k_dp_tx_complete_msdu() to
ieee80211_tx_status_ext(). Nothing holds the station between the unlock
and that call.

mac80211 frees the station right after the driver's NONE -> NOTEXIST
transition returns (__sta_info_destroy_part2() -> cleanup_single_sta()
-> sta_info_free()); its synchronize_net() comes before that
transition, while ath11k still has the station in its peer. So a frame
whose peer lookup finds the station while ath11k_mac_station_remove()
runs on another CPU can reach mac80211 with a freed station.

These paths run in softirq context, which is an RCU read-side critical
section. Call synchronize_net() at the end of the NOTEXIST transition,
after the peer is gone, so every user that found the station through
the peer has finished before mac80211 frees it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..09fc64755154d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10005,6 +10005,13 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		spin_unlock_bh(&ar->ab->base_lock);
 		mutex_unlock(&ar->ab->tbl_mtx_lock);
 
+		/* The data path takes the station from peer->sta under
+		 * base_lock and passes it to mac80211 after the unlock, in
+		 * softirq context. mac80211 frees the station when this
+		 * returns, so wait until those users are done with it.
+		 */
+		synchronize_net();
+
 		ath11k_cfr_decrement_peer_count(ar, arsta);
 	} else if (old_state == IEEE80211_STA_AUTH &&
 		   new_state == IEEE80211_STA_ASSOC &&
-- 
2.53.0

