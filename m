Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411528;
	b=bUmsErznxB+a1vNLB+/Yc2KvHLyibYG6QpJf1ffXbyG/mEJsKIgLZ0nNUb4OT/WQLDnI
	 9TPHwvkF1OOHnYycLEUIPo1dh/kJe23pi6vE+lEKs1tUEYQzT+zXgdC92bnEilETPTlWO
	 lHRKvtwGN8cNxkHq0BPbgI6oDDgbQGvtWPa9MXQLqOkYvBxLBcJU4d6lbxkaCJkt8wiFq
	 1rqrNgyt4TYfU9SnJrs3uKxDtqXVi1u8bpPxRLU2wMNA4x+vLPTJEAWk1p5HI8l33OAZ+
	 9BorSzXXUKXiUFqBrjfHtBpToKLEOaUXX2FVJ0G3d1eK8rZyTM690M2byPmy12/4aNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yM9Mpt0I7DqPiBCEjujbTism5qosmxOkY15VIc6P+QI=;
	b=SF96Y9AWiK9HTorVlBnnm6TVLm4V0kompfiL5T7hgaLIT2X8/dcvaQ0szbEgGYgxaBmi
	 yx0AGVLbgtzajhW/z0bZhgUMVpVo4icDEvIkrRimIi3BTdGmeNdM/pgi0RgK7/iYavxAr
	 4GT2JppfQ/ByCi4Cl7iykbLI3lGOkeQWK6uhAKd9z8kTyfNo1QpUDrFLMLAKQY9rBHBaS
	 xY8JU39jv5xRE1XlfYtyAo7mMR4U73iT8tuj7AaFt97YCxiY/yGIUFG+8jk2KNLQUniaj
	 IUrwdP0AAvVQH/keOYc38gW+5psYXF99H24t8MiC0oCONPV9aXbXGhvXF5aGXK1+Lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5NsF8Zq;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B99A606A336
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B99A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5NsF8Zq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff4679153so4061929f8f.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411526; x=1799016326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yM9Mpt0I7DqPiBCEjujbTism5qosmxOkY15VIc6P+QI=;
        b=R5NsF8ZqyarUoCSRDhm4wFWuSKiKChCtl7ViSwDXQ9TJUa+MPrDJWVxL7JRojAgBsr
         F5xZ/mogYQsRI7Bj+sTi9HD8LECzKWgV5cqbwUmUlcZV23lgs04+DcZhvrZSoF8juxBN
         JGfdXeo5LlrUA4PPbq9eUFM0iqlMR6Gk6dtn6YYhPObZlRsoIbKq6FOScIFDmccKOGTE
         eqLwUN1iX/iCXJQ9wVOcdeFT0id2va3tFw06JZC5bfgLmeSw9ECMMH55P+fBz2XC0cRC
         eab3kEgNhS5wuAyCYmF17Vf2RqlFrWwT5YMOfj3QoTkyLmtWw8ZKLDcFxP1UIXMZJWwO
         ps9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411526; x=1799016326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yM9Mpt0I7DqPiBCEjujbTism5qosmxOkY15VIc6P+QI=;
        b=HhbA7GYthZUfoBd2I/71FNzskOhTTiMKkhElHsui9CxUGE7pqsAuC5KE0XWVSgJ50F
         upImiDTQxXAH0pGa//XelfitLQX/wa2Uc8UV1KiWsHAfyJkGOzDJjp+YqIyoBuJUkdWs
         PGRz4in2pDeDVaBA4ZMCxZexMG6WATvVGPNniENFu/MWzV0DWS4u3PpUxAfesbe5NBMB
         eot5JKaG++raVPDxzB749gHD0BrHrCwrmStTaGoDbLL1SYtF5h87iZtg9tdGNW1YIwac
         3u4QmkV9NBULK8TGdpDoUV4oWS3aIRzx5efJt/nrBHoohAkky4WcC15PyPtk3VVE6C7n
         qqkA==
X-Gm-Message-State: AB4q+uGQ3RxVqqmVgM4hbfm4taS7LaKeThvdeRUGavmUCko692IULyJm
	1ld0rHzSZkN0JyjuxcHYlXpqxVGKhMJI4+OKMhU5VZNyuWQ/MA1FSIzGidnAUZ35WyY=
