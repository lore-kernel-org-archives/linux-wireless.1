Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007871;
	b=HlFsNb4XWtpYodyatC1/nb3PjG3p1Kn2khCQT7zJdtNfSv7oOiZw3eAoplB1c66Ykamj
	 YOcoYkckb35+pdXA31beCMITaHK/zizxvhUiZm2W71r1clKPbxWa9j64s4OlN7kGO0qSF
	 CNYg7e62v+rOa0CCzgowGXnNzs78BUdkKvwIRFTShTN23YjSGNRuO8/2SAOxjF3V+rzCI
	 nQzN+Er6xT+8TVKnFU+E86KhU3u9rBhRdi4FPgCi/Ax4W1ZCSlLehvvo+9Lnj49b1d4Kv
	 6bZQ8A4whh1AonLh1+D/H3Ni7WCmt+rOrpxKtmLKBYWi8ZRf7rShIO/t6d7kjcq+a+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
	b=HlMCTCFKdBGnOMCwBqz0UOmzXLLFVmrVYoh7MTyY2r3baY32qiwycIYRu55JvW9ZsSBb
	 EtmsclUfFnqahSfUpfmMC2hjQvMGy0S7ob3W8Zd9eoUgb2KHDWi+ocv3u5mufnFsOQPB2
	 uc7OKsY/RJ3Ci6x5HjrZChs+wohVZ3dGANFyXW+kZMS2NL2wSzs6hjj897eaeSUj5cfCI
	 BNHVbI0SrVb4xgzz8PYxanyc2CqsoRptcRBhF03+BxCQskrKBgpm9BrKscceUffaYR4Sa
	 PKHwSByYlM5+UbUUvPN8wPEj+hF0612wv5MyvE2ProCIzCTW+ASnsNUpsTjMT6tIUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="n/zY4zZ/";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73446606A6A8
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73446606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=n/zY4zZ/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1754033a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007870; x=1798612670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=n/zY4zZ/9z5scB+RYXYA88xshVh5/rhl5PhWdr22O293STBh79dHif5WPeDTERYbRP
         swI/OUmlF9eCWi5D/hkowhg5jwcXymFnOKwr4ZqEfdX8ZyweHTHxvymm+lmEkXf9SiC6
         xon5rQKKwkRsy2fQszJm72G7dp3/QM6s4fMM3Y3auHYj/qfOpiZm2pmaq+TqBltEejYY
         Tlp+EZGiC3iXuP3JFjvJVeBho7eMGNq9sNIx8ab2uOrRELXYKi0qMKG5iNsCBPH28fWj
         7DGe6IfeBunydx2xXjwOxguMfSI83R/pA4AvN5MjuujFQYJhLCcemWqyZ4Os5DVBSRcD
         ZzhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007870; x=1798612670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=F5Mkd5Zgo/7uY8vi+3Xk6KNuNSGGbITGBMrcZweeTaElvm4zLqKKPHvLXV9S2WlLMr
         Dsj9SGl1IaVDc8lZLxJTId8F3UckeaKXBijh//UJqO9VB+dHfaY+B2ia5rfAVDkkbr6s
         Js1PUrgQPLYkt9tR8SzC8MWM7YELr0xJhayrvopnBxRo/s8aAdRA7oQR5rR+oje+bd6y
         Ivd2dwu35+GnG7sn9z+m27ETvC7PizKB7BS0MYrk1fjflm+HstDxFypkIl1l1NROhUGj
         RQAV/AdmGBc7wPIUmQtm9CLlPI3em5Ttb/nasmANhtsk1nDg7avdESr1+lFqU4uwG9CR
         ZiwA==
X-Gm-Message-State: AB4q+uE8y6Y9yi6GlpuRBUDVkeYK7zh6bjtlKMA/NvkjzDpsP4exrXuQ
	alga+cSXWzRejFC2YLdkhxsAOIp0FR1hFTyPQeklUcPA1cct0L0yTW8YHj//CGUtKw==
X-Gm-Gg: AZFdTZeGXSccUmlxrfSjjYEUBgnF4lSAup7FXE0BAPFhZXgZqno1gZg9dvUuleigZYD
	y9gjNYqtCWDO+ukdhKiTuNHM/CHbbrjdFXEGJhOxksrNgDkMPYOUe0cVhRcW51kB9qq/40CGesR
	DC8G3Ad6RfUyq5Q23MmKioClOvjSITmyfCOexYjHB/YHDaESMaSENv6ht2UDp7mlFC8ua8/qROj
	e9EwGLWez6XBcLZSV7rZ8s0WCuFv7oOlG7jK5ClCfHYyf0lAWHiJy2Y3JXjC23h/WX3eG7fnCiH
	yo+Fa84x6+fLcP0t/YVyl/oGdGWmyJTaHr3qO4pyz+FX0h/d4UVgeJ+ECTp/qqVC7uix/7/KKor
	gGbZRpK00tnN+GsIym0OwjeAvArljsagPfcDvJdntoM366FEoyFIfXLUeosBxx/UsjPjIbML93d
	5db9d9lYxoFMCLLnCK68oloQiCFoIiDd/k0jPpIn9+XOXmiS3ca6tJifCJDiK0ZhcXWE8xcV8DD
	in3YmbG03QVXBpRZmV66jxlLXWA2/Awb+Iq24MLeNxNICuz6P+sDTNgakaWjEKVtklteRH5066d
	m40MdCTx1QIKYMh1+UQfXpRkITDrL2Kx893iEK5B5fy2QnvF4g21yDbweo7/GsHm0l/kUSjSAJ2
	QrNfddgbN7eVU7n+VtxamILvV3F8FwbUtS3rQNe09DfcE844L71FmUNxNFtOcqqWOxMH8Sl0hsL
	KOWHBWQBduSUluw+x25NG2DF2yylaTjPorE+OJMKgPp9TOJRxpuvHkVUPBb3r0VbjHsEkmZolia
	TobqhxVCQPZovltiXhVUvJ0gahWFnkDsyo9iOyNq2cpK2b2T0EcGPEJn44DohwMCdfveh8fFGxe
	gCktsk98OJZrBqeXz/XzaHb5CNRe9NoBUw==
X-Received: by 2002:a05:6402:210a:b0:6d4:8a7d:ab72 with SMTP id 4fb4d7f45d1cf-6d48a7dad6amr740953a12.36.1798007869917;
        Tue, 22 Dec 2026 22:37:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/5] wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
Date: Wed, 23 Dec 2026 07:37:37 +0100
Message-ID: <48fc80081f4b4067a6b87178bb059cf4a80ee1c2.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

With Ethernet decap ath11k gives an EAPOL frame its 802.11 header back.
It takes the header from the RX descriptor, but only the descriptor of
the first MSDU of an A-MSDU holds it. The others have the A-MSDU subframe
header in its place, and mac80211 gets a frame whose 802.11 header is made
of the addresses and the payload the sender put there.

Drop such a frame.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6008629ffe6a7..429a3deda054c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2256,6 +2256,10 @@ static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 
 		/* mac80211 allows fast path only for authorized STA */
 		if (ehdr->h_proto == cpu_to_be16(ETH_P_PAE)) {
+			/* The descriptor has no 802.11 header to put back */
+			if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+				return -EINVAL;
+
 			ATH11K_SKB_RXCB(msdu)->is_eapol = true;
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
-- 
2.53.0

