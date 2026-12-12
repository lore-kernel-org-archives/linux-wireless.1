Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099536;
	b=0GJOSXGgIroOAexWFDaCXPjNeoB5Wj98gSUopr7glGztnC69wnBmrm4s05oBvqrgV8Bu
	 q8qXsJYVIgp3N8xut53vdf3bQsouxDbpTViDZP9t4mgEH0pxBfgmPtmncUJv0errqGPIK
	 pLjYqzvkkB2Rlv1GtEw5P2cAQ4l8JAq8Xby8KhiEeNYUnsT0lNaAG3ZcAl0BdPEOlU6Ec
	 d0LI7fB7Pk+M7+IxdYAs0Y6J1dW9hz1TLTVhOh9+UevMTHmQm46iOC8ik19/vUxFes9Sj
	 R5Hi2HWgPduFpqe6qugmPDkIQw3ZoiB3AX6D1OCLdKrWziw6N73ZpERSGGmOTF6Ezuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qEh0EnihsyYX9EMQa+zHrCzjBifZEPGjJMbsxJdH/5c=;
	b=V6S/iIvT5NKGG1jCoNH+yCmUwSl1/EQ2F9VqzL3ZPUgAPL5pcz03ZVipUXvPfDpY2VUE
	 XW3i7gEJbBf8yjl2+Ttz6TOTMqw/RlG0uD7Jb8GU/GfmVoF9dgqvURLQFHUYYyUwaoQtP
	 u4oeYmBQ93lidCUd44uOVDMDEJI+a+7yp2yOQ1FInUYGo31ZhnAXHMfHtPpAilAQWdn23
	 SIcP6vTJt2TvPkCjavMAU3PSA9PfYDkyryz6fTGKXaCHcZ9SBEceHLTsZdc4yNLViPFL2
	 yTF7pUNWrUZtqt6Y4XtsYa+yZ8DsdULo7gMGLjgINLNNeqPRkz5WcH6joErQUP20PXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Wul9wE;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3BE606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 18:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3BE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Wul9wE
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1418175a91.3
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 10:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099535; x=1797704335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEh0EnihsyYX9EMQa+zHrCzjBifZEPGjJMbsxJdH/5c=;
        b=N4Wul9wECas9z9YCVX3Tc+AtiXJ9Nd6F2ijLU6g0A5opbyOtlW2JKM4+molB+c9NDo
         NFLC91XxnVqpWvVQ3UxFADuqu/XyQoDX0L+VN2OPcxpecwAybPwCS2li2tknGJhONRzC
         UGiLQtSL8cp8vvpkSn9AItI94/OcK/vVYhTkSogJEp8KW99jbF5rAAZnXh9D096BxSGU
         uwiwPHgYt+yGTbpuxr5/4fcf+b9S78B0Dsq+7BUXR08ili2WWJhaOqKL+w7L1zL7n6Go
         oq4+rsQTUyyxrRo3+cJ4qW9JqnkXHMYBPqfmiM2xIUySjP2BauAEUtdrjRdiAT5jFeIp
         qeSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099535; x=1797704335;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEh0EnihsyYX9EMQa+zHrCzjBifZEPGjJMbsxJdH/5c=;
        b=Hab3PM0nJ5pMzQJvTmm2QISCZYnPGMJJbyvfm0snbh6p5LC2GXQhj6yBL5W0p7WTkS
         MgtDtBwA9twFTP4Nq4manHlzvhLqqeskE3ErrzZKREAUlW1ba9atHO++uTflpZmu1rk2
         hNdJkrCoWBn9daMY23jNqwkGvcAeRWF6YfDs0cDFJZo7KvjnX90rkpAe8ip29Q3zNuAE
         mE5kSN+a9F4hQzxUTlBK5M046XAzOFJ/ul2jS9PpyUG9Gb7GwWaO3Hw3zqyvmQELmiDa
         OyHtD4Zs14jvBtPt66QYcfSu3ZkN9dwKpsQV3P0DIHWtlW91OvSV/o33DuOjj14kmlPT
         SIyQ==
X-Forwarded-Encrypted: i=1; AL+hErGFqQsvxTFCii5EJ/TitqDweU5/TaTzq6cSfYf7FjPKpY1SlOTlj0c+H6ZWAUBB+b6PluwLp4zp1sbKci4wtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHopSNPFLsFyyJsqFsjgvrY02oM21KXUCmhvIhWIdp73EYqBeuN
	fg8DZ9xA+ii2IRCBQ68Kevi6/eM5TJjP+E91kLskSIWmUEQ01EXQMnSwGz6TOPqD
