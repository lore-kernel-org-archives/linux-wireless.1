Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576744;
	b=TwU7AEG5j4j1EB/U7Kd9atnNck1FEPWB/zoQx1TvNieY1HdEb7O73uiwPOdXT8VCtN1f
	 3Iu2Zyb46IvvffJcIsdS8cqsahUy/+sBFjLcnrH9y36DXvuVheQ3URcc5u5d0Bq7LaRT8
	 tzy5qb1qlbduictKxR+UfHcXDXYb0nxLosbXV3C/BYHvTbQV0V9UxOL9oznUqxq/HPudM
	 M1CV+cffEzSz9iUV0hloR0Rk3TUtViEDF0v8lPsdV1nJkdHv12ehjzqnm8G3VVb9KX0BA
	 JS7QZdGJ7BpxcYtlghNeY2iAMl58ppO+kqXJJspL8tU2cMCGtEIJzh+Zc15kkvfdKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
	b=GNp4BWYzCBcO45bBaSWHqLbK/eC7qdK//irpqMPbgmRuKsLb/DSXtF6dpiV/I+wWoxW1
	 gsJ4C9P9n4DpqNLULCFOlaP7jEbS6Ozr3uIHC2ck0260HXJdNBoMDX0jPZySYrWpZFiWs
	 fYjmmVJRRb4PM9hEu7DiSnBIJ2VCmwKSfeCuQXmafHLXegl0pJc/yzGh55dlKQd1N9DQT
	 r4ONM4XZZTKt+TL9v1bOiMgxUV6WKSQwEgoszc7iA0FpmM0KqpnUXIGXbBuxxjlmmu28q
	 00HXSgQHOXQOnC3NxBAvzFLSymKUPBIolUkWns+JW9sLGVT1CfxBAY6WVhg4BS/hWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE756606A333
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE756606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so993811a91.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576743; x=1798181543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=MxmOC8LUMy7ILWHS/TMzDK+TzV7YpTjHAKC4gIj4LtcZJkClysz9rWu3k6aXUIToMh
         /keDLMeZZRAoxIDKpb5t4xeKGK2OLQxGz/s6hq5B0bbmLtPm5UmOYCKKKLsE2xaQm4Ez
         QOA+6E5hnuJlcDNBNbABMzYG4D1V27/rEv/uW79HkU7NX6yqwCziW+dDex77yh4cWgQ+
         NLLMlg/iLYZwpd/3kBcqPjhqX7zvPBGMxDKZd1ronHgqTv43jaUHhYK0+8F6eXOzebTM
         jovX9DOX0dc4kyI2Rbzy/v/wr3JmfCQSEXaxu1677xx/mgNBpE+mimXhfsHM8K7Vn2Fg
         NXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576743; x=1798181543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=Pfh2QspArgMt6v8F9qLrRy+8u7LWFsIaV4AHqBZw5FDXkljxSAErZwe4mdK/4laVVG
         PQbRcGnCwpRnW+DKsmVJr5p74z99/yMZLfscuQG4Zii8D3C94NNNTotCEh2vIg4B+Oyy
         hgS+pvCnnbslp6olcYAQcsKchZzYux9xxKM8jyW9xXvviLRsg4QRMXeN0IBvCqu3YnO+
         nV0Z3f2awz6atlufWay+fDK3I0OlviOLE4LZ4i0+1Ef6p7GBmTfeTFxvTxvBdvl2lZMs
         ZF3ppGW9uRwTYZ5BYL3bX/TsdH+On4EIewu2vfxjPAQqlBZLjaPfhE4ONo1fWdkV/bsZ
         sjRw==
X-Forwarded-Encrypted: i=1; AL+hErEv3KugVSBN+REEiFVKGRnPv++9r0Pf48mAe7OFxnr8qF52Xegpdz+vRLxpfLFHbejuacZEzS9RNL3MPFxkPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgi7mMCiF2n5ph8QmkKW6E+hH2WKcYPOL2g5+9JU4dJ2rICGWi
	Ck/7t75EdoB+4gixf8/Eiy4a6ubyEd6nL/j/upyIK6eWOZ6E+UunZ7Jp
