Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099525;
	b=Ivj1v3qBvrn7NcltYn24/c09uKDKJp1c96qr1822HsI7bBy1rQbLuCd8affGUMgrwDc5
	 ED+ps0oAITPICEBjI5uAdjidkBe7m946bk47XJ9pLkoi+cATbbBjGwyy+KJJIfwoCIG7Z
	 hsR2nAS71QvswQWJEOyaqeLiu9phm49EbNK3+3hmG/BIs1QwzoFg6aOCKphgK32M5VNo+
	 ugcU+oa0+pFEBg7tKlW/rmjCzQnu1pmUWV9RA/nHRmuOnIUlg49WFIP3WlDYIkfaKf4Ia
	 opEjMnLHI9iZYwvrrVBVPSoKQZnps98CWPJ9QTkJLWq9BbGkw7kXIaCG01hbIWLyVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
	b=y2ATY5OJGyRiBcaEuNfTBmBOw7Tuzsw28YZlJvjLUpT6obkR1ObLIRc07AslYER0vi8E
	 lrNK9DdUMbcSRNurT0WFwu4n/GTjck8TY0f58RMjgVsoaqHGfC0VIXlS4TK7/mhgMauTT
	 Uzj9UTH0SLFnBalGaSSMcdIjJXa3MrpYMNS0Xmd8GPXrdh8FYyLaSQxS9By/u9CU1xi4A
	 wMM4tSlHga3SExFj0KcTY9GoDTEy74iWiZ5oUj1a/033EPpnRmYzJOsRhjGvRU+QNer2c
	 feGFlv6Sv5KlM/UXyF8R9KXclfggLwJuB1mZHLwib5ZsJ32FLDAkmMRmAQGPDndgefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of3Pz9XN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E300606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 18:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of3Pz9XN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1209776b3a.1
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 10:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099524; x=1797704324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
        b=of3Pz9XNeJa3CNFNmRBKofEOVEjIkUtGECjTPRg0ky1YPd2zok50a5lNULrAzk/FLs
         LY7Qkzsu0fGG1IregMf69Zm+wIzJi0d4cP8hEQrGIvINJQcz9II6XkQhfAo1KztgtEIE
         HIqvXr54KG3iIINCebPE+6TjUON0y9oiY2tlsEU0nxl0ajggpZTBPPhTq1Fa9NaJfjSv
         1bZU7m2aAWetwjVCh8XcK3pCLOXPvCp45wO579YbrXEf2gKJb+0TTKrc3EGJ6eVH64va
         tAqMHeP9MXeRTb1SMuuFn1o1HC8x9EIJNVMlx6mW7FTQLW2/Uua9Wl4h7UWKImWoYIvM
         I3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099524; x=1797704324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
        b=zjbWCMTSeU9z0kpmBEBK//3n7/mB6pboWd0TcJs+IBrrOzdW+c6d82nJxt50WkA+QM
         XYSYHrpwx3fnNu6OM2eQ58+DWLncSGDW/VmsbDeJLTfZ1JD0DjsAXMU4CQWMA1tdZ7Li
         3pIbUzadlleEjQPv46PAo6xMT3tXBfYXZaJaHmkUn6Ej934JQ+S6BQHlYOEeJxzWfh3z
         OART9nxu0I54hleysWWz+GJjlNjdUc8yQA5N3gcUyCzM3NsA3wLTz87UQdYnthafmS8m
         HfLjnonF3sAS01zkYUfpg9T0926ujhBQO4rus7M5OuHcYuSevGa1G0QVDVOS+cUjwpev
         9hdQ==
X-Forwarded-Encrypted: i=1; AL+hErGaJK/937uKTNCBS1sal9jO2G1TvFKggjO7gZumC0l/jeJFEJjuuZZAXhDbJNGl5DeZdi/R0jxmkT8CZyPE2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4VQYW+5Ydbw0qqn3w8k8ASU2vpTU4kQUPodPDh0oGVyyd/C6c
	lQ1qx26jL+SbEqK2lmYyI9YSwCiDWFb+wQJP2TrM/KG/AjY057utDHMf
X-Gm-Gg: AZFdTZci10RsrqZqK/KhDrPFy/sznsQv+z9pYiqfNjftKFtk16CKo1tHi42FKcSj/v+
	S5tA2DR57cbC/Bw/CJbfyR0mmBI9LgKs/WyAidI19EsT7o7tsDoE1oPgifBuL0ZqQVRCb0Pn7Xq
	OXx/4u+vyluN0snNHsCvp3EgGe45UQf5PsjAevSnrlL4/DzcazANUC0oXbZuRzdEPxEHZq61z18
	Mr+YDFeCQQeLCcAvOqRoAwF65mxvEvpSScde3zrw6NgWwk3QU8DaHEXzy/ivp0IX5rtNnRrVtGl
	udR3yN3Ofh4fnM89DAdL2epTMCfgBQRTTdNmwrpLPll4ggBZfVU3YBr83Cl+0x6xto6XpVpbFkz
	IyPjfRop1FIBrHEvwFdlxQJklzi8mwDVPOEOaJbzDEQV2TZhtINxqtn0VqyM4wSMda75wztEyKw
	z7FylJ7aNsTBQ1IzK8xSQyp6ewZVi9oi/EreokKupD8yf8E4+q8z+9DAmKnWWQn+kunCDrTOpJ6
	9Wnqqu3bKbifpOAwSTpcuVWxtnwxrmVzTCIPZxHQFiMWxSFpArYjUw2bPJ50dPbgO+b4Fzg2nPO
	mUfTua+WnRsUciAHNd0wjYgglGd3q0yNTgcI7HvyFC9NQ2+/RoRAepLR7lr6NfVrL+AnOd2dwJp
	j+peTWRu0qvYBW6MoahKdjd4V2E1qIucOv5KKatsIuHQ8QVteIcgo+3Y=
X-Received: by 2002:a05:6a00:4c1b:b0:8e2:bb9c:e932 with SMTP id d2e1a72fcca58-8e984bdc0f7mr1779977b3a.49.1797099524479;
        Sat, 12 Dec 2026 10:18:44 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad748sm501728b3a.18.2026.12.12.10.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:42 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	Yuchao Zhang <ndaugoing@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] wifi: mac80211: drop oversized fragments to avoid extra_len overflow
Date: Sun, 13 Dec 2026 01:18:31 +0700
Message-ID: <20261212181831.59352-1-ihopenre@gmail.com>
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
[ Backport: RX_DROP_U_NO_LINK does not exist in 6.6.y, append RX_DROP_U_DEFRAG_OVERFLOW at the end of the RX_DROP_U list instead. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/mac80211/rx.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/mac80211/drop.h | 1 +
 net/mac80211/rx.c   | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index 725a07a5b61..957865ed82d 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -53,6 +53,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_SHORT_CMAC)			\
 	R(RX_DROP_U_SHORT_CMAC256)		\
 	R(RX_DROP_U_SHORT_GMAC)			\
+	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 9ebbcb54d1c..1d79f57b2b3 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2352,6 +2352,12 @@ ieee80211_rx_h_defragment(struct ieee80211_rx_data *rx)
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

