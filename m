Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462422;
	b=h7KtW4p0v+Tvnsf1cyYbfiw83pkLQGI/nTkznmvfciZwYYnSwuohHvBfa+ojDiylRu3O
	 aXUgqemtz0B0NTIXfT7DN7cr9pNAJ7ICS+onzl4lizVVO9oaDNteXI47lMo0jw2I8gtk9
	 NkZct5lPoKX476ncg8X+7ldKXUX/0mOuB47u+MrvSh57vjpbSsRrWBT0phsa7M/WTScSV
	 4z6/pWw533vmNX5j/GAP1+ZCVJlaHPHoLdvMQ/sbOsS7utb4I9UdlT0nvFTDvJmaIkMik
	 IcOIv5GTPFvnPI6IdCphzlLiKr9BagIow29y4Hi6ZsQzh2puB9TR4XRhTg10JeEx6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
	b=2cGSbYWN4CYfvuq0WdziuMHhYu9AgV5aU4aYjZ4Rgg8TccSeEzsj1kUFQxXMG1Dj4a6n
	 Tg4eOe0WAmhfvHj7SDHlKfzXXD7WGVUdtEfxcl6GEdBBGRPxpXzSxNGinKFBmTpuCujaQ
	 kpzYJs6RBo39wWymqberdxSSkKU+u1/uYbwK2HZovAJ5eaWXiy0RS25KJ7Xk7Hes+Tivi
	 k2rWHdIX2I17kOhrsQl0EwZuZ/In1mlE/zWgjokBw8Ho+VfmYPYm39swy3++I/+eXD/Dz
	 py60TUKk1tImH9U+cH1tMF8sQ0UeZUesNkplJB97Ke6nNPW7gyCkouI7Pf9EfCnQHZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRV02JQP;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA44606A69B
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA44606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRV02JQP
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adbe81e8dso6454695eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 04:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462421; x=1799067221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
        b=FRV02JQPfTsgnFaDMsERyAE1RE2wnehVPNsCbsKYMFr+4ojQ6+VKUmpEpIbpmmccTz
         3Rq+QJRX9zQcv1W3iELOP5FM19TTCOwNwtAd3CUv7bQLYdApZOeu4h+S5MloMeAps/N/
         GssIGuseQEUXLHSw5yniA0Wm2a4P+OnSe6SA8SaklFYx+O+O/pXancO8E1fDtZRS2RW5
         PXqKxuIhehAXgfmP88cTz+tvZaUvNoPjwoHojV9lgJnOk8n8jwjoJUibK2gFSu0xw5Ft
         Ar1lpvQnw3IxI6pz4RVXKjD68w3CvFHV23mgFFtSfhOXtdl58Auq2S/Vx4VZjepmVib0
         M5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462421; x=1799067221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtQGDEZsSW4rIa+8jCJr9dZCnIO7m8LzyagpD4dOqQw=;
        b=YOVXLHuFMiotEkaTmdUB5EA0RSCYn18mALCVuSQDo1b25YD2U7GHwwbMR43l6gZvlh
         43UVtbgJfVYosk/4f5g4dC+wR6AsnVe2rXZKBOtpSczkhFrljBs1CYQfpgWJLkdToAeh
         X+05PUeeZ0T615EcTMk/yKUHHXEouNjSsv9+mr8YpqDNycpmQl23oD3zlE++mp7Gr2nG
         C/9nSVMk199kTcZwPVWjutRkwdfptHtTy4Z5iKEuhVrhWCX8h19AaS8ns6OyoDv68Wqt
         TihkFRsdU/EndCYear5Ciuzwk/6V16xeu/+4xcbLg1Fn1BgLcVvXmwqRAjRfgY+Er+LI
         SJBw==
X-Gm-Message-State: AB4q+uEjOhb9jcQgplwD1dnbPQcLeGhOSC24DM7wD7XsXpvamN/pFzyf
	dKKUZpU4ixLQPTWIycgcXyE/VN8eTkgCqybfhEs/McMFw3gYRbyzr9tN
