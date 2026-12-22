Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967372;
	b=5Qmb0ML5S36Gpq2oxCm9uOAZygjxSwTqRseDYMPKYjljbOk3vKIisbaCGo/cqAc8S4Vf
	 QNehZacdub6Hv6DO1tO+ZblYsM6cBWkQ4ifuno/z/82rskpmsOL55TJ+53/Fy7QpPG3iN
	 cbKLMOORrmYNJvHxRbi5wTfKh5cz3BKEpwb5DSWJjk0VY1aMKLow4WRLTk5RCPULy2K+9
	 JE3VlM1Ovpu1s6KTEQVe63MWIxilWrLAt5PNCzWn2Pb0A5ilsUJzh/T+6dJsXNhWejlY8
	 T87k0xSz8Xdtb+vI6HQW3/6jT+yjjG2sqJhQKPeELNr0Rf8Cqd2medT+hMRORSCMzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
	b=mS5k1Y/dShHxNfaYAMGb/53+nKNgj4NN07DKbhP4A7nzQVgvDLzdtoQts8uKTcX4Hhqf
	 nTORkfNeULc/7RcpB4DRrZJcehnG3THP8YoFNM7upFRmInQjcYaXiu7LPUtPOix6dAJXT
	 FDnWVht82q+FCpspcXAI0zBoxQaXGCbjBMimU6wfHXvYj5ZTwLSr2zTcMknImWCh13YEg
	 2+m3oVIdr+dWpfeZWUBBYuEhD+gRvAfOLp24xi8mKv4B1CpVR2MjHAfjiy7fIbO2yWF+t
	 U98cSPmuNecJ58D8DW/zRDlV6wRiTBNaosulj1BTUOoLXxHDHr91Eybyzzid7bN3Qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KbBE1xAP;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9278606A337
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9278606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KbBE1xAP
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559e9bf774so154419966b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967370; x=1798572170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=KbBE1xAPIW89mKIhqErTZ2/RrInfOgMW6UpG+AiQ/W6TM8/gGkVuGs4iKhw7D/CJ+G
         dq0M6zK/ToSfEebrdlht5oIvk37PuP39oSoBZUq5URw3jagaHhdE7h9eqo7i7d6fZCcV
         RS3DNKrzLJn3qHZTVuXngaZs11BkZO+UidT8y4wvIcgQ2lFAzXU2xq3zWFNyLCiITTkB
         5XAgZZbJy1RFuIxBHnJ22i5W+3jyZhsTRTMr6XvEZlgmQkIZPBXEAvpxWPPugxWxkFOw
         pa6OFPw940ZWbYvM7tf+dNFHyNNnlMAZ2QnZ0YOzp2P0SonNEIqdHhzpHBz+lj4IVcX8
         CXrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967370; x=1798572170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOTHkmcHLlGy4YzZkdR84sY793HH2ae9R/VOmlB1zc=;
        b=qZlG1w7/c25Vn3pkuDEizKFI1p8ZJ/+rqDRSqOC4OUugXSWIcpeXSlher6MuYHDI76
         B9Uf6h1yritxk1S/jWTTPyVrBFWGN6tBFHf1+3ilWYyQdOGVSfqx2m+CFHKCZT/RAjfS
         aH+WDgbGd+9IFF3F/KTnwb6eym8Y6eA1AEIbQEYAERN8yJtALMvR3pHirg+MQJ78WNs0
         E5I9qGE1srEQyajhDoA+DMn9L04D8N37t8unoyd7kEBfRfWcLF9bEjl9CinllAggueG3
         qLkm3VEYKFBRhp0MFFfTKdhOfYb7n5QhRBzTOToo91ImZeX9XWrcb1xEYQpm596Szuqo
         2PHg==
X-Gm-Message-State: AB4q+uEWU3LOuzaRZ7WOGVBCZ8kjsrMW8XrQyhaWiaR4zt/qE7bCXt/K
	Bw/zrk8pWTlkqwYHyy/fJIV5oa7VFWe6zReTNWBs+/DieSLSEAg01Xrr4b6djM589g==
X-Gm-Gg: AZFdTZfoAqDr11X/OLdctk71XevTVHK0ONB8ZSp8T0TfzaJNzN1V+6HKF+N5rvjAXza
	xduw7txUS6Aq1KVNQnoTgw7QN58m0FsrXvF9e3oF28h6QKE33JrM9gQB15TWIQbwVcy9HOelyLp
	PGNqXZpdBxzaBhsgR60wQNfyYkEEBfsDQLYvWfSj7u70hcgRptT1BMjSAiq+5vee9wlZLZKDBj/
	U4WKL27rV48VzdyxLk4uCQUOprdhBeR0FA7CBQXQ/tP70ebfEGj7ITt8KBgdbBlv9Ku1i/yiVfu
	Oc2qME4jj7u7hVUXfYAk7z+6nVZC9k+p6RHBP26FptuN/Hm/kUGP3h8y3TZyZwiiHREFOqo+uya
	p8eaTIXfAWVT+YAO6ztx8iKubZTWKRSm5AdW7Z5YWtQszUBEsh1qv9wK5PMzrWUkN00EHYxTE5O
	58+kXKIMitdYcZ/3o4iUm0M1cp+YHRdKsynNTxKua0CulQWRg9tx7qeDNolMi/GcN0L7gWP3CvR
	SYo26g2024ST5yueurgd3TbBkrpO0jkrQV6yG1C0IR36e0lPtXFUCYDQTkkOkeT7zl3uly3P0ZN
	xr2mQ7lMUpwIuivo0iH8opB2mmBW3tjQzyQS8l90vn85U2Ptj2broiCcMHv5FlemZQavgzTiCcg
	DD2cg7oDsdCbK3M6SBIrXbhozS+Jh0i+i/ziiGCnQdKgCjrW3whHQBMbm/Jz3mMclgp5MnFfRFZ
	dMZ5kOZXwepwROx2Mh/PIExivd4hgWsUkoFmn1JHEs6JQCmVI8fHWk/GqcAusWEd0FuKKKlF/d4
	jPLcfyW9/fsJEDIZj5S9kGVNTj/LYgPc2EN88FLNkMuMAjkCmhNd0oVN4VpyNGqLop5SqD+BFDe
	JF1qqe2casfXZGCWHiEyesb5zEuQjfo=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr255987766b.10.1797967369821;
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 2/3] wifi: mac80211: keep the headers of a GSO frame between stations
Date: Tue, 22 Dec 2026 20:22:44 +0100
Message-ID: <20261222192245.297995-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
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

A received 802.3 frame for another station of the same interface is sent
out again with ETH_P_802_3 as the protocol and the network header on the
MAC header. A GSO frame cannot be segmented like that and is dropped.

Leave the protocol of the frame and its network header in place then.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/rx.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 6201471f864ce..4ce44127e6f8a 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5059,9 +5059,15 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			 * reclassifying the frame (see cfg80211_classify8021d).
 			 */
 			xmit_skb->priority += 256;
-			xmit_skb->protocol = htons(ETH_P_802_3);
-			skb_reset_network_header(xmit_skb);
 			skb_reset_mac_header(xmit_skb);
+			if (skb_is_gso(xmit_skb)) {
+				/* needed to segment it */
+				xmit_skb->protocol = eth_hdr(xmit_skb)->h_proto;
+				skb_set_network_header(xmit_skb, ETH_HLEN);
+			} else {
+				xmit_skb->protocol = htons(ETH_P_802_3);
+				skb_reset_network_header(xmit_skb);
+			}
 			dev_queue_xmit(xmit_skb);
 		}
 
-- 
2.53.0

