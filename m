Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272636;
	b=lbO/JShqLuaWazC7wJDJdwOxhJfgPYKrMVlNYxH49wlMWvnn29v3fmhZ7m2e1xSfo45N
	 ygvJ9FCUsTW6+Azl8PlZAHx2upfTcM2CBeKagfbGK5/696m5JnlWaHe6rSJP1H4WI2+tK
	 M9ApDJAJOqGxHeclZjsalclroAhyQ25U/Qz7C311CIgdNuvXV6gQUIMfMxbNDEKShZjJN
	 84dqdM5M0XhyM1R8K3ENprr2ZW+ztXI+U5RYyPomvcjAhyodga94r75vzQjEqkA2BsB4K
	 TCZcCY/FmkynvG5BExbZxb7wyFojfVjj8ZTT/rxUPphr4OMT/LDzO8HbmfMf4x8J6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=;
	b=DZTs3fUd5D7SMV7a68fS52ZyEdACd0Y7DazGW8VOwRaOq6STAqn1XdIwLrMBJO4L0he9
	 6ZaRdUYjJwqeX3tt3qyMtaGJrOJ+/g7gzaJAl5dbBnHMyAsHtgburCWYs1bsaz6HLrP4L
	 R2V7a6DGCKqm3bGt3Pb4QjVUz2XZZLcLkxMcE47eO16iIDYWdx5BJkZWFMUSRDvxhgkbh
	 1RgCiKBvP4imwxDNPRCaraNiLI7IfREQPgQItl0pvxK17Nq419zfjmtwR6pz3hU73xFZK
	 Aso7NpxSoJJWm9Vzj4UOnuYup0HqO6GgGiTZwKzai98t9kvYqs893syaznYx5aQriHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLf4FgbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPR23bbt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D832606A32F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D832606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLf4FgbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPR23bbt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336C9l2626817
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D609VxTv41g
	6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=; b=kLf4FgbA0orVagdRiaq+sECfQKv
	oz+i3vx6QfKmi6wLEsYfMgn9c+02+nFAoVRJ0SP2O8R/V6gxsmkfL9UgwI8d361J
	9lPa7C9S+XnTm75m9jAiKCcusDo4HU/hSFmaTB4dLn/PHLKeHsSN9Afn+rpBDlMZ
	S1RORhw1c6gcYKBdAB+fbON72EmL85vbBm3pzOx+6Mk35Y5bgdU7++5kozcDatg8
	hh7sC0WlRsyubcy3YgA4pxnRFCMXBm3o9JAHsjz745tQ1Qbrin/hnSz2HBfeU6x2
	zVtkv0Q+H2cLshPupcm/9zUBnErNymNMCvQkmgKdOXvWP42i/Vq+6X7LN0w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjuybn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso20391551eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272634; x=1796877434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=;
        b=JPR23bbtAevoqAZA1eWiLjqQRQeMhJ+0jPedZtI89hT3ikOXD0LCadLcuYLpW0DkEr
         qIMAj7KBXsDYyVVG9Dh0zg4vMbE1sPQ0ptbCncGBs+fPqign8y7q2nKDH9yteGX+KZ07
         Yj1MhtoYPFP1rwjjGt9H7VH8Bs4CzrPUC57zjSXF8ZBzSmdLhOcfq9Uo5wQmJrJl/Ag/
         mFMbTPxNk6mqJrfD6Wgzo7j8tZU+oheCHvKiKJOjVQzrswJN1VYPfPMjaB8+8zW0SJnu
         IxeIstCKl4p6uShaXfKnGUxt2ClXAh//XaBWBSDI7ce8C/4LJUnWi+1tbiih15BFQG92
         hhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272634; x=1796877434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=;
        b=oklYua4uiAzYlcFO1HjVUVHL80jjlLSZgmTBKoLYsTqtWbxhfAKYOHwKpNusp3Z/Xp
         q0P8pas83TmGOCk2g4+TlFjwX+QsfTsGU0TfsrAk3fKj2x8wzDDlHStxGH6jF/NALy/y
         Yf2RgrvYsF2Pw5s/I+W6GGWYCW9qkox2a/DhhmC/puaQ9GR2Fm+X4MQGVEhm3kxbf0UW
         K3lkwgeGQeYRH3tS6y+lD/Fnx27NSiQIpp4jMcoMcpN0fv5iGhH3RmPZqWH1AuU2oPck
         IMD+ROciy3vFARmFudkEtwtvZWli/zuyHHINyz5lXK9k8LLtoUOACSJvlx23da4mNYd0
         YCTA==
