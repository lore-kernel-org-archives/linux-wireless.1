Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247425;
	b=v435QAanFEO6FRDTfiLe/WbZK/aox1lzCYoSejzGs1Bg5G71wGCIP7VIszcu+eWZw6pz
	 n3yKHMhuVzWVbjP94ZEO2mMxMf83QwCBPN6w0RZgS3V1UKFkJ/JOKFGN2y8PCjJOKCcD+
	 b+kM1ug0Fd8KiXPQjpL3mtei19G413Ho04cMnL6dQmBhbDMgyQK+NfgjM+DvoQYyULy4M
	 9dXD2RTIbNmxjcd99tzf2p9T3m6RiLIjh7OAwjB9+veSHTGH4j+8IYxnSSXQWJSL6d/zF
	 91ptVkUuSreQFQyQBY/ZWV44co+nmPneKuxnY+GnSxM1sgxKOhSwyhrUg9Lz2oYVLvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=;
	b=nUyW5gDhtYHM/5/Iwde/nOaCcSzF1Lt4hLD+ld2D/YVs7NQ0pIaHubNUwJDI22aMwzCC
	 uW5U2PZ/V6GnF47ucb25tJFsarl5XKUfFxI+7lYKPOmRmsNkZhyx7Yv+q2R0HNv7TdAnq
	 KPwvokCy5HiEiOaB8auJNrFDJC5ZAAa0q3h8Gg+IeWM2s2cgDJNrpl/bFv2b72oE10xox
	 HZw8s98vO/3wqFVLzr+v/260eN5e2WgAecx5cdvzaZLMfv/3LQgHWc0tN7wFgtwWwC4Zh
	 0oVu6Elv8SZaa5CHqJrGP59Fy8Ikz5hbJ6aitvGhTKzHA5GGScR35tK4RrbmOg/TCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazEZtVg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A124606A691
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A124606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazEZtVg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so6546285e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 03:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247422; x=1797852222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=;
        b=fazEZtVggWq1A84DkHUgT2uWmBYVSG58bf+n3gBAe6Dl5ccd8IjcVpSjHit8ljze3C
         UbEz1ddMnAuSDwuOg0LmoUyoPsQ5IfOH6vWKWzTg3XBD5r23CKkKngC1HtJo3Ae4XX5Y
         gCZiX8d3U/QLrCFK3l8rozZbWNJjF8DRGOuXx/wI3gYdHzIcKQ7djEGo8SLpdGfdhAfe
         HQU1deRLY8o/XBzcrzo1f+covfZRR2vkI+pjiLyYgYHW/QxLn57d1buYFbm0F96ZzjW7
         L81oSjHDk/LD3c/eOhCZ1kRn9TAgIHcC5TNClU0XKHYM88TRfw1kPgAQNEUUfHblN99C
         D3sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247422; x=1797852222;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=;
        b=PhN5byqJkvSZzkKlnowZEMJ+lZUoJ7kbONHl+IlAgWo/b1izEmEeg92FAbMygmwp0C
         GjxmPNA72uwNlTSzTizixD7dVGTzG6F2OcqaiRWFJXwWZX2pYLmO5aYjcK67tiWSWotD
         CrrvQAYdSzfuDxlN4f788nOtdrSqOhRvouykICm+S20Eld+dCBSdzMEUMecLjC3deJJj
         A1NdxU4ZAWVtA4xE6RoisqqkvXRrq/FmXo55G2HIvxTIbQAIZGFiEZ8m49KNwyi3OFGw
         86M+odqPne3uK1mvWLgI9eFvqzFnSEZbXIgWWf7WYrY8pGVjwbwSvpPTPwX7UltLQ0xG
         1ohg==
X-Gm-Message-State: APuU4Z8O33Aqk4drnA5Yl/a8TaLDn9KL3/+wqDy20gPR5qjA2cDYcaC+
	32DCqbXCmEg67RMJC2SJMsPtNqJurczbYxey+SN/ycFV+ZEYEAN30o8cGH/YEg==
X-Gm-Gg: AZFdTZdbUvPRz0MkFCxw8znDLc4pTsL3ttOMU5WsoTZ2QOIhhc8hjOxOFr5xcMiSdzP
	QyR0r4ribme8sAier6SoFcOp8wXyH6/+RQ7//bmhKeKFU7QX9Dxn50pDPobjHTOw3PiI9WAZvHC
	nL714CLOQYS7Ld8MWcGPqu6+Usxf8S8p3DmtvdQP1vpb7McGi0ZuNUp+EutMnjLgci6BobYYa6g
	4IJMeDcy7+JFejtSOQhcrqNR7hXf8QxuxGOCRmvHN4WfHPhT4sfcFUNYLGI0xL4GhDRQZ6cmspT
	b70zrtwYuYAF73V0W10oH1jMt3qeerZVqJwNgX/pCIX335Nq0IAvUDjFM1YUu0EDNz6KbXhvvmQ
	41NTu7Pm9Bo0pFfUc34O7jWVR7xdRTAjv6a60esYVlzlJ1MpwpSvTCT/CcOOhvaBRM5R5LMdwRu
	nE1AmHVPE9AYHHxca5D5HZeAMiZoZyKqiIz4xZGP9KaXzw/AaEAO2QMUAwUbuS7Pw0ruAMPsFaO
	zUM0GaFqP4qKQYsPC1j3TM+SdrS9A12O9jNYziDG9nVHCzwbTi1Eh54agk8m2A339NawyBknFfa
	kpYjhEzIDXDkiAa2B6XlJfDpHA==