X-Gm-Gg: AZFdTZeDG/Nj7FEQX9PoY5vra2pGUT3wVq7cFrRWHk1uX0bjczU5t1cgUlbOYFzxq4s
	4gSSD7BIKUalCERWHu25i4QF79XRCCQSgivfw9Z1x79/dxfTmHFSbIELJE/8p27qdH2fcIJpL0S
	Driw6JODjYT9w3M2wWZKNoznIjBDpbpMrss3vC4d2ygfcomeUDRu89j5a1Uo9hAo6ezDAmlC+Do
	WXQeUwGkTRuge+QLG11C9TAhLnRu5xVWv9buZmAfOb2siGYQlmGJdD4JR641+XSKTGg6k/b+AgJ
	m5Z2GM3YzZLj+H0UJo+OqTkhM0ekC3mG2hdxCuHxisdHR764Vw2zBng/hWLmgKULyOQCZ9ZHNuH
	aFHWbHIvyvo6z02jvC3CINS7BEzc5rtaRNKNcqETyMFrogzW0cLjAFqZbH7md1tlVhHvC+3Dlxt
	TF8/abAPxPEcWIrsTaQRwqJp8wmIusnZ+SUNrIt6fO8MWXjZFqiEd+r7L74DYjBAoz1t7jfxj8I
	1I1dPLmsBy1vkZ8239PYs2rE501wsFYBN1A2WS40AQtjbBpvakB9TF0FmiHtq9JfPbpbadz+8my
	nkmd/6eHytRlEUOtm5yBliOMx7/Ju8lapc9p9i85ySPjXnjJkj9XHvEfBjNGgwZrPERW
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr30606052eec.30.1798462420675;
        Mon, 28 Dec 2026 04:53:40 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm59474900eec.1.2026.12.28.04.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:53:40 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Hans de Goede <hansg@kernel.org>
Subject: [PATCH wireless-next 1/2] wifi: brcmfmac: Add DMI nvram filename quirk for Mobile Demand Flex10A
Date: Mon, 28 Dec 2026 08:53:32 -0400
Message-ID: <20261228125333.2845252-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Mobile Demand Flex10A is a rugged Cherry Trail (Atom x5-Z8350)
tablet with an Ampak AP6255 (BCM43455) SDIO Wi-Fi module. It has no
nvram in an EFI variable, and its DMI strings do not make a usable
board name, so brcmfmac finds no nvram file and the firmware load
fails with "HT Avail timeout".

The nvram file of the MINIX NEO Z83-4 mini PC, which uses the same
module and is already in linux-firmware, makes Wi-Fi work. The nvram
file used on the Flex10A is byte for byte identical to
brcmfmac43455-sdio.MINIX-NEO Z83-4.txt, so add a DMI quirk that points
the Flex10A at it.

The vendor was only seen in the DMI modalias, which drops spaces
("MobileDemand"), so match it on "Mobile", together with the exact
product and board names.

Closes: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/294
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---

Notes:
    Tested by the reporter on the Flex10A (Wi-Fi works) with a downstream
    7.2.15 based kernel that gives this board the same nvram content under
    a file name of its own. On linux-next itself the change was only compile
    checked.

 .../wireless/broadcom/brcm80211/brcmfmac/dmi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
index 1eb69bd33..0169dd6fc 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/dmi.c
@@ -46,6 +46,14 @@ static const struct brcmf_dmi_data meegopad_t08_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "meegopad-t08"
 };
 
+/* The Mobile Demand Flex10A uses the exact same nvram file as the
+ * MINIX NEO Z83-4 mini PC. Since the nvram for the MINIX NEO Z83-4 is
+ * already in linux-firmware we just point to that here.
+ */
+static const struct brcmf_dmi_data mobiledemand_flex10a_data = {
+	BRCM_CC_4345_CHIP_ID, 6, "MINIX-NEO Z83-4"
+};
+
 static const struct brcmf_dmi_data pov_tab_p1006w_data = {
 	BRCM_CC_43340_CHIP_ID, 2, "pov-tab-p1006w-data"
 };
@@ -162,6 +170,16 @@ static const struct dmi_system_id dmi_platform_data[] = {
 		},
 		.driver_data = (void *)&meegopad_t08_data,
 	},
+	{
+		/* Mobile Demand Flex10A rugged tablet */
+		.matches = {
+			/* Seen as "MobileDemand" in the modalias, which drops spaces */
+			DMI_MATCH(DMI_SYS_VENDOR, "Mobile"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Flex10A"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "02.PMA.EMH88111V03"),
+		},
+		.driver_data = (void *)&mobiledemand_flex10a_data,
+	},
 	{
 		/* Point of View TAB-P1006W-232 */
 		.matches = {
-- 
2.56.1