X-Gm-Gg: AZFdTZfUG1vTIJBJnM0uyiDECv3xGTJGfZ5kUiKU70iSP0USvC1bKBPHYyYMKxwSbBS
	jaDQP5xxpGyqu3XsGYlt5TbKBoj6bXMwYZD2Cys+gGBR4L0m7FfSmCMZxqKzhR1+ZOb62eH7J30
	LJzaQQb1ucF5vQN91vv6HoC1o/BM3kDBVKO9rJwriLrTOaPf/rNsq3tSMEg89xUbaqyRbK2Xm7n
	1RVt6W78B1M31AO3drKI/jGH+KW3+ZGS01Ey9C4aXdZ+/v8VbUV/MgwnLcK17HUZv4Ku5F6HwG1
	uR9FXRmrqfjm+uJ9jCKtV6Kx0z4yL548LPdPps/y9r/g0cJJsyLGlELTUGtitEl9kff3yEAMoCX
	mtoGvc4wkwbgRARW6XWkxCwqHE2Ll+mlch0LBFcFUN+4axO8F/1szy28OLUtj7UiElQSbSB5HRc
	5/U7StTszvbm4XdqDU8jS5ebRvWu7Ek3e77RqWDSQ8IV11LBBOTKgz7dgJJDwoC0XVfFQtMfJe0
	y6QT3XoqrKHQ+lKb2Zm9wuLxgcYfBVwBdfiifkmTtK8uPTcVzb9gAHl+9fks/qlQDn/jtXJ1ZAl
	fxYXSO/bsNjeqiBgH1k9DWEgpI2MgXKWvpTbFNNX0UbVzwTffCNPUoGWtUKwFhN1qIHET9UImnr
	HDk9FpdnOKFODE1GW4be1L8ZqHQh+ff0sP0iAu6r93PVbFwaZyDsXUD0=
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr1854498a91.17.1797099534989;
        Sat, 12 Dec 2026 10:18:54 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm9163524a91.3.2026.12.12.10.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:54 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	Yuchao Zhang <ndaugoing@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] wifi: mac80211: drop oversized fragments to avoid extra_len overflow
Date: Sun, 13 Dec 2026 01:18:44 +0700
Message-ID: <20261212181845.59384-1-ihopenre@gmail.com>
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

From: Yuchao Zhang <ndaugoing@gmail.com>

commit 5e4f3509793b4db2c0835340224743db680e861f upstream.

In ieee80211_rx_h_defragment(), fragment payloads are accumulated into
entry->extra_len as subsequent fragments arrive:

        entry->extra_len += rx->skb->len;

When the final fragment arrives, the head fragment is dequeued, and
pskb_expand_head() is called with entry->extra_len to ensure sufficient
tailroom for all queued fragments before copying:

        if (skb_tailroom(rx->skb) < entry->extra_len) {
                if (unlikely(pskb_expand_head(rx->skb, 0, entry->extra_len,
                                              GFP_ATOMIC))) {
                        ...
                }
        }
        while ((skb = __skb_dequeue(&entry->skb_list))) {
                skb_put_data(rx->skb, skb->data, skb->len);
                dev_kfree_skb(skb);
        }

In commit 69f132236827 ("mac80211: shrink struct
ieee80211_fragment_entry"), entry->extra_len was narrowed from unsigned
int to u16 in order to reduce structure memory footprint.

However, an IEEE 802.11 frame sequence can contain up to 16 fragments
(frag numbers 0..15). If a sequence of large fragments arrives (e.g. from
a malicious peer or rogue AP), the sum of fragment lengths can exceed
65535 bytes (for example, 15 fragments of 4400 bytes total 66000 bytes).
Because extra_len is a u16, this addition overflows and wraps around
modulo 65536 (e.g. 66000 wraps to 464).

Consequently, pskb_expand_head() allocates only the truncated amount of
tailroom (or is skipped entirely if the head fragment already has >= 464
bytes of tailroom). When skb_put_data() subsequently iterates through the
queued skb list, it appends the full payload into the undersized buffer,
causing skb_put() to trigger skb_over_panic() and crash the kernel in
softirq context.

A legitimate MSDU in IEEE 802.11 is at most 2304 bytes (or up to 7935/11454
bytes for A-MSDU, which is not fragmented), well below U16_MAX.

Fix this without increasing the size of struct ieee80211_fragment_entry by
checking whether adding the incoming fragment length would exceed U16_MAX.
If so, purge the queued fragments and drop the frame.

Fixes: 69f132236827 ("mac80211: shrink struct ieee80211_fragment_entry")
Signed-off-by: Yuchao Zhang <ndaugoing@gmail.com>
Link: https://patch.msgid.link/20260918034004.85078-2-ndaugoing@gmail.com
[assign a separate drop reason]
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ Backport: RX_DROP_U_NO_LINK does not exist in 6.12.y, append RX_DROP_U_DEFRAG_OVERFLOW at the end of the RX_DROP_U list instead. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/mac80211/rx.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/mac80211/drop.h | 1 +
 net/mac80211/rx.c   | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index 59e3ec4dc96..77d18db4a51 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -67,6 +67,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_UNEXPECTED_VLAN_MCAST)	\
 	R(RX_DROP_U_NOT_PORT_CONTROL)		\
 	R(RX_DROP_U_UNKNOWN_ACTION_REJECTED)	\
+	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 415d16ed080..cd40f277eab 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2379,6 +2379,12 @@ ieee80211_rx_h_defragment(struct ieee80211_rx_data *rx)
 	}
 
 	skb_pull(rx->skb, ieee80211_hdrlen(fc));
+	if (unlikely((u32)entry->extra_len + rx->skb->len > U16_MAX)) {
+		I802_DEBUG_INC(rx->local->rx_handlers_drop_defrag);
+		__skb_queue_purge(&entry->skb_list);
+		return RX_DROP_U_DEFRAG_OVERFLOW;
+	}
+
 	__skb_queue_tail(&entry->skb_list, rx->skb);
 	entry->last_frag = frag;
 	entry->extra_len += rx->skb->len;
-- 
2.53.0

