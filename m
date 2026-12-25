Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190986;
	b=3qJAIDIrb0Jkttyhk4dS5fCNxleYj76ZaZaoR74s0uR5edi9e9lA7ulAKVa5pL8J23kb
	 M52NWgjs7ejgSqGlgJ+teL5+/kxNut0H+cxJTfPr/6QBCjC90ECa+o4BvrdR0Kd+RDFtP
	 LWSP3tRcX/wWJON06RiG0ytfCKCDb0K0AX9XGBY/f/cO0+JhURy4dpl3OSkrb79P0mhVE
	 6kBpmt0em068n/ZVo/MEnuPKtkzSCgjGtc7s0QWpx8RIdw4rMfxsSCy7A/6VXGEUbi0aw
	 QhHfJeYo9nN7zDN2vScMWSGHQ+UlsO2WHdXAVsDqBmG4R3Ean1DB9o4KF9V2XoGgz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=;
	b=KduThehtDknEzeUcewhnXoPb3upG1TelWe8X1eKAHGbFjxVZ6CqzeiXAEJUDU6eWt1Mk
	 Wpb2duBkLuUiMPnKZH0zRQCnK088JdflcsVBu+K000p8ynqsH7tIf9nY6pUo1d2gC7E0X
	 vE271n7Co+1fYlUP69ENHonGNj4pjAyWZ8kJPJ037Mdtt2LgLzadWZbz6rxtLo4hSc9wP
	 19lboOA1/XO6kWg/3sXkhI9bWJ8BGYKsNX20KcQ+Apthd2gwR8ZWvlYn9YZpQAl2X+lPF
	 lynKS+J3C9m8xLAIb7dtiAB2AFz5Dbp7LuihZnVOEp5nvZxCrtGBlklY9J7YOAH3Ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcfZW3U6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B34C606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B34C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcfZW3U6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so531753eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 01:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190985; x=1798795785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=;
        b=TcfZW3U6wnGeUHmKkJYY8txn8TkXlzLFLxe+Fn8xqaxOWOo3/Ptk+rr/iCcQt2a4eH
         JiVaSGjb3yck/xA9GDL1xEX/rlYgN+jECWh6pAdUqlP2i53KjzBrHugUk8WJF9Lea9Dp
         tE8LTLTq0oOZGI7JI2CdxkaNt+2ynMweIsgfvDzVjtdgRrDO3u0oyEyM9XxYvCf51P8u
         L3ecUkD/d43Evkzxlz+ujuvT/hMBCq0CRoazC8ddIMdgnBm0eJhFn7l5ejW81ewfc37M
         wNRptnmR1j6Bgk0PQ3YtB3xPUf37L/YugYWkLPiqrDAh+zuXg0AGj4+dKBijDhsauWxt
         v47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190985; x=1798795785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hEVMHShqlCcvcXchUruILRsyJ/e9dCsAyypWHb7Nxw=;
        b=ex2Cfa6dbt7lhUuTw61WnEpXuLbALC6zSo72TFMC9I/79LAAkQ53uBqB/qg4RCSVAG
         SC48adVVxPs0cDmqMct+4NUfbUEEhwv9L6oaDh/KgdtZMVfPaXJdGA7X+uBbcONsp4lc
         ddOzompw73Y27eJ3rSfCbuUozq/2sUAUVqGIZN72Vbn+rMb1NwUYR9veph42/ca+3Llr
         +AkGYl1OaPwAbA3suOrmkQlhH9PYxxUxXJdtYgpjfT/g5Ano1ZadS6KlM5tvnzx2Ab7j
         PLtml/ng5ey117AVHKWhiEVykGUWAFVTAKEDxyES3gnJwxYqErDdg82nzXKse6DFaOrJ
         t7uA==
