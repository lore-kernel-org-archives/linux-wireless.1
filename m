Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482906;
	b=xXqLFK6IY0drJWweiCtYS6JIMf5mvyB5fzJHz91b9DW7LfU+ZaWriFqqNl/hljduMn1V
	 aOHiGcrEVT7EZ9E2j5rxpXywHXHBpMZXQ8Crq8GlzxMquFhYtBcFxBKaW6oD77Vpk2KK6
	 w97vXiPbZGGYOAVbLssRqzmuv9+pIt5jb15C6AYjUZyzaEvPlkX3QuKaw51k70sd68fZd
	 taQAdIy0uvE/9QgCftMfD0wvRSnzbpxqESCql/pV+IZIXXHAEzEHJ9ZrkL19GaLWr7zTv
	 QpNS3K29qw4Vvwi+GzAgbZQV8nyXCjFnQaXVB0dyhwKBo1Xkh/pnlYSKqvjM5uzH1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xp1kPe+dgJ6xuaT3nq6dwKDsk7IuA49o9ZGG396d084=;
	b=s/XvPqR0KGkBO6wDImP5+uVQzDgoD1qC4aM6Wm71smzb+POUbbz2GDNZWHd8NO+w5eVi
	 BSeMTu8vUaHrl7OBZQwCwNWYnQytAVD9rM7ztd6rVPp6iCZAsFp8Hs/H7VW8MYq69cVAK
	 tExe7XLQ/hW78fYEqWExCu6U0lr1WcvPXIGg4BOQkmZRwVg/M8nhucErsnimajMqKtaMb
	 76piY1cGroDXyBaA7RPDW/1u6tBL17oPBm0JYKimdgf/OsD7sx+m7kbZos/6uFDLI0nkB
	 uaAEHibYNtHPyZLJNJlPOhzoin+rxdS6MmIi5qSLKIj0rvHxzGHhVD5EckYL3VE/9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw00DQHG;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BD6606A335
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 18:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BD6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw00DQHG
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so3675543c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 10:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482905; x=1799087705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xp1kPe+dgJ6xuaT3nq6dwKDsk7IuA49o9ZGG396d084=;
        b=Vw00DQHGy+n4ZxWZdN2DPnFpku8A3Mipc+tm6DNI62xx1plmnSbJFGpCaPJ8p8C0Ae
         VX3LeReohYH0N9zCjsxRTT/m2ShhBv39iuA00OWd2leDiDbktRaIW2hm69vU+AFQVyIw
         yQ7sBXApprlXnt1ysuD2V9Oxaz9hePuLVQW5d7cjrWkWnn1S7vAP637MJH1JW9CtTfAX
         qFNHZQ76ygQDTHMUo7/HgBcr/ct44Yf5uaODvG01KXjjoHhIxAQVcn+vV7qDdk3jadYC
         jm7MUm9bvQ40inJv0tOxsNOwXKtkK/MAE5tpPLL+582JQmuKCtrd7tFpHNrMMYY1K0Lp
         1PpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482905; x=1799087705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xp1kPe+dgJ6xuaT3nq6dwKDsk7IuA49o9ZGG396d084=;
        b=1pvTdNWhiycekc+pmGLdnv0Sm7EoMRjc+xgtGXBAa6+agUOrVpMqQD6sqUV+EYaeCX
         Vls+RosYi0PATpaupKyZJxmSiMUJxTRrjBnLZ+B48rXIqsVbyzW44QV2adLq1tpxtAfr
         EbFLpBPGvjjScJiqpdQ/KzRirKzGI7yuRny4itELeVkEEyV8/Gcl206cBCWZMM5gUtWB
         c95jMF7QC1ZbSPzL7sAk7tVdnTslF/54lfMHXVFKf21F3NFKF16qdIMqot0bUA72VIOp
         hsJekTIzCC/A5QKX7jUURxu1J1GzRZbcoQM3pChACV1BwXHMxK0x86ZP44gy46lItQjr
         48Wg==
