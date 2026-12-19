Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639561;
	b=Hd4seldq1CuI7dNT4hqUGMBoBOGOZf/sbbVY6MtPDNW592qXlKzVJV2luUZJ/5mKTqsN
	 vBkGlZ1qL1KVnCtgPHKzEIZixUw9QHPRVkhyj7Fh9zMs4fKZQOkIZ0GEXWOM/UgcNJCba
	 DKvmII1PlgRFzy/TDxKeS+Sf0/ACI3cCr5tKTSFUJiwjqdjt0IatqAmpw/VXE/rFP0/O5
	 3z0gzry/yoYqwBuk0R0kyf9PShDSwv9iVhv9gbDgYPBx/n/EiaJVDpCcK1eCMxD7SuDtV
	 zIJDFjYtEwvKmQpNyi0cgEjO3MiCOrOBn1Yuu/u9k0dOorY1BNV4rogGJ8U6vs0TSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
	b=miKJX8YCFViX3l+V7mlSM2/HElAnnwuQl+fsFyDBT/4orX3dJnUwDN8CvxC8WXZ8XbF4
	 cpcF01zhK6nlQ8zz3DZbWGJYrSV7TvZiQQcsklPK1NA2xzAa84xhqFm2nYbtemoIFWbR9
	 8XEq8R3kZ4zKIAyzL1kC6tZOmzXXSe3PbTMYyyqleHe8Xw15mbMUQVt6+GwUavAa/l4Hm
	 TpajlKzrWAZpFFXGN25FHrz4XGM4rrcl8PhROoaU+q8oRtzsufniZrUdWTVY0vmuYLoQo
	 NbCqS7qHIu0S5BlW6gtBAtsxXV40G/F5C2oJwqtyfEpntKhJCle78qbIfwxHkhhat1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hhj1JBaT;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6CE606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hhj1JBaT
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2695368a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639559; x=1798244359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=Hhj1JBaTK0YcZndzvzMdUeozvmx339Ja8k7ONUXylQKR0zji9sBuOl0LzUE3GuNswL
         vFJ7TJMMSHPWLxVY/zcF5SSvhVdbd7f7GwTjTrDzVhAXpRJ2tODABEk36l36y9tcTCLu
         USt8uf3On8o0Jo2ft8oWcFawJ3pZH96DOiocQIm6JmS0vNusKS1aQMOL0dCZnhny16E9
         55QopmGIC7WrIJRrc9RwAPozyxKSKRoi6bGp4WmQTiSsr7zjAVAoajB4ySZ7d26FBe0v
         z+SWXmlr9uaU6fKmDJ1m9rCLTq17xyVVE3t3eR8ZO0gWCSiipVDM/9FH9/7i5HKUwOk1
         zn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639559; x=1798244359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=WJ9D8NdZocIyCCCmA98LeQAnUUmdFFdVoebxgGhrdCHUJxuOtM6UcoVTtoTcta/icQ
         utQCUrc0RZ9n4lqZC4Gvc9J13+ggiNwt+MFBDJf2vNS44g9925y2mQC4sxTwD7xB0jI8
         5VZuWNgdy30OWVPKlzqq6mjyzMZaom+YS4NEirwfvVGmKiO37CgJ4F2kwl8sWjzgpy+5
         mEEoVbs+ByADUWham6+GqiIOFv1TTqOHO3/t53xxsuB5R/cju5HXCa2P09EvEzJ+ykkq
         iUx/evWub3vJhfWbwm91e9Ryx7nSKs6WooohexLnHfvm74qTYN3yH0sZjud3+WBl0XhX
         Bblw==
X-Gm-Message-State: AB4q+uGooWVMNTlIEmbAfjKY02crUsV1zf5GlV/oVj4wQDjwkcRpHRj/
	yOjGSc3u29no9+Q7X6JrsIePpSQ1mvybf1nVCgJYUQf74wZ7N/JKXGEVlTl+LVSarg==
X-Gm-Gg: AZFdTZdbpi5OAQ1N6kllaYpRgtYMX1U0wHwOQBoy8s2oi7+nsX/qbhKXnGXa9/uMynG
	yZ/WOTMwWWivnQB6xQQKMwTP/mbT95jGa/Z0QqZSlbT/Q75gOXYxiFY1r+EA0BqOk2dIXK2VfPI
	aNGsNuCXY5uXCJVO2JUAsNY67vmKSwE57P/TzYkwKUwT8YRGUtjtrL41AnWADW80y0y9/N4iDje
	ZdKaCQOsBCu5BrML/5ndZXEQREmNPaZi2GN6VMIKhYjpEFGFclTqb7LA7DKbGHtRfqUSKL4PWRH
	vZ4XcDbdj+eG1Zp4itBTCPlgvvpFzA5d03Pgpt6CSUeSwaxI8ippr1mU4B7EqWJHn0Opy/XBhd1
	5uqtndNZ3LgZbWX01uFo4jTMJaRZb0CCMGBpm9psygltFP+T2eCTRN9mgXiYIb3uls3xE8wqrDd
	3pi56+lwraJvfFvTITrJ3GDlmIMj2V8MC9XCUm0l7jp6b55TTNajNF2pw55IbbBSc08CFgA4dvf
	MARwWt3mEVH/yVsRiNnDY+Y2YOonkXDZzqcwFps8RlHhcdAdHEZfebq5UEvcyH2xZNuaR3TmVI2
	pF9Dy0dQJ7oEx1rrVApZNo62gTK71Qn4pUf9UBAX1EJDVN5Gq+0B3HHQ9tGPs/ENZDcK/A2vZD5
	HTxWNY/8go/nx5Kn05PU7ddgZ3h2URa0LNTiR6pF4csQvAkZZtmn+FftdRg8C437zC+HrB+Nzxf
	to/8DF7f/UEhjW9SX+013ktj9FjxXZ25c9BX0U+FGJDjINLpHruvTgKyYGFDPG4crHx2N5cvSFF
	LI8Oy1M+gssWrIZ2m+rTdji11HQX5R6jGIOoJhl9p4EBJyuqnFhcuCbB+0wHmVO4sE6baO4Y2RK
	WEL3PpvvN7/7HkT9jbkgw239xqwIBUFhNQ==
X-Received: by 2002:a05:6402:234e:b0:6ba:728e:2d1f with SMTP id 4fb4d7f45d1cf-6ce54a9d7dfmr15018a12.19.1797639559020;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sat, 19 Dec 2026 01:19:06 +0100
Message-ID: <20261219001911.4120896-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..241fa53a75ce5 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0

