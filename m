Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008376;
	b=2ngYt60GKqLpdWrmlf0B68eOLOpfqV3OP6u+TiBEzxVbd/n8npWS8//O3SzMH6zooz4D
	 Z010dt+MxAI6ZGTYlWYCSRKrF/VoDjMSYWPpFNXOzlV55q2CZ9JSk+epvHIi/uykFuJbM
	 t9tg+z98zoKuMVbK+KxzVoIrz7H2O2dX4pXiBNYVW7Fd97SGgzzHOjRzSKTmDAu8A5Kvm
	 hZZlT6FfHR7ku5nXcB/DZymMfNYCyjwuhFkImVECmCtJkvuwwp+WhopMKIk/va2OpXYCP
	 kLGNr0QeSlih6XoOZnrP+dbdnUuKmvmp/Hd/LNQXUAF9kVMtBXbYJB5hU1hx4rY4Spw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=;
	b=VdiBb3OZiog14B6E9btb9pGPCpKYRuoGGenUGd7qkICuOjmBleXrt2wlKqpJnQutxOmW
	 n82UpaZUB6MdJ2ESGPmViD0kufZDKTqcBs5bQ8psg1v2oJXe/+wVsY/XxzlcEh8Wk82CT
	 VkoA6fCctDMhlDUNJFqZJfKBoY9UN0r2EnFlh2aHNTrIRUX5U0UnHPES2QvkqUc94iwp/
	 hoHMASPHMwi3vvYPCLlkt+TtgIU94S13m2prWXCBrn84w14yxgoOYKDDBeg9Jy9UDOT08
	 nutVfruZ+30I6G1GutuVsj/e1DQAYaGKlS4luiFx0+57QtVsaNK/zPWaBcrt3nDpB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hKccRj13;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E67606A33E
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E67606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hKccRj13
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso231427366b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008374; x=1798613174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=;
        b=hKccRj13hTJTmV+Deo6GSaughp5oisVvbbrI3DPbPP8vb+qlmyR+kvNXhleuLGKptt
         BB/wcXuj1coU6qbn8DsDoK2w308m6WaKPvCok9GDQW7PwKz5vyzoRfuQBq+zgcFpTGET
         nxWQKRor3MyhW0GX1GOSDo2xuqeCPcvElAvcTS4tI6nDVthptuXIfA/oWVOzs+7LVPyb
         9WyN4HwMOivWPQsf7NOW2SdUMYStZ7VDinS8f7NOPbVTifY7uTkYIcV0i48d7FLga2mo
         hJuANdNjQYDZBI6VQYfMUnKw3MIQkM9VXhCDtm6eYihMBWXEjVv3Uw5HNqh3phCNu5J/
         ggYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008374; x=1798613174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlMEkZniM3ZbjmJ/xfgtOjgY885u8zPuB4HiEt3lBDo=;
        b=tobzPLAVznTg+3iDcD97kn4KNF9eVksFq16yqrprnaUBn7k1vSv8bkn2MBVESThYcG
         7MgeyKKux0z/XzUTnu3iTPR/Varf8pBOe+P/PO64RYYjIvubcjsEJOvOMFfM8kAfZRWR
         +d1Ce9JpaZ074e5hJkFO70UMs6soNuJEIP28u4IrWxw+/9k+K2Lt/PzbEt806osiSKFZ
         fWHWpFJKDlxN64zaoqUl/9b9trgxSvwEeIGa43SvkMzabaLKtTc/Hf5EEdWUt+eXwF0X
         KVLXq0umMRBAFaokurJTb0GXC4pRE3iAYoBSdLPq8V/g99I00XePI83pNE6trmy0gkIC
         MFyw==
X-Gm-Message-State: AB4q+uGf92iYuFU4C73svEPFSNfxgdhB944sxBfVav3E5SFolAbXIBwt
	L8XmjRoiubrOsrLEB/tfLQ5GG02j1rgAto25kbZ9RM47cLY5l7IiQ/ifn8Zoj9qtPA==
