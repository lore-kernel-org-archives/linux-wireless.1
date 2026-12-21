Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845536;
	b=0pP7pt8Z9v0nw8pKIDgPrX0BNBdjFIQ63RR+slcm54r8bDrJRUXcxl6aeh2UZ4cmGUSI
	 vTE4utHyxep4PsfPwcK31N8vhuI/5rPc9x9ufUCB/FuJA/MtKJAVZOMksTE4NZe7/Y8rY
	 WaRoPuOD3kAjb8lTHVUfAFCPTm8xcgx7cO3nEKKHAUliXaZceApuuiixKNvWg0sjfYmkf
	 HklPgevk+hRYx3NzVnsaR4pfKS1eYTVVwBx2ip41U1rmfiv5y1WnHeJ2ph2fbL073YG2n
	 2n1+ygJ5TDIL9Wg4WvjPCnIVrMafU52bCwZCvbxga/VarKXKjjJYC42VljP8pKZLwTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845536;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EiJDzFICpG0fUOD3np7VmF7rmq0HpKaQQmsXDxgai+U=;
	b=WCxbKyvGFLsFgIOO17GFgZ52YCniz7qmOxqttxsapJKPdrVFgfEakFd1vz1vdwW+laaL
	 vECKnnwrhF+XovOkW0IpBmBLLZvStYN/qH24HLZX3BpeiSYhM4bvOfwiD8c1inelADfxq
	 Jcvs2k5imA5SkEv3ne5bhzfD5A/3LEKdTuZ0J4LbsTTFqgXyutDv+b5uHH1mq6yF/Ywxv
	 eeGENqeBu1gyd+urCBRl8f/X051ufnA+LOnyEAfC8PESERypveI4vvuq+TJnEAA22K/lv
	 51AbgseGrvuteBj1T8mjT4mTYdgSvHxSQeCxbluwO0W3qZn02riV2JhOWZAYLni35Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BD46606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 09:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAmDkgd8ihruis0AA--.10646S2;
	Mon, 21 Dec 2026 17:32:13 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wCHj5sc8ihr0R4WAA--.39776S2;
	Mon, 21 Dec 2026 17:32:12 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: linux-wireless@vger.kernel.org,
	jeff.johnson@oss.qualcomm.com
Cc: Quan Sun <m202672221@hust.edu.cn>,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] wifi: ath6kl: reset station aggregation state before freeing the vif aggr module
Date: Mon, 21 Dec 2026 17:32:11 +0800
Message-ID: <20261221093211.3056318-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IAEQrMAmDkgd8ihruis0AA--.10646S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxur4fKr15KrykAF43Ar1kZrb_yoW5AryrpF
	43tas7tF4DJrWUKr4Sya109F9Ykan3Ga1a9F1Ika4rZas8Jr1FyF4j9Fy5Ka48Kr18Gr1I
	qw4jqr98JF95Wa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26F4j6r4UJwAv7VCjz4
	8v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4UJwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcV
	Cjz48v1sIEY20_GFW3Jr1UJwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJw
	CI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU51a0PUU
	UUU==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

ath6kl_cfg80211_vif_cleanup() calls aggr_module_destroy(vif->aggr_cntxt),
which frees both the vif's struct aggr_info and its ->aggr_conn.  It only
resets that per-vif connection, not the per-station ones.

Each associated station has its own ar->sta_list[].aggr_conn, and
aggr_conn_init() bound it to the vif module at association time:

    aggr_conn->dev = vif->ndev;
    aggr_conn->aggr_info = aggr_info;

Nothing clears those pointers when the module is freed, so every station
that was added while the vif existed keeps a dangling ->aggr_info, and
its reorder timer may still be armed.  When the timer fires,
aggr_timeout() -> aggr_deque_frms() -> aggr_slice_amsdu() reads
p_aggr->rx_amsdu_freeq out of the freed struct aggr_info and uses the
skb pointers it finds there; the frames still held in the reorder queues
are also handed to the freed netdev through ->dev.

This was reachable only through ath6kl_stop_txrx() at unbind until
"wifi: ath6kl: don't take RTNL in del_virtual_intf" made
ath6kl_cfg80211_vif_cleanup() actually run for a routine
NL80211_CMD_DEL_INTERFACE, so the free now happens while the SDIO RX
pipeline and the station state are still live.

Reset the per-station connections that are bound to this vif module
before destroying it, mirroring what ath6kl_stop_txrx() already does.
aggr_reset_state() deletes the reorder timer and clears the TID state, so
neither the timer nor an incoming frame can reach the freed module
afterwards.

Fixes: 97aab70a03df ("wifi: ath6kl: don't take RTNL in del_virtual_intf")
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..9568e1fb3 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -3646,6 +3646,22 @@ void ath6kl_cfg80211_vif_cleanup(struct ath6kl_vif *vif)
 {
 	struct ath6kl *ar = vif->ar;
 	struct ath6kl_mc_filter *mc_filter, *tmp;
+	int i;
+
+	/*
+	 * The per-station aggregation connections bound to this vif keep
+	 * pointing at vif->aggr_cntxt through ->aggr_info, and their reorder
+	 * timers may still be armed.  Reset them before the module is freed,
+	 * the same way ath6kl_stop_txrx() does before tearing the vifs down;
+	 * otherwise aggr_timeout() or an incoming aggregated frame would
+	 * dereference freed memory.
+	 */
+	for (i = 0; i < AP_MAX_NUM_STA; i++) {
+		struct aggr_info_conn *conn = ar->sta_list[i].aggr_conn;
+
+		if (conn && conn->aggr_info == vif->aggr_cntxt)
+			aggr_reset_state(conn);
+	}
 
 	aggr_module_destroy(vif->aggr_cntxt);
 

base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
-- 
2.43.0

