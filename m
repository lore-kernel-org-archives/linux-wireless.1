Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635526;
	b=Ayep1P+2ocUmYqGIZflZQog4oa5cnFKU/MqcVfuYj37vZEW7aZgULHw+y2Zmg6Zh9R3a
	 /mBOkHHyO5hvRSyDO5L8xCRzz3kAJG9vEbJpNcbhtuQb3PxEAIw6QctIg3w+KEE6X0T1a
	 eeTyCMxRZU0MiSte/df4jmWH79sfFgFaSEUZSapEDZBxs9ae8m6a04bhU4mgtBmzIenqw
	 sziRokKTUeTaB+4GiMNdfETLQ6/6iB7Dc+9mScSuOkxeqWQZOd10+OQ1zoAaXIWRoVr3E
	 wX3DuCk2Ua3ptZCzKM0bu/2j7ZFRxW9fzyY69Ckki5v1p42wb4qeLaCw7awYtjAxgng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635526;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YYdlmav1YV8zFu0eDprAFB7xj/ejNN+rHUXmVp9beX8=;
	b=ARKmwTYvsUfrvtdpogCeY6TC1KhomZWm8Pbf3vn0RdE3NqlRyGFt5slAfUAg2GKTAELj
	 zX61T+ujgprqVi+xRgkbfRN6mI8yIn09+MveCdk/eo+znxBUZ+vl/5k11+elE3JMOwciu
	 lTddSx3Qlk43i4WgFMgajksUXJyDk8AtXqRYitd5CyIo1qCCXDXrNKoRcZY264ItRttdt
	 OTDeMUyWnoPh/2wtpMmGfTxyOej44Um/+sDZT/vW6nik2cbEi/+DcvTPYphSwZZXm2jfn
	 r4ZJ+ndCb+ksGUW3bc9s+P+TeFl1UPLM3E9FfbKf9f4Kpj8XPdVWKtOjFJ5bpHrwxQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3aZnL+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DF7606A321
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3aZnL+I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635526;
	b=UMcz0vaVxO4V3zzcOPHVavqLzZUM6urwWDNxykC0S2gnORCiHOwlLNFhCTAKV6/ylhR7
	 +5GFSozPADKEFNMqs02nTZ4MI3g8rmlCmmOW9LtPfd0uSKqlXa8cP/WCY4rPhFG3ngdom
	 4p46KVum9OKKhR51cDSirEcMIMXZX6jTy0HVXzuJIMM0KDByeMhSEhnSdXscAZNX+Dmk8
	 FSuVu1qFzhbVzBQ0cVcggEZ/VhBbeSVd4MOoYMItRKsiyjhEdI5+wKr/t/wsEd5qSpVFT
	 FV921QTf5hgi2CFyfl6LFq11wIozqRHGCbHe5UQtQ6PXT9CPM0Y9Ny8U30tyny1Gymg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YYdlmav1YV8zFu0eDprAFB7xj/ejNN+rHUXmVp9beX8=;
	b=CQvdWrrHZnMRa+i03z31ZIk9fmYdkJAwXqpyWyAj5rhdxUe4jh7kCKoQj4IknZ7g9nJm
	 v/7Tl/u/by2jSemRFWenbdmEsnYvaDktJF/7Sfx0S9A4AaivFxPTvGbNJX2I73JUc/mWb
	 DLSXvNS3p6nU+Ar1I5q/GECQUhF5cKXOGIRqJQng/yKUirwP+1NKQrytdlJNyEbQQgqM4
	 s+xdRXQ+FyKebi30HpEh6N8hdXxgdhLSp02zCh0sedNNQ6dFOcZQNKhDY2NwPDtZJD8R8
	 k27e60vzUHjmXVlYRPE7jIN7zOT+yyGiNP3g+JPoxxAlzi492Pno0x5DMfX7Ue3KD+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00A4B1F00A07;
	Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635526;
	bh=YYdlmav1YV8zFu0eDprAFB7xj/ejNN+rHUXmVp9beX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F3aZnL+IUjwRxeU8NmQi84Yh82vOmEM3r7hXle5D8Wr9U+SYhYY6BVmMi3qpznFOz
	 B6ueWhJXAbHBzZrgTy1dfuu4TjVJPzkrOe+II5CphOpICaBIoDOSrIDTyZAJAn2VQ+
	 H7TSilgvvPDTPVUKNPXr4o4t4X4cq0hq9qmK+J1X14vb2IhafIf6yvakkCZv/Zk1sc
	 vxMgq9b+Sv2aayrV9L+KveD09ZyVIgvw0piAqMJ+3E4LRngo/YudbrIbtiKzcUNHzn
	 r0XtH2YjxqvwksFOVmjDYO2UJizbZyPMw4fGOA4vxCxZYr6hayDFk7/RCaRTnxC2SS
	 A26cgxTjIvpDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 801D650BFA;
	Mon,  7 Dec 2026 09:25:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:25:25 +0800