X-Gm-Gg: AZFdTZf1VrGMDd65+qOCg/XfwuUKh/iWjwtVhWhS7PlFoFmfik7j8dFfOXn0KactmTd
	shfEGSWOHQ7s9eHkh73lCQQpFAfY8tfqgixr3ds2/hx5wL5wcQmDgLuob+uyFcFWeXVy3YPkFuL
	g0S1BV6Vq2ctwPC9nXHRJebjfhgRZyjMvZztJvJ3wKXpo25l+7t4Netaflt2drVvoYp+f3oPq73
	aZoGFN2QddshEq8dxTaRj7MCa9RkrTrfcLhXsH5Vr2eWRSyloa50HLaX8D7TfvwP5m+HQ3ud4pj
	s7c1J2JVE60R6Z/oikZJEWqmpuh4IlIoykTTgCxNLMhEgh8RO2YqNCpZH2jil+oQSaR48U1WlPq
	iL42zGO8LhS6m3Um5f/ObJ3/XjNI0zrDfm9ky4Lh9kQYWX4MOiH87Mcxn9kfAckndlyryJK5t3O
	3GyYednuEl36ssq86/2FSbjLmtfSRZ/XhivizhhPN5uM3mDH5z+TEUCEixlBH9m9kov+Mou7F2s
	Fo1d3nBgkMfaMUMV5cL1zIxSlceKdRxoctwOwJ6yIUdym/vBMfL4W2pd0xNLEXQzKcW9YVmAlZ6
	MZkLLn8oNMyw2xMO+kRVoE5LEBRHQ9MXd84jp08oDsTK2KmedPIbsohc8a1Kdh6XviE6S7RMOIK
	cW4wkugM3gWil+a8dA60uz7Edu4SlzzYKk4nIXOPyH8Jj58bRq2Li2gVDd246SPi2JoQmNgNgkc
	w8BucLc6zv4XK6iM02Y0eFZpogn/fMrIkBdsDa8dnC2qhyds89simYdQSNA/nQP1iJm26hSWAb4
	5Jgc75jwvEpN2IgjHwTxROn/zyInW7H9gGPzfj7c+h1WXvvIxr+ZyrDZIv5d9CbF9x/3RQtAxSu
	KnP0lF7e/7BqjVKqwrUgTDu3gws87LrXbA==
X-Received: by 2002:a17:907:3f8d:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c59ea7fdd94mr253733366b.17.1798008374110;
        Tue, 22 Dec 2026 22:46:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 4/4] wifi: ath11k: encrypt the group frames of AP_VLANs in hardware
Date: Wed, 23 Dec 2026 07:46:08 +0100
Message-ID: <9885b9d94d2c01028640c57b8407a0ec27a7da23.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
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

The firmware can hold several group keys per vdev. A key is installed
with a group key ID, and a frame names the ID in the HTT descriptor in
front of it. Without one it uses the GTK of the BSS.

Enable this on AP vdevs where the firmware announces it, give each GTK of
an AP_VLAN an ID of its own, and set the ID in its frames. The ID that
has been free for the longest time is used next, because a frame may
still wait in the firmware when its key is replaced. When all IDs are
taken, mac80211 encrypts the frames.

Do not clear a key in the firmware when mac80211 removes it. A clear with
an install right behind it can leave the firmware without a key, as the
comment in ath11k_mac_op_set_key() describes for the GTK of the BSS. The
firmware then keeps all group frames until the next rekey. The next key
with the same ID replaces the old one.

The driver does not know how far the firmware has counted the packet
number of a key. When mac80211 installs a key again that was in use, go on
with it in software from 2^40, which takes more than 100 days to reach at
100000 frames a second. The next rekey brings the VLAN back to hardware.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  8 +++
 drivers/net/wireless/ath/ath11k/dp.h    |  6 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 45 +++++++++++---
 drivers/net/wireless/ath/ath11k/mac.c   | 79 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wmi.c   |  7 +++
 drivers/net/wireless/ath/ath11k/wmi.h   |  4 ++
 6 files changed, 140 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a3d458704b0a1..37e89b80d7cf6 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
+#include <linux/kfifo.h>
 #include <linux/bitfield.h>
 #include <linux/dmi.h>
 #include <linux/ctype.h>
@@ -47,6 +48,9 @@
 #define ATH11K_PRB_RSP_DROP_THRESHOLD ((ATH11K_TX_MGMT_TARGET_MAX_SUPPORT_WMI * 3) / 4)
 
 #define ATH11K_INVALID_HW_MAC_ID	0xFF
+
+#define ATH11K_MAX_GROUP_KEYS	32
+#define ATH11K_GTK_SW_PN	BIT_ULL(40)
 #define ATH11K_CONNECTION_LOSS_HZ	(3 * HZ)
 
 /* SMBIOS type containing Board Data File Name Extension */
