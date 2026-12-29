Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516596;
	b=RNkfyYSfd7SMtFDywCRBzwetFw85aWThgDYeM24sRuVXo3yDeGHLQCxcFJ/cVyLx+mEI
	 /Prv3WHjUUenB8DTP1CUr4Lau2ZUmiwYS+gGsqpWFn/hfCDLLASHzjhvGlCFLtb/klINo
	 Ju2epKHWrbCbK82iPkd5Tp2h9nLCutqwrGTulb7krSsb35dFAI0RddceymIP5X0ovBZrh
	 nk9UM9+pV2maoBx9U0FTeRc7HdUoRBbufKVt1aTBJYaFtrtxC9JmwJMRsjdUSOY7IhV4m
	 wPnYErZHlE2+Q9D8AGrDnnXbkJNTYSf0Gh7ZA7Frt/0YlsZUP5lKguRiniaykV2bu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
	b=hMXQqePOYI6GV8Uyp+u51z0u8IoLOqdaoq/FGZ/h5SdoS9hby3uFcT2vTPvW2Z4zzBHu
	 1lS0Kfz4j3rS67ugAwygXqbYpIHtNkvqenrM/PsrxBLDnt7R/FPesmJTbCF+mcNxUidwP
	 3Ildo1WDx4DSH4pZvwofX1WfVAYjbDdzX58VgMnmYF2JeT2V5J3yHmVBOHxFAEBsPDMfH
	 VqWJ4E47pIYvssB8C1Krbudjjlz5YQEbQyTYpxjV1No/zaJwv9vx/NTMbJIBzN2BtqInS
	 UMbNyzY5tJFPGM3nOE7ka1UjXnLd5fEOXbfQ+6nWIOMqFd4F5jetP99MNskzt0AbcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7U2evhI;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338EE606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7U2evhI
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso3068899a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516595; x=1799121395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
        b=D7U2evhIIejFIMWJn80hYFY7eNGG7XcFjAkAmHbXurRzHE92CAmypA2J92vXq1Ea6o
         TmMVBsa6CILL/QWRCjhllEnmlK4SJEA/icDtxxVcoWVERoIk4Ov1Qm2DydrEea3J3HVI
         JBtMbpJgAYbPP5GgfWgWeS2mJNNZwxad0lVgysF6+1T57CvRhHN5U0nnhQbyrVXu1I7k
         o7UKi9bL/p9xwwsAHxNr2QICqP//s6fvRWEnHlsDRMakgid/Dkbzr6hLNY3ru9QFnykL
         0SdbLj2L4gYj6zBb8YlUy5PwdbirawLU4NHLo+5FrTowGcufu5k/HLj4a4bl2wPRohy3
         zkGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516595; x=1799121395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLgmJgAiuf57QdQmEz9bPYSe+tWEehmyP1Q3W7zFCeE=;
        b=zrGC/M2WO28yYcB6wwtjOpZSMcHGPGxaBXohFSHAyXeer105xDc+EP8spJD7QqB9vg
         VOdqpDnFsptYJ92Kme5bmPybU+xbmPkvLsImobqOt5TXShnm16TvrQwz7chNxeu8aTSo
         V05RN6l0lMNeNhOR6sDpR6UX4aJlcDskhP/KSulZlcOwS3U0kjWvIZf1qKTkbToNaQSh
         dLdXNP+n0psJap/ML1g3CDmkRW36Mosd7U1GniBwSj4xuLPQxAysQRGxNfjL0P7hDuQ/
         ODV1kJIY7XlcNlwKy/2JTV3Un2zZciBCvaBUJ5g5SoPr+Yc6q0hoY/Xjewz3forZZ1Ud
         24Bw==
X-Gm-Message-State: AB4q+uE7i0jWLq9XaeXXyh6bHoCIY+sFRuVWc9clOO62bXzfbK8Zw3OS
	7X2v+xp5tyM5fENxxicAzy7YpyO7JrPI7NUkMQp1BggB2XZLB8ciUrXC
