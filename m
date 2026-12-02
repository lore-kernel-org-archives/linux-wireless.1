Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=zBoy6h0sQkougdx7YqNkE1hfilNHoJgIcMgh2Bu+B1H558ypU5W6bgrMd0FLsaz4cgVB
	 zSmDyRHMoZx4kQh3ZYLlVj73r+OnXldx50mJZWFxfJle4clhNIju/nlPUwdmD/3Q69nck
	 N15zqP8JfOgWXVZIffGjnjHxWogEeRP2xx5ncZCPWi48+tw/a29TnwK4scP15cJu7aR0Z
	 hjemAn5gNz1u5f5aEYaTPzHpLTi7UUITj5207EM2+omOBseNtLBy8YgmP53lJOxoNpaH0
	 i+ixVpzKeVHEZzVTY4Gj5Jlt2hemrlsnh45ktjbuaFQG5zRb2cArGO2rz2uZrZohIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
	b=YvJxSR/U0Aj5c409KwmWibeFjLeewi8ogppF6Sl9qOEBt98zoIOwsvabNAC7b+KlDk6D
	 ZhFtMUOaxn3a0ohH2k9k7YGeXzAzB/P3XD3xjBgBl0rORkxWabHEwGe21iYeSRvs2ny7O
	 i60ky/4WAXpYpCFSHnqPI8Qm2Ptx/KbNYce6bm/K7qduoc1Czh19yE2LyjFffctC+KNge
	 t1HEE/vOugMQJjKvBaGX+2M0WMOXzb6FaknO8VF3INgOAJ+u8dLKSEp/3EY31CKuyWjw+
	 6SIBQLZeKKgZNC1LqKFPiRHGldLv7o1R8DHFCVql+xzeCDTShuAl+jpRxMG1u36UdVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681AA606A695
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 681AA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117820025e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=frQ6rybJMPHDoaay0CTL3Fcysi7l9J/chTddTAWpwHG6my/uc1p6Q0YVsyafGKMJl7
         mfVa6IJiH81bnD6f/06UmtatIBx+WhgK0BOR7rNk6L9XJFW8/AUlVRMc6WKj8PuhGXxF
         dtL0po+mWHj6m+XxNYK1x6zbN7iZJxm6+/9z0FzHzjzx+glHHorNQfed0sHDVoHBGb9n
         X/GHNW8LPqjEmFn+DvgJzS+BlDdmrasWVlmES+l2T94Dalsdcp4w54ZHtgCbb16wIJwt
         9MHRH3fJgkt75rHejWZ70NNlOdarTGDbOSdHPHvx4LdMj/a36zocZQWlcNqZxCftO5SN
         XLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=1ZogV8E1+8w2A8X4YQUJGvgQH6Usq/F+sOR/81aIot5s4iZR8cOPcEIkqc8RB65hoP
         G0ZHOLjhwjOfbKxReuiPYmES2QR1I875p3PkKMJ58j6V/G2RnTfAdMuxnDoEiFqj8kqT
         PY4DWoDvUriyPWYeosQVFjEOHa62G2xYzmHBiSRabOLvCua6/323YFegoCzDA7ajPxhJ
         HQUmcYwmC1a2JLYNiwGhXVqoobYXfypUmjkuDsD/aEkyuxcWGpwBslYvl5ebAkMnp37/
         5Wpojgkxf+hMtLWSr0lM6fwtd6ZDBsir/y8yTs41Zhjycy07xtOaRHNDr4flqpqu53Gv
         ASzg==
X-Gm-Message-State: APuU4Z+VmGjx7lSPhrxhA1OYnLp9V3MjPYuStKfd1cZ/SR+Mqf54tiPd
	CJMz+Mde8ffvQ+KLF/7Q62ywQ/s9aARej4XT1lfY9B4zepM3BU3VFHrL+oYe6G7ba3/5nyMnELM
	5uswc1Io=
X-Gm-Gg: AZFdTZeW8mJ52mS9LYXTR6veMwC+wI3yuykHlPj1O/RVniYP3ioA70j8P6uIQH7kbaV
	nlVFV6Q7C2RLrPRD0ZvD0BvU0JKq6kQdQWUTpDQ4znla6smia5wF1A7zrGgFrhRzA1gXrr6sY6+
	xVb7/nyTnPYKKfSidkxW+KtynonR0PpwVqY/EOvsqLRemtEP/1BMQRSXnQfGvxg18n+cOkh47fN
	bdYC5FfVen+cLIVw0nXqXlEpXuUbvXjw00Bzwvfss3ITK3o1V7tj9cR/XH1vW8CUesXO83TNSHg
	pjgmJXnNcm0DblEG88pPSnLNWkRD6wSkXoOPFa2/M298t/3aak8BBUaFwbKgCUmoOU6yp18DiLx
	ZlsliIYYVmPgS62iv9dk6NuiekPHYnAkQU1nzILcQrjsgWMjS+fTiVTXfQOvKs2z/c2ND4I4SUx
	GzIrsvLC++WbS4VBT40NDMYGvlm4rw5yTChcTSX85Kpxb+olkZbE21UrrSHHDKhiRdOfs1OBK6k
	aOfDKQwMYPOEY7UyroZS2X3UArHFhH2CwwcYmXZumjRqYzMjYfUVCrk3xEcFNL93R5MtUkwb+wD
	CCt1KPY591+AckzkTBZoiF5gSfjAarRAAX0wA/LF0RT38D56uxSDxXyqvegtlPhrJuASgvSAZru
	if78m+GDb/5kBppYcV5cWsJO02ZD/CQP6ZcssKDARoeb5zTffWW9grfqY2nf1MT6+aJ2R3KG1Zd
	6ZRHwfLWI3fN7/ZRSGiq0AMzhwSDJjTynB7Noip80SS7uc8gFRpUMqr03SJVd3Vx45DA==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr738466395e9.27.1796207673688;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm73265733f8f.56.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Wed,  2 Dec 2026 11:34:21 +0100
Message-ID: <20261202103431.3727508-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.1

