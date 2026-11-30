Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073880;
	b=sKU2aHrYGDQno8/sfQOItkxGvc1lP3wJMpdbYZ6b5jQ2ltKGyNySV4Y75OUoVBcTuE9g
	 bRlGD5zIjBTOtIZ7+Oyib84cRLY2hyfHWxijAIWzY0Rnfj9oc+Ns/wrXGpLgl0QJPT6hk
	 3tTv8+8kMEYUSpsAFqZmBzou4cWmnybAYEuveKazHwi6pyCJKJAOFFoyT6Z58i5DY5wKV
	 +2WYePaeJTFVKdsaa+0E0uKSQ1h7BdQE0V/wvxwBFE3T5+EtI7UCJ8dpvTC2Fl0hh6Ed+
	 qrgHedmWFekedwt+bEmuJs3aa8f7MdP492T/UXI+xuKslHYwxevbQD4qfg+gRiNJdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
	b=KnHisCzqm9zeqUQufLuU+hvZHyru3gj6N4+CTZhWpeWkTHxez9TFS6ixC4C0bjZ9LMCX
	 v7T5bSTz7eZ0NmGOgawWcr9ApvHwJPDa8QMpFppYbHnj5VrCzHLNqYoX1fRQuH22rd8qw
	 4wPgLhdoJzuHGR4a/8SOuYzAzck6qeJvkuL0SaYElV4aPylzL+qLrsoZd1je16TVRp8yn
	 27V00BAZbV3UiBMzXL9deqtx0HEeZ3DIUby3DZu9OgQDYz0GYHc7z66YrIlodvKhv1VN7
	 WhknRtirj4SrfodADJRGRWH79QyxNkH83mR42aAfo0HwDXp0d2uqje0XYc3CKzp83Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYP9StGN;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FFA606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 21:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYP9StGN
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so18040660c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073879; x=1796678679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=HYP9StGN6Tihf4gCMx+2d37b5Ftg1qHTDbH7tJTCqhDBLyS4atVFdukxkdbzQjvOXU
         JVo+Ma/ZnQKIrZlNQOAkwnWIBw+4Zcz3BfirEsIsnRvqfP09y4Cw/BZba97rpppBfLAf
         Lal8fapPPCB1/5RjT3+nMfCVXnHFh4p8iY/L4iw87FLGbAnl6/qB5n3AvoVKx7kEE91D
         163XIjyw8Vu/SR0eExw1Y/KDGrZVaW/p2piG5WJ4Yre82wchtT1NAzW4RaJz41mS/cFZ
         SMEU/9ZGFEqahTkrSss6V50MJJR+ACpVUwSRw47zJxEemGAVtVJN8b205FJpvPUvRnFp
         IsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073879; x=1796678679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62Nra/e7rMt6DylP41wYVaEFrFI5U9oDx40TAnIgUBk=;
        b=ZUDwjnEfKcjL7pOaJe9MNn8AxE+HhGEE7rfIOIx/4Xh/7F9/heRi+MmuR5SvdhSWOM
         TTgvKrp6k2CmRjEh9LMjCNjQ7UTVhq9dAe5fmsSd28Jes3xo1LW0ynjEVaiZfCascnG+
         /Ij6r/wULUxYpjilpdqYngSUUMRoY7wocYnt+dvl6cWyU6Qc+RP7l77aIyROzS/piPYz
         2PyJiicaEuySXoE6zI8JuwrECisqqeVRJqirkuNGyFMK0FwT2/7JNoIlnEiibbQCSVU+
         URBJoeIDIlbkLAiHtYMtC4R0W43eAqMdif5KTw+AUKFZ5RaDa+ZfIvzR1mMjXu3JLVln
         x2XA==
