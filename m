Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972660;
	b=pjiGDpp2Qz51t5Lx0KZBbqYtuoJsiDk0sHSEL10i2kY73p+eovlpN09tikZaLZoHnPga
	 b1YKBSxO3KbSmVEiZsjUYBs9eOlNSd4EwmMKbfcA2hFiKp5kS8UdWo7pZ2TxbVtS8M65E
	 6t59MO1PaiVDI9yUiadnXCZxdtYBgissXKQFi0mpi23oW/10PnASupMSPDQsI6qbdAj7f
	 8OXGHbjkBAiKGwVk+LlRCejwiwsn6uUzELfTIgM1ez72+t0hgpTZrc5RM1NguXBKGUTOk
	 suL8IY9vkJjZHQoJDWaBV0vI1iwv6CE56VnS+DNB+IKVbV9UhNiXlPzx2FQiUnMUl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
	b=REVY9Bkar3PxEWYaWT5+vj9nykzyoBoubOjs7ZaPBCvpH2Hcw/bXXaykpSLjVIy7xjeV
	 k5gYbAI+HafPWWEqza2cNisp1W3wTk0Dm6YKEX3z06hxIdGL2wd6o2NpVwmklzmsl0pD5
	 pkVnFerEUxqrLL7dnuwzsvzyEecv6bbmZiNYsxU/WpAgkPbjlZcsOjo0+oJ+QSHvoQfxZ
	 or5dJSeNkWPhp9QD5kgmBenV/VCIjRh5yZHjhY4WIx9BM9C9m/YKfwHlP5hPeM4eothEn
	 4v9OwmdI0BL8V1LcpsYzTZipDzb4vCFxsuHRzUZB6IDT4Ndzje4NT72RfKm2Y06eIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QecDdf0r;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA6A606A325
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 17:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QecDdf0r
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so285698a91.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 09:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795972658; x=1796577458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
        b=QecDdf0r/Dkgs8XQF/XziBJvAIl+pte7vF4cv/hyu1k6xTB30oXth7+kqO9FwpZTo4
         BP/mHInKt4GvozjLXpTISaCfAQD+8/JMqs0wkEJJgVw5IhKLARE2n2J/jsdb7Zs3c2nA
         u6WpkD4rdcqjpzbYIU0fUzTCOUuX5cl+aNhO8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972658; x=1796577458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
        b=11EIx8ds7ZGe7xLuZXtoSGDcmhdURMqBUDDzbcIbl+o+/T+rTast4guFBQWRkYiOP7
         /Befrm2nLELOqUW0GwzbkNYoIh5ljAl6HKqrzu4rX/mNbLiCxCC7Hgzy9EKTkY1qby5J
         iF9Gq4BPWGffSfJG4l3X9gAbO21kq5fzkLTBOCzQdZhGq2VAjV5UCV8hXnihOtXGXMkH
         3SxSV3hcfnFqAM57goDKAerpB0nB511MBhA/ylzb9ypwj0bqr9JGmZjoEwRll0xmgRol
         1UXWw7mWQRucUginrMZIxF9j+BPkSZd63PfoBI1tyiZQGkfwqSfreRgHCl5m7QS+Mup1
         pz+Q==
X-Forwarded-Encrypted: i=1; AL+hErF3EvbUzLPGeE9+5CmVG8s2wAolBGNYmmSUIiDPm7ZRKhIHylcgzCMvJs54Td8VnjYoWzvqA+E5A6VI/qKNYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9q5SB9h20E8VeFYIGM3bkPTISJTeKLCsVfwCz0OYeVKOMYEvAF
	RgswuOVkY6AR3BS+NN/RSemBv/bUZYaMqr1+rcmx7pGeLN8bZO40IvCPu/8rLn2XwIcOERtt5f1
	C+Ciw
X-Gm-Gg: AZFdTZcmdNX0gpUOneAGIht0Te9cVkqywRjDot5LEA+9WU6HovisgOiM5Q253C9iNrt
	2l9A/ie/tOpzyUfMGJBGE35Mr/kt/YnqGHayl3399wJRM1IEDRlERo0cdgaX4tNXBqROAHqotj8
	Lu0YCMyggZ6/fE5FPmLFOr+WQUEIzrAizXpO8sh49lMigYNKYIhFyj6lwErBlM3xdcTnuPgga9U
	QrtZRXZZWSlQU9KBi0k7ZvFjI8pWJg5ehCeiMdHYup9qIsxRN/WXB7/10pKwJ6JNWWX4QUvzBPu
	L0mhdURBTv524ZKSxaIGSE7kHhvc/Rs7BWkUebC7mmBqWovWItUc1e+DtMf6LiN9kULhAYHkq0w
	asAi8ak82UxhFgNN2xUOzamdSzCAOW3pTbtf51dIG59iIrkvCQlSla49GDPCIl5Aqojw7n2NmIz
	1sSjJRQElZmmtff+mAI5zvdsfzRsuBqBQ5eICf0XlIvyC7kuT0hKUv5Hlzmj+4icfLzlcGQEIoQ
	zVHXdfHZBjoHNFeO0Nv4ty1/5XWoABe+e/629hkTIUeodfUvnQ8DhqJh1NaJ+DMcKFMEoITucsD
	oN43ILAjnnfi3s1/K2cVAMByUu6e5YGZogn2eNLpR8tc8OZbJhhZjnd6qjjf2G2YRRSB6BK6x20
	6vZn70zlIXfEPrAKa30cYnlFAi2AV8DvGgbZJLA7Va7vW0XvCfYGQKFsj4vndhzon
