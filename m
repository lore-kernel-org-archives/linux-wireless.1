Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734781;
	b=U6uNd7yfnA03FL6MoSZcpGATbj3zQNdxVYwwLOfGN/NhCMH0xTlJcniG1EM7md9XtTjm
	 B3Z/fpkKqbwMT95ewBYZkvfCiuKz5264JvQZfr8gYupZAxWBrAVQmcNH03gKostZncu8F
	 0lBWxl33ZPisvu8nYLYCBestdvLVy92KVHZyzlFykDdKTrFOP18ljRG+GvBbRoe4iJ0La
	 r6Xcx3Ke+8L+SzEVWwca6eY/SR6oSY1wQ2X1tXB/k/8uwWh60k5cS+VWSxTGgPXj4CIGH
	 vFMA1bobfqNDpZEaZ2iXxnGYQyO9GtK2crf8ZqWY1u7zx1RbWHOJ0odLXwe118TmZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
	b=gtksyCaMlA8oINT/ETi7A7aen/GEtT1Ztk7I2lKUcOfyilnnnkxC3kdzHB3AmCEUFIRb
	 rI7E0dXxgCw9CCisvSgFkdpqEH8RqlZtpz1SXOwteStDEDxDwYmNsUxOYbQCh1qS1KBnl
	 slVBeidjpRNEvJSbCoIb+q39CpV4HCsa2hxiD9oHjrxcrebIF7aWTAveGlmrcZo9z1cJP
	 nXYIME9MYPZJ5bUi/Gu8BEWQ9qHl8tOX+QEqXJ8CG4TuLaMkVvjsLxjyTW+Py2xX8sQzo
	 2B/CFC8dMADPNLzYlIgVgCM3/ukGPwgkd3jyK/UFzyJxdhx0q4eV2DfKbzCVuV1m0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsX56PL5;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C91606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 12:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsX56PL5
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so6245506eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 04:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734780; x=1797339580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=nsX56PL51hYyDnpqMUv34Qy0xLGSHP5oLT81v9RtsctHA+7PDWr4vflfuyurF6F6By
         ShGDlmfFB7sTlqIJqaM1WBDWmRBmOggw4l9nyTYxb0zdaY9NK6WghuoT4gPKAr1UMVii
         9QgU7TP9cmTSWKy4KEyISDyrLxD6yRPymnuLToToGshGqoxt7Zxz+dGNdfKdzPd2MSPe
         m6H869bfoFqAAtQnYXwxBelb+jvjBDoMvuPi1KhwPNb2yoDbh7LvCv6HYfDgy9dewqqH
         Kc0Ct8N1svC79vaXzwTBsU0TiZrP3+h7O7k1IFkv6X0KIt2m49Oag20MdO7fRWEsiH3g
         3GzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734780; x=1797339580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=Lsf4dPkG6BpgD0UuaHiasTs1eGmc20AaTZgxTC9Y6q2/BkHKSVvNsUt47PNjnEu2Ea
         siwm6mIrnr6CRutzCG5Y6YqqCIpC5vuc5oCy55q1whKlX6UQcGNyXVOoznI4J//52ODm
         fUqDdp2yOA3DLKBgeee9QV1GOImAo2ctsGlF5r6iEKGK7+3ExR4Q0kWnHHNcVyNuOgmp
         EehRnuXcuhHhjj95tlrbOXL+x+IZR6KS599DZ9BGl1Vq6ME0bh0s3E7NXurGLlHT43pW
         WmriilsZT7ADspi4vptM9C7NRZcQAxTP1wEKHg9MSovIH2RIKHgphQJErATsxpI0JM6w
         frRg==
X-Forwarded-Encrypted: i=1; AL+hErGig8rauL57YwyJePkamxbnSdYEwyvGsw+YZrKA7Ocybrkva2oB+fJggOYWSb8U8tWY8vGcaWG3A0pFkpHkRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUOFHatnDS7z7k1Xnc0rtjcgl2Eon6EveTpWSv5V6yXXOECsWu
	k4z88cZn+HXnvriwJVemt3a8iarIZ3DghmTsSC+X0baek0jBV3mq0VbV