@@ -120,6 +124,7 @@ struct ath11k_skb_cb {
 	u8 eid;
 	u8 flags;
 	u8 pkt_offset;
+	u8 group_key_id;
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
@@ -416,6 +421,9 @@ struct ath11k_vif {
 	u32 num_stations;
 	bool reinstall_group_keys;
 
+	/* free IDs for the GTKs of the AP_VLANs, protected by ar->conf_mutex */
+	DECLARE_KFIFO(group_key_ids, u8, ATH11K_MAX_GROUP_KEYS);
+
 	struct ath11k_reg_tpc_power_info reg_tpc_info;
 
 	/* Must be last - ends in a flexible-array member.
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 3e4d070b49c1b..b83f89716350c 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -302,8 +302,10 @@ struct ath11k_dp {
 #define HTT_TCL_META_DATA_PEER_ID		GENMASK(15, 2)
 
 #define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE	BIT(8)
+#define HTT_TX_MSDU_DESC_EXT_INFO0_VALID_KEY_FLAGS	BIT(9)
 #define HTT_TX_MSDU_DESC_EXT_INFO0_ENCRYPT_TYPE		GENMASK(16, 15)
 #define HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL	BIT(31)
+#define HTT_TX_MSDU_DESC_EXT_INFO2_KEY_FLAGS		GENMASK(15, 8)
 
 #define HTT_TX_MSDU_DESC_EXT_ALIGN	8
 
@@ -312,7 +314,9 @@ struct ath11k_dp {
  */
 struct htt_tx_msdu_desc_ext {
 	__le32 info0;
-	__le32 rsvd[6];
+	__le32 info1;
+	__le32 info2;
+	__le32 rsvd[4];
 } __packed;
 
 #define HTT_TX_WBM_COMP_STATUS_OFFSET 8
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5ed7b9346a9ee..a74b153103762 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -91,8 +91,8 @@ static bool ath11k_dp_tx_is_sw_encrypted(struct ath11k_base *ab,
 	       !test_bit(ATH11K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags);
 }
 
-static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
-					struct hal_tx_info *ti)
+static int ath11k_dp_tx_push_htt_desc(struct sk_buff *skb, struct hal_tx_info *ti,
+				      u32 info0, u32 info2)
 {
 	const u32 len = ALIGN(sizeof(struct htt_tx_msdu_desc_ext),
 			      HTT_TX_MSDU_DESC_EXT_ALIGN);
@@ -108,17 +108,43 @@ static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
 
 	desc = skb_push(skb, ti->pkt_offset);
 	memset(desc, 0, ti->pkt_offset);
-	desc->info0 = cpu_to_le32(HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE |
+	desc->info0 = cpu_to_le32(info0 |
 				  HTT_TX_MSDU_DESC_EXT_INFO0_HOST_TX_DESC_POOL);
+	desc->info2 = cpu_to_le32(info2);
 
 	ti->meta_data_flags |= HTT_TCL_META_DATA_VALID_HTT;
 	ti->flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
+
+	return 0;
+}
+
+static int ath11k_dp_tx_push_no_encrypt(struct sk_buff *skb,
+					struct hal_tx_info *ti)
+{
+	int ret;
+
+	ret = ath11k_dp_tx_push_htt_desc(skb, ti,
+					 HTT_TX_MSDU_DESC_EXT_INFO0_VALID_ENCRYPT_TYPE,
+					 0);
+	if (ret)
+		return ret;
+
 	ti->encap_type = HAL_TCL_ENCAP_TYPE_RAW;
 	ti->encrypt_type = HAL_ENCRYPT_TYPE_OPEN;
 
 	return 0;
 }
 
+/* Without the ID the firmware would use the GTK of the AP */
+static int ath11k_dp_tx_push_group_key_id(struct sk_buff *skb,
+					  struct hal_tx_info *ti)
+{
+	return ath11k_dp_tx_push_htt_desc(skb, ti,
+					  HTT_TX_MSDU_DESC_EXT_INFO0_VALID_KEY_FLAGS,
+					  FIELD_PREP(HTT_TX_MSDU_DESC_EXT_INFO2_KEY_FLAGS,
+						     ATH11K_SKB_CB(skb)->group_key_id));
+}
+
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb)
 {
@@ -269,12 +295,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto fail_remove_idr;
 	}
 
-	if (unlikely(sw_encrypted)) {
+	if (unlikely(sw_encrypted))
 		ret = ath11k_dp_tx_push_no_encrypt(skb, &ti);
-		if (ret) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			goto fail_remove_idr;
-		}
+	else if (unlikely(skb_cb->group_key_id))
+		ret = ath11k_dp_tx_push_group_key_id(skb, &ti);
+	else
+		ret = 0;
+	if (unlikely(ret)) {
+		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+		goto fail_remove_idr;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 5d3f97fc8420b..e48c85676b8c9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4382,6 +4382,9 @@ static int ath11k_install_key(struct ath11k_vif *arvif,
 		.macaddr = macaddr,
 	};
 
+	if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN)
+		arg.group_key_id = key->hw_key_idx;
+
 	lockdep_assert_held(&arvif->ar->conf_mutex);
 
 	reinit_completion(&ar->install_key_done);
@@ -4509,6 +4512,70 @@ static int ath11k_set_group_keys(struct ath11k_vif *arvif)
 	return first_errno;
 }
 
