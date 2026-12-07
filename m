Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635527;
	b=tTn0B7baWNXiWXwlvMJlBywO32uIjbSdv4HBxeoNEmdhb/YjonH2OV1/bDOucFjhD97p
	 LwKC7VA2A5BWobpMUJjg7mpFFyRU6S4J51AYRUh1ITYtUCbt+adFRR3/jZdJRFUbJViwF
	 FHEQ10U0S+2mPRQJav13ju6HA8C2igX97x3tM5/3e7Mna5jnNGsc6oSHwsLlW8BDjYZii
	 J68/MoMV654O5ZkKty9tyaeirhr5dyzLKPuLGslYx7OnOReanC9ngqSGEBmgCkJhUhpmk
	 5p0fM+wU3XMg0NtGk8/WTUqijdOeSiBmJlFBdzM9ghn8EPD5n9AGK7nLfoohq2gq/OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCWm60eE0BrXKJ5Kwhh7UOGcxnBdGwovsav7ZLP7/kI=;
	b=Tq8JGDbtXPmOsoKuMmbQ+AKMYnJzTrnC6FUFxFoegNNDQ3KpHXom43nALnW6jrWMy2hI
	 JwAkU8zJitZN0zU2gbpoFvYU1QP0SM1xN1ZsAxTm1Q+TaWMTIgvVIt/ufvtjRl7gMzS7m
	 SbTuYf4XMWu2ny4IpOSpgA31UTpLvIBD8n/6spxmED9snIAE32I4+RJjiV8uGE9dtWVBt
	 z0pNYeNxA6qDRlgzccPu8qt8hNUM4viTfQxWEw4N2DIgsEGknLw8NKeyKPCOoL4TVzL74
	 RgJPPTLFlNILTQ4So2OpmwARz9TrqatuZUv+Lu/X9g62SvaN4MSNGIvQQaY8kpRQsOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1rtqSv5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F6606A687
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1rtqSv5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635527;
	b=jlWADef+7wjudbAadeLr3LSfpNPKJDbo1uQbTbgpfbUcubOif7XuH0sHRZsWXG5yh0tY
	 mPlkVNc6bAVBVbgve+tv/wDqmeB5V9UvvP9D99UUMDZENQ03sfqOqOSs6sR+5yB6GqgNR
	 5i3mutSqI+i1rk33wke6Dm75nCt4Ue/iO8yHaBlrIf92yNLDV7J+2bg3RcnFXd2Oe9HQV
	 aoKERd322liCEOG9pW3Cw9gSvUksVRH3/VTNXbFTcowcD/XpdBFP+3XH0x1R7UUrLVqcs
	 aQhabP/yESHBs8QlPr7fEuIsKy7cxMB19o9mE4oKuVQoP3IjKfRByjVn7LVWfFLEPaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCWm60eE0BrXKJ5Kwhh7UOGcxnBdGwovsav7ZLP7/kI=;
	b=h1cdB6W7P8/Ccm0AMRFAfojLon9WDytMwyhv2T18ke9LjK4pmAwYI11wKhkQPfOga9mW
	 ettGsJkXshpVfKsfhVp6PLoIgz/NstyE8mElqD8Cu5td0zIdR1x9wzYJJlOvePjR9ekdA
	 r+NgKlodRfmz44xBpg7iFMhXIF6OxXQV8LFNoJKhZvptWux5w7hm4gOMosdbQWPWW6ijW
	 n/ZwpTHtiS5HvuGgHxiCjftvWyz9gtrMEFVJ55YTRABiaEbB6rXC+p1FOaWEiXj9EwoKh
	 9axe0yHxrDKj34beOAmme6ntO97GHxOGMvdlddQ2u6M1nPutc4dWuo/tnkgoueWZ2Mw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 568C91F00A13;
	Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635526;
	bh=hCWm60eE0BrXKJ5Kwhh7UOGcxnBdGwovsav7ZLP7/kI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e1rtqSv5OjgIrS4jZ5pAwRQpN9W9plfNgqhB8bf4EFfyjyA7BVww55lUqyJdPBJnx
	 rcHI3XDDAMhvG9xl5C3JOf3hp0G8bmsbpQ5N/WhaqyDGRRZ3NfNBaRvm6FpmGDq5BE
	 OeiMDNcxgtXPT2patoveZxPNDiL8Ja7UCaxRyPT3R1ZAgVYqlrWDaVXhF6whh635HL
	 eC6DFJbvzJVJ9it+9nJPrRJ1uwMGciRZB9VhpKjVoHj//AMQ+Hzd3iXEdmPsnMxj6I
	 doUhX821+ePxZHrj7OPeNU2Yw62dFPmDruYNKTu3Ne1B0Joh8YAcjm+rxaX6QY1ZfU
	 o+8Jk/H0Kz6mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D775850C04;
	Mon,  7 Dec 2026 09:25:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:25:27 +0800
