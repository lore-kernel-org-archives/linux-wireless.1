Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793150;
	b=vhtkcHzVOXk6OH3luhZAjjk4JBghJ4pZFtPQEdfqmn4ygz7Jv6Bx6OmUvmRWuTjcmIj1
	 lOm/aBWPvz+pY6m0eeVXOedVDa0qcN5COF2dRUvtoqro5SrqozzDMAm98lfBWEeEDAs9i
	 tcCi5Nd2P/AMwVHGWsAnKyrWEDFTqFPYL/PI2HQkHN33U7wKLcotb+JXAkztreMfHEHxY
	 u7NUJk+0TYfKNnzEqRVDC+bgd6GFKld3lE3yTn9NiXsnoP8KgL12HLifYX498wyhUV8o5
	 2eOmcmKAEEfdXIPXNhBD3VB9IR2F8D9kMMR2PgqUiNzfdK6rTms7HJp6pE8ldBTxCOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xs33J71ONLFTOiEExnWP2cpvKW4RB0Cm/aYCJHNbBAA=;
	b=YbT+E1Z/ZvZ0kmUKj8OCAXFH0c0ufa24OGN1qKiQVktyqX/IAd3Q+VJz2Iy/uQTtysVB
	 yV7BwaAqH6rHiRyR0Qg5xtN3iTplLqM9LWQfFH5Ls8zNBHCSiTENIx8vsPE5NDtJDZOEC
	 TykWircAviUzcjFFTX07h7z/6c45G01WVCgubIaxN3CApuPqoQCJDDW+jdMRmzkUEkszp
	 hLEP6ONx8KheQRFRoja7cahs57rHjhsndRNyjQBSeAQiFiis/LC6n3Juwi/dATWWF8/oW
	 kuP965CsGOU49PmpGxzljQwfcaKBL+bg+XhkkvJu7jnoZC4IFJYOIfxuE35Xold0b/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obxRDaiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E20E606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 05:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obxRDaiR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793150;
	b=Mzl35n2Ej1yKadhYdDS4ICBwP4Ac6ar2loHm79pzlEq0OaPtMZMTzEFR1yM1q3k/iX8T
	 5O9p1tAdv01yCuFyn6SSg+FVKx+FLwcM8TCF0vXpuTKMUKnUloA3red97qHnrzYqSyLec
	 LCDW6i8kB23RJIeT6qSa1XyBoZQKfNRxy3JTU8muO07o408VF3mcc1lqyKGDVJv93Sd1N
	 XgYgStgidQhnDmGV3n2n4IHkSUyNviwKELN7VDhWYni6+2xFURbL6Y8OyT3/Gzo4F8H8R
	 tdTvU1BFfawGGj4eUzRF3wVNYJyxJNH4jNi6UJUQvMe/hksU92DGCu/KbYP11pfAv5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xs33J71ONLFTOiEExnWP2cpvKW4RB0Cm/aYCJHNbBAA=;
	b=BA4ZHP6CPsHSSJESskKo/DvbLSO6ImhMLBMsvsn4AipI/EU2iDq3iwej0yG8PW+JbdWo
	 ED80rTvNtAh8y00XjoMb1NPP9xHfrFpvUZdAvxCTnpvEa0374eYzVm362s7YGmwCGMdVJ
	 s//t0aS0scDrBixkdQZaB09ASultWPLZJhbxDW8qdWHSE7nmyWlF+68Z9WeoLGwAFpCP7
	 xsZqLjCydtJwfxGy8K8LXZSwIeD7j9O3JrluKIa8c6ItdbEfeqbctZDP65yCPgkvej4PE
	 QubE1zjIgqlGkmj+aEXCL+GFoQzMLEnlzC40mIODaAaXrGzBSC7vf7/atSn/j0CRV9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B50C1F00936;
	Wed,  9 Dec 2026 05:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793150;
	bh=xs33J71ONLFTOiEExnWP2cpvKW4RB0Cm/aYCJHNbBAA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=obxRDaiRVJH4o72UCkMYlhVXhVaphiK/wNveP24v6No9dfEnJoJmJoAIFtS1AoxYZ
	 fiCZJoavZ/sNFFEV8lcvSwOphOdSQANCFZhcn4/i/zFFajMNa9n2X66LlaaMQqSm8m
	 2Pjc7zogUwgDHfaw8GMnpPVk+sBZdKXRR+D/KIQ8nsw95chXldvnzT1K81DKuDkTfh
	 baALv0/UnjZXfTt9/Bueugnc0teTi3sXZ7c/O3/q6U7I98x9kdv4MMoFPwyMfKOd8T
	 NLLCI4PRuYtEtt4b/9z8nQDKNsX3O0ZhJu76tc3DgaMvTgIu5pg0ga3zvsY5fqRj6y
	 bpdAsOKt7DiOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B41550F53;
	Wed,  9 Dec 2026 05:12:29 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 06:12:27 +0100
Subject: [PATCH] wifi: wcn36xx: handle lost link parameters indication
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
Message-Id: <20261209-wcn36xx-lost-link-ind-v1-1-d53dfccc6cf1@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm0ChRDxKsTFMFStkkKm/ExCu
 DujLr/FezsYB2GDW7ZD4FVMRk0oLhn4l9Mno/TJQDnVBeUNbl7LOkYcRptxEP2gaI+VI2qYHbk
 rQWqnwA+Jv297/9uW7s1+/s7gOE5ZteVaeQAAAA==
