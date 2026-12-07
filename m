Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665287;
	b=xUI9i5NoHoYz1tgyRi/VThvDAs3vw/nisLy2PfOVOx7ab2/3dSoBy+ckFLai02LiRRhn
	 N8PYyC6g5GZtWWOe2VVMLI7d9Vldl+ev9/N5Cxnb14V7JUplruB28LNETO2CCigT517A2
	 qnnHfVkyfNeLaWSUQvLbntaKyAYwEUX2nnVi9/hpPhp43ceuXJfGgHhKHs9/wKcsxQ2uB
	 W4uaIkSB9/p5kFXVZsv08uoaVMW8nqOrgYllVQXPb/m37YgYomSqcOyr3xP8U6ns+LZto
	 +P1ha8T9So3kVyBqz1RCWgPbd5q+Zwvbw35vKR96rwrXlSZtzfBhWvgsPRcmW0BxAWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665287;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hvf0+AXnlXvIkmzyUiQTReUIYtjd47J5aBsyh8MFTDQ=;
	b=w+1yaXaoTXHT5V1pYYEC5/jK2u6R6h2fu9TdN6g960UaI1Nhos1JvJKqOF/KT+xffn6A
	 3ofmb3TCb9xd6ixt8YYpUkeT0h9m6wu/bG8g12CTqXAN6ZkzUvaIGeaOeKj4GoF3/PWfV
	 lB9y52pVkd8ViG7ZvbnSsS2fXA7B9Rmqrd2/FJM4WzubRPHkMPhtKOL3cZFxIZ8QI0VHa
	 YnpLZDE4hYVbdTA/c0sCPZs6FOlJzh021ByboSKcCT34qR+b9CJw/eP5A+UuCnHOC/110
	 wgRtuPDv4fGOsqTy7yny66Es/Rqjd6/6WE+74PilKjRzlXwPT6MSUS4narW4jX4+pUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuenE5na;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60695606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 17:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuenE5na
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796665287;
	b=Wca+JuHAdZ3i+iP/NW9hjzAuAlYFmsMO084SaBXMaIECqQZs58wDN4f7VBKQ5NPeUBbV
	 Y8hx1PzP8nVaGME0SpksiW/TgrhQTNgToGkOpOGDTBaHWKa5UIrnrnayKCfXvOQmbNl3o
	 QSNnMDBHxNCAdOOB8ftsNuyF74mSeKNjJ9wvl/02wiM7UYL3Fr+uJo5h2gaUDhq2Uj4QM
	 njjmkmJEwJiXazSo5DepaAHQz3BWURD2M7EyVFbUwOfnIWUUc7A3cVScVnSRdMR3t8Ge6
	 /AlZAHyLyMgSDKrtTNSPBxffM5WEuiE8IPaD2QZgUxMLAI0Rdu6Uj4o6i1iajegMhEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796665287;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hvf0+AXnlXvIkmzyUiQTReUIYtjd47J5aBsyh8MFTDQ=;
	b=ss2dkIzL1daKmR7dqBeXXvFa84/3VkNgoAZ2g2Ob36PCwCaYKquZQ8qfc+huMSZqhpVT
	 0pZO0zAnDZ2D/4INplOJgaFERSuC2X4uvuEMwOQPtZfzoCEIkOSRzJTI6Nc3cEzxa8T83
	 gmPPkEhgPQbLuLZTy+lF1QOKR7WLNemMGdNkTJeGbeINVKPlh/xLPnDDKWcta/q6GcWNT
	 noVXoPiRyx4cNBD5PoVMk5rQ3DcfmMa2jhI+gpqXyZKlZLTJQTuyI0k9S6gT+9rR9X/iy
	 RuUJ7E7bcYuB86TMgZopY+y5tS+np2by0gzG9jjCMu6AWKFdpQh7QwmwuW88vptBtbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE0101F00A06;
	Mon,  7 Dec 2026 17:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665287;
	bh=Hvf0+AXnlXvIkmzyUiQTReUIYtjd47J5aBsyh8MFTDQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LuenE5naFzwP3rYjD/NU/9hb8oIebcU1EnxO9sfpvBwMzWGzs990X+Dl/lmBK+eMs
	 MzmL28w2lGKGybVbAzCYotrMIQrZ6gEbi026cDBMGlitCGoNTTi367+7tIHqOFni9W
	 68p/8J9/ns0CFWzeqZniFB1LuSedrH8262Q/PMsQ1eienjw3EZdIsk3tnOJqTMqc8c
	 tOSrPkivfcyyxEBvCW0mFbcEvtoUJ2/BM6XXYdG+EoXKzylJw4+Py8UhrSzJhRfPHU
	 87aFCGZjadw3Wa0GPn7pDruCUaXylB27pGBES3hc0biwZkzK6HDC5cTRcUR+IpwgY2
	 lelAEhQirtAbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C96650E52;
	Mon,  7 Dec 2026 17:41:26 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:41:26 -0600
Subject: [PATCH ath-next] wifi: ath12k: decode the 320 MHz bandwidth of the
 HTT PPDU user rate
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
Message-Id: <20261207-ath12k-320mhz-user-rate-bw-v1-1-3fb9108d93db@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMXvFmsC/yWMQQrCMBAAv1L27EKyahW/Ij2kyWpWMUqS2tLSv
 7vqcRhmFiichQucmgUyv6XIMynYTQM+unRllKAMZKi1ZCy6Gi3dcUvmEWccNMfsKmM/4j6QD46
 4PRx3oINX5otMv/kZtMPEU4Xub8rQ39jX7xvW9QM0SbHTiAAAAA==