X-Gm-Message-State: APuU4Z82jZ6VcAgRWgtXIv1VyOOdH2CbkcMGZPdcVZ3XJ9OYq5JjgI2v
	aeN0iz52a7i+e53qvP9MweiVC9Bd7n3C2l6SbkZHL6vttg2Qxzd4AaNtj0qg4lKnSjdB37JahuQ
	HP1dniiZZ3yvrK+yEKWmf3XOG/fbKm6CYtXWLtrsGi2oyFKLHnc5algZDintw1R5oVL02KQ==
X-Gm-Gg: AZFdTZc3CyttxvhV+1fEm8qDnjAuXQwbjZbtOqAbHEeRJyMLZY2K5riD5Ksv3QUVSib
	vIfotNcNxo74kwBy5ZVxgCmZrzS8ijWYbo1VULf7+m+iu3ZwF51LM4/s9LnyWJXvaQDcHfd1nh9
	f+8nlC+b8WrUMvSs2RjI+dm/J9vl9bKHUAiubJ+YqkIF6KWpeuB33nT2ps/drAtpfU50AFofAsb
	sF8a7dXw2g4J56IhUORCCDeTc0KMQfVIEcu4Jmsdy6RK1cB8nqZsVoqjxkPPS6gfiezOum+Ai+/
	7YsfsR/vLcW70eGWcUq2a3ypQeOC+EfC9uiNTaPxupPWkX2IRWxkefgL65oOZA84GGykyT8s85l
	Ap5nq4t7kcRl1dMjti3RwTfBw0NS1tJyDayfQmBZzTVYM41o9wftW3SfAq/24ZxcQgQcAJiL/7q
	DSOEqld22VSQ4jahFqFhfeGVXWh0IV/dabI90NYl7N3xF0UnhIP95qGuA77SaTSvWaPZgV/3b9O
	zJgwT8=
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr4705652eec.21.1796272633610;
        Wed, 02 Dec 2026 20:37:13 -0800 (PST)
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr4705632eec.21.1796272632876;
        Wed, 02 Dec 2026 20:37:12 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:12 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/10] wifi: ath12k: Refactor peer handling for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:06:56 +0530
Message-Id: <20261203043705.2936613-2-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 0-En6juRS9DW-jNnvpaiTUAGePl2XbaU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX9mYmdz12zjcJ
 +Z9mxNxcmXvibWbZ1KeM0ZHrLF01G2PGInRMoHbRyJ/UyZ2Pc03dYjxBG0kMvzJFkbiyx0SFoYl
 sS1w5TPk1eHfMNTbMiV0sbhLis6W0Bs=
X-Proofpoint-GUID: 0-En6juRS9DW-jNnvpaiTUAGePl2XbaU
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10f1fa cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=wFmPK5UXZPrvAw3qw9oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXxIHXJwevhkQH
 0jfN4XwfVfAdT3EwuKTmmcVwMDXfJHWxN23NerHUvpB/bONPktkJ258CGAbk0/Uf7q6O0xjjYzK
 B4oY/ZfaGrlJVeGcFvarsn2CbS63McKAsSeYAnFrjhN4CpxZcBsOw1PH8dyejQ2DxOQRhyfspP7
 Pn1uaTPbgIN0mBe+Z5GwajHEiGm3Rs24oQcH7I7eeh464gINq7umkR5ypDHOyf1RX9me0hcYv/B
 CXLJc3b+1qt3ewvuB+rS+lg6BVwuaznquij+SECaoUYnVBZLkDWkYnOlEJhZFjXmmJtaQmt6uWt
 nAarfGnm2OOwV43koOTIZwi1Z5fAeYvsNBkKbIZDFjIlqKoqD1JD5L9jUhTU4c0ceBGjqBhxj+z
 YMj8UMkjgNZvcRH8IBqK8TLA+eZjXJyeoay0GO7ZikLv6dIJzrf77ggiyz01K2tYDSPyhtiuuoM
 0wp6D920PhF2HTg810A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1011
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

Wi-Fi 8 requires different peer management from the current common
implementation. Separate peer lifecycle operations by architecture so
each generation can provide its own peer creation and deletion.

