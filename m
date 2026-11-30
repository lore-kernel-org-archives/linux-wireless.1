Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032249;
	b=sqZjCKkc2Vxp/UJOb0f3G+s9m4ChGThQjdgzRbCPXhP3t5LVct7CqpEWiLKwGBZGT0Eq
	 r8lMpOQMzTSXoFvvjijaP9t6aWncxabsc06hTMmt+BLHLi063CN9D+SpbX+EegvvJt07e
	 18gjnf9AyZ7jTWTasc/4us/vim7KRdO/kX3aKq2zUuYytOjFgNN7by0C/p5AJOTlRikd3
	 2muYjyXohU3OYjU/e++R2kBgQ7he+thA+NrEm2Ty9IKb1ih0swasYc5jOgAmrRk9vRQBx
	 mfEZ2N9PdQWBr3rv+nmAcxl0q/s3BpeWwMuB/h+c+HrVzxxuCQZPQduZGY+qxQiwGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NdMXsNadaAE/RZcY12qXRGY15i1dPEttp7cN7rBKXXE=;
	b=vDNEk/PL59aEU496jw/Ar/ldaTYbC6ofRKTOu7eL3X0/0vAT/yzTFILWgXdPkjnANTfv
	 WCJvG5QpGBC9EkVnM6S/6YodjJeFFDRMMvXZoTBHD6xi/jfeX+ybFD+OBQnSIqXmQcZ4/
	 VEcQR2vT+LknMinE6I3dk5JX95pbAF5k6R2aivtwM8roRkzKvt9nGdpVJmMTaibyjK493
	 YhI6Z6DqxwCvXXpCsgbcOeA8yKhy72cbYX7uhUmY8DGeA34MTqXUFhOVIwiAVv2OY4U3N
	 GPs4UUn/nCEAJF60iXhAmMPQoBD4JVtZrrIzqYnPBejMWCcNXfC6sXxCPE4u858XRhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCiNG2mz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9FE606A68E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9FE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCiNG2mz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7949607f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032247; x=1796637047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdMXsNadaAE/RZcY12qXRGY15i1dPEttp7cN7rBKXXE=;
        b=JCiNG2mzcNb3R0NIyQiTWmx11/8k398cer1DQDeY81kClfx3VCEvjmJ8cZkXAEuHGW
         JPbLyJQzsNJ3GEJNlXKjmfpn+mqWR+zDX2EVtAsYo1rEQreKF/xo+0Rij7ek9+IEaN6O
         bkBl+EhfeplcNMNir9tprtXZesf8+OPj5rgb0vKjdZL8TVEo0xXBq8O+WUNGqWMLSOtV
         1TuDoRVljd8tHlsczf/UOjL//42zWvZPl2neCDPBTP4fj1GCdtK48de74JWK2mBkuUf0
         KN1kDD8nVDd1vAxwSOFME7OFmAYessDBYjUFFuSawIL7r//MmMaRaLXtcQX3YTDbAlWK
         uglg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032247; x=1796637047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NdMXsNadaAE/RZcY12qXRGY15i1dPEttp7cN7rBKXXE=;
        b=uWw2ZeQLUFx8CMsvGepLZAUsblQ01N5+jhpLErQwrtZNc+5wSlBWcD2kWhA7lga15p
         CgGSRsfUl2KYDFb5qPFDOxtAfTlYagA4Tv+7QepdfcZTmGL1PIVZDz0B3q6r2YgaY8Rq
         MA0MbjPne5eXTTPlC684kCHcTMDad4IjbFOKS9BM1ggFIz2rBbAu0x/q87cE3l2Rsti9
         +nLfFLJsyDRuxQXmxzBxWT+DB+FIg9D/amcqTRFThm1hQUGq5GzekKJRipimoiA2Zqqr
         jFrnePM9PsJnu5M11oo0J3cTuCpx/BnW2ideN5jKNIW/h8lkG66FswtTafVk++P0Se4d
         jOpw==
X-Gm-Message-State: APuU4Z8sLMMAG2jAY51tZOrAsWpjecFeRDSb4z28+TdfcYNt8+bkyQLU
	mXNXycUF7wVtb1W9M3NxhltdRWzJWYV1+BmUhbO3UYjpRavFRYbxqOgYf496kICF