Subject: [PATCH wireless 1/4] wifi: nxpwifi: validate GET_HW_SPEC TLV
 lengths before parsing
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
Message-Id: <20261207-nxpwifi-fw-lengths-v1-1-9204d8bafbe5@gmail.com>
References: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
In-Reply-To: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
To: Jeff Chen <jeff.chen_1@nxp.com>
Cc: linux-wireless@vger.kernel.org, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635524; l=2286;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=y2A5ULS77nGlOVKouYEaicYO7k1atpWO+m03Rbaucw8=;
 b=o5+GWJbC2n/BlVTeu3aF7n0fxnuLwLg2z9oOwhMSGHqimbQ0xuaramEPZOdedD4EqFfUYH1Ay
 eh7cQe+fMLUDhxs3zVawBOv5ocQX2sLEU+XJSOcQaCwSLorhD8TaDJY
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

nxpwifi_ret_sta_get_hw_spec() does not check that a GET_HW_SPEC TLV
fits in the bytes left. A TLV that is too long makes left_len negative.
The loop compares left_len with a size_t, so the walk then reads past
the response until it faults. A response size below S_DS_GEN wraps
resp_size in a u16 and also sends the walk past the response.

Compute the TLV space without the wrap and stop at a TLV that does not
fit.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index 56c2d99722d8..09f9e3b2570d 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -51,6 +51,7 @@ nxpwifi_ret_sta_get_hw_spec(struct nxpwifi_private *priv,
 	struct hw_spec_secure_boot_uuid *sb_uuid;
 	u16 resp_size, api_id;
 	int i, left_len, parsed_len = 0;
+	int tlv_len;
 
 	adapter->fw_cap_info = le32_to_cpu(hw_spec->fw_cap_info);
 
@@ -89,12 +90,17 @@ nxpwifi_ret_sta_get_hw_spec(struct nxpwifi_private *priv,
 		adapter->is_hw_11ac_capable = false;
 	}
 
-	resp_size = le16_to_cpu(resp->size) - S_DS_GEN;
-	if (resp_size > sizeof(struct host_cmd_ds_get_hw_spec)) {
+	resp_size = le16_to_cpu(resp->size);
+	if (resp_size > S_DS_GEN + sizeof(struct host_cmd_ds_get_hw_spec)) {
 		/* we have variable HW SPEC information */
-		left_len = resp_size - sizeof(struct host_cmd_ds_get_hw_spec);
+		left_len = resp_size - S_DS_GEN -
+			   sizeof(struct host_cmd_ds_get_hw_spec);
 		while (left_len > sizeof(struct nxpwifi_ie_types_header)) {
 			tlv = (void *)&hw_spec->tlv + parsed_len;
+			tlv_len = sizeof(*tlv) + le16_to_cpu(tlv->len);
+			if (tlv_len > left_len)
+				break;
+
 			switch (le16_to_cpu(tlv->type)) {
 			case TLV_TYPE_API_REV:
 				api_rev = (struct hw_spec_api_rev *)tlv;

-- 
2.34.1


