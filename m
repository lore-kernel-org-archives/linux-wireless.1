Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115709;
	b=IoMDQo7Rd4qVxMO9/Ps5VWQCw/oX5AqFqYMQDYKrGrmXwvAdmor9w7L2EeIti1PnlGiJ
	 BR8r0x+9UYia3UVq6sUyS4PcQ0S8lgZNYg6GsPELvLzXNRyR1jcv0hzkagvelOh8vHdEi
	 M0q8nn2HvGdsWxf3ysw4G9bNW9b+AU+Nml0xtK2jR4rWjed9cUdgG/8BlbQHganXS/74i
	 eyHW180AFJc2Cy8ZqazalZWVCBeG8XGmwmR2SXPfKyH2rMlVqDjJtky2Nxfa3BmoiCbaD
	 bRs9+Jay6rZ9rP2FIm7huKPI/E0/jUPG6EZYqWv2s66xKZ+NZ/phpivj4sA7G4cKFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7hyxhNIXnrrbtzjW729fwNSaWpiv5d22RaPIGiItwqE=;
	b=QvgqUmxN5Vot+xnoO7M2KYusjN9yq2XHcIdju8I/y94QKfYA1Rn48YWFEN4GYcT+zw2H
	 5wp4MelXDS2LeRxqEH3e4UpI6zgV/cIp286Bkwn9lsH7Y5F5/mMBzGIImEb2xt+wPHVu0
	 +1W3Ek8GoRKqpg8pDm//p52AH5IyRYPX86FFISjhgRpHrqau+D2jq/fyz+4CwGMW9Th0i
	 t/mgW0qUpC4lHOux+6heNpYoy0ffVD2QGb/1GKaHCcBoMNqmDzp5KnfN9xFc8LxCHfsQX
	 MRjEP33nnvdRzzYkMVHe5Kgrbuxy6jzqA0ymB43WQxRfSUzlkH7rLB2dJ1wdP/314Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezRrNUgy;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B5C606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezRrNUgy
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3863db981d4so15923349eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115709; x=1796720509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hyxhNIXnrrbtzjW729fwNSaWpiv5d22RaPIGiItwqE=;
        b=ezRrNUgyQzgzzjNdnFD51RyIo6Y+b8zYYfDLFXMS3YSyzNa/PKLRNumo5Au+KtTs/O
         S5PhTcQsQvfWSGzcPQcz1weqPN6inoh5Wkpp/fzK5w6ydBiw+gqs35UNKWXUuDavsZ6Z
         lCOGdZg1nsgG9zATtVKy8DpBnTQTuASvWiNnXM2+E16rr4Pv3/mELSG9L1U3Xp8b3BaC
         6yV0m3vYl70h/+j0hm26wH5QerSDM5GdQxHZpzC5slD5vkk5QMOrugrdHviBvp36o1/v
         LQSbmqV4HbGQ+QRQdrnbWnZqSbYqyhgpIkB7yFG55IJ/RuS90VWKexS7KHcJu/EscHnu
         dj1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115709; x=1796720509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hyxhNIXnrrbtzjW729fwNSaWpiv5d22RaPIGiItwqE=;
        b=wWBpMW9++SG4wqUylbz/MRgi2nyBIiFizXRw2iZT/zRraNn/u+W5lyWsrYv1tnFSAZ
         a/0oMJAintfQQaB2eaL4kqP+szho2LY9tveDiI4RbvxchDefBmB4DDZNV1XIYTNYkHNS
         jOjqew6R5oheOuruxNiQm209gEiBfiEMpAyQTCjLUhYeFlijVHPQz37bm+N88fdoNcuC
         VeziljeP5jMFnBe8YH9YzYJuSGjCKA78l/xnq0gJRyA4v6yPzVItHpcqWjSj+Xabsi7o
         qjcQn5CkpmfzjzkdGGNlSeRrGJrhBoRyMLSjBcpv37CRdOgZvxPMyvS+Lnlps1hflDCW
         kBFQ==
X-Gm-Message-State: APuU4Z9yqEkRE7L3/pZMekFuN1Mc8yg/3a2des8WjBDlq9e/eKEsSiKP
	LR4d48RhSIvGsyrX2COO5w+9FBBMKMDm8wQ2E45xGSMH5LbKq0EdLq7SPxjNcA==
X-Gm-Gg: AZFdTZfkQ8dknve95XI8Y1lONJm2TX/rfl+QLHYi+jC6Li8BRYIg8of35/7kR6oh00e
	wkUgsFBSD91nAcJ/PG8ZJlZ3X7pbsw3/uaHfTtp+WD8yOmSczWXcZDd9A4a+0KyW4ESP7o9slij
	nvebYjjd09ZI0aubc9yVhCN/wzoOd10+RSFXMiGuHTfPUtqXyaCsVjBNZWsEEUVSSrMzdbtN50v
	Ou1/ISsbGI785sqpuJ0NFj85PxtaMP1UUbgVINfauCD9E/FhCFA//dibQDOTMbldeomkEJeACI9
	JoQ6cHu86xsVjzxkrtDzO53otawzH/8Q71ULDJaVRUZDesPLbc1yP8RPL8rfF25XtCvaTofresd
	RLox0kXNpkWFgA4fDM9K7uk8fA0qJRWCGFLQo1ePtkAVXom5pI52xiktEwfdJl/NkvXEv2yFc2c
	wqk1ow1IzYl3TwcE9hgyzOHUzJeTc9oR8vn3/eLS+EaM4sy7Eg6NEq07EewVhojrspqTcccMNFY
	Aw6ECgM/1j5bZBPmqUn7BSN5yqv32KeCp2ARRh/w10LDvyVEfnR8P2FmuybVXx8WKK7ypZRJAoq
	MUOraqNPXtMEppq6u3WNp+SFWvY4ZNQ0cVetx78qTc3dk9YR7i7Q7H8=
X-Received: by 2002:a05:693c:87d0:10b0:386:b823:d6c0 with SMTP id 5a478bee46e88-386b823dab0mr24903910eec.4.1796115707968;
        Tue, 01 Dec 2026 01:01:47 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73973147eec.9.2026.12.01.01.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:01:47 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 3/4] wifi: rtw89: phy: check LPS report C2H event length
Date: Tue,  1 Dec 2026 17:01:37 +0800
Message-Id: <20261201090138.3652600-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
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

The LPS report handler checks the length from the C2H header and the
counts in the report against each other, but not against the skb. If
the header claims more data than arrived, the debug prints read up to
16 KB past the skb data, even with the debug mask off.

Check the skb length before processing the report.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index 133b591ffa7f..b4f1802025c9 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3449,6 +3449,9 @@ rtw89_phy_c2h_lps_rpt(struct rtw89_dev *rtwdev, struct sk_buff *c2h, u32 len)
 	const __le16 *addr;
 	const u8 *info;
 
+	if (c2h->len < sizeof(*c2h_rpt) || len > c2h->len)
+		return;
+
 	/* elements size of BBCR/BBMCUCR/RFCR are 6/6/10 bytes respectively */
 	cr_len = c2h_rpt->cnt_bbcr * 6 +
 		 c2h_rpt->cnt_bbmcucr * 6 +
-- 
2.34.1

