Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099401;
	b=NvbfLqvDDAjR32z5Lp3emqYkeZAASAOrsjEe1ufW0WRAqRxEf+5BxV+cuwg0gwP6Up62
	 pkD4tuRq1c8ThsvVzhv9fL0H/OcoQfxA0ZsLQUS9D/1/xe6vx/LqCIPH1A9XZwAH7ubSX
	 KlaZ6xgkBcNsHgd/tkDoe8jeWmesV3Z5OHRFdXP/uOJ2huzv7SSlyg+iVQ4OAVRFDgm+X
	 qKCn0g/UuYU7vEBcpshnhp+aN71b7R8A9CDTj9ldx5nsVfoWCvq+7Cb4kE26GNGWjUfWY
	 YO2T6D70/BMsmQNbkA7EWXm8Texc+J9fZpGuHXVX618lc+s5sGBXz/malGUTNUratFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
	b=gYmkbtOfm5tum4xiFY5KP+vj7LfD4P2EoZH9rNhK/chrmAvMEflZ4iuXWUmcFQC5pUce
	 egTIMy8lfgg1kFH9rVFsQxYzsPVazlWr/EvkP1K0YrxYl2cHayELO39KthgbqP1uJwROG
	 nCRvoaoDjYJoqhCwc8DtJZ0ohLyIFynUOxk4jtCRlZ77m8kbrqwFBCaF5n1ilyM702Ttc
	 aJbm9yOSz+3ODesOBoTKIMggKmu3FsdrRitafHDXGOQ+oyDHLDzWNqsjFK9vd9NmrCt8M
	 j8xr9gU9QnI0Mr2icVYN3PP5lVKMlxHLZfnWqmi58WW1/mqfQnq++OrMhzLxqcIBE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4X30kew;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A39606A320
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 08:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4X30kew
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso77073eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 00:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099400; x=1798704200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
        b=k4X30kewaQlRaUuorPeMJNhbm+X5XRNKaDnyrdQIyUx21CMAc4Vp6XRtXLRYBDCRaS
         jOtTZG+qMILj/fccWKrZxckclUwn8ElvetD6nZ/6y8eQdWDW4dLAg2oInqXC/RIttlls
         qL6H3Wqb8vSI4qFSl7Hkl6/+7BXuRZIHfo3XjWwIOPH+tTRnx4jhj785VFJjNc7/ST0D
         YJb2wob83/xtU9MRS5N8adk3H8+I4q61Gl4Kw2Z2R8jSpeKIh2ilijvolqyyWk7QfpkB
         om1fNirhpJZ/tL5mZ2u43BijvQI+gwVzN3xB4pVSBsNNWY7vv/LTl8G/eMw3oK7mESOt
         BD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099400; x=1798704200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZoN+Xz/SYDrmcy8QfRfWWkFATT2T2HhDcGPlZGvMLA=;
        b=hAJAkOM9NJ2R22Zs0Rm50/aghoniLUPsltGCV9oUojl0j2VloH8o1VA+kxZXS3GadH
         gUInRuDC/e6HRDLzzb+wUICt2+s3RUKJunWxOuw45VJzTEZpKsLoJ+0q/xksFl4urbO8
         rz0j4nxBbYV5OC/8VG2fH8cdRUEQ1e8npTLjTLPsPFFlcHvKEGJGm68ZsnPRsOfvOo6B
         w/agtxIDFuU9B6hLer5k6A8E2Iq3ebOFou71JJoCg2/eNgbfsRTs8scAvRLXOAeghTxw
         p1ztDZ1oHwN7gruJUtMa4pctKVw8P99y6j1coIuSWnDl+huRT8UM3LzBaovTDM0U27Q2
         9Osw==
X-Gm-Message-State: AB4q+uH2O6GsBA/Aza3u3PWGvtuaSI+d2YHt4tnFbw4noeFl1GQ5nHCj
	BaiNL1e/pqSN03pTku+q8iNV7YgEBYZcyh1l1V+63q9nkZtdsC+lWGHO
