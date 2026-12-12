Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059957;
	b=0aOfNOyF2DKaTf8j/uRdN5zRYTr47891efYYBDn2ilASGeq01b/L7FM1qC4rfeSSaO+Q
	 CV0bes6RMgK7wy40h3qjnfAX/G0REEB6PfCtupxm0C8RfBARJWx8spqarIZe00tySoGJ5
	 AcNAWbpwRXV+l7i+ReCaB6gl65yRiGIx1MS25BEyM5lfo8xG2Zq0niwB5DQbqxcHsPz0Y
	 Vi1ndblII1a9JBXDa8P/KO0LVvLWyIdP0EXzp4F6uT/J2iPBO9fgI8hHMnxf26qQ5NXrD
	 8zYVNa4kjAAvaYnMcIMb/pgt8x/D7KBKbtE50Od7FiA+/dkYziF5u2Df5wDsxsazODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
	b=AkTgAIzzFrtai7vlCv34j+aKcCra7Incz0gP80Mi2icX2ZlMQRwZpr0B5XpelVyJeUF5
	 z5ZQQW9lHywL6pb1l9ht+nv3tVLzK0HS/ugxEyS9Vjbj74XkiEWAfOvT7Bl1lU6LVUaL+
	 aRrzXiDFWpibetJw4FlfomSVAvJfo7umJ9mDdm7sXw/SI6VkdWGJAyHxS3lRaH3Ep0KzK
	 JBJm8KcVpfxK5H6TbkKb7tdc2wSu59/KOMVqg+0PJCJU0qFrP7C8NOYmB5hdhETULcJGU
	 wzUcpQjGZS5Jylbfh2HlxPLTI0kwzMKajV4Y4IAwLj8BE9Hw3xa7JEO3x5/bcb+4ryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaQxtmrQ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C977606A325
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 07:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C977606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZaQxtmrQ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3272401c88.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 23:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797059955; x=1797664755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=ZaQxtmrQsiTR2VSHL0iIMbgz3jEmTchM3OTmS92dS14uE+hM0QcJwUPrgyFthOByeL
         4aIDsij59+vtYUV2F58ycSx1LvxZMV77xBdZUfiQ9SS/7ej7BjgG2eWgWfgLCsbApji/
         QVGBSnm/sKnltP1uZtySrriFmhokU8MylvJzfLvl4o1aeLPfmrqUwT0Lolc+MgKgDIGS
         nOSYufQQp5wb7AVbcmIKb0mWxFdF6smSKi1/gW3dwsjWq0WNuECb4JvFDTvgAPZdPWhS
         wifLbRK/poofVYXXB2hLt+iM2QBMzeAZwMiaFaBa+15Pbvep2Km8zCm4AXdK8YDcnzej
         uouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797059955; x=1797664755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3F/9ePDYxzekasCUbDV11bswOkO9xM30CYU0TIgeeQ=;
        b=LCk84OkBQ7H3usjZEv7PdKMywA2oMG8mDcvX6Z1X37gxjw7NMEX7B1WCrA3eDQDypc
         gaY1K5178KM/F8CyERzw66cEXmVrR+Q1mS5NuhDDYPJnt/SGkpnqEw31bx/edgp8g9Q8
         d44ktSWCUft+pqzCBAWMdNuRHYem6xQtvxaHFcnXM2NTJ1g9BjjS7Ecbw7wx13mN2WCS
         NDHF/a++VWb4yDq205j5qX/bI5Lk3/h81IhNdDyS3bLgAUVBswChYMlgqCSjDVeJiNAf
         Aa9/PXg2UGhnKQ6zXZ+NTpDJtL/pANbvGnhbWSoq7xq+7smWixl3PQGmZhJwsU7Ic1rK
         gznA==
X-Gm-Message-State: AB4q+uFraUEw4CQFfjeqkLE49n28lxcCwSt+ipT/Rk3m80ceodWTl5no
	SpmvI5AdGODeuooxNiLcq455PgVUMhTcWLPpcqmrCxRgIUsO2pbbwvCG
X-Gm-Gg: AZFdTZf/rldimFst0AOtdi8YEycchGBb9auDt1UrmrVTzkkWyLt4nL+mrpblFocB0pE
	Xe/8YU98q7Aw92urqftlUBTgRkc0hC/129IozQ11O7kL/LRvrzCYRI78MbO3DdqH8JeDsV9V1bS
	lHolHpx341C4tpPWGE/Xv0tJt8I4sFQyNVDTH1UhLSggbOctWFtkAKDLaZRIvsgPkcGfs3+Of2u
	2EuAhfWQZFVIivEdvG02oaEtu2PMuPgd1qq02fn23YAyKRekfq1KGtVenGxYgJAsTi0ecHolPGK
	9WwfCEdrWt1TxYhy1tFga4LlnnNvKyzDWSFQi2u2zi+eRozVsjQQVYzuUVqOrJ50l/WEOAQW97j
	FZwP8mlF1LS/+DV6qWa48whqcYTtjSMS2aUhlPn/K930+fApdvRmnrqc63X4CWm56FuNGB94XsW
	u2qd0rUrkYxdNYHIC3M7AEOOQ7M6rtKCv/NGHqBsLqkZ8dbYKyglcO+I/K6peGe0GlRLbKYiRan
	jwBETrg66i/CpRrJMO+o4TLwXk7hSLQ5EOZJZGEcvdLUiePVwEapZvI1Kr35d9ICY2Jpm+fGoVg
	sx8/yHocZsg5erwQkfJiRWxo6lEnBtfsHZ9SULXJcT8cFkK8ZheFcNDbSEA=
X-Received: by 2002:a05:7301:168c:b0:378:1191:43ca with SMTP id 5a478bee46e88-389fc9450f5mr153841eec.18.1797059955169;
        Fri, 11 Dec 2026 23:19:15 -0800 (PST)
Received: from homik.search.charter.net ([2603:8002:ad40:56f0:59e7:b804:1a96:efcc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm4586158eec.3.2026.12.11.23.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:19:14 -0800 (PST)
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
	Mariia Nikitash <nikitash.mariiaw@gmail.com>
Subject: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 11 Dec 2026 23:19:10 -0800
Message-ID: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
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

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Bill Wendling <morbo@google.com>
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v2:
- Consolidate the two snprintf() calls into one, using mp_path_len
  to preserve the empty firmware path behavior (thanks to Kees
  and Arend).
- Drop the inherited CodeMender Cc and Assisted-by trailers.

v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@gmail.com/

I am shepherding this patch from Bill Wendling's original strlcat()
removal series:
https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/

The initial implementation was developed with the assistance of
Google's CodeMender agent.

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