X-Gm-Gg: AZFdTZdEX5YBpFWeKwVfzYt9p5xm8IyHz9yZMFjiX2BQM0ewfpItWdoCa4wjuDLkcat
	Ef76BtkP0Ho4ZxSxOUE57yw/sVnMHTcprsKBe9fkF4GNv4Ttfz5hQFcWtHKuyr7W8aosgfFoVde
	OdvM21qPWagBbgaFawwX+UQ0Fpvjld39yHpJ0QmHudqawQDx+lLTwhGg4VgxqDzqbIeIA8Eaeid
	LW0gUsibLQlIIS5uqF5l/Rt5av/yV9u7fZpQhAV9sUVxgv7MkWYm+/0VPMrsSVZi0Dh2AG8qEVU
	q7y/qGJFPtGN/xq9yWijIbqe2mtB5QmELghz5F+zu+b4iiR/24vA/G2+nH/d3mX4c/c3eBpBXHV
	mGRbhqkkb+bkscbBSjDw7oyKC+IfylER8qoOuSIhRO3cqWjQ5CVAxecT6cK1ZXqneOukV6Yzbn1
	ujvCpQQjc/kOFhUCvu7JiUVyfkLqmYsau05lYUAIiXeKzr7GxuPQmhbHS3eM0qFVHMyZ0rc9Uyv
	CmkkI4N/GB1Xs+4cKw5u0MxpTUkKWC8mpOi8rsKv+1Fk8JjJzPWwf6/vx9LlM17oNEFAws/Fkgb
	coW3iX2CJ6jX/tmGU4PQyIW+YU4CIfDRsL0jN42TYNaqckW2VVXfswgDQrUqxOv6u86svMuJkNE
	=
X-Received: by 2002:a05:693c:87d1:10b0:389:a992:beeb with SMTP id 5a478bee46e88-389a992c168mr2934217eec.14.1796734780296;
        Tue, 08 Dec 2026 04:59:40 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm56691352eec.23.2026.12.08.04.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:59:39 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Yogesh Gaur <yogeshgaur.83@gmail.com>
Subject: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in
 wlc_phy_compute_dB()
Date: Tue,  8 Dec 2026 18:29:30 +0530
Message-ID: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

wlc_phy_compute_dB() reads the second most significant bit as=0D
tmp >> (--msb - 1). When the sampled power is 1, fls() returns 1 and the=0D
shift exponent becomes -1:=0D
=0D
  UBSAN: shift-out-of-bounds in /build/linux-t3H3uO/linux-6.8.0/drivers/net=
/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c:2512:27=0D
  shift exponent -1 is negative=0D
=0D
Decrement msb first and read the second bit only when there is one. The=0D
dB result is unchanged.=0D
=0D
Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")=0D
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-=0D
 1 file changed, 3 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=
 b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
index 7eae73ef7e94..2f57b2c37f29 100644=0D
--- a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
@@ -2193,7 +2193,9 @@ void wlc_phy_compute_dB(u32 *cmplx_pwr, s8 *p_cmplx_p=
wr_dB, u8 core)=0D
 		tmp =3D cmplx_pwr[i];=0D
 		msb =3D fls(tmp);=0D
 		if (msb)=0D
-			secondmsb =3D (u8) ((tmp >> (--msb - 1)) & 1);=0D
+			msb--;=0D
+		if (msb)=0D
+			secondmsb =3D (u8) ((tmp >> (msb - 1)) & 1);=0D
 		p_cmplx_pwr_dB[i] =3D (s8) (3 * msb + 2 * secondmsb);=0D
 	}=0D
 }=0D
-- =0D
2.53.0=0D
=0D
