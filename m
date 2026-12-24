Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087734;
	b=f4bnE96mlhAEr3I4bVWoPMRDw0k+zb9Vfoi0k6NZCFxgJHw3pSHpL31JBUPhfjDpKeXq
	 HDaTNmvB3uHoYhSmK7NYmYqWXfVxqolAMKBUD5rD6MDFfa07/IB64nzw9jd/jya4YpzQp
	 Gahd+QzbAtwYsHCP7S7gf8XCEWcmxX0a0fxR/ufqmsjJeqbjn4RENnGWjrMOM5FcoQo/G
	 P+QHx53oLFWtuyyuDxQXguBLYJbMKdOpbROb5u/cQMJARcH3/ZsRZ0lbdQrB+yEr79uhO
	 FRcowbm+253bfmJzB2k+nWmAnsLu6P45CVPc2j3GWbW4ssHONDDjHV4qyesaaurQqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087734;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CZLnJFnUfPsBb2+OxiUEULun0zxc8zRfRPxHsCTd9rU=;
	b=y/wVhAmPn/3lrC+wcAQKTUw56ozzcBcP9AA07Luc8Qi1cXOytGSm90u9YJg4RJV32XOY
	 rrcmxri59Bxe03XJnK546XpJ1uC9nQs2nVGG6MxR3SW10Qpqn0ZLbx+LGRu69/QcSx+nG
	 aRMpDqlIAtDIRBu+cZ9K6D/ImyKMrU6nsO5l/74ekexi4tT5b9PgKZMzmPiQQWXLjRA8o
	 Vb12WB/vSBn6QE1lIFQrDub/I3QnzG29o1pU8KZqD/BWCr4OeNNiQuhnnFhhlrbBa2Z48
	 clOW2QqjJxIKm64eEbyedY4wKD1w7pUd2lksz1wplhuqsepV/0ZyLaKDWIxMA/hj6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=PHal828+;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81887606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 04:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81887606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=PHal828+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=CZ
	LnJFnUfPsBb2+OxiUEULun0zxc8zRfRPxHsCTd9rU=; b=PHal828+bdbP+AbZ6n
	oz4D5IKB6FvN/iC3GwSO5e8X5DCOkTdPRHIvXWunHKKVZdnJ+wfbwe9BkrGOtPzm
	cBNe23X1qH5E3dJoTJChv01X2/gGwj9WV1/ig7rrFO0utmnicigC/QRiZVz0J+ir
	Q7wD56EKZcMLn5M/Dd3R+GRHs=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3P3Duoyxr4YSUGg--.35384S2;
	Thu, 24 Dec 2026 12:47:44 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Felix Fietkau <nbd@nbd.name>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Vahagn Vardanian <vahagn@redrays.io>,
	Xiang Mei <xmei5@asu.edu>,
	linux-wireless@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH wireless v2] wifi: mac80211: unshare cloned skb before writing mesh header in fast xmit
Date: Thu, 24 Dec 2026 12:47:42 +0800
Message-Id: <20261224044742.1974856-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3P3Duoyxr4YSUGg--.35384S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zryfuw45Gr4UJw1ruFyUZFb_yoW8uw1rp3
	W5Kr98tw4kJr1xArZ5Ga1jvFWfW39Yya1fZrWkZFyav3Z0gF1qgrW8urW5t3WUAFZ5Ca4S
	vr4kJFn0ka4DurDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziWrW7UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxALkmsso-DJVQAA3W

When encapsulating a frame in ieee80211_mesh_xmit_fast(), the linear
Ethernet header and headroom should be private and writable before
pushing and writing the 802.11s mesh and RFC 1042 headers.

Currently, ieee80211_mesh_xmit_fast() only calls skb_share_check(), which
leaves skb->head shared when the skb has already been cloned (for example
during bridge flooding to sibling ports or AF_PACKET outgoing capture).
It then calls skb_push() and memcpy() in place, overwriting the original
12-byte Ethernet destination and source MAC addresses in the shared
linear buffer before __ieee80211_xmit_fast() runs ieee80211_skb_resize().
As a result, sibling clones forwarded to other bridge ports or delivered
to packet taps receive frames whose Ethernet MAC header has been replaced
by the 802.11s mesh and LLC/SNAP header bytes.

Call skb_ensure_writable(skb, ETH_HLEN) after skb_share_check() so shared
linear buffers are unshared while preserving zero-copy handling for
headerless clones whose header space is already writable.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU with mac80211_hwsim
on mainline v7.4-rc6.

Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
v2:
  - Add missing Signed-off-by tag and remove leftover note (thanks to
    Xiang Mei)
v1: https://lore.kernel.org/linux-wireless/20261212080444.1256687-1-pointerliu@126.com/

 net/mac80211/mesh.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..01d75b760d81 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -800,6 +800,11 @@ bool ieee80211_mesh_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	if (!skb)
 		return true;
 
+	if (skb_ensure_writable(skb, ETH_HLEN)) {
+		kfree_skb(skb);
+		return true;
+	}
+
 	skb_set_queue_mapping(skb, ieee80211_select_queue(sdata, sta, skb));
 
 	meshhdr = (struct ieee80211s_hdr *)entry->hdr;
-- 
2.43.0

