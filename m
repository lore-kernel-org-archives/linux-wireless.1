Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110461;
	b=oyVn1Ch3BYIKRRV1Dpqu1V6RZz1EC8T6ci6HbUuKOhLc73fgOToekMpwJwGpeUDFjJNe
	 x1bsC5+Wa5fI7cIok2IJiuD80vQF1GXlvlZ3Xo1wUXZeD0yqSpOD3EpS0aJtBmh91iPVp
	 G7CuxYGEidZJ+pur0mNoARBHYDiJKa3OTemgf1hB07mfzbjsbJR1PKmwlCuZuJLTieeTQ
	 4J0lrgqXtWwHL0j73QmE+WDL2TkR0JEaICJCyCwaPNAMIWZa4k4xZjyl0NN3uhrWewS9Z
	 FOV83Ia40Rk/7Vus9jI/TR5Lk+3vhzhTdnS/nCKgMmLoetsWcxuSSPOVtafExTHbeNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bEtYVBPnetlu+mkT/eB9yST4JrqgOiDIGUxKuUjNecw=;
	b=2pu/wYlVAnehIRTFmkZUplri2g4iOhNOk8nDgJZQLWtLTXn05rxysHAcWWkib/QIFYNC
	 AC8Ml9/xvW0X3z/9BXjmVmv9TcK8DWe0RcZ9GWp1bEKkGoXGYvYljOXtDwYlNOZ6vOI/d
	 f+hArOR0jms2k6HDtzkHqbltAL9aBziwwPRka7fobSQ79u0Zm9Bn+BZQzFt5hf3X04x55
	 4XFpdfeBcj1/O4+9A44oyQwzB+4AaT2HA5JvwdJAGmmZcV3aTGF87TYmsfXcn1nzUsu7G
	 HitW1aPt/008PDPd03+Eg4PX5zF4RA84o682X+JdnOic9hhWQWvgRb0Pxu+Xt9DdsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3EdOUWi;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18BF606A33A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 07:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18BF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3EdOUWi
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15dd124bbe7so19382533c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 23:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110460; x=1796715260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bEtYVBPnetlu+mkT/eB9yST4JrqgOiDIGUxKuUjNecw=;
        b=I3EdOUWibzDRRt1q7fwF19TREFvllCd0PQiRUK5uMZyWkUpb4mvCARDpF8JVfus5b8
         +Frzi8eOcuFMO+5E/O1ZVHHZ5tdP9iU2o6VcMD69gpOScpFApCrd4hICMPqPgqvQltpV
         J04WgYDr67l+Cl1NQziQkOl2VatD79nJ+tyjE/BDyYAM0EU9Ts6w4negW3Pyrtzc2pTq
         8LlB6r2r0Bpd60KoEOgP/pzZlknF6P5AXVM5RQ3jyyGaKqrTJ01yjppPTS8V1OBh07X+
         UOifHznzj3kQ7K3khNY81K7SuTH01t8LNJnfz3ybjMYdnJ18j2owh27M6d1QggYkjonW
         /bFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110460; x=1796715260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bEtYVBPnetlu+mkT/eB9yST4JrqgOiDIGUxKuUjNecw=;
        b=mXGkTBDoEACwbYhOLDiUHr/cjr0VYmG1Gqi5k+TDwMbHQutwN8UsmlrFJmL1kRo1S1
         hHOK6SB+2qB7RzUxc9RkaAwDulms7YglXADBIbV7whxnXRlV4uMlwn6S//OGzsW2PogR
         QJ+lnrUk+conMUPclTPxerTT6Ve9n7YqGQGwN7IauExEZDgn8oaXZOqjXgXCxV9vthkw
         BtTxP2MGh+y/uoT05+AsCMb865bLdrt8JRMyztW2PuJnUJm+P5Fcx8AHdbDoFAFmca64
         9nO4EHSpnuy8MK+Hp5olF/wOCsajWeMIMsiGidFaLcSUBPhSMMQu90so7vL5ENlmxeZd
         t1Fw==
X-Forwarded-Encrypted: i=1; AL+hErEHTqBYcxza0h9k3hmxitJtZGdscqxeWsFagpUXaoVE1sFs2yPvTSvJ/YBnP0j+uDwVabnXmLMXrxHkZB2bDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9lmavnL16bmbKlXK9UPGhUzSzg9Jrt9vaD78/Jz8TdJA+jeTCU
	FAVeuru947OglOBEh4ZY/z/7O7iZ9irMXYmnoOOEppOjrLuoruBYcMRl