X-Gm-Gg: AZFdTZcDEgNC7cTX5I4pvoj9r8qi6GFVJwEsuncz2MqOJkQoQIp+z3WHxQEsofqihNU
	WDboCYQXFG8GehOwTC2ID8mtQNzVV70QJcanEohxRGA4XEnPTkgcqFEvgId6jiB2ufxWc7bwo2J
	NySXSf57DAvzHxtAPMrvPBln77niVT7CkoKwg641LpDZbZNds9LcjhaUUOBDOAMoGZTB8HQho0u
	xWdAgQxtry1znY4g2Zx+YM5sYkdagAFwAAiIoXSd17umbpQQTZEgTKY0SxX2Ha/yxcEJ7npJiyC
	3ls944sMKLE/7ZgcuWcHOBvxNK+ePVu4uS0tt+DcqI3r4jJqLw2ZyD+m1+KNidE2fsy4gjtNLtJ
	r4pncvfsE6Ks/RGOBQeGM+3yxLzq7ZOTz5CSQtf7/4X2V4kOJ2Qu91iUMzKVRFD3PnAyO2PpBEP
	I8jsswn/+N2/5sR7lH3yGWPm8TMy7JZT///Wm2bq1EUn0RbtkKS3ZzYYkAlCgE07oxzqZ4eU5/N
	Mb5QCoBV0toE2Fs2mlmmrHrRrARhg+dMSQZmYTB5pTwrm+bp2yGc45ymb4XDQ3aKB0+bQl+3sW5
	xGtF1A7Fd0AZ6guy4w8sLrLNo2g55j6O69gJU2ycBWSGYxNklTlsnRUtD2yq48AOgQAZCNw0CEt
	T8RC5
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr10788049eec.30.1798099400114;
        Thu, 24 Dec 2026 00:03:20 -0800 (PST)
Received: from homik.search.charter.net ([2603:8002:ad40:56f0:7bfa:d282:2c45:13c2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm19205679eec.0.2026.12.24.00.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:03:19 -0800 (PST)
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	morbo@google.com,
	kees@kernel.org,
	justinstitt@google.com,
	pkshih@realtek.com,
	alx@kernel.org,
	nikitash.mariiaw@gmail.com
Subject: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Thu, 24 Dec 2026 00:03:14 -0800
Message-ID: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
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

From: Bill Wendling <morbo@google.com>

brcmf_fw_alloc_request() constructs firmware file paths by chaining
strscpy() and multiple strlcat() calls for the module parameter path,
separator, base name, and extension.

In preparation for removing the deprecated strlcat() API[1], format the
complete firmware path in a single snprintf() call.

An empty mp_path contributes no prefix to the resulting firmware path,
while mp_path_len and end ensure that a separator is only inserted for a
non-empty path that does not already end with '/'. This preserves the
existing behavior without the need for a separate conditional.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Bill Wendling <morbo@google.com>
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v3:
- Explain the removed conditional in the commit message.
- Expand the generated-content disclosure and add testing performed.
- No code changes.

Changes in v2:
- Consolidate the two snprintf() calls into one, using mp_path_len
  to preserve the empty firmware path behavior (thanks to Kees
  and Arend).
- Drop the inherited CodeMender Cc and Assisted-by trailers.

v2: https://lore.kernel.org/all/20261212071910.311041-1-nikitash.mariiaw@gmail.com/
v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@gmail.com/

I am shepherding this patch from Bill Wendling's original strlcat()
removal series.

Original patch:
https://lore.kernel.org/all/20260915081910.4142719-12-morbo@google.com/

The initial implementation was developed using Google's CodeMender
agent as part of the strlcat() removal effort. The agent used tools for
source code exploration, modification, shell command execution, and
single-file compilation. The implementation was subsequently
reviewed and revised manually based on maintainer feedback.

Testing:
- Full x86_64 kernel builds with GCC 13.3.0 and Clang 18.1.3,
  with CONFIG_BRCMFMAC=y and CONFIG_BRCMFMAC=m, completed
  without warnings.
- A standalone comparison of the old and new filename construction
  logic covered varying path lengths, empty paths, trailing
  separators, basenames, and extensions. All resulting filenames
  matched.

No hardware testing was performed.

 .../broadcom/brcm80211/brcmfmac/firmware.c    | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
index a2ee7b43aa21..bf2330abe79d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
@@ -850,22 +850,9 @@ brcmf_fw_alloc_request(u32 chip, u32 chiprev,
 	fwreq->n_items = n_fwnames;
 
 	for (j = 0; j < n_fwnames; j++) {
-		fwreq->items[j].path = fwnames[j].path;
-		fwnames[j].path[0] = '\0';
-		/* check if firmware path is provided by module parameter */
-		if (brcmf_mp_global.firmware_path[0] != '\0') {
-			strscpy(fwnames[j].path, mp_path,
-				BRCMF_FW_NAME_LEN);
-
-			if (end != '/') {
-				strlcat(fwnames[j].path, "/",
-					BRCMF_FW_NAME_LEN);
-			}
-		}
-		strlcat(fwnames[j].path, mapping_table[i].fw_base,
-			BRCMF_FW_NAME_LEN);
-		strlcat(fwnames[j].path, fwnames[j].extension,
-			BRCMF_FW_NAME_LEN);
+		snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
+			 (mp_path_len && end != '/') ? "/" : "",
+			 mapping_table[i].fw_base, fwnames[j].extension);
 		fwreq->items[j].path = fwnames[j].path;
 	}
 

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.43.0