Move Wi-Fi 7 peer create and delete implementations into its
architecture-specific layer and route the common peer operations
through architecture callbacks. This enables Wi-Fi 8 to provide
its own peer management without changing the shared peer path.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.h          |  22 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   1 +
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 101 ++----------------
 drivers/net/wireless/ath/ath12k/dp_peer.h     |   9 +-
 drivers/net/wireless/ath/ath12k/mac.c         |  30 ++++--
 .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   3 +
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  97 +++++++++++++++++
 .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 ++++
 9 files changed, 181 insertions(+), 103 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 82724b87733a..d7a1ecd7cb0b 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -16,6 +16,7 @@
 #define MAX_RXDMA_PER_PDEV     2
 
 struct ath12k_base;
+struct ath12k_hw;
 struct ath12k_dp_link_peer;
 struct ath12k_dp;
 struct ath12k_vif;
@@ -405,6 +406,10 @@ struct ath12k_dp_arch_ops {
 	void (*peer_rx_tid_qref_reset)(struct ath12k_base *ab, u16 peer_id, u16 tid);
 	int (*rx_tid_delete_handler)(struct ath12k_base *ab,
 				     struct ath12k_dp_rx_tid_rxq *rx_tid);
+	int (*peer_create)(struct ath12k_hw *ah,
+			   struct ath12k_dp_peer_create_params *params);
+	void (*peer_delete)(struct ath12k_hw *ah, u8 *addr,
+			    struct ieee80211_sta *sta);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -670,6 +675,23 @@ ath12k_dp_to_pdev_dp(struct ath12k_dp *dp, u8 pdev_idx)
 	return rcu_dereference(dp->dp_pdevs[pdev_idx]);
 }
 
+static inline int
+ath12k_dp_arch_peer_create(struct ath12k_dp *dp,
+			   struct ath12k_hw *ah,
+			   struct ath12k_dp_peer_create_params *params)
+{
+	return dp->ops->peer_create(ah, params);
+}
+
+static inline void
+ath12k_dp_arch_peer_delete(struct ath12k_dp *dp,
+			   struct ath12k_hw *ah,
+			   u8 *addr,
+			   struct ieee80211_sta *sta)
+{
+	dp->ops->peer_delete(ah, addr, sta);
+}
+
 static inline u32
 ath12k_dp_tx_comp_ring_size(const struct ath12k_dp_profile_params *p)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_cmn.h b/drivers/net/wireless/ath/ath12k/dp_cmn.h
index ff011fafc175..317da91ea92a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_cmn.h
+++ b/drivers/net/wireless/ath/ath12k/dp_cmn.h
@@ -79,6 +79,7 @@ struct ath12k_per_peer_tx_stats {
 };
 
 struct ath12k_dp_peer_create_params {
+	u8 addr[ETH_ALEN];
 	struct ieee80211_sta *sta;
 	bool is_mlo;
 	u16 peer_id;
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 5dc7f08e6292..dc3da9e6d38a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -394,8 +394,8 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
 }
 EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
 
-static void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
-					  struct ath12k_dp_peer *dp_peer)
+void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
+				   struct ath12k_dp_peer *dp_peer)
 {
 	u32 hash;
 
@@ -404,6 +404,7 @@ static void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 	hash = ath12k_dp_peer_addr_hash(dp_peer->addr);
 	hash_add(dp_hw->peer_hash, &dp_peer->hash_node, hash);
 }
+EXPORT_SYMBOL(ath12k_dp_peer_hash_table_add);
 
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer)
@@ -412,6 +413,7 @@ void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 
 	hash_del(&dp_peer->hash_node);
 }
+EXPORT_SYMBOL(ath12k_dp_peer_hash_table_delete);
 
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
@@ -430,11 +432,13 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *
 
 	return NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr_and_sta);
 
