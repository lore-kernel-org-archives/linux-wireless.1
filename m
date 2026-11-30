Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018732;
	b=wScry4/GiNLPJzfdocQhfeMaoOtsDdo8Tr55whjkfFPx95F4h1vVmIflOHNr/Pi8E80W
	 Hi2ze9mN/ExuRO3k5f0pItX2g3cwxSSPHhY/BRuIb8f2NyfMzSRQDlPpqIVnnTeH4wtNk
	 YhCgB/Btqn3FCpJmPl2viAd6pZn2C24ZlhVAyH1FblzkU3lvnw2Hk6XiSNtZ24JnlP+hI
	 Uy5fFt+E94erdXmJYqVKYdAWoY9xgb8Vq6xZhLhAECOOENldH+4+3usIbSZI5iCPBXpLr
	 uTVCdC+WlhgYBuwKomQhi26Mb5dFlQ3Pqj3iSqnnrPJb9sShPoO/PiJIuWmwN3djG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018732;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YHrfx4/0/FhpnuBkaS4o5qHGTYbFxcM0wT3+V6UZhPw=;
	b=xwitcucIdbx+41mRYwXHMsoAyCkCBD6ZMOHIGEQqeOQ69FU9sWmD8E9gpiRZLDNvum/G
	 607qfAVw1JcOm7ZSVtgSLXWHfPHjLef5wYa+x+/acJ5C37yut6NM/+MUiEzdlAM3kEASr
	 5iE0U+c+KCWPbtlw8KCEMdzBg61tk2AfZK3CXQh4+2kZKYykxcryxyDvXileJum3UBVP4
	 nj6hPl8sFjrCC7lRVPOxCWlXQ4+QtyE0PwXMJ+MlMhgsPfIBKI3mn3Q0PtWwgFZHs7vh2
	 R8YsyXPrrpJKDf1XF8fjCpPfYVTiVbfVSb3LHUxz2l3HSY/TVtgQsPAXA63HgBKZjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OXslIuig;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313EE606A333
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 06:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OXslIuig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YH
	rfx4/0/FhpnuBkaS4o5qHGTYbFxcM0wT3+V6UZhPw=; b=OXslIuigdAU9i0Javy
	rMoroxfSyqDBNIU0GqwIphhPjOmDVFzR6Yd7EZCSsYonGmuRSA1fhuzl/ZR8eIad
	6F4Zd6XF5360FtYaDxM45EJ9IX2qbAl+Q86J0cNgXj+1VkLuJicCLIuac/R+hnar
	ZHIX0a++v79oabtpC/puLAFv4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXTaEMEg1rQeb1Kw--.21436S2;
	Mon, 30 Nov 2026 14:05:02 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: pkshih@realtek.com,
	linville@tuxdriver.com,
	jussi.kivilinna@iki.fi
Cc: linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] rtlwifi: usb: Fix a memory leak on URB submission failure
Date: Mon, 30 Nov 2026 14:04:37 +0800
Message-Id: <20261130060437.2257472-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDXTaEMEg1rQeb1Kw--.21436S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr1DJr4fCF4fWw15CFWkXrb_yoWkArX_Cr
	Wv9r1fZa45JF429rWUKayUJrW2k397ur1xWa9IqayfGrWjqFWqvr4kZF97Xr1DGFsYvF9x
	Gw1kW3W8tw10qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUGNt3UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Q6lRWsNEg4CQwAA34

_rtl_prep_rx_urb() allocates a buffer. If usb_submit_urb()
fails, this buffer is not anchored in rx_cleanup_urbs,
thus no cleaup callback invoked, casuing a memory leak.

Free the coherent buffer before freeing the URB on this
error path.

Found it by a self-developed static analysis tool and
compile-test passed.

Fixes: 872de8ff0492 ("rtlwifi: usb: use usb_alloc_coherent for RX buffers")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wireless/realtek/rtlwifi/usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/usb.c b/drivers/net/wireless/realtek/rtlwifi/usb.c
index d013e5986948..2119cb3086ed 100644
--- a/drivers/net/wireless/realtek/rtlwifi/usb.c
+++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
@@ -666,6 +666,8 @@ static int _rtl_usb_receive(struct ieee80211_hw *hw)
 		err = usb_submit_urb(urb, GFP_KERNEL);
 		if (err) {
 			usb_unanchor_urb(urb);
+			usb_free_coherent(urb->dev, urb->transfer_buffer_length,
+					  urb->transfer_buffer, urb->transfer_dma);
 			usb_free_urb(urb);
 			goto err_out;
 		}
-- 
2.25.1