X-Forwarded-Encrypted: i=1; AL+hErG/fOZw2yQlkk01zLhXKK3QLUvcH/vluzX10+qF2OprrQU9tHzMEId/iTagZYXkgtqyfWKqBmSsqVHvf5rI0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVCrichCQ7LSQ3Gsx6pZipBc2TkDApKNFkFuBFNkIx8ybXMiAa
	RKLGNh35b61R99jGWu9yZSfn9nKJAInznnrRVg64BCr3ioSISgUWVHqm
X-Gm-Gg: AZFdTZetl7bIz8vjER+OF9RxEM3nixgqHCYAFd4wmKs9DYWnS6Q20IqaEiHajJNBHgc
	RsdgkkPkFYzYL7mvciEUpbum2DUf/XQRcT+/e22XSFJ7DvL+4f7oxq+PTDzfyv4vgbYvXgGrcu0
	zY2peiWn09OlTZ1DmlYlu8UkZ4aSiU5dzB2NeyW2DHoey2CXiK0hCitl6RGV1PUHBsTbh+oZSX5
	UcFwb733FfnlPnkRYmWV7TYWh5Bx7tQ/Z7QHe2NA7fD/4ha517dQm61wx1OsiWMGdoP+D03omLk
	4cQAGXlGYVPlCsET66Z1lrnM0DbiCa/wwwkO5+D7lNYPQPokpfMKChqJY/7yc+8rnjw6wDJo4bL
	EblKPB5rROD7XmZv4sGveVlmxNLX/6/McfVB/iRqlGo/z980SGQ9XTQb426n4Y1Fs2ceNu9jg96
	ec+cfEnozFCuyMWTdzkeaxEDJq2LNZSgn5ZisoQbxDQxTit1wVLTNon5xsmyg4kACiaeRKqo+lV
	9ssEHLWvVH5epDVwXMl5BjLIDW36rtUumCOM3FFpKD0FdrcnyZdO89I8j+ggsxozP8PcO6kY6Zg
	ZgrxnqywbMXGTM59zoWBFYUa16eQXEvxp4QLru5vbKP1mju5+1uHJzw=
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr16130739eec.20.1798190985425;
        Fri, 25 Dec 2026 01:29:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm27444187eec.16.2026.12.25.01.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Allen Ye <allen.ye@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: disable forced preamble puncturing when unpunctured
Date: Fri, 25 Dec 2026 01:29:40 -0800
Message-ID: <20261225092940.3729598-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7996_mcu_set_punct() unconditionally sends UNI_CMD_PP_EN_CTRL with
force_bitmap_ctrl = 2 and auto_mode = 0 on 5 GHz and 6 GHz channels even
when chandef->punctured is 0.

With force_bitmap_ctrl = 2, MT7996 WM firmware keeps the band in forced
static preamble-puncturing mode and routes multi-user DL OFDMA RU
allocation through the punctured RU path with a zero bitmap. On 6 GHz
EHT channels with concurrent multi-station downlink traffic, this
triggers band-wide downlink MCS collapse (MCS 1-2 for all stations,
persisting across client reassociation until a channel or width change).

Set force_bitmap_ctrl to 0 (matching PP_DISABLE in the vendor driver)
when chandef->punctured is 0, while keeping mode 2 when a non-zero
puncturing bitmap is active, so both unpunctured operation and
punctured-to-unpunctured transitions explicitly update firmware state.

Fixes: a46c4c164903 ("wifi: mt76: mt7996: pass the puncturing bitmap to the firmware")
Link: https://github.com/openwrt/mt76/issues/1204
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc..0465ba1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -4576,7 +4576,7 @@ int mt7996_mcu_set_punct(struct mt7996_phy *phy)
 		.len = cpu_to_le16(sizeof(req) - 4),
 		.mgmt_mode = 1,
 		.band_idx = phy->mt76->band_idx,
-		.force_bitmap_ctrl = 2,
+		.force_bitmap_ctrl = chandef->punctured ? 2 : 0,
 		.bitmap = cpu_to_le16(chandef->punctured),
 	};
 
-- 
2.43.0

