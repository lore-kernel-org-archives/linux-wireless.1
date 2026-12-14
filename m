Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230664;
	b=3+I/C0OFURtQJo6GUOd+Y/1tuwwGrBCHDyapgTsOgZKDBqz9bvmn16xKCLTQm8uDGDlx
	 ffJ1kDLgRhi6YpSFRqkMXesCy7IAk8IiE09eU+xfZeAWYGyMJ7I8agS2fOIarjgFttyI+
	 PqJ7x4jGV6LE6pS+AQRKxbWyelNkZL1uKEOJthVHy+UC6NGeaY9oZhVBl9SdRwrRiZRid
	 JvDWyEQamxj8kxGbXYHonDGgEGIwrFos3VlTGA6ESJdqBk6Xo62dTX5/ccDTISadUZoEb
	 kNLb5DG3pTSZnyxIc3OFTchOdfeOKggFayucBzOfmU0AR4anIEr0KpSvOpoxLm5Np1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VMhK4h5bpRL5mS3r+I2PvtmPargeXleR/OXujrwOioA=;
	b=2GqMaRrONL0YiLxI/ue6YzFgNEvs+PT7ul7MfOoZkPULCv8ufc3LkFNDaDCzLKhqr7F3
	 nFONWNCm7TAhk39uzukP6X2r256c/EF2hDmKwe4QGucbBHg1cWoazRakhfhabGcFnXZuQ
	 VnlixsX5jnGW9ySbHT0fXIxI9BJ+XlI+vbL/cMUCNYrk85HWVNu24SK44L/+X6xj84QpI
	 EKxyEttplWExYsmXVaGRKnsNjArmzvhVjywVRkJNRpD6HiDq8KnLZtujNmHKAmLLP4g05
	 uupdkrKsY28850U+Rrfy2rcfhXMMfQffolJPbX0PvbJV1LNc4EewueiidW4/u5rgD7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXWmFcAP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56550606A338
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXWmFcAP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230664;
	b=QIVjaXwFATfBbZZDsDoEIbFpn7qeF3SSNAibqt58iaNcXAnno4BDGXGbGZ2IkDeEsbaE
	 QLXHSRGeonswsjWH8DW43gpLIqulH0SvwuHJEflf5Vs2mdD+360843rnmsCgcvpgf8s0K
	 pOAD+SHIjOVt+qkqcg5v5FRyR5GgLs+6XSrEreEdMIW/ZYF6JOUgQ6d57L3TPnYHBKfwI
	 nOpNgK/DgDUkzb5WhZh4woBOlhfVbRo8OKry0f1JieufihEW7Y8C9fyizP0PZMVxYJ9pK
	 5EzAeHbt+rqk4hwDuPNF/jD+wzX7FzO+JElj5LSgvzYjXLOmATclne+mWpyFpci8Cgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VMhK4h5bpRL5mS3r+I2PvtmPargeXleR/OXujrwOioA=;
	b=2e56tB77RTsCray52wI0ru2iTbTRuPkSsKkoiFtNgjMzPRcYr03vpkuHoHJ9dOPdEdwD
	 6gRx4OklJ5he9/rllzL17scxkT+pa6A1ID1NAR+4QGtbJqzluiT7SE1oXncjkYaP0kLPS
	 YgRPfgcUulmh3vAD8HWNSFBUHE2ChhG7BGU5QntLGfPoZ9A56Phkl0JgyL+ePLeBzw7Yy
	 34uvRdkO3OypxWV2KyyPg5KBcan+gifLJ2Hmxiyh/KvdIrtIXgg9h1HBm5218fpav038x
	 rz1a7DOCGNle1T7jsK1g5Gb1wNGOW8MWk4VNfwSlQ+MxjE4Dqo3sB/rcUg3g91HDNhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9621C1F01565;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230664;
	bh=VMhK4h5bpRL5mS3r+I2PvtmPargeXleR/OXujrwOioA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YXWmFcAPfq4H0zMoX1SnXUx0BN6MWvfOg7P4MaWVkMqHVROSOMD1m9oeBAkcDGJ32
	 f991UXkzSYSrqDkHTmMndpAg46j5WSzfHcMlE1hxQuVvTt3ZFgQLfK/n4kFADRw+BT
	 ydrcKndgpwsrc1GVOyK+gHPCaNUj5SXawF2t0wdZ+YSe7zYaCgblmKK4EV4IITm+G+
	 P/NjxXP3NeM7EDO4BoVPrt/7XT5YILpYBxvfRW0mpixL8UxwvJh6TaDnkK6Zm4qsE2
	 B2BPHFDX+PbrLCZAq7+x2oipgXqnaBFQMMMkqQ8ZvjPCOBeDOKkp4CkVKMw0TXj97H
	 sRG8fKAZRAUlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2ADBD53A10;
	Mon, 14 Dec 2026 06:44:23 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:24 +0800
Subject: [PATCH iwlwifi-next 3/4] wifi: iwlwifi: dvm: fix the RX MPDU
 length check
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
Message-Id: <20261214-iwlwifi-dvm-fw-checks-v1-3-b84e12bb9750@gmail.com>
References: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
In-Reply-To: <20261214-iwlwifi-dvm-fw-checks-v1-0-b84e12bb9750@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230661; l=1327;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=rAkuXJ7gA2GrAnSLdnR35XFwwpi/UMrW2qJDM18StQE=;
 b=pNo9TM99eRxzMoFTgD9u+jnPa57yb1YhYm3wXPIwiAQ+YUCGAGEtRLKsFvviPcgtOTT9J+m5x
 kkclwI3uyZaCKsArmDdR3nWay9NaD0CChb6xLf0x1qMs3VMQ8LlE2NL
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

iwlagn_rx_reply_rx() checks byte_count against iwl_rx_packet_len(),
which counts the 4-byte command header. With a byte_count up to 4 bytes
too large, the RX status word after the frame is read past the
notification. For a notification at the end of the receive buffer, this
read leaves the buffer.

Use iwl_rx_packet_payload_len() for both checks, as
iwl_mvm_rx_rx_mpdu() does.

Found with a CodeQL-based static analysis tool.
Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/intel/iwlwifi/dvm/rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
index bc11aec2d328..2c7d10694cfc 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/rx.c
@@ -780,7 +780,7 @@ static void iwlagn_rx_reply_rx(struct iwl_priv *priv,
 	struct iwl_rx_phy_res *phy_res;
 	__le32 rx_pkt_status;
 	struct iwl_rx_mpdu_res_start *amsdu;
-	u32 len, pkt_len = iwl_rx_packet_len(pkt);
+	u32 len, pkt_len = iwl_rx_packet_payload_len(pkt);
 	u32 ampdu_status;
 	u32 rate_n_flags;
 

-- 
2.34.1