X-Gm-Gg: AZFdTZf1c2FXA/dqqFQUN67hPGzodpOgvnznvc/7VSCeRC1ZiXeYa+9qjDbXONbLurC
	3SUklSmK+TibWzquX/5mddDPYElNyHqK1g23pyegb6ru4ca521mckfg8EO8hNhXgYwNmA/7iZA0
	mpDCzG7xYMDL2cYp6CLP5cg5YzJOiqKiXFB68sqDcaWoCWxOMGHUPWWcVV4nrmNw3lKKV5iw49x
	o9fDSuKc8ADF9mgJkCq/q5fra8ZWgzpmJ9seA4Ktoq7F4i3rOZNmV0kAK1KkzBn6mSV16DX383/
	0V/w+xee95AwOxaWgihTmOB2FaVmYFwEuPJR7Q4G2vyP/HeMjmG0b2s8Hbo08g+lx20x0oVBMLC
	trZBKH6kGKshYtS6Nk8YjpyqELuHrV1pLSCiT65+NjcHQmWwP57C5/Sqz7/cCVCqqL+kDlHC4cS
	si45E6nB8UlrxJqV4JxjT+uXz+v5s5Rx9TRuLA33c3PkyppVrTPsgM7YFsm+UjWZTDe77+bWWTQ
	xUpJMgdBHPEtt+p1s6Ys4h2nnVDaPxs6YcRRd3sNQcwCOoHy8q5bWfNayM6VMRVBw5cZ88NIBCy
	DvmovR50W4O9quSxH6t5tXVpfNjBwHAv7V5+KBLJUxjaRNJHRkIzn8VoJh3le4Q0L3O5nEG3MLO
	EhDoyC0eo/lcCoq3t2bWABB+aNi0sv2c6tVqIFhBfi/2+ObuUKGAMyCUExW6IzqPffGX69KOC+I
	KQCBNX+3oHkrY0YDhazAwSVMBydQfpN52YSo7CAlqrhA==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr11645901a91.44.1798516595489;
        Mon, 28 Dec 2026 19:56:35 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:35 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:28 +0800
Subject: [PATCH wireless-next 2/4] wifi: brcmfmac: use v2 scan parameters
 for the P2P scan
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
Message-Id: <20261229-brcmfmac-p2p-43752-v1-2-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2656;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=HgZ60PBOabGPD3WFBrCEz3pd1VxX9IyP5hcFdFM36MQ=;
 b=WRk9QmPmuwdNUfWzd1BxN59jABmKN2q13GziDINJqLo6OFOPsIDhNssywy8fKKoUMSRFKvgVJ
 9La6xVz1qAYD559wwT7f4Hwf0Uq5dPI4BHcYC79Yfgjp6puYGAg8bt8
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

brcmf_p2p_escan() always uses the v1 scan parameters. Firmware that
expects v2, such as on the BCM43752, rejects them with -52 and P2P
discovery finds no peer.

Use the v2 layout when the firmware does.

Fixes: 398ce273d6b1 ("wifi: brcmfmac: cfg80211: Add support for scan params v2")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
index 7633849e68aa7a72b44b0368c9abf3b7f424423c..92e9f3c45d66d16713fd36e071ae680e519c9cc6 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/p2p.c
@@ -779,6 +779,44 @@ static s32 brcmf_p2p_escan(struct brcmf_p2p_info *p2p, u32 num_chans,
 	p2p_params->eparams.version = cpu_to_le32(BRCMF_ESCAN_REQ_VERSION);
 	p2p_params->eparams.action =  cpu_to_le16(WL_ESCAN_ACTION_START);
 	p2p_params->eparams.sync_id = cpu_to_le16(0x1234);
+	if (drvr->scan_param_handler.version == BRCMF_SCAN_PARAMS_VERSION_V2) {
+		struct brcmf_scan_params_v2_le *v2;
+		struct brcmf_p2p_scan_le *req;
+
+		memsize = offsetof(struct brcmf_p2p_scan_le,
+				   eparams.params_v2_le.channel_list) +
+			  roundup(num_chans * sizeof(__le16), sizeof(u32));
+		req = kzalloc(max_t(size_t, memsize, sizeof(*req)), GFP_KERNEL);
+		if (!req) {
+			ret = -ENOMEM;
+			goto exit;
+		}
+		req->type = p2p_params->type;
+		req->eparams.version = cpu_to_le32(BRCMF_ESCAN_REQ_VERSION_V2);
+		req->eparams.action = p2p_params->eparams.action;
+		req->eparams.sync_id = p2p_params->eparams.sync_id;
+
+		v2 = &req->eparams.params_v2_le;
+		v2->version = cpu_to_le16(BRCMF_SCAN_PARAMS_VERSION_V2);
+		v2->length = cpu_to_le16(BRCMF_SCAN_PARAMS_V2_FIXED_SIZE +
+					 roundup(num_chans * sizeof(__le16),
+						 sizeof(u32)));
+		v2->ssid_le = sparams->ssid_le;
+		memcpy(v2->bssid, sparams->bssid, ETH_ALEN);
+		v2->bss_type = sparams->bss_type;
+		v2->scan_type = cpu_to_le32(sparams->scan_type);
+		v2->nprobes = sparams->nprobes;
+		v2->active_time = sparams->active_time;
+		v2->passive_time = sparams->passive_time;
+		v2->home_time = sparams->home_time;
+		v2->channel_num = sparams->channel_num;
+		memcpy(v2->channel_list, sparams->channel_list,
+		       num_chans * sizeof(__le16));
+
+		kfree(memblk);
+		memblk = (u8 *)req;
+	}
+
 	/* perform p2p scan on primary device */
 	ret = brcmf_fil_bsscfg_data_set(vif->ifp, "p2p_scan", memblk, memsize);
 	if (!ret)

-- 
2.34.1

