Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757146;
	b=0wpw45AOkXUKGN1L67iejHS06vWCEZnWdJL3IEtTq+ENJqCgkTdN933WeiO6AWvqTp/0
	 LGwl+6JK8QUEDL+piqhRukXTjr2Fo1k4q62ScEQDbmvLc3B0tCrLFi8BTtTcFejqXiKPj
	 MLxgGMXiip/Zc/KSUojXxPUT/BtykM/ONddCZwpkBiWgwIDugHfuToJ0o2dEajb/6UdqG
	 u2l0yN9gkM/MbjnyEKbqTyfCzImNTZnDJaCGCXWFc6A58ugk3qYq7Kn+p2RpHGnCRMpYP
	 rgJ1GqhxqlPJNfAkpg7LOSlQL6pPqCAtIwk57gOfDQCP8Uh5+nJX09kND7hobpNZ1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1iwM4jFQ4kxTERswtf/pfTikCAWKQqRWYWI4OJrD4/s=;
	b=mvISYnG9PNnSxHp06GLxoDemU/b2RdwhCZE3ImSQsY/Fk68B2po0WB1ScWLZJlcY5oE3
	 c/ratd2fdoSFuMK9Ror2bVYPNCKDPKT/vVMHgiMywHlGZY0dqaJ5Xn9mkTRpKgvkUVSp9
	 7hXUS1xDUd8ermofpqV/1HYADyAj9ncb/iRJKdScTRiB7SF7EZyJfhpPrlZ21viSC53UM
	 CORuhr1MGpHYQh4cgM12PQH4wxaQr0il2PKXIyhct5cXzbCtfTjxEDvkO2FtxN5b0rV/l
	 R0pNODcPMP2OmqWpummaBzb1WfL8HEhpI2xa7lfM2yDGsUPBqWrZUD4iYpDdJg2K5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jrfbKjU3;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40156606A335
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 19:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40156606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jrfbKjU3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796757143;
	bh=E5shhuVVDgosGMgz5R1jZV1o+xpEq3vRraqphKj++Pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jrfbKjU3Glcby4yWn2n7AZQ2bA5o1rP/2YqtCttSrQk6IIxnVtBq5czMoskBPNTbF
	 4Ev3gELuGPg3vBZZZ1X0N8nqXfj1d+kLjC53j/Bd2wE0eu9qQTsY5MosliID4u7GI2
	 IFwO3mUhvTfjCUkKn2Hxff0OUASckbceX/qIHlmKSqFXHAUlSZHChX3dTFgaEHZBNh
	 jlf6JQ2RhO3YKwpySfJINwJpczYD6RI1/1DqpnFHm3YDXstsWAyqzJVqhmWzVzNp5I
	 ERyzxT/VLcKPom/2VnfCZqnH554IRSguYZXkiodUrTJJcfXpPtbpjzmoALEAOEp9T+
	 EIKXm7fVFkFtw==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 30E0717E0E71;
	Tue, 08 Dec 2026 20:12:23 +0100 (CET)
From: Robert Beckett <bob.beckett@collabora.com>
Date: Tue, 08 Dec 2026 19:12:09 +0000
Subject: [PATCH rtw-next v2 2/3] wifi: rtw88: drop hardware-decrypted
 frames with an implausible CCMP PN
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-bob-rtw-next-pn-guard-v2-2-8bf529dfa26f@collabora.com>
References: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
In-Reply-To: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Po-Hao Huang <phhuang@realtek.com>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, matthew.leach@collabora.com, 
 kernel@collabora.com, linux-wireless@vger.kernel.org, 
 Robert Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

A Steam Deck LCD (RTL8822CE) on some 5 GHz APs goes to "limited
connectivity" during large downloads. The device occasionally delivers a
hardware-decrypted frame, with no CRC or ICV error and a well-formed CCMP
header, whose PN is far beyond the transmitter's sequence (in the field:
the low 16 bits follow the sequence, the upper 32 are garbage). mac80211
stores that PN as the key's replay counter and then drops every genuine
frame as a replay until the next rekey. The previous patch only catches
frames whose CCMP header is malformed.

The device also reports some frames whose CCMP MIC failed as decrypted
without error: with a wrong key installed, a few percent of the MPDUs from
the 3rd-7th of an A-MPDU on come up with neither the ICV error nor the
software-decryption bit set. So a frame's PN cannot be trusted just
because the hardware passed it.

A transmitter numbers all frames under a key from one PN counter shared by
every TID, so a genuine frame can only be ahead of the highest PN received
under that key by the frames lost in between. Track that PN for each CCMP
key in the security CAM, starting from mac80211's RX sequence counters when
the key is installed, and drop a hardware-decrypted frame that jumps more
than 2^24 beyond it. Group frames find their key by the key ID in the CCMP
header, pairwise frames by the transmitter address. A dropped PN never
becomes the reference. To cope with APs that announce a wrong group RSC, a
run of jumping PNs that keep increasing in small steps is accepted as the
real sequence; garbage PNs, and retransmissions of one, do not form such a
run.