X-Gm-Gg: AZFdTZeE6rV1Vt4e69cT8QlZPV0J2jKrUqLYHDOTY7R+esE5/6syI1NO1Twg83O3L2h
	eqPa8WfRDQfR4jU8tUdzKo88Y0AD/Xiuz0pEdAW0RsWW2GQ0wH2OTX34NpeosQVrz62efoWPQJR
	0BJ2btcJC4RZMm5pNB395xWEONJN97UHiW/Z4WvgNbMZf9/GzNLaOGOYRZi8RZ9/lf3ON2veD4P
	ZgMXUA/tjLuoQLzySik8bQKzOQZrxY4HLjT0AmgKh6M14wOsg599o6ziTtgsKR5f9ZuNKKALZuX
	N/cJIxR+wnha2ySgs0fmi1jNLAIqw1bKaPRVcxsxZ5b3cbnHPkw44QQnH/VWR6XVmdWBlJBJUK/
	NV7y/vPz593yFOod0QfN5M8coXdPtwNTAPjH65qBgQeQeyfn5OG3mPQ/WKpqyTUzK+v/eHXyUzW
	lK1wtya6MlDwlxe+bAz5u5Xj97tOZS5Gi+iZ/SjwC2J8JpydVVv1C9oD1am0hfWlXYK0cVauqIy
	GcVu8CXHf3LLmYIFwTUUwf/JbTMuLp7Sy4N2bWh+haifjbQSuqtzjOW28B2KSNUpDwXvuSV7DI6
	5dEg2dPoBHt4Xe7b2ufUz7B5BQGfBSovbB+QjtC5xmTBFH6vvA==
X-Received: by 2002:a05:7022:ea45:b0:1b5:31db:cc3e with SMTP id a92af1059eb24-1b5568b2b4bmr31493319c88.11.1796110460055;
        Mon, 30 Nov 2026 23:34:20 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:f431:a5dd:a675:986c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm100438879eec.16.2026.11.30.23.34.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:34:19 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: pkshih@realtek.com
Cc: security@kernel.org,
	kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Tanuj Sharma <ertanuj96@gmail.com>
Subject: [PATCH v3] wifi: rtlwifi: fix P2P NoA bounds check using truncated length
Date: Tue,  1 Dec 2026 13:04:12 +0530
Message-ID: <20261201073412.83583-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4999a75ee6e24db18c019bb6e5fcda6a@realtek.com>
References: <4999a75ee6e24db18c019bb6e5fcda6a@realtek.com>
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

Both rtl_p2p_noa_ie() and rtl_p2p_action_ie() parse P2P sub-elements
whose length field is 16 bits (little-endian at bytes 1-2 of each
sub-element header). The code reads the full 16-bit value into noa_len:

    noa_len = le16_to_cpu(*((__le16 *)&ie[1]));

but the bounds check only uses the low byte:

    if (ie + 3 + ie[1] > end)

When the high byte (ie[2]) is non-zero, the bounds check passes with a
smaller value than the actual length, allowing the inner NOA descriptor
loop to read up to 26 bytes past the validated region. Use noa_len in the
bounds check to match the actual length used for parsing.

Additionally, the while loop condition 'ie + 1 < end' only guarantees
ie[0] and ie[1] are readable, but the le16_to_cpu read accesses both
ie[1] and ie[2]. Change the condition to 'ie + 2 < end' to ensure the
full 3-byte sub-element header (attribute ID + 16-bit length) is
accessible before reading.

Cc: stable@vger.kernel.org
Fixes: 26634c4b1868 ("rtlwifi Modify existing bits to match vendor version 2013.02.07")
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
Changes in v3:
  - Fix the Fixes tag to point to the commit that introduced the
    vulnerable code (Ping-Ke Shih)

Changes in v2:
  - Use 'ie + 2 < end' instead of 'ie + 3 <= end' for the while loop
    condition to match the existing coding style (Ping-Ke Shih)

 drivers/net/wireless/realtek/rtlwifi/ps.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/ps.c b/drivers/net/wireless/realtek/rtlwifi/ps.c
index 6241e4fed4f64..807d88fc5c6bc 100644
--- a/drivers/net/wireless/realtek/rtlwifi/ps.c
+++ b/drivers/net/wireless/realtek/rtlwifi/ps.c
@@ -720,9 +720,9 @@ static void rtl_p2p_noa_ie(struct ieee80211_hw *hw, void *data,
 		return;
 	find_p2p_ie = true;
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*((__le16 *)&ie[1]));
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
@@ -815,9 +815,9 @@ static void rtl_p2p_action_ie(struct ieee80211_hw *hw, void *data,

 	rtl_dbg(rtlpriv, COMP_FW, DBG_LOUD, "action frame find P2P IE.\n");
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*(__le16 *)&ie[1]);
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
--
2.43.0