X-Forwarded-Encrypted: i=1; AL+hErGYuQ9UkYXVsBI1121JEn5ZFAq2eT8z4V9CNSH6IXV71fXW+fDTJulPAju8+3JYBLr4H5u01c75cAP52iKy4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qi63vuXVKSxSXb81oB1yjV5tHoued3wtIx6QV946slgflRtiD
	qfJbVn4KwQ+3zoqWLuBPUJuRHC2g+7lB0OAuMrOoiiRDhWjqv73hZsNZ
X-Gm-Gg: AZFdTZfpxqxFQYG7QP+TgSC3EDKQsEgNx2uG9WTBHQPDjYc6cvUJCJTugO25SuIzXT/
	WSonJgmpGLsnvSpsP3EDor/xPNVu0Z1vLXnHp2d0x72yGs61icNXY9VphYws5Zokm9NJ1alwtSU
	wSqzGcf1K/r43EIF/UJ8tN1AIY2MO0HRWGe0B3lq1s/X7DYaI4uWFdhuxTRODKcS1AZQ+Z/n9mh
	kbdvXf0KSlDCIqJ/JlgqKRofpQT4u7/qXUwPFZXz2AF+jrSUNd57OiH/KsPhHIckKGOEXWQWCuI
	yvkWZ9YZ/QLAuqoe2xyoxBcfG6D1v+5c70Vl/ImW6L6lfgH7/75YiXFL5orJINNh6ObYiPZz9xh
	8hEuovHBvP/Qq0OlI5ai2WzIJoXo2BIyJSo4SY3ryBJ5/iK2M3hn/H752CudiLOIyQEDoYD41N1
	tbbZ+z/X2Y94RV3t6OYKJy8/FZIGXUINboT74aycJo/nTjopowlfiHq6wEoyA7b2CL314Hj6X0I
	dF/WrFzxRHmvvmMcocaCP3qZPOlsAwYDrnaZiCySt9gGWX1d5DJUjZMy6FfyhaZUxmlKmwDO9Od
	HNoZZWozzRVRoi9unQNGrJ/LkOz9CTajkUAu56e8wgYpm63k
X-Received: by 2002:a05:7300:c00d:10b0:386:fb5e:f660 with SMTP id 5a478bee46e88-386fb5ef7e8mr8645893eec.40.1796073878766;
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28703355eec.27.2026.11.30.13.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:38 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Tue,  1 Dec 2026 02:54:32 +0530
Message-ID: <20261130212432.85591-1-ertanuj96@gmail.com>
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

In brcmf_inform_single_bss() and brcmf_inform_ibss(), the
firmware-provided ie_offset and ie_length fields from
brcmf_bss_info_le are used to compute a pointer and length for
Information Elements without bounds checking against the BSS info
buffer size. A crafted ie_offset past the buffer end or an ie_length
exceeding the remaining space causes an out-of-bounds read passed to
cfg80211_inform_bss_data() and exposed via nl80211 scan results.

Add validation ensuring ie_offset and ie_length fall within the
BSS info buffer before using them.

Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 62d072b..7573171 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3392,6 +3392,12 @@ static s32 brcmf_inform_single_bss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	bss_data.signal = (s16)le16_to_cpu(bi->RSSI) * 100;
@@ -3503,6 +3509,12 @@ static s32 brcmf_inform_ibss(struct brcmf_cfg80211_info *cfg,
 
 	notify_capability = le16_to_cpu(bi->capability);
 	notify_interval = le16_to_cpu(bi->beacon_period);
+	if (le16_to_cpu(bi->ie_offset) > le32_to_cpu(bi->length) ||
+	    le32_to_cpu(bi->ie_length) >
+	    le32_to_cpu(bi->length) - le16_to_cpu(bi->ie_offset)) {
+		bphy_err(drvr, "invalid ie_offset/ie_length in bss_info\n");
+		return -EINVAL;
+	}
 	notify_ie = (u8 *)bi + le16_to_cpu(bi->ie_offset);
 	notify_ielen = le32_to_cpu(bi->ie_length);
 	notify_signal = (s16)le16_to_cpu(bi->RSSI) * 100;
-- 
2.43.0