X-Change-ID: 20261201-ath12k-320mhz-user-rate-bw-5d2cda2e6784
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Sarika Sharma <sarika.sharma@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796665285; l=4579;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=CBnQLOtuwBzgrsmBYGJXjSpGZKVQO0sRMu0F9HPAr/I=;
 b=Iw1ghNWfBXRHkDitTvUseFNiajTZhcZkHd9LsVIjQpyUgJrP9ubXFU0kL6CzHGHjhpoFj9AXs
 nigNJGGsRWNA+ljffofX5DfuoyCvhpMy1PCVxtWzAm1E/AkSV7cr19u
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

ath12k_update_per_peer_tx_stats() turns the bandwidth field of the HTT
PPDU user rate into enum ath12k_supported_bw by subtracting 2. The
field holds the firmware's enum HTT_PPDU_STATS_BW, where that works
from 20 MHz (2) to 160 MHz (5), but 320 MHz is 8. The result, 6, is
not an ath12k bandwidth, and ath12k_mac_bw_to_mac80211_bw() turns it
into RATE_INFO_BW_20.

The TX completion path also writes the peer's TX rate, from a
bandwidth code of its own that it decodes correctly. So the TX bitrate
iw shows for a 320 MHz EHT station switches between the right value
and the 20 MHz rate of the same MCS, such as "286.7 MBit/s EHT-MCS 11
EHT-NSS 2" on a 320 MHz link.

Add the two codes that follow HTT_PPDU_STATS_BANDWIDTH_DYN in the
firmware interface, DYN_PATTERNS (7) and 320MHZ (8), and map the field
with a switch. Codes with no ath12k bandwidth give 20 MHz.

The change, this message and the test were written with Claude, an AI
coding assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: ebde0514b4f4 ("wifi: ath12k: add EHT support for TX rate")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on an Arista C-460 (IPQ9574 with QCN9274 hw2.0) running OpenWrt,
with a Wi-Fi 7 client at 320 MHz on 6 GHz. A debug print in both paths
showed, for the same traffic, a bandwidth field of 8 in the HTT user
rate and a bandwidth code of 4 (ATH12K_BW_320) in the TX completion
status.

Tested on that board with Linux 6.18 and ath12k from backports 7.2,
carrying the same change. With downlink traffic the station dump then
showed only 320 MHz EHT rates for data frames (3843.1 MBit/s at
EHT-MCS 9 NSS 2, 3459.3 at MCS 8). The code in ath-next is the same
there; on ath-next the patch is compile-tested only.

The values 7 and 8 are the ones in Qualcomm's htt_ppdu_stats.h. One
change in behaviour: HTT_PPDU_STATS_BANDWIDTH_DYN (6) used to come out
as ATH12K_BW_320 through the subtraction and now gives 20 MHz. I don't
know when the firmware reports DYN in a user rate.
---
 drivers/net/wireless/ath/ath12k/dp_htt.c | 22 +++++++++++++++++++++-
 drivers/net/wireless/ath/ath12k/dp_htt.h |  2 ++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defde..70f0aea4937bf 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -183,6 +183,26 @@ int ath12k_dp_htt_tlv_iter(struct ath12k_base *ab, const void *ptr, size_t len,
 	return 0;
 }
 
+/* The user rate carries the bandwidth as enum HTT_PPDU_STATS_BW, whose
+ * 320 MHz code does not follow on from the 160 MHz one.
+ */
+static enum ath12k_supported_bw ath12k_htt_usr_rate_bw(__le32 rate_flags)
+{
+	switch (HTT_USR_RATE_BW(rate_flags)) {
+	case HTT_PPDU_STATS_BANDWIDTH_40MHZ:
+		return ATH12K_BW_40;
+	case HTT_PPDU_STATS_BANDWIDTH_80MHZ:
+		return ATH12K_BW_80;
+	case HTT_PPDU_STATS_BANDWIDTH_160MHZ:
+		return ATH12K_BW_160;
+	case HTT_PPDU_STATS_BANDWIDTH_320MHZ:
+		return ATH12K_BW_320;
+	case HTT_PPDU_STATS_BANDWIDTH_20MHZ:
+	default:
+		return ATH12K_BW_20;
+	}
+}
+
 static void
 ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 				struct htt_ppdu_stats *ppdu_stats, u8 user)
@@ -233,7 +253,7 @@ ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 
 	user_rate = &usr_stats->rate;
 	flags = HTT_USR_RATE_PREAMBLE(user_rate->rate_flags);
-	bw = HTT_USR_RATE_BW(user_rate->rate_flags) - 2;
+	bw = ath12k_htt_usr_rate_bw(user_rate->rate_flags);
 	nss = HTT_USR_RATE_NSS(user_rate->rate_flags) + 1;
 	mcs = HTT_USR_RATE_MCS(user_rate->rate_flags);
 	sgi = HTT_USR_RATE_GI(user_rate->rate_flags);
diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.h b/drivers/net/wireless/ath/ath12k/dp_htt.h
index 1d192bde0c29c..79c6f12b51094 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.h
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.h
@@ -1116,6 +1116,8 @@ enum HTT_PPDU_STATS_BW {
 	HTT_PPDU_STATS_BANDWIDTH_80MHZ  = 4,
 	HTT_PPDU_STATS_BANDWIDTH_160MHZ = 5, /* includes 80+80 */
 	HTT_PPDU_STATS_BANDWIDTH_DYN    = 6,
+	HTT_PPDU_STATS_BANDWIDTH_DYN_PATTERNS = 7,
+	HTT_PPDU_STATS_BANDWIDTH_320MHZ = 8,
 };
 
 #define HTT_PPDU_STATS_CMN_FLAGS_FRAME_TYPE_M	GENMASK(7, 0)

---
base-commit: 5a8133e555325daad4cb4638887a5dc55e9e7ed8
change-id: 20261201-ath12k-320mhz-user-rate-bw-5d2cda2e6784

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