Subject: [PATCH wireless 3/4] wifi: nxpwifi: validate scan response extents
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
Message-Id: <20261207-nxpwifi-fw-lengths-v1-3-9204d8bafbe5@gmail.com>
References: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
In-Reply-To: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
To: Jeff Chen <jeff.chen_1@nxp.com>
Cc: linux-wireless@vger.kernel.org, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635524; l=2539;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=4noGsRlXGyUC27RTNHlCvymjThEbIYoEdEScSQCFZNI=;
 b=7U169J3W6qUbVhbwcOa8iROpshf8H7Mp33qRt+LHgynp/YxFAfxtKURirbOjIsJSSKu6LreWZ
 +029UAHmUqEA7AgroBl0hque9VR5XIestbf7fn0Zmcdvx0zXWGRJlEx
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

nxpwifi_ret_802_11_scan() subtracts the firmware's bss_descript_size
from resp->size to get the size of the TLV area. Nothing checks that
the BSS data fits in the response. A larger value wraps tlv_buf_size,
so nxpwifi_find_tlv() and the BSS parser read past the response. For
BG_SCAN_QUERY the old size also ignores the 4-byte report_condition.

Reject a response that is too short for its fixed part or its BSS
data. Compute the TLV size from the real offset of the BSS data.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/nxp/nxpwifi/scan.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index d68fe4c5a32f..2055a586aca2 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -1950,6 +1950,7 @@ int nxpwifi_ret_802_11_scan(struct nxpwifi_private *priv,
 	u32 bytes_left;
 	u32 idx;
 	u32 tlv_buf_size;
+	u32 fixed_size;
 	const struct nxpwifi_ie_types_chan_band_list_param_set *chan_band_tlv;
 	const struct chan_band_param_set *chan_band;
 	u8 is_bgscan_resp;
@@ -1982,6 +1983,14 @@ int nxpwifi_ret_802_11_scan(struct nxpwifi_private *priv,
 		    bytes_left);
 
 	scan_resp_size = le16_to_cpu(resp->size);
+	fixed_size = scan_rsp->bss_desc_and_tlv_buffer - (u8 *)resp;
+	if (scan_resp_size < fixed_size ||
+	    bytes_left > scan_resp_size - fixed_size) {
+		nxpwifi_dbg(adapter, ERROR,
+			    "SCAN_RESP: BSS data exceeds response\n");
+		ret = -EINVAL;
+		goto check_next_scan;
+	}
 
 	nxpwifi_dbg(adapter, INFO,
 		    "info: SCAN_RESP: returned %d APs before parsing\n",
@@ -1993,10 +2002,7 @@ int nxpwifi_ret_802_11_scan(struct nxpwifi_private *priv,
 	 * TLV buffer size = scan_resp_size minus the fixed fields, BSS
 	 * description data, and the command response header (S_DS_GEN).
 	 */
-	tlv_buf_size = scan_resp_size - (bytes_left
-					 + sizeof(scan_rsp->bss_descript_size)
-					 + sizeof(scan_rsp->number_of_sets)
-					 + S_DS_GEN);
+	tlv_buf_size = scan_resp_size - fixed_size - bytes_left;
 
 	tlv_data = (scan_rsp->bss_desc_and_tlv_buffer +
 					  bytes_left);

-- 
2.34.1