X-Gm-Gg: AZFdTZe/r+6v8laCaCzbkHqrm+wjJ77vB4a7/hQkCVCrYbvMPgMKVLnoAhU+ni3wP5k
	f2BYr4+Av4VXkKBetVv4EYK5zeLey3Bp85dXHqa8DcreGlS2muvXg/KhiZnUuch/yMI/hh1rmDG
	zbOv65SOOMmbg/k8wwjYwdvPTCMIntdA7g8r8hwc/WsnNImEYilnHATmhMlHEMJLNmQJ/xxMJ8w
	ybLWTtnDigMFtXR2gxLHJ4fQy6NW5GRYmTKMGxoL6IbXEHt7rxwFJMEA7GoeyG5j4lDfa6LOKd0
	qDl+C9mJnys8Z6P5+RPEKQ+KrQe27jdPG2fP1kz2Crbwi+8REiBZhw7eG6zq3bAD1z1mATlwJ96
	lZ/GHSp2Qjr8qgmCRzS0XGeFc994LjS4GyriBzgznmXlcPxRjSYGkMEs/aM1jAEo81KgMciALqH
	B8FRzPS4bj0Aky7doxFnGz4j9HZLKRNN4m75KMt9pTkaKE4KQ9OAqxWQs1Hfqqv2mUw0n5W3fqT
	dh2qHmJJmjmPceGQVc9gFi35jOJQ/VT/mKLh7SsELkktg7xhxeO3eMcU8euEbNDI4+5cxkhpGQz
	PqINjBRrG+H02jjfFnGl63NGJSeU5YLy7bYw1pAhlGHRv35lNxB2cxZIFf8YO7orkJ9hhgoUiO9
	hbJGdx43qBKoKnYxR7HbR1bgb12SM1tkWzTgUvwxWD7lzucyIFEZjklt7fopzXBuLRE3tYAheHB
	FPNIL2K6iumH5XKNmhGoKrqlznyp1Jkz5x1Y69CW3uW38ZRm/yXXY0nA==
X-Received: by 2002:a05:600c:1d0a:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bb8880ef6amr700626515e9.14.1796032247057;
        Mon, 30 Nov 2026 01:50:47 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:46 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH ath-next 3/9] wifi: ath6kl: ignore AR6006 regulatory domain events
Date: Mon, 30 Nov 2026 10:50:36 +0100
Message-ID: <20261130095042.41330-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

The AR6006 hw1.1 firmware sends regdomain events with a country that
varies. On one router it reported 0x4000006a (no country) at load,
then about 0.6 s later 0x80000114 (DE) in one run and 0x800000cb (CZ)
in another. Every time an AP started it reported 0x80000348 (US). Why
the country varies is not known. A country taken from nearby beacons
is one possibility.

ath6kl passes the country to regulatory_hint(). On a router with other
radios this intersects the global regulatory domain with that country.
In testing the global domain turned from CZ into "98". After an AP
started it became "98" with DFS-UNSET and without channels 12 and 13.

The host cannot set the country in this firmware either.
WMI_SET_REGDOMAIN_CMDID is 0xf0b0 in this WMI layout and 0xf08f in
mainline, and ath6kl only sends it with the REGDOMAIN capability,
which this firmware does not get.

Ignore the regdomain event for the AR6006 and leave the country to
user space.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
The series ran on OpenWrt 25.12 (backports 6.18.55) on a big-endian
QCA9563 router with two other radios. The global regulatory domain
stayed unchanged at load and after an AP started.

 drivers/net/wireless/ath/ath6kl/wmi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath6kl/wmi.c b/drivers/net/wireless/ath/ath6kl/wmi.c
index 941612c68..238dbfcf3 100644
--- a/drivers/net/wireless/ath/ath6kl/wmi.c
+++ b/drivers/net/wireless/ath/ath6kl/wmi.c
@@ -1054,6 +1054,16 @@ static void ath6kl_wmi_regdomain_event(struct wmi *wmi, u8 *datap, int len)
 	char alpha2[2];
 	u32 reg_code;
 
+	/*
+	 * The AR6006 firmware reports a varying country. Passing it on
+	 * changes the global regulatory domain for the other radios of the
+	 * system, so ignore it for this chip.
+	 */
+	if (wmi->parent_dev->target_type == TARGET_TYPE_AR6006) {
+		ath6kl_dbg(ATH6KL_DBG_WMI, "ignoring AR6006 regdomain event\n");
+		return;
+	}
+
 	ev = (struct ath6kl_wmi_regdomain *) datap;
 	reg_code = le32_to_cpu(ev->reg_code);
 
-- 
2.54.0 (Apple Git-157)