X-Gm-Message-State: AB4q+uE0EzKDo/lf0dfhJ0npPt44UUrceS7cCrbVtWFb4Dj610vmtauL
	f5fOMM1eOMUgCuTbpk29uZSgyFcB5QN5+Iw3cvxgri0yJ4fjEmuF3wyz
X-Gm-Gg: AZFdTZdV9mpJdZMZnxU26b9jZPgIvZYhvpIkCYHx/K7s4vYgDZ1rPF4nnGysOOYV4jV
	J9raOp3v/asInBDdzldpqzbK7RktntVvfhCblo/+IO/agBoi2Xq9Fg3jqbXZpdzuyhIlOew43Kw
	m3SiHRLT26kELoUPgv3jDXfViWUnqbjooLRxlUjwdMelErwkuy4iKG59fhspiXyCYG+7/LiXcvn
	DNdEZhknvz5OcAUP8QI5c7Tb65tr4Y7u2Mib+YxL6R3HjCHLcKrzAIjBw72K+UGQZfD7e2Mj3ef
	JBdHmU782r7EReA5lL+hW2r4yvfBUDLR65EvmVAZYXL6ZDGKYrEsO10P2t7Ta2lKYjn44FakSNw
	3UEzRnyZY+xI0AJMJi4bNqyh8e0DQA70jqfbVhGISNWhczl4SIEM4hGQOddxxvHAIOE48/Rn/tz
	aq6FCkx2VC93ETcQlNpYD7ndcn2PpV/8lhIAzEYth/5PaCTxCgW0FPjFLbNmt3VEJd+4Htcq3T8
	jnJzKps93Pi7HJaunllPNQVHvZa/FhK3XWgT/0aRYbd7J82XgVwI2mtWGUbGhBBKejDO1CfNZwn
	sx3wTL2Qm0khDLeCGeC4m9tZ0swVApi4J8BLNCT9YQhScfunLlbofxtPamHMLV5xoVL6Ms3OH8w
	=
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr17554234c88.16.1798482904772;
        Mon, 28 Dec 2026 10:35:04 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm96773727c88.11.2026.12.28.10.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:35:04 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211_hwsim: read skb->len before queueing to pending
Date: Tue, 29 Dec 2026 02:35:00 +0800
Message-ID: <20261228183500.2755518-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Once my_skb is on data->pending, a TX status reply (netlink or virtio)
can dequeue and free it, so reading my_skb->len after queueing it is a
use-after-free:

  BUG: KASAN: slab-use-after-free in mac80211_hwsim_tx_frame_nl+0x12b8/0x12c0
  Read of size 4 at addr ff1100000ec39070 by task kworker/u8:4/68
  Call Trace:
   mac80211_hwsim_tx_frame_nl+0x12b8/0x12c0
   mac80211_hwsim_tx+0x1577/0x26e0
   ieee80211_hwsim_wake_tx_queue+0x157/0x1f0
  Freed by task 2334:
   kmem_cache_free+0x129/0x510
   ieee80211_tx_status_skb+0x26b/0x350
   ieee80211_handle_queued_frames+0x11f/0x1f0

Update the TX statistics before queueing the skb.  Found by fuzzing.

Fixes: 2155c3f82327 ("mac80211-hwsim: add ethtool stats support")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 4703b6fc32..8b3b7e6667 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -1766,10 +1766,11 @@ static void mac80211_hwsim_tx_frame_nl(struct ieee80211_hw *hw,
 			goto err_free_txskb;
 	}
 
-	/* Enqueue the packet */
-	skb_queue_tail(&data->pending, my_skb);
 	data->tx_pkts++;
 	data->tx_bytes += my_skb->len;
+
+	/* Enqueue the packet */
+	skb_queue_tail(&data->pending, my_skb);
 	return;
 
 nla_put_failure:
-- 
2.49.0

