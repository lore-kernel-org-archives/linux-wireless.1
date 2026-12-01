Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116342;
	b=eR3CRhgZj+2y33n8XCZtTei6j8OvFAYoDenBJet0lF5eXpweZYaUL/gtR5X7zTQUV7R3
	 ZKobEmHFWXN4hCPpYsE9XHtwydXM5D4FCWExvE5HC/Pc0PrpsL3U65MWhlsxRKhdjo9HN
	 kjsP29HRx3N4OgWabqdBRaPyV1sBDD8wiUCBC1GriZHcOjbK0T5Cgp6Y9KJZab1S0whjG
	 QB06ARvSjLdqEJbk2QnwlnpPV/8up5qJgRJE+LaL465LPsriIt2V+UbOMelF1/l2qRveh
	 VV7zbQQ05rIbaKSc40VGiSkeFLCoCxeeYPXbZg10eWBHoj2oXii2gUV2JhMdG1SfkFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
	b=G887aAG1dif7/Byrn/21BWIrGvifhwF5SaFPZn1h2V3b4R0FrpD+/RUc/0J68oGyeHSP
	 mODyqPRYml46BVQEqp5AGYjteIOYgBMXMo74rZ9Kt4D+E/bhEtPVubQRNIaJL8yqB4CL6
	 tkf4qj1FOUp2iLcciceMZCvY9OTCTgocOQc1+UaTi4NvFDcJpwyZN5QGVpCIJqE/TuFgd
	 8iaW7bb4aS18EalcY7SW2d2G0VoyW+aBUJ+OGPytrP09uFZT7m6lf3kvf1V8oXGCwHWE0
	 M6YU45bVRThO82KInm4Z3HK1KPHfd6uSSmRIASeRl63n4oiVWLeUSkUEYuWhHyHZxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbn1+cTu;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFDA606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbn1+cTu
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4963987c88.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116341; x=1796721141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
        b=sbn1+cTuLpFyJU1vhoDzPht/puV0m5l/aTuMCRsgcIphr2+wtBDCz/LCFX9AImjzHv
         4I3m4jHpnAABzpmDig1Zpz2uTfunp+h9nXxsjtQgvMQ7bnOh6Iv2onq9XleZyRs1EPeG
         qenbDyRltx0K22ZFjxZvQjkUlCMrd6CcIRRCjT+glt4kL88aUp74JPYlknKjFc17vwPg
         MVb3DTWK5cULX3cWi4rAtoMg9z0qNib8byP4b96D5J6GYqBBQ8kCa7AqB/RQ9U8Ogvfp
         uGQQy/mgos+NHvWOhAmhIq6VLfZMJJMiH+uk080jNrlWjOJOvSzTA2EPaRvzkMWRFFpW
         9GfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116341; x=1796721141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=onbpaoJmVP2ZgAnqpdhF38FpGagwjpusJhOFA5apAfw=;
        b=LBTsZ3qoc4fPRo33a53HxnkSOsEqxoNq8HcQT+yvdpb4bnvxLFvvF93Nq8uCW1s0Eb
         7Mt9EkFck1Nb1TdpvU/1LSDLPJXSwViBoGFQjOrppRP+vdZynvIaAYlPtJKKpGbZ+1vh
         DFkSe2BdshKp6ixPc4QwB69/dvuUqGZ0jH9xSONyGQjmTWjZ5Oyg9O3Gyrm5LWgva0e9
         1QL1YaLhBJM9GMZMIM5tm0vcG2iYgdR+j/azWbkzoGWhyXaaFbM48riM8PUzjbk+n6Bl
         0OjWIkcDruP6sZG4QXTJ3aKHLcNUPG8t6Jt6VqoIYRI2xN5O3aDRq6iL+RSluJPI4aj7
         Tb6A==
X-Gm-Message-State: APuU4Z/jprgKRTUP4hFyjUuwJq1uidlwmSYK7LdJ3ui+MHyProjRggmA
	jWQRI0CFuAJCiNYt5JlLUR/puOqmcBPJ/YcRRvMEB35D/02jePqUKqrC
