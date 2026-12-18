Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608464;
	b=2q0Ewt2AqLCJmn1UXY+vbgdUp2/qWooG8kevKQK4bCK2FTVn2zQzqvMPwPf5Rur3TrTZ
	 k9B4lCXIn/G62FrlxQIp2urGhAIYJzq/K5yTozseyEe9Qc9o56/XYhqx+s5GV8ghjO/19
	 Oa2hTQt1DXfAvd3E4PVmm37DQfQnomCzTqadtFQFW3Etk7tAOqnqX8gjMBrcVSA4vaE6N
	 yBnpYs4X1YNuFSnc45EcZhRlt7NjXOCO2pZYUGZ8MkHCb9Rrf6sOtIaMNJKgXbiFk3xQP
	 SYWkQey/Ujmv9t2AUmWlNfN0Gfgrn5k11NI4LRQULr0PPQbKhFsdFedkrzAP5uNsarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
	b=fMKROruza00sB/IVQqInluuHD1pgkS1hcJftDP0kU9wWxrro4Q0SGBHl36gCy58T2O8l
	 XOz1yiSwTAby1ofcFd2UZPP66dVMXmwbRzRXbSXLAgZ2UnL0HhKrYJrkVWWh1cRuJhwMb
	 edT8SkDYJAJ8UGQHhH4Cq8W9OpTtdfQBbnFnA3NJGKP3RQaE9lAMaI9o0dOGBGojoSt0l
	 zMY1al37aM/UYpsORgrtj99m3oaA4Qtcflok55F3xIPhwpFbqMgqfg+i5IZwu34TB6BwB
	 m05UItwCW0PGq/qJhE6RFwcQVWzKJPNUO40blszqXAopM02HHtjmtVF6B0W3f3gwooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p1zPi/nj";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BCB606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 15:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BCB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1zPi/nj
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56bf0629c1so134628166b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 07:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608463; x=1798213263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=p1zPi/nj6IUaHbvlMjgOfZBEWxYez864wDCLUpfTF8davTUm7g3jUfbrK82AFqyYvK
         WL1rxu5Jw72HWdkja9BSKfKaEN7XQXznFBVZVW4UZPY2KaxraB1ske/nmeKoc6YUstqs
         /glMZKR6ghxidBsqhQ6mmRCwkhsmpAtOGIhDGs+jEgiNelYatq2AdqvkCiidE6gI35Mz
         AEKS7XKY5aiNvJYt0woMwpl6kjcYH8KBM/i/T6ev7JhCjV+UjFxJQ1g7oyJuqY5sxIa7
         MiB+gQlY56kecbkXxzbo5uTy7j6z8bMhXvCxB9HhMZD7Y11FHWpwMMiRlT3z591aLYc2
         olkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608463; x=1798213263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=zVosvGpA6talGpG9zoChh4NJiVkmkLmPkd9bldVQhzmmepRE8GApkXaNnKprMWAMkc
         PnJJHtX5sU+led8zPbjanorxIoeSrJG/5QiNx4Z7bN3Y7zGay/Tcdbln1GpYEU54MVdx
         Ur+8OBwlLDNiqCV3ko4Fa8Jm+Ko1W7XJOjw4xzplgMJdg72Sgf1rdhSbBLEBc8zOcegi
         rhR1b0qTNFgg2kz4hfAVHcsYBC/7HgYmTJSz/naLBo8zktse5piDQKdzH4NJ+GnkwAZD
         6W9FAcblGKhJ0Fra+s1aogGt7BfPHupT8vg9hWrY8U6Lnl+5G2sIPBshqNi2LcXTPIJK
         TpUA==
X-Gm-Message-State: AB4q+uEYajbqYrIt9/OpE5T6ESCshTBGVLsiCCo66LErsxeLJJ8TED/t
	RICakKp1pIxyRvLW9tu3tHysnOjEpzNv4vlrtgRW4/eVbcNVp7RcxcQlyqDNY0fN
X-Gm-Gg: AZFdTZcXYgIkuPnSwJbh9iIxODaQPciGxKo28DO4C51w80ahQ6q2IDuqLTxVe92Rb/r
	DYr/N8ZbxVMqnpc4Meq4B+pIKujgFTIH+8wJJsHDNxydiz1uQ1ncbGRkvszzDGJZU19t9fvRtjf
	CsDcymGn9Vcr5GCXBAZMgu8zmm7CpITya+q8lWxz996qCUJO3Vn+nUMKgZxXLThYkLj7Otrsvmp
	wIS6YA0loNwLsWqxu4WtwzopRVndhouWzsN/FAtLlv85ixND+ks9NFS2eB9mVE/FYrHq3S4dme1
	NIqZ4PhO8n2xlCl8q1L74P8SvMw48HzLtJVixHnO06WNYopGMxFa+JSGc7ZC7o7JJAUcJQL8agb
	g4kGICV6zEPgT6dYZSCX4dkg/OMJSc/dPQCen8JM7UeP6n2YXbbodSuhJa00mn/4VMHMekZyOOh
	+0ZJSI02w02wFeZLnFR1rG7am9snYhKgIN0A3N6v/j/kNmf3GUCeBf5m8kO3uQkByhM7xnhdIo3
	Wm1Gws/alp4Dlro+2lgTcuIfH6LU6qEwSUdrikWy9r5REdiCb8hlsViVgyuXTekNFtHzyCfxa5L
	6m+bs66JJSQMj+adTfEdRSp8BHYh4PUsjR+DycHvGBhVzWJiFqCUIdmFMj/Jku/EbVYD+r5OYEy
	S
X-Received: by 2002:a17:906:7956:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5990f42a66mr22012066b.11.1797608462507;
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c089cd56sm64587766b.44.2026.12.18.07.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next] wifi: brcmfmac: flowring: return an invalid flowid when no ring is free
Date: Fri, 18 Dec 2026 16:41:00 +0100
Message-ID: <20261218154100.558614-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

brcmf_flowring_create() returns -ENOMEM, as a u32, when every flowid is
in use or the ring cannot be allocated, while its caller,
brcmf_msgbuf_flowring_create(), checks only for
BRCMF_FLOWRING_INVALID_ID. It then queues the creation of a ring with
flowid 0xfffffff4, whose worker writes the DMA address of the new ring
to flowring_dma_handle[0xfffffff4], and brcmf_msgbuf_tx_queue_data()
queues the frame to flow->rings[0xfff4], as brcmf_flowring_enqueue()
takes a u16 flowid. Neither index is inside its array.

Return BRCMF_FLOWRING_INVALID_ID in both cases, the value its caller
checks for. brcmf_netdev_start_xmit() then drops the frame.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    Compile-tested only: the mainline driver does not run my BCM43684 (it
    needs the BCA host interface, about 60 patches that are not upstream).
    My tree has carried the same change since November, as part of a lock
    for the ring table; I did not fill the table on purpose to see it.
    
    This does not depend on the v3 of "wifi: brcmfmac: delete the flowrings
    of an AP that stops or goes down", which also touches
    brcmf_flowring_create(); the two apply in either order.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..b75b18f29e33 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -143,11 +143,11 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 				break;
 		}
 		if (i == flow->nrofrings)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		ring = kzalloc_obj(*ring, GFP_ATOMIC);
 		if (!ring)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		memcpy(hash[hash_idx].mac, mac, ETH_ALEN);
 		hash[hash_idx].fifo = fifo;

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