X-Gm-Gg: AZFdTZf/gP4dfLh3PG4whQe1/Rgrq5R/w7UtJZ+1cag4gW3K1h4xD34tFYHHyONaG6C
	Ot+dAoBBTz0OxQj5wM80QDo5jWvx8RjDKM1zhJz6HFrzYQWN3x20i6xtwWiCYW/6TSgY2yP9P88
	ZEIWgyXlMkd6TtC+ljBJWKcJCPN3vgBsmHeGdLPpIUpbZlZfOuZL9qPPiplNrg0YOthvKJS4wzU
	wZYI0Wphw9m/lW0VbwcXUkBPi1MimiIgv7QH9fm0cgFAfoCCxa+pMt6vRuxwdD+yhIq60+0ANA+
	jwKLfq0Op0Er8A7rqqC6/+CcjAxrCKXHvYRuWSbT6mgzmfUbhNUAlKFsUl6RgW7mZDuwJfJlXe0
	/yeX5Yt0HtQWg8wI7aVLtJc+S4nYnCxZbzxlQI0T9WHRtyIg67zTGPT9gFYCpX0cgAMeC35PrTn
	QPkRr1s7p2Iz5r2xMykhKT1RaVUHHKCywMa3CHwclScUkKoaEUlAT3ceWdo/nFk4FyXH7q9dzzM
	a6gNikkyUxZ7bygTqc81HGqXqyJMEIZdwm5rwl9QkudzlTmmocajDhVwm9gLd40BIMCWH8B4Yrc
	waG0XsGmP/71ptihIMUndnG+hI5/VTkYRxwsJsc3J2pQ/sVMdV0ZLb8/wWz99v43owjRJ4LJ0G0
	+3LoC4Qx0kB+Uk9WULQUZ6lMFE/NGktf2buOGw7Z0ixrn7/W5kqB90QnGAp5qppCf/09/GXILei
	FZ9080qa9CCm+t8YnVTI0PPskY7INyl/k6kMal0q5fj7Lnm2xbGDLfBWfNgz0BIgP18D8eJHxXw
	DN8Wc4LDOM=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id ffacd0b85a97d-4f15b2b5ebamr12458641f8f.8.1798411526536;
        Sun, 27 Dec 2026 14:45:26 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm50368545f8f.1.2026.12.27.14.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:26 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 1/6] wifi: iwlwifi: fw: validate PNVM TLV aligned and SEC_RT lengths
Date: Sun, 27 Dec 2026 23:45:18 +0100
Message-ID: <20261227224523.63753-2-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

iwl_pnvm_parse() and iwl_pnvm_handle_section() check tlv_len against the
remaining bytes before advancing by ALIGN(tlv_len, 4). A final unaligned
TLV can therefore underflow the remaining length and make the parser
read the next TLV header past the PNVM buffer.

iwl_pnvm_handle_section() also subtracts sizeof(struct iwl_pnvm_section)
from tlv_len without checking that tlv_len is large enough; a 1..3 byte
SEC_RT TLV wraps data_len to a value near 4 GiB.

Reject aligned lengths that exceed the remaining buffer in both parsers
and reject SEC_RT TLVs shorter than the section header.

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: 6972592850c0 ("iwlwifi: read and parse PNVM file")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c | 21 +++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c b/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
index 12fad19..2635244 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
@@ -68,6 +68,12 @@ static int iwl_pnvm_handle_section(struct iwl_trans *trans, const u8 *data,
 			return -EINVAL;
 		}
 
+		if (ALIGN(tlv_len, 4) > len) {
+			IWL_ERR(trans, "invalid aligned TLV len: %zd/%u\n",
+				len, tlv_len);
+			return -EINVAL;
+		}
+
 		data += sizeof(*tlv);
 
 		switch (tlv_type) {
@@ -110,7 +116,14 @@ static int iwl_pnvm_handle_section(struct iwl_trans *trans, const u8 *data,
 			break;
 		case IWL_UCODE_TLV_SEC_RT: {
 			const struct iwl_pnvm_section *section = (const void *)data;
-			u32 data_len = tlv_len - sizeof(*section);
+			u32 data_len;
+
+			if (tlv_len < sizeof(*section)) {
+				IWL_ERR(trans, "invalid SEC_RT TLV len: %u\n",
+					tlv_len);
+				return -EINVAL;
+			}
+			data_len = tlv_len - sizeof(*section);
 
 			IWL_DEBUG_FW(trans,
 				     "Got IWL_UCODE_TLV_SEC_RT len %d\n",
@@ -198,6 +211,12 @@ static int iwl_pnvm_parse(struct iwl_trans *trans, const u8 *data,
 			return -EINVAL;
 		}
 
+		if (ALIGN(tlv_len, 4) > len) {
+			IWL_ERR(trans, "invalid aligned TLV len: %zd/%u\n",
+				len, tlv_len);
+			return -EINVAL;
+		}
+
 		if (tlv_type == IWL_UCODE_TLV_PNVM_SKU) {
 			const struct iwl_sku_id *tlv_sku_id =
 				(const void *)(data + sizeof(*tlv));
-- 
2.56.1