X-Gm-Gg: AZFdTZfWYIZzlUt33CArmxhEhSmH9oio/UYCsMzLggCvIEAsJi3pioIe1PuuPYbYWnn
	jM+V6FJQ7wq8ODRgsfDP93wI75lMN5l6ErqdwTP81sfi67euuq6wbx6jI0DDe5GklJtV5VbJCxJ
	VfweB1HhT7mzkAM7SSE2V622QNlJDZ9SsZd2RgB3+rSlPRZlIMVL1sS7aQiYTYAiqxJERVkRgOh
	pmmxoflBAempYosELKWErWkumWSnRHD/+fhOB+wdHLHhq2pBiIEFMEZzjH6PyEc2zY4Ohpc80yD
	Mwzs7Swf3mbeUBarrR51QkAMvQ/Rmjgg1unw8UdnoDQoomQ2kZWNkwWSeZ4SpSFsXud5q4leOyJ
	gDCcgYtE84Vb/bVrrxXUFTYKOC87GFyAmx+StdUxgzm7Aibb1f4BDloJI/dDvKIHW7JH2MuD+1Z
	57FEuTtwfWWvagWov/nU06h8X/Jff+D8gJjQFW+wX6jtiby3Xkfu7jg9/+c86Kt8V7/i88mbWIN
	1t+ttsaS5zzHSjgi87DkM9VXDDwo+1Gg70THMjC4GNDzCSoaAWyuDZHCY1dEh4jhpXMZkOl1NFu
	nPPqcjsME4SN38eYosAqyaakNx9lX61KzCNri1ZQwS312Qs2zt1AFQ==
X-Received: by 2002:a05:7300:2202:b0:36a:1e9e:ae61 with SMTP id 5a478bee46e88-3857170afa1mr49909296eec.38.1796116341009;
        Tue, 01 Dec 2026 01:12:21 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm107323886eec.28.2026.12.01.01.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:20 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: [PATCH wireless 1/2] wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
Date: Tue,  1 Dec 2026 17:12:14 +0800
Message-Id: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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

brcmf_sdio_rxglom() passes the length of the glom chain to
brcmf_sdiod_recv_chain() as a u16. If the descriptor lengths, padded to
a whole block, add up to more than 65535, the length wraps. On a host
without scatter-gather support, brcmf_sdiod_recv_chain() then allocates
glom_skb with the wrapped length and reads up to 64 KiB past its end.

A valid superframe is at most U16_MAX bytes, since its header holds a
16-bit length. Sum the descriptor lengths in a uint and reject a longer
chain.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: a413e39a3857 ("brcmfmac: fix brcmf_sdcard_recv_chain() for host without sg support")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index d30468cac360..d428372bddd3 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -1514,7 +1514,8 @@ static void brcmf_sdio_hdpack(struct brcmf_sdio *bus, u8 *header,
 
 static u8 brcmf_sdio_rxglom(struct brcmf_sdio *bus, u8 rxseq)
 {
-	u16 dlen, totlen;
+	u16 dlen;
+	uint totlen;
 	u8 *dptr, num = 0;
 	u16 sublen;
 	struct sk_buff *pfirst, *pnext;
@@ -1566,6 +1567,12 @@ static u8 brcmf_sdio_rxglom(struct brcmf_sdio *bus, u8 rxseq)
 				    (roundup(totlen, bus->blocksize) - totlen);
 				totlen = roundup(totlen, bus->blocksize);
 			}
+			if (totlen > U16_MAX) {
+				brcmf_err("descriptor total len %u too long\n",
+					  totlen);
+				pnext = NULL;
+				break;
+			}
 
 			/* Allocate/chain packet for next subframe */
 			pnext = brcmu_pkt_buf_get_skb(sublen + bus->sgentry_align);
-- 
2.34.1