X-Gm-Gg: AZFdTZfZp0k10eACz4IuctmHkbpdwcUXRIsJqYjYZq6yYVCSDGP5CocIWnNUZzBMlay
	a4dant4Odkt2CAWWbyx97NVn9SHSqhBwNstqNcRYDYNc5uKzEoIX+msfRo10eiKLuHPWIyf7rFM
	RGBodXihNIJdkPlxhQk/pl63jdBoLa0xtBVBcwZrD5yLheqze5AOvUaM4RPY7nezxwVq2O1QcH2
	P3a0huh9zxFwQPG0QUesI5wyYXHhKzVa2DlY//4it8TQpCxFpD/0bLNqyJQ6deTnvHaWSkx861g
	7yLAFr+mpz7lQYfA8PrAD8fh8sXzxJboZaYwXBXy6sn929HpepOekGU+GZeHGqdpQyoKy/p/Aet
	oT1nHMU+psKtzyvWHqIFudhnFPgtHyr+yqDyPOU2BZAZr0zHJbsBQjEv3gbUQUa8VCUz95Mufm7
	dyk2glVxNh+WK6b5c4Yo1+6A55+VeVKoD6Uzc/B5/RIUoMT5KtURAfRqawSHLqrM5W+sWIZ2SoV
	tLupYxjPSPPBVPn5SYfJLtFsZ+uwlPMp+E4BNay6pu/LIzFNy1LKjNBzg1w3mCVdu9+s6MXVLV8
	p/H5PBTK8OUBFPQvwYUuXMw5Gi4Kn1Jpl7ms5XbIfGTgtbmOAFR5mO20g/lb7im23ooFTzoTrEX
	NH10bDDgDlhR+cpLX6NKBad+DHql7VFtsZlTvOnvcTUyM/vAg+Ek=
X-Received: by 2002:a17:90b:4a49:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b9701cd626mr3793998a91.15.1797576743026;
        Thu, 17 Dec 2026 22:52:23 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm1275137a91.3.2026.12.17.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:22 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: kuba@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: kvalo@kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] wifi: mt7601u: remove unused trace events
Date: Fri, 18 Dec 2026 12:21:56 +0530
Message-ID: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
and mt_tx_status trace events, but no callers were added for them.
Remove both events.

With the tested x86-64 configuration and CONFIG_MT7601U=m, size
reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
and 1360 bytes in data.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/trace.h | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/trace.h b/drivers/net/wireless/mediatek/mt7601u/trace.h
index 07696b672161..615f300efc1f 100644
--- a/drivers/net/wireless/mediatek/mt7601u/trace.h
+++ b/drivers/net/wireless/mediatek/mt7601u/trace.h
@@ -123,20 +123,6 @@ TRACE_EVENT(mt_vend_req,
 		  !!__entry->buf, __entry->buflen)
 );
 
-TRACE_EVENT(ee_read,
-	TP_PROTO(struct mt7601u_dev *dev, int offset, u16 val),
-	TP_ARGS(dev, offset, val),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(int, o) __field(u16, v)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->o = offset;
-		__entry->v = val;
-	),
-	TP_printk(DEV_PR_FMT "%04x=%04x", DEV_PR_ARG, __entry->o, __entry->v)
-);
 
 DECLARE_EVENT_CLASS(dev_rf_reg_evt,
 	TP_PROTO(struct mt7601u_dev *dev, u8 bank, u8 reg, u8 val),
@@ -327,21 +313,6 @@ TRACE_EVENT(mt_tx_status_cleaned,
 	TP_printk(DEV_PR_FMT "%d", DEV_PR_ARG, __entry->cleaned)
 );
 
-TRACE_EVENT(mt_tx_status,
-	TP_PROTO(struct mt7601u_dev *dev, u32 stat1, u32 stat2),
-	TP_ARGS(dev, stat1, stat2),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(u32, stat1)	__field(u32, stat2)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->stat1 = stat1;
-		__entry->stat2 = stat2;
-	),
-	TP_printk(DEV_PR_FMT "%08x %08x",
-		  DEV_PR_ARG, __entry->stat1, __entry->stat2)
-);
 
 TRACE_EVENT(mt_rx_dma_aggr,
 	TP_PROTO(struct mt7601u_dev *dev, int cnt, bool paged),
-- 
2.47.3