X-Received: by 2002:a05:600c:3b2a:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd84dc6bd7mr30729445e9.27.1797247421340;
        Mon, 14 Dec 2026 03:23:41 -0800 (PST)
Received: from home-lpt-1 ([89.169.10.167])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm271004055e9.1.2026.12.14.03.23.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 03:23:40 -0800 (PST)
From: Valeriy Kosikhin <vkosikhin@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: wireless-regdb@lists.infradead.org,
	Valeriy Kosikhin <vkosikhin@gmail.com>
Subject: [PATCH] wireless-regdb: Update sources for Russia (RU)
Date: Mon, 14 Dec 2026 14:23:20 +0300
Message-ID: <20261214112321.81871-1-vkosikhin@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source currently cited for Russia is not enough to establish the
regulatory rules. Two additional documents must be taken into account.
Also, the URL is not a primary source from a government-maintained
website.

Provide up-to-date primary sources as original documents along with
their subsequent amendments. See the linked lore thread for source
analysis and discussion. Amendments irrelevant to 802.11 are omitted
from the list.

The actual rules are already up to date with Russian law. So, this is a
comment-only change.

Link: https://lore.kernel.org/wireless-regdb/260417060000.ru-analysis@gmail.com/
Signed-off-by: Valeriy Kosikhin <vkosikhin@gmail.com>
---
 db.txt | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/db.txt b/db.txt
index 1116f4b..90037d1 100644
--- a/db.txt
+++ b/db.txt
@@ -1850,13 +1850,37 @@ country RS: DFS-ETSI
 	# 60 GHz band channels 1-4, ref: Etsi En 302 567
 	(57000 - 66000 @ 2160), (40)
 
-# Source: https://docs.cntd.ru/document/1300597464?section=text
+# Source:
+# SCRF decision 07-20-03-001 of 07.05.2007, "On the allocation of radio
+# frequency bands for short-range devices", annex 2 as set out in the annex to
+# SCRF decision 21-58-05 of 16.06.2021 (2.4, 5 and 57-66 GHz) and amended by
+# SCRF decisions 22-65-05 of 23.12.2022 (6 GHz) and 23-68-03 of 27.09.2023 (LBT)
+# https://digital.gov.ru/uploaded/files/prilozhenie-k-resheniyu-gkrch-ot-16-iyunya-2021-g--21-58-05.pdf
+# https://adm.digital.gov.ru/app/uploads/files/protokol-22-65-gkrch-23-12-22-dlya-sajta.pdf
+# https://digital.gov.ru/documents/protokol-gkrch-ot-27-09-2023-%E2%84%96-23-68-data-publikaczii-27-09-2023-2
+#
+# Ministry of communications and mass media order 124 of 14.09.2010
+# "On the approval of the rules for the use of radio access equipment. Part I"
+# (up to 802.11n) as amended by MinComm order 129 of 22.04.2015
+# (802.11ac, 802.11ad) and MinDigital order 321 of 06.07.2020 (802.11ax)
+# https://digital.gov.ru/uploaded/files/pr124-10_1.pdf
+# http://publication.pravo.gov.ru/document/0001201505180039
+# http://publication.pravo.gov.ru/document/0001202008070002
+#
+# Government decree 1800 of 20.10.2021 "On the procedure for the registration of
+# radio-electronic equipment and high-frequency devices", annex clause 14
+# as amended by government decree 897 of 01.07.2024
+# (transmitters up to 200 mW in the 5/6 GHz range are exempt from registration)
+# http://publication.pravo.gov.ru/document/0001202110220034
+# http://publication.pravo.gov.ru/document/0001202407010020
 country RU:
 	(2400 - 2483.5 @ 40), (100mW)
+	# Band allocation and registration exemptions both permit 200 mW, but
+	# MinComm order 124 limits 802.11n to 100 mW here, so that applies
 	(5150 - 5350 @ 160), (100 mW), NO-OUTDOOR
 	(5650 - 5850 @ 160), (200 mW), NO-OUTDOOR
 	(5925 - 6425 @ 320), (200 mW), NO-OUTDOOR
-	# 60 GHz band channels 1-4, ref: Changes to NLA 124_Order №129_22042015.pdf
+	# 60 GHz band channels 1-4
 	(57000 - 66000 @ 2160), (40), NO-OUTDOOR
 
 country RW: DFS-FCC
-- 
2.54.0 (Apple Git-157)