+static int ath11k_mac_set_vlan_gtk(struct ath11k_vif *arvif, enum set_key_cmd cmd,
+				   struct ieee80211_key_conf *key)
+{
+	const u8 *addr = arvif->vif->addr;
+	int ret;
+	u8 id;
+
+	lockdep_assert_held(&arvif->ar->conf_mutex);
+
+	/* Not cleared in the firmware, see ath11k_mac_op_set_key() */
+	if (cmd == DISABLE_KEY) {
+		kfifo_put(&arvif->group_key_ids, key->hw_key_idx);
+		return 0;
+	}
+
+	/* In use before, with an unknown packet number */
+	if (key->hw_key_idx || atomic64_read(&key->tx_pn)) {
+		if (atomic64_read(&key->tx_pn) < ATH11K_GTK_SW_PN)
+			atomic64_set(&key->tx_pn, ATH11K_GTK_SW_PN);
+		return 1;
+	}
+
+	if (!kfifo_get(&arvif->group_key_ids, &id))
+		return 1;	/* use the key in software */
+
+	key->hw_key_idx = id;
+	ret = ath11k_install_key(arvif, key, cmd, addr, WMI_KEY_GROUP);
+	if (ret) {
+		kfifo_put(&arvif->group_key_ids, id);
+		return 1;
+	}
+
+	return 0;
+}
+
+static void ath11k_mac_enable_group_keys(struct ath11k_vif *arvif)
+{
+	struct ath11k *ar = arvif->ar;
+	int ret;
+	u8 id;
+
+	if (!ieee80211_hw_check(ar->hw, SUPPORTS_AP_VLAN_GTK) ||
+	    arvif->vif->type != NL80211_IFTYPE_AP)
+		return;
+
+	INIT_KFIFO(arvif->group_key_ids);
+
+	ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
+					    WMI_VDEV_PARAM_ENABLE_MULTI_GROUP_KEY, 1);
+	if (!ret)
+		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
+						    WMI_VDEV_PARAM_NUM_GROUP_KEYS,
+						    ATH11K_MAX_GROUP_KEYS);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to enable the group keys of vdev %d: %d\n",
+			    arvif->vdev_id, ret);
+		return;
+	}
+
+	/* 0 is no ID */
+	for (id = 1; id < ATH11K_MAX_GROUP_KEYS; id++)
+		kfifo_put(&arvif->group_key_ids, id);
+}
+
 static int ath11k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 				 struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 				 struct ieee80211_key_conf *key)
@@ -4538,6 +4605,11 @@ static int ath11k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN) {
+		ret = ath11k_mac_set_vlan_gtk(arvif, cmd, key);
+		goto exit;
+	}
+
 	if (sta)
 		peer_addr = sta->addr;
 	else if (arvif->vdev_type == WMI_VDEV_TYPE_STA)
@@ -6616,6 +6688,8 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	if (key) {
 		skb_cb->cipher = key->cipher;
 		skb_cb->flags |= ATH11K_SKB_CIPHER_SET;
+		if (key->flags & IEEE80211_KEY_FLAG_AP_VLAN)
+			skb_cb->group_key_id = key->hw_key_idx;
 	}
 
 	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
@@ -7292,6 +7366,7 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 	spin_unlock_bh(&ar->data_lock);
 
 	ath11k_mac_op_update_vif_offload(hw, vif);
+	ath11k_mac_enable_group_keys(arvif);
 
 	nss = get_num_chains(ar->cfg_tx_chainmask) ? : 1;
 	ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