-static struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
-							 u8 *addr,
-							 struct ieee80211_sta *sta,
-							 bool mlo_peer)
+struct ath12k_dp_peer *
+ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
+			   u8 *addr,
+			   struct ieee80211_sta *sta,
+			   bool mlo_peer)
 {
 	struct ath12k_dp_peer *dp_peer;
 	u32 hash;
@@ -452,6 +456,7 @@ static struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp
 
 	return NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_peer_create_find);
 
 /*
  * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
@@ -510,90 +515,6 @@ ath12k_dp_link_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev, u16 peer_id)
 }
 EXPORT_SYMBOL(ath12k_dp_link_peer_find_by_peerid);
 
-int ath12k_dp_peer_create(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			  struct ath12k_dp_peer_create_params *params)
-{
-	struct ath12k_dp_peer *dp_peer;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-	dp_peer = ath12k_dp_peer_create_find(dp_hw, addr, params->sta, params->is_mlo);
-	if (dp_peer) {
-		spin_unlock_bh(&dp_hw->peer_lock);
-		return -EEXIST;
-	}
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	dp_peer = kzalloc_obj(*dp_peer, GFP_ATOMIC);
-	if (!dp_peer)
-		return -ENOMEM;
-
-	ether_addr_copy(dp_peer->addr, addr);
-	dp_peer->sta = params->sta;
-	dp_peer->is_mlo = params->is_mlo;
-
-	/*
-	 * For MLO client, the ML peer ID, either known or PENDING, needs to be
-	 * initialized here since the following logic depends on it.
-	 *
-	 * For non-MLO client, host gets link peer ID from firmware and will be
-	 * assigned at the time of link peer creation
-	 */
-	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
-	dp_peer->ucast_ra_only = params->ucast_ra_only;
-
-	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
-	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
-
-	dp_peer->free_slot_map = U16_MAX;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-
-	ath12k_dp_peer_hash_table_add(dp_hw, dp_peer);
-
-	/*
-	 * For an MLO client whose ML peer ID is allocated by the host, the
-	 * peer_id is known here and the dp_peer can be added to the RCU
-	 * table using it. For an MLO client on chips where the firmware
-	 * allocates the ID, peer_id is ATH12K_MLO_PEER_ID_PENDING and the
-	 * RCU table publish is deferred to the
-	 * HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP handler. For a non-MLO client
-	 * the publish happens later, at the time of assignment of
-	 * ath12k_dp_link_peer to ath12k_dp_peer.
-	 */
-	if (dp_peer->is_mlo &&
-	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
-		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], dp_peer);
-
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	return 0;
-}
-
-void ath12k_dp_peer_delete(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			   struct ieee80211_sta *sta)
-{
-	struct ath12k_dp_peer *dp_peer;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-
-	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, addr, sta);
-	if (!dp_peer) {
-		spin_unlock_bh(&dp_hw->peer_lock);
-		return;
-	}
-
-	if (dp_peer->is_mlo &&
-	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
-		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], NULL);
-
-	ath12k_dp_peer_hash_table_delete(dp_hw, dp_peer);
-
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	synchronize_rcu();
-	kfree(dp_peer);
-}
-
 int ath12k_dp_peer_alloc_logical_link_id(struct ath12k_dp *dp,
 					 struct ath12k_dp_link_peer *peer)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 0a2b9d1814a5..5357b812959d 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -185,10 +185,6 @@ int ath12k_dp_link_peer_rhash_add(struct ath12k_dp *dp,
 				  struct ath12k_dp_link_peer *peer);
 void ath12k_dp_link_peer_rhash_delete(struct ath12k_dp *dp,
 				      struct ath12k_dp_link_peer *peer);
-int ath12k_dp_peer_create(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			  struct ath12k_dp_peer_create_params *params);
-void ath12k_dp_peer_delete(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			   struct ieee80211_sta *sta);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u8 *addr);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
@@ -201,6 +197,9 @@ ath12k_dp_link_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev, u16 peer_id);
 void ath12k_dp_link_peer_free(struct ath12k_dp_link_peer *peer);
 int ath12k_dp_peer_fixup_peer_id(struct ath12k_base *ab, const u8 *peer_addr,
 				 u16 peer_id);
+struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw, u8 *addr,
+						  struct ieee80211_sta *sta,
+						  bool is_mlo);
 
 static inline struct ieee80211_sta *__must_check
 ath12k_dp_peer_get_sta(const struct ath12k_dp_peer *peer)
@@ -215,6 +214,8 @@ ath12k_dp_link_peer_get_sta(const struct ath12k_dp_link_peer *link_peer)
 		link_peer->dp_peer->sta : NULL;
 }
 
+void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
+				   struct ath12k_dp_peer *dp_peer);
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..4850fb6a77f5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -16,6 +16,7 @@
 #include "hw.h"
 #include "dp_tx.h"
 #include "dp_rx.h"