X-Received: by 2002:a17:90b:1652:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b532db0403mr9639768a91.27.1795972658224;
        Sun, 29 Nov 2026 09:17:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm50043695a91.1.2026.11.29.09.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:17:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	stable@vger.kernel.org
Subject: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
Date: Sun, 29 Nov 2026 22:47:32 +0530
Message-Id: <20261129171732.1877563-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

mesh_add_rsn_ie() searches the entire mesh IE blob for an RSN element,
while mesh_add_vendor_ies() copies everything from the first vendor IE
to the end verbatim.  When an RSN IE follows a vendor IE, both helpers
emit it, exceeding the single ifmsh->ie_len allocation reserved by
ieee80211_mesh_build_beacon().  Because the scratch skb's rounded-up
tailroom absorbs the extra bytes, the builders' skb_tailroom() checks
succeed and the subsequent memcpy() into beacon_data overflows.

Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
the two helpers cover disjoint ranges (an RSN IE after a vendor IE is
still emitted as part of the trailing vendor block).  Clamp the split
offset to ifmsh->ie_len, as ieee80211_ie_split_vendor() can overshoot
when ifmsh->ie_len (truncated to u8 in copy_mesh_setup()) ends
mid-element.

This also stops mesh_plink_frame_tx() from emitting duplicate RSN IEs
in peering frames, as it uses the same two helpers.

Found by AI-driven fuzzing on top of syzkaller via a mesh join with a
vendor IE followed by an RSN IE in NL80211_MESH_SETUP_IE.  On net.git
main it writes 479 bytes past the allocation:

BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon+0xe3f/0xec0
Write of size 479 at addr ffff88805ca1887b by task x/9448
 __asan_memcpy+0x40/0x70
 ieee80211_mesh_build_beacon+0xe3f/0xec0
 ieee80211_start_mesh+0x192/0x220
 ieee80211_join_mesh+0x6e1/0x7a0
 rdev_join_mesh+0xcc/0x210
 __cfg80211_join_mesh+0x9b7/0xc10
 nl80211_join_mesh+0x932/0xa90
 genl_family_rcv_msg_doit+0x1b0/0x260
 netlink_rcv_skb+0x183/0x2b0
 netlink_sendmsg+0x6d2/0x840

Fixes: 2b5e19677592 ("mac80211: cache mesh beacon")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.in/

Changes in v3: the commit message, the subject, and the code comment.  The
code is byte-identical to v2 - the only lines that differ in the diff are
comment text.

v2's message restated the code at length and quoted fourteen lines of it;
this one keeps the three things the diff does not show - that the two
helpers' ranges overlap, why the bound has to be clamped, and that mesh
peering frames are affected too - and drops the rest.  The comment is cut
the same way.  The trimmed KASAN backtrace is new in v3; the full log is
in the [BUG] posting linked above.

Changes in v2, for the record: the search bound was clamped to ifmsh->ie_len,
without which this patch added a second route to the overrun it fixes; the
netlink attribute was corrected to NL80211_MESH_SETUP_IE; and the
peering-frame effect was documented.
---
 net/mac80211/mesh.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..3e1a3273801b 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
+	size_t prefix;
 	u8 len = 0;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
 		return 0;
 
+	/*
+	 * Only search before the first vendor IE: mesh_add_vendor_ies()
+	 * copies everything from that point onward verbatim, so an RSN IE
+	 * after a vendor IE would otherwise be emitted twice and overrun
+	 * the beacon allocation.
+	 *
+	 * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
+	 * overshoot if a truncated ifmsh->ie_len ends mid-element.
+	 */
+	prefix = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);
+	prefix = min_t(size_t, prefix, ifmsh->ie_len);
+
 	/* find RSN IE */
-	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len);
+	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
 	if (!data)
 		return 0;
 
-- 
2.34.1