The dropped frame is just skipped on PCI, USB and SDIO, through a new
pkt_stat->drop, as an error return would abort the rest of a USB or SDIO
aggregate.

rtw89 has a similar workaround for abnormal PNs from some AP firmwares,
see commit bda294ed0ed0 ("wifi: rtw89: Drop malformed AMPDU frames with
abnormal PN").

Tested on a Steam Deck LCD by corrupting the CCMP header of received
frames the way the field's frames are: without this patch one such frame
stalls the link; with it the frame is dropped and throughput (~770 Mbit/s,
VHT80 2SS) is unaffected, including when the corrupted frame is the first
one under a new key.

Link: https://lore.kernel.org/linux-wireless/20261016191100.1781056-1-bob.beckett@collabora.com/
Signed-off-by: Robert Beckett <bob.beckett@collabora.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c |   2 +
 drivers/net/wireless/realtek/rtw88/main.c     |   1 +
 drivers/net/wireless/realtek/rtw88/main.h     |  14 +++
 drivers/net/wireless/realtek/rtw88/pci.c      |   2 +-
 drivers/net/wireless/realtek/rtw88/rx.c       | 137 ++++++++++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rx.h       |   4 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |   5 +
 drivers/net/wireless/realtek/rtw88/sec.c      |   3 +
 drivers/net/wireless/realtek/rtw88/usb.c      |   3 +
 9 files changed, 170 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index e2fe5e303bae..a90d73f87def 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -14,6 +14,7 @@
 #include "debug.h"
 #include "wow.h"
 #include "sar.h"
+#include "rx.h"
 
 static void rtw_ops_tx(struct ieee80211_hw *hw,
 		       struct ieee80211_tx_control *control,
@@ -676,6 +677,7 @@ static int rtw_ops_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		key->hw_key_idx = hw_key_idx;
 		rtw_sec_write_cam(rtwdev, sec, sta, key,
 				  hw_key_type, hw_key_idx);
+		rtw_rx_pn_guard_set_key(rtwdev, vif, sta, key);
 		break;
 	case DISABLE_KEY:
 		rtw_hci_flush_all_queues(rtwdev, false);
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..56d0b6044f26 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2195,6 +2195,7 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 	skb_queue_head_init(&rtwdev->tx_report.queue);
 
 	spin_lock_init(&rtwdev->txq_lock);
+	spin_lock_init(&rtwdev->rx_pn_lock);
 	spin_lock_init(&rtwdev->tx_report.q_lock);
 	spin_lock_init(&rtwdev->hiq_lock);
 	rtwdev->hiq_budget = RTW_TX_HIQ_BUDGET_MAX;
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..2d403a81285d 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -639,6 +639,16 @@ struct rtw_tx_pkt_info {
 	bool bt_null;
 };
 
+/* CCMP PN tracking for the key in one security CAM entry */
+struct rtw_rx_pn_guard {
+	u64 pn;		/* highest PN accepted, see rtw_rx_pn_guard() */
+	u64 run_pn;
+	u8 ta[ETH_ALEN];
+	u8 run_len;
+	bool valid;
+	bool group;
+};
+
 struct rtw_rx_pkt_stat {
 	bool phy_status;
 	bool icv_err;
@@ -646,6 +656,7 @@ struct rtw_rx_pkt_stat {
 	bool decrypted;
 	bool is_c2h;
 	bool channel_invalid;
+	bool drop;	/* rejected by the PN guard, don't pass it on */
 
 	s32 signal_power;
 	u16 pkt_len;
@@ -2081,6 +2092,9 @@ struct rtw_dev {
 	struct rtw_fw_state fw;
 	struct rtw_efuse efuse;
 	struct rtw_sec_desc sec;
+	struct rtw_rx_pn_guard rx_pn_guard[RTW_MAX_SEC_CAM_NUM];
+	/* protects rx_pn_guard between key changes and the RX path */
+	spinlock_t rx_pn_lock;
 	struct rtw_traffic_stats stats;
 	struct rtw_regd regd;
 	struct rtw_bf_info bf_info;
diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d961e25b45a7..4d1b17ee08cf 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1092,7 +1092,7 @@ static u32 rtw_pci_rx_napi(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
 		rx_desc = skb->data;
 		ret = rtw_rx_query_rx_desc(rtwdev, rx_desc,
 					   &pkt_stat, &rx_status);
-		if (ret)
+		if (ret || pkt_stat.drop)
 			goto next_rp;
 
 		/* offset from rx_desc to payload */
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index 2bf53da7c6f5..92a35dd9ab10 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -2,6 +2,8 @@
 /* Copyright(c) 2018-2019  Realtek Corporation
  */
 
+#include <linux/unaligned.h>
+
 #include "main.h"
 #include "mac.h"
 #include "rx.h"
@@ -268,6 +270,7 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 #define RTW_CCMP_RSVD_OCTET	2
 #define RTW_CCMP_KEYID_OCTET	3
 #define RTW_CCMP_EXT_IV		BIT(5)
+#define RTW_CCMP_KEYID		GENMASK(7, 6)
 
 static bool rtw_rx_ccmp_hdr_valid(struct rtw_rx_pkt_stat *pkt_stat,
 				  struct ieee80211_hdr *hdr)
@@ -287,6 +290,137 @@ static bool rtw_rx_ccmp_hdr_valid(struct rtw_rx_pkt_stat *pkt_stat,
 	       (iv[RTW_CCMP_KEYID_OCTET] & RTW_CCMP_EXT_IV);
 }
 
+static u8 rtw_rx_ccmp_keyid(const u8 *iv)
+{
+	return u8_get_bits(iv[RTW_CCMP_KEYID_OCTET], RTW_CCMP_KEYID);
+}
+
+static u64 rtw_rx_ccmp_pn(const u8 *iv)
+{
+	/* PN0-PN1, then the reserved and key ID octets, then PN2-PN5 */
+	return get_unaligned_le16(iv) | (u64)get_unaligned_le32(iv + 4) << 16;
+}
+
+#define RTW_RX_PN_GUARD_JUMP	BIT_ULL(24)
+#define RTW_RX_PN_GUARD_RUN	8
+#define RTW_RX_PN_GUARD_STEP	BIT_ULL(16)
+
+/* called once the key is in its CAM entry, key->hw_key_idx */
+void rtw_rx_pn_guard_set_key(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
+			     struct ieee80211_sta *sta,
+			     struct ieee80211_key_conf *key)
+{
+	struct rtw_rx_pn_guard *pg = &rtwdev->rx_pn_guard[key->hw_key_idx];
+	struct ieee80211_key_seq seq;
+	u64 pn = 0;
+	int tid;
+
+	if (key->cipher != WLAN_CIPHER_SUITE_CCMP)
+		return;
+
+	for (tid = 0; tid < IEEE80211_NUM_TIDS; tid++) {
+		ieee80211_get_key_rx_seq(key, tid, &seq);
+		pn = max(pn, get_unaligned_be48(seq.ccmp.pn));
+	}
+
+	guard(spinlock_bh)(&rtwdev->rx_pn_lock);
+	pg->pn = pn;
+	ether_addr_copy(pg->ta, sta ? sta->addr : vif->bss_conf.bssid);
+	pg->group = !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE);
+	pg->run_len = 0;
+	pg->valid = true;
+}
+
+void rtw_rx_pn_guard_clear(struct rtw_dev *rtwdev, u8 hw_key_idx)
+{
+	guard(spinlock_bh)(&rtwdev->rx_pn_lock);
+	rtwdev->rx_pn_guard[hw_key_idx].valid = false;
+}
+
+static struct rtw_rx_pn_guard *
+rtw_rx_pn_guard_find(struct rtw_dev *rtwdev, struct ieee80211_hdr *hdr,
+		     const u8 *iv)
+{
+	struct rtw_rx_pn_guard *pg;
+	int i;
+
+	if (is_multicast_ether_addr(hdr->addr1)) {
+		/* group keys use the CAM entry of their key ID */
+		pg = &rtwdev->rx_pn_guard[rtw_rx_ccmp_keyid(iv)];
+		if (pg->valid && pg->group &&
+		    ether_addr_equal(pg->ta, hdr->addr2))
+			return pg;
+		return NULL;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(rtwdev->rx_pn_guard); i++) {
+		pg = &rtwdev->rx_pn_guard[i];
+		if (pg->valid && !pg->group &&
+		    ether_addr_equal(pg->ta, hdr->addr2))
+			return pg;
+	}
+	return NULL;
+}
+
+/*
+ * A run of jumping PNs that keep increasing in small steps is the
+ * transmitter's real sequence, e.g. after an AP announced a wrong group RSC.
+ * Garbage PNs do not form one, nor do retransmissions, which repeat a PN.
+ */
+static bool rtw_rx_pn_guard_run(struct rtw_rx_pn_guard *pg, u64 pn)
+{
+	if (pg->run_len && pn > pg->run_pn &&
+	    pn - pg->run_pn <= RTW_RX_PN_GUARD_STEP) {
+		pg->run_pn = pn;
+		if (++pg->run_len < RTW_RX_PN_GUARD_RUN)
+			return false;
+		pg->run_len = 0;
+		return true;
+	}
+
+	if (!pg->run_len || pn != pg->run_pn) {
+		pg->run_pn = pn;
+		pg->run_len = 1;
+	}
+	return false;
+}
+
+static void rtw_rx_pn_guard(struct rtw_dev *rtwdev,
+			    struct rtw_rx_pkt_stat *pkt_stat,
+			    struct ieee80211_hdr *hdr)
+{
+	struct rtw_rx_pn_guard *pg;
+	const u8 *iv;
+	u64 pn;
+
+	if (!ieee80211_is_data(hdr->frame_control) ||
+	    !ieee80211_has_protected(hdr->frame_control))
+		return;
+
+	/* rtw_rx_ccmp_hdr_valid() checked that the CCMP header is there */
+	iv = (u8 *)hdr + ieee80211_hdrlen(hdr->frame_control);
+
+	guard(spinlock_bh)(&rtwdev->rx_pn_lock);
+	pg = rtw_rx_pn_guard_find(rtwdev, hdr, iv);
+	if (!pg)
+		return;
+
+	pn = rtw_rx_ccmp_pn(iv);
+	if (pn <= pg->pn)
+		return;
+
+	if (pn - pg->pn > RTW_RX_PN_GUARD_JUMP &&
+	    !rtw_rx_pn_guard_run(pg, pn)) {
+		pkt_stat->drop = true;
+		dev_warn_ratelimited(rtwdev->dev,
+				     "dropping frame from %pM with CCMP PN 0x%012llx, expected about 0x%012llx\n",
+				     hdr->addr2, pn, pg->pn);
+		return;
+	}
+
+	pg->pn = pn;
+}
+
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status)
@@ -359,6 +493,9 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 		pkt_stat->decrypted = false;
 	}
 
+	if (pkt_stat->decrypted && enc_type == RX_DESC_ENC_AES)
+		rtw_rx_pn_guard(rtwdev, pkt_stat, hdr);
+
 	rtw_rx_fill_rx_status(rtwdev, pkt_stat, hdr, rx_status);
 
 	return 0;
diff --git a/drivers/net/wireless/realtek/rtw88/rx.h b/drivers/net/wireless/realtek/rtw88/rx.h
index 74359f641c76..ce194fa96890 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.h
+++ b/drivers/net/wireless/realtek/rtw88/rx.h
@@ -48,6 +48,10 @@ void rtw_rx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status);
+void rtw_rx_pn_guard_set_key(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
+			     struct ieee80211_sta *sta,
+			     struct ieee80211_key_conf *key);
+void rtw_rx_pn_guard_clear(struct rtw_dev *rtwdev, u8 hw_key_idx);
 void rtw_update_rx_freq_from_ie(struct rtw_dev *rtwdev, struct sk_buff *skb,
 				struct ieee80211_rx_status *rx_status,
 				struct rtw_rx_pkt_stat *pkt_stat);
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41b172..f614c6544bfb 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1387,6 +1387,11 @@ static void rtw_sdio_rx_skb(struct rtw_dev *rtwdev, struct sk_buff *skb,
 			    u32 pkt_offset, struct rtw_rx_pkt_stat *pkt_stat,
 			    struct ieee80211_rx_status *rx_status)
 {
+	if (pkt_stat->drop) {
+		dev_kfree_skb_any(skb);
+		return;
+	}
+
 	if (pkt_stat->is_c2h) {
 		skb_put(skb, pkt_stat->pkt_len + pkt_offset);
 		rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
diff --git a/drivers/net/wireless/realtek/rtw88/sec.c b/drivers/net/wireless/realtek/rtw88/sec.c
index ce46e5b4a60a..24d0961e1d45 100644
--- a/drivers/net/wireless/realtek/rtw88/sec.c
+++ b/drivers/net/wireless/realtek/rtw88/sec.c
@@ -4,6 +4,7 @@
 
 #include "main.h"
 #include "sec.h"
+#include "rx.h"
 #include "reg.h"
 
 int rtw_sec_get_free_cam(struct rtw_sec_desc *sec)
@@ -88,6 +89,8 @@ void rtw_sec_clear_cam(struct rtw_dev *rtwdev,
 	u32 command;
 	u32 addr;
 
+	rtw_rx_pn_guard_clear(rtwdev, hw_key_idx);
+
 	clear_bit(hw_key_idx, sec->cam_map);
 	cam->valid = false;
 	cam->key = NULL;
diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index caf0a303f54e..77d2f470538b 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -725,6 +725,9 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				break;
 			}
 
+			if (pkt_stat.drop)
+				goto skip_packet;
+
 			skb = alloc_skb(skb_len, GFP_ATOMIC);
 			if (!skb) {
 				rtw_dbg(rtwdev, RTW_DBG_USB,

-- 
2.55.0