@@ -10737,6 +10812,10 @@ static int __ath11k_mac_register(struct ath11k *ar)
 		ar->hw->netdev_features = NETIF_F_HW_CSUM;
 		ieee80211_hw_set(ar->hw, SW_CRYPTO_CONTROL);
 		ieee80211_hw_set(ar->hw, SUPPORT_FAST_XMIT);
+
+		if (test_bit(WMI_TLV_SERVICE_VDEV_MULTI_GROUP_KEY_SUPPORT,
+			     ab->wmi_ab.svc_map))
+			ieee80211_hw_set(ar->hw, SUPPORTS_AP_VLAN_GTK);
 	}
 
 	if (test_bit(WMI_TLV_SERVICE_BIOS_SAR_SUPPORT, ar->ab->wmi_ab.svc_map) &&
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..94cb62aa02d89 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -1867,6 +1867,8 @@ int ath11k_wmi_vdev_install_key(struct ath11k *ar,
 	cmd->key_len = arg->key_len;
 	cmd->key_txmic_len = arg->key_txmic_len;
 	cmd->key_rxmic_len = arg->key_rxmic_len;
+	cmd->is_group_key_id_valid = !!arg->group_key_id;
+	cmd->group_key_id = arg->group_key_id;
 
 	if (arg->key_rsc_counter)
 		memcpy(&cmd->key_rsc_counter, &arg->key_rsc_counter,
@@ -4241,6 +4243,7 @@ ath11k_wmi_copy_resource_config(struct wmi_resource_config *wmi_cfg,
 	wmi_cfg->bpf_instruction_size = tg_cfg->bpf_instruction_size;
 	wmi_cfg->max_bssid_rx_filters = tg_cfg->max_bssid_rx_filters;
 	wmi_cfg->use_pdev_id = tg_cfg->use_pdev_id;
+	wmi_cfg->max_num_group_keys = tg_cfg->max_num_group_keys;
 	wmi_cfg->flag1 = tg_cfg->flag1;
 	wmi_cfg->peer_map_unmap_v2_support = tg_cfg->peer_map_unmap_v2_support;
 	wmi_cfg->sched_params = tg_cfg->sched_params;
@@ -4481,6 +4484,10 @@ int ath11k_wmi_cmd_init(struct ath11k_base *ab)
 		     ab->wmi_ab.svc_map))
 		config.is_reg_cc_ext_event_supported = 1;
 
+	if (test_bit(WMI_TLV_SERVICE_VDEV_MULTI_GROUP_KEY_SUPPORT,
+		     ab->wmi_ab.svc_map))
+		config.max_num_group_keys = ATH11K_MAX_GROUP_KEYS;
+
 	memcpy(&wmi_ab->wlan_resource_config, &config, sizeof(config));
 
 	init_param.res_cfg = &wmi_ab->wlan_resource_config;
diff --git a/drivers/net/wireless/ath/ath11k/wmi.h b/drivers/net/wireless/ath/ath11k/wmi.h
index b2dade0516ac7..16256ffd81c5a 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.h
+++ b/drivers/net/wireless/ath/ath11k/wmi.h
@@ -1102,6 +1102,8 @@ enum wmi_tlv_vdev_param {
 	WMI_VDEV_PARAM_ENABLE_BCAST_PROBE_RESPONSE,
 	WMI_VDEV_PARAM_FILS_MAX_CHANNEL_GUARD_TIME,
 	WMI_VDEV_PARAM_HE_LTF = 0x74,
+	WMI_VDEV_PARAM_ENABLE_MULTI_GROUP_KEY = 0x76,
+	WMI_VDEV_PARAM_NUM_GROUP_KEYS = 0x77,
 	WMI_VDEV_PARAM_ENABLE_DISABLE_RTT_RESPONDER_ROLE = 0x7d,
 	WMI_VDEV_PARAM_BA_MODE = 0x7e,
 	WMI_VDEV_PARAM_AUTORATE_MISC_CFG = 0x80,
@@ -3690,6 +3692,7 @@ struct wmi_vdev_install_key_arg {
 	u32 key_txmic_len;
 	u32 key_rxmic_len;
 	u64 key_rsc_counter;
+	u32 group_key_id;
 	const void *key_data;
 };
 
@@ -5800,6 +5803,7 @@ struct target_resource_config {
 	u32 bpf_instruction_size;
 	u32 max_bssid_rx_filters;
 	u32 use_pdev_id;
+	u32 max_num_group_keys;
 	u32 peer_map_unmap_v2_support;
 	u32 sched_params;
 	u32 twt_ap_pdev_count;
-- 
2.53.0

