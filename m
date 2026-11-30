Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073848;
	b=rA1b9elIS5Tm9dZxEpJbe/D3au2HyySrdlvo6H9GTi4xNeZkpP9Y0efw4jvEOA71FhWy
	 LNNhw0I6O7+t1kSLkBSxCaXVRIpz//I+ERSbJUYvec5MNLcfZCNNYCaMJZb9A41Ei9YRW
	 boWKaSwB+goDAj8NZ8ZbzTbHfpHI6NO9JhnZRCE8mOElcIK2GfXvW1EUR4bquTApjgtYP
	 MSLzz1R9U1BwU37YkW8JQmrj9BsXpO1teNS9oLAJmpfRYmVb7d6yaEab0mQFSFBGxt+en
	 mmRtQQ8Pbb6ookebvGKVZre2qBMnDvlHD+K2sESt/tUCna096SN/mT7rDFSmm271HwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
	b=UCbnMUICAasdwwNTSrpEgfPugg40Hl2ywltx5o/sRW/IIOFSqRq7mTfgZhUyf9yM7AU9
	 PhatNUz4+HfRQ0klEoe397JtHPjTpwyznK6NCClIq6RLaRePXx15cZfkMygw4tBOA0i69
	 1JeBePeezQNMVcAYp+sF1iEsytvjlJHY8TZw78t1yvteLJtlOqfpzm5SRuelGPraa3Ghh
	 7gDzzcIpy9Ejg1e3kGheQkJjT+Pr+taCLgKFD5+oKXz8ygFrQLVmozuWgpei0q+luRpCg
	 gr5LfG7cp5t0fJQqXtcQgkzjyBd/76h2I7m3ijYmZi5SjWtr/+Quiq6x0yV+mj9hTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoi3pDtG;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1325606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 21:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1325606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoi3pDtG
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so752130c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073847; x=1796678647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=Uoi3pDtGD1pT+xHPRoFju25MkUfl3YT0vc1GD4kxQn2pZsBUdzqVjTnnEcpFb9NvsA
         VPCj3Cf2QwRfma6FaqgC88qc5bQYqbm2jPwCgfRMTv7dKxGVwVQwirGmG4e1RMJ1AaWs
         FNTjbhEFP+Gi/N5dL3J6opJnJ8AeYk+dO3WUUr+GhB45fKv204/ARq+5wgzV6gBhpRv/
         ioyfm1m9yTPbIXiMPmfVF9/GwCCU+IbBOl+z4UiE3MCmvR2M4Ijq/MDw7mYCVyrFvplM
         g8ful424Nd6/k8HNRrAVW1UlEZ90NpAcxtOh9UFIAhPlIzJ+lZ4F+NpA7UfVb4z3+dXg
         dOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073847; x=1796678647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=MyMbDinIrJj0LEdjEqYdaQS6lVXB042Ix1tFJsr77AaKfTc1K3+w6P/Bi4tgzwsOkQ
         cN87xd12Whkui+UUzn7Q0CdP4g+2l7v6GMwi7dqVK3TAfKQ94XcmIJSUP8dwxUPFS9gT
         LAmcmFRSQ2CjYizPl4DnR8W6iShEjAlmOhmV1EWABRcTNlL0zTVeJHFr1xyEJ+k+vywS
         GGRJqkBsGVYTF//s0lKJyFsBH+o3O5sk9q7FABaEt6ps9sV8osvKnbx8nsxbPsWcVmaK
         2UoJrIIL6Fc1YnFCNC4LzOVorffhn8JNzDxUjDuBQ6MtDhetzQA3CBpI1AcQzbvYjZoh
         283Q==
X-Forwarded-Encrypted: i=1; AL+hErEuDr585fNRHCm3tPm/ROTRaSuW1YCm5b/HvgAjydBj/XSVyyT2OhN9GlEuZqP8Cw4AZV9hSlVDsdXbhmqHIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9IgB3QNvoUjb2SumxWbavwintLdmf1BetTyEMQqXpAAyryzV4q
	f2Hw/BKBOXrpCerYKiR4d/gAMkpnVjEEpAHmJ4u1N/hBcp/F2n0/88aMWRuxKsHabP8=
X-Gm-Gg: AZFdTZdChU6BMrZ/FxP7rkgcePe5TsoZi7kWo+c8YLn+hAzvqrVIMkhd3kv5U6xB3ia
	98NgMsRqLjTorNiVfvKtOrsC+H2mHaj7A8F5vp0RiN2TJLD8RZ7A/Wzj0+p0vS2aVBPp88GQQnp
	5Imx5T5dSUqfttutAg6zPvhsoHgNWMRahBKOvmIUDhwbJ2Ja3c6j4Ec20KiPAG4Ce1CYLhQTQhJ
	ycH5Ix3M+aXlwP39qjKRcxhUkanHrfjUUI7P+ftSslT69UqodZ30eENWhsbDJBAaOVvYYCp2rcl
	iyio1l5lcy5/1vlBvHr5BuoROWPMYtQdSozrdPDWHY/5m5oqk0mTAHgob8zH0jn4CnKQpBretJ8
	i0exSGhWlSPTQLyDc2MzvZNsiOodsniWr5SVJ6NZqpF3ZLC+bpLnW/VHSEsvhbkaDzFckgycS4D
	lA00QgwWHZ7Wipd8BslFYBnLY6AYGTSEqegx3o1ZLkScHeaeO70F1YhMtTcHcVe4pfKEKN6+OrD
	1D/kyGwjXayVpoReXn4b8cdZiIsZ0Gw1zxcdmnNKuARY9JLzqv3qy9MKMDDJl4dWVaZjEfiHI1K
	OsBzsqJiSCr1sAg3gOZ/oIQLYRQTTnJqwUNk1cZkk9QwXMf+N3W7mCavcI2Zlt6Jpxq8wQ==
X-Received: by 2002:a05:701b:2202:b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5b7135915mr1919911c88.20.1796073846880;
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm130562949c88.9.2026.11.30.13.24.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: jjohnson@kernel.org
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath10k: validate skb length for WMI mgmt rx ext_info
Date: Tue,  1 Dec 2026 02:54:00 +0530
Message-ID: <20261130212400.85543-1-ertanuj96@gmail.com>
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

When the WMI_RX_STATUS_EXT_INFO flag is set in a management frame rx
event, ath10k reads sizeof(struct wmi_mgmt_rx_ext_info) (8 bytes)
starting at ALIGN(msdu_len, 4) from the skb. However, the bounds check
only validates that skb->len >= msdu_len, not that the skb is large
enough for the aligned offset plus the ext_info struct.

If msdu_len is close to skb->len (e.g., msdu_len=99, skb->len=99),
ALIGN(99, 4)=100, and the 8-byte ext_info read accesses bytes
[100..107], up to 9 bytes past the validated region.

Add a bounds check ensuring skb->len is large enough for the aligned
buffer length plus the ext_info struct before accessing it. Both
ath10k_wmi_op_pull_mgmt_rx_ev() and ath10k_wmi_10_4_op_pull_mgmt_rx_ev()
are fixed.

Fixes: 7d5efd088833 ("ath10k: parse Rx MAC timestamp in mgmt frame for FW 10.4")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/ath/ath10k/wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index e57588c..91142ab 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -2346,6 +2346,8 @@ static int ath10k_wmi_op_pull_mgmt_rx_ev(struct ath10k *ar, struct sk_buff *skb,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
@@ -2390,6 +2392,8 @@ static int ath10k_wmi_10_4_op_pull_mgmt_rx_ev(struct ath10k *ar,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
-- 
2.43.0