+#include "dp_peer.h"
 #include "testmode.h"
 #include "peer.h"
 #include "debugfs.h"
@@ -1269,7 +1270,8 @@ void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 	list_for_each_entry_safe_reverse(arvif, tmp_vif, &ar->arvifs, list) {
 		if ((arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP) &&
 		    (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS)) {
-			ath12k_dp_peer_delete(dp_hw, arvif->bssid, NULL);
+			ath12k_dp_arch_peer_delete(ar->ab->dp, ar->ah, arvif->bssid,
+						   NULL);
 			arvif->num_stations = 0;
 		}
 	}
@@ -4329,7 +4331,8 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 				    arvif->vdev_id, arvif->link_id, ret);
 
 		if (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS)
-			ath12k_dp_peer_delete(&ah->dp_hw, arvif->bssid, NULL);
+			ath12k_dp_arch_peer_delete(ar->ab->dp, ah, arvif->bssid,
+						   NULL);
 	}
 	ath12k_mac_vdev_delete(ar, arvif);
 }
@@ -7824,8 +7827,16 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	u16 selected_links = 0;
 	u8 link_id = 0, i;
 	struct ath12k *ar;
-	int ret = -EINVAL;
+	/*
+	 * Since ath12k driver does not support cross generation Wi-Fi devices
+	 * participating in the same hardware group, all participating links
+	 * belong to the same Wi-Fi generation (Wi-Fi 7 or Wi-Fi 8) and share
+	 * the same dp->ops.
+	 * We use radio[0] to derive 'dp' and use it across this function.
+	 */
+	struct ath12k_dp *dp = ath12k_ah_to_ar(ah, 0)->ab->dp;
 	struct ath12k_dp_peer_create_params dp_params = {};
+	int ret = -EINVAL;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -7869,11 +7880,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		}
 
 		dp_params.sta = sta;
+		ether_addr_copy(dp_params.addr, sta->addr);
 
 		if (vif->type == NL80211_IFTYPE_AP)
 			dp_params.ucast_ra_only = true;
 
-		ret = ath12k_dp_peer_create(&ah->dp_hw, sta->addr, &dp_params);
+		ret = ath12k_dp_arch_peer_create(dp, ah, &dp_params);
 		if (ret) {
 			ath12k_hw_warn(ah, "unable to create ath12k_dp_peer for sta %pM, ret: %d",
 				       sta->addr, ret);
@@ -7993,7 +8005,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		if (sta->mlo)
 			ath12k_mac_ml_station_remove(ahvif, ahsta);
 
-		ath12k_dp_peer_delete(&ah->dp_hw, sta->addr, sta);
+		ath12k_dp_arch_peer_delete(dp, ah, sta->addr, sta);
 	}
 
 	ret = 0;
@@ -8002,7 +8014,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 free_unassign_link:
 	ath12k_mac_free_unassign_link_sta(ah, ahsta, link_id);
 peer_delete:
-	ath12k_dp_peer_delete(&ah->dp_hw, sta->addr, sta);
+	ath12k_dp_arch_peer_delete(dp, ah, sta->addr, sta);
 ml_peer_id_clear:
 	if (sta->mlo)
 		ath12k_peer_ml_free(ah, ahsta);