X-Change-ID: 20261209-wcn36xx-lost-link-ind-4a229eea2a82
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793146; l=3602;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=MZ8sX4E2hKOZzjmL02+IDPM2sMiKphe2his3ncuMLJk=;
 b=4CVx27NVSu5VLRYPbhRm4zWwubrggrBs+NekDC+njyGpOF8I3vFa0uuxDvUkY1VL2KjAUwqOS
 5Ddcz84LADeAcOpWn043o4cQjcWt9lBgHkkkrmepUexYmt6h29Ak9VJ
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Some firmware versions send WCN36XX_HAL_LOST_LINK_PARAMETERS_IND
(312) when a link degrades or drops. The driver currently reports
this as "SMD_EVENT (312) not supported".

Add the message type and its payload definition, queue the
indication with the other HAL indications, and log the reported
BSS index, RSSI, MAC address, link failure counters and last data
rate at debug level. The indication is purely diagnostic and does
not change driver state.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/net/wireless/ath/wcn36xx/hal.h | 16 ++++++++++++++++
 drivers/net/wireless/ath/wcn36xx/smd.c | 25 +++++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/hal.h b/drivers/net/wireless/ath/wcn36xx/hal.h
index ef9ea4ff8..43fa56681 100644
--- a/drivers/net/wireless/ath/wcn36xx/hal.h
+++ b/drivers/net/wireless/ath/wcn36xx/hal.h
@@ -367,6 +367,8 @@ enum wcn36xx_hal_host_msg_type {
 
 	WCN36XX_HAL_PRINT_REG_INFO_IND = 259,
 
+	WCN36XX_HAL_LOST_LINK_PARAMETERS_IND = 312,
+
 	WCN36XX_HAL_MSG_MAX = WCN36XX_HAL_MSG_TYPE_MAX_ENUM_SIZE
 };
 
@@ -4970,4 +4972,18 @@ struct wcn36xx_hal_print_reg_info_ind {
 	} regs[];
 } __packed;
 
+/* WCN36XX_HAL_LOST_LINK_PARAMETERS_IND */
+struct wcn36xx_hal_lost_link_parameters_ind_msg {
+	struct wcn36xx_hal_msg_header header;
+
+	u8 bss_index;
+	u8 rssi;
+	u8 self_mac_addr[ETH_ALEN];
+	u32 link_fl_cnt;
+	u32 link_fl_tx;
+	u32 last_data_rate;
+	u32 rsvd1;
+	u32 rsvd2;
+} __packed;
+
 #endif /* _HAL_H_ */
diff --git a/drivers/net/wireless/ath/wcn36xx/smd.c b/drivers/net/wireless/ath/wcn36xx/smd.c
index c0b477345..7229ad4f4 100644
--- a/drivers/net/wireless/ath/wcn36xx/smd.c
+++ b/drivers/net/wireless/ath/wcn36xx/smd.c
@@ -2826,6 +2826,25 @@ static int wcn36xx_smd_print_reg_info_ind(struct wcn36xx *wcn,
 	return 0;
 }
 
+static int wcn36xx_smd_lost_link_parameters_ind(struct wcn36xx *wcn,
+						void *buf,
+						size_t len)
+{
+	struct wcn36xx_hal_lost_link_parameters_ind_msg *rsp = buf;
+
+	if (len < sizeof(*rsp)) {
+		wcn36xx_warn("Corrupted lost link parameters indication\n");
+		return -EIO;
+	}
+
+	wcn36xx_dbg(WCN36XX_DBG_HAL,
+		    "lost link params: bss %u rssi %u mac %pM fl_cnt %u fl_tx %u rate %u\n",
+		    rsp->bss_index, rsp->rssi, rsp->self_mac_addr,
+		    rsp->link_fl_cnt, rsp->link_fl_tx, rsp->last_data_rate);
+
+	return 0;
+}
+
 int wcn36xx_smd_update_cfg(struct wcn36xx *wcn, u32 cfg_id, u32 value)
 {
 	struct wcn36xx_hal_update_cfg_req_msg msg_body, *body;
@@ -3319,6 +3338,7 @@ int wcn36xx_smd_rsp_process(struct rpmsg_device *rpdev,
 	case WCN36XX_HAL_DELETE_STA_CONTEXT_IND:
 	case WCN36XX_HAL_PRINT_REG_INFO_IND:
 	case WCN36XX_HAL_SCAN_OFFLOAD_IND:
+	case WCN36XX_HAL_LOST_LINK_PARAMETERS_IND:
 		msg_ind = kmalloc_flex(*msg_ind, msg, len, GFP_ATOMIC);
 		if (!msg_ind) {
 			wcn36xx_err("Run out of memory while handling SMD_EVENT (%d)\n",
@@ -3397,6 +3417,11 @@ static void wcn36xx_ind_smd_work(struct work_struct *work)
 			wcn36xx_smd_hw_scan_ind(wcn, hal_ind_msg->msg,
 						hal_ind_msg->msg_len);
 			break;
+		case WCN36XX_HAL_LOST_LINK_PARAMETERS_IND:
+			wcn36xx_smd_lost_link_parameters_ind(wcn,
+							     hal_ind_msg->msg,
+							     hal_ind_msg->msg_len);
+			break;
 		default:
 			wcn36xx_err("SMD_EVENT (%d) not supported\n",
 				    msg_header->msg_type);

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-wcn36xx-lost-link-ind-4a229eea2a82

Best regards,
--  
Devon Openheim <devopenm@proton.me>