@@ -10589,7 +10601,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 		params.ucast_ra_only = true;
 
 		if (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS) {
-			ret = ath12k_dp_peer_create(&ah->dp_hw, arvif->bssid, &params);
+			ether_addr_copy(params.addr, arvif->bssid);
+			ret = ath12k_dp_arch_peer_create(ab->dp, ah, &params);
 			if (ret) {
 				ath12k_warn(ab, "failed to vdev %d create dp_peer for AP: %d\n",
 					    arvif->vdev_id, ret);
@@ -10719,7 +10732,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 
 err_dp_peer_del:
 	if (dp_peer_created)
-		ath12k_dp_peer_delete(&ah->dp_hw, arvif->bssid, NULL);
+		ath12k_dp_arch_peer_delete(ab->dp, ah, arvif->bssid,
+					   NULL);
 
 err_vdev_del:
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/Makefile b/drivers/net/wireless/ath/ath12k/wifi7/Makefile
index 45b561cdba4b..d5ad76da4d3a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/Makefile
+++ b/drivers/net/wireless/ath/ath12k/wifi7/Makefile
@@ -15,6 +15,7 @@ ath12k_wifi7-y += core.o \
 		  hal.o \
 		  hal_qcn9274.o \
 		  hal_wcn7850.o \
-		  hal_qcc2072.o
+		  hal_qcc2072.o \
+		  dp_peer.o
 
 ath12k_wifi7-$(CONFIG_ATH12K_AHB) += ahb.o
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index 397da016bc78..b8b915884c7f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -10,6 +10,7 @@
 #include "hal_desc.h"
 #include "../dp_mon.h"
 #include "dp_mon.h"
+#include "dp_peer.h"
 #include "../dp_cmn.h"
 #include "dp_rx.h"
 #include "dp.h"
@@ -153,6 +154,8 @@ static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.peer_rx_tid_qref_setup = ath12k_wifi7_peer_rx_tid_qref_setup,
 	.peer_rx_tid_qref_reset = ath12k_wifi7_peer_rx_tid_qref_reset,
 	.rx_tid_delete_handler = ath12k_wifi7_dp_rx_tid_delete_handler,
+	.peer_create = ath12k_wifi7_dp_peer_create,
+	.peer_delete = ath12k_wifi7_dp_peer_delete,
 };
 
 /* TODO: remove export once this file is built with wifi7 ko */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
new file mode 100644
index 000000000000..73034ae7d0cd
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
@@ -0,0 +1,97 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include "../core.h"
+#include "../debug.h"
+#include "../dp_cmn.h"
+#include "../dp_peer.h"
+#include "dp_peer.h"
+
+int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
+				struct ath12k_dp_peer_create_params *params)
+{
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_create_find(dp_hw, params->addr, params->sta,
+					     params->is_mlo);
+	if (dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
+		return -EEXIST;
+	}
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	dp_peer = kzalloc_obj(*dp_peer, GFP_ATOMIC);
+	if (!dp_peer)
+		return -ENOMEM;
+
+	ether_addr_copy(dp_peer->addr, params->addr);
+	dp_peer->sta = params->sta;
+	dp_peer->is_mlo = params->is_mlo;
+
+	/*
+	 * For MLO client, the ML peer ID, either known or PENDING, needs to be
+	 * initialized here since the following logic depends on it.
+	 *
+	 * For non-MLO client, host gets link peer ID from firmware and will be
+	 * assigned at the time of link peer creation
+	 */
+	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
+	dp_peer->ucast_ra_only = params->ucast_ra_only;
+
+	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
+	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
+
+	dp_peer->free_slot_map = U16_MAX;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+
+	ath12k_dp_peer_hash_table_add(dp_hw, dp_peer);
+
+	/*
+	 * For an MLO client whose ML peer ID is allocated by the host, the
+	 * peer_id is known here and the dp_peer can be added to the RCU
+	 * table using it. For an MLO client on chips where the firmware
+	 * allocates the ID, peer_id is ATH12K_MLO_PEER_ID_PENDING and the
+	 * RCU table publish is deferred to the
+	 * HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP handler. For a non-MLO client
+	 * the publish happens later, at the time of assignment of
+	 * ath12k_dp_link_peer to ath12k_dp_peer.
+	 */
+	if (dp_peer->is_mlo &&
+	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
+		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], dp_peer);
+
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return 0;
+}
+
+void ath12k_wifi7_dp_peer_delete(struct ath12k_hw *ah,
+				 u8 *addr, struct ieee80211_sta *sta)
+{
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, addr, sta);
+	if (!dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
+		return;
+	}
+
+	if (dp_peer->is_mlo &&
+	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
+		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], NULL);
+
+	ath12k_dp_peer_hash_table_delete(dp_hw, dp_peer);
+
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	synchronize_rcu();
+	kfree(dp_peer);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
new file mode 100644
index 000000000000..0f152b05d95a
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_DP_PEER_WIFI7_H
+#define ATH12K_DP_PEER_WIFI7_H
+
+#include "../dp_cmn.h"
+#include "hw.h"
+
+int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
+				struct ath12k_dp_peer_create_params *params);
+void ath12k_wifi7_dp_peer_delete(struct ath12k_hw *ah, u8 *addr,
+				 struct ieee80211_sta *sta);
+
+#endif /* ATH12K_DP_PEER_WIFI7_H */

--
2.34.1

