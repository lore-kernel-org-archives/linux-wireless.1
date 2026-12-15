Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293259;
	b=k5bNLXos6X3HnoVWE6+OcVHgWRDGMdVLc95/zaV3Ts8Jtq7yS5aRD3ZKKCVYA/a48ovg
	 Z1lhg2gtF7WGG8wu3awpaV6T0FRcDTUJybzkOBJZP7kn3sabtDjJZNFECraamLsJp10UG
	 Xzz5mHm5xa87rHH5+P3u8QIHpN+lzjxMGN/eJQFJ+Y/JNBKIPOedu4J4QRamHIEUn+MeO
	 64jWmiibwT3VSSl5VuSHde9yYLyHniVb6EYDcZfjoX1Ytn2DSHT4CUTVchCffRTXuiru7
	 CWkk1908Hi7GDO2zlNH4EMlpxBbHsolAU1SF+XZS18FWJ8eel+wadzcVN8MOcdAQpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d82Fqw/5GZIhgsy7nQag9327TQJPBY55QoqEohvBD+g=;
	b=aZfvaS/0aCuS60dzfJtFtxFNFfuBXsQ3UlcMyr8yI19TJjKQAOmuMy+08Vfx/n51wQvR
	 73n2T88aOwqymk6jxgR7NCbuLS89o6cBRvEKqOSdq0ERVn8CgdDgZNTxZ4Ao5tLsbqYJc
	 NUn5dPj8riJBiFN9g5iOokQHdtyUhzhKtr/7nLyf+kIw66ikPbtxd7Luo8z///Op+VXLg
	 DwoZhjkhVXpNHSktbAiDFtODOUYRopy9HU2jh8s+3f6GzkYb+QcXyMiiwruANnWx+dtIx
	 LDQIR2MMGK8OjRp2mGr4huuPkixpDA3svqV+YlcLy5iRaxOaG9o/sCHIHUaj5+G63DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IC4EOTwx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CF5606A324
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 00:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CF5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IC4EOTwx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so113942f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 16:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797293257; x=1797898057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d82Fqw/5GZIhgsy7nQag9327TQJPBY55QoqEohvBD+g=;
        b=IC4EOTwxn6eKjNmNNWY/xyxheRVMi4pDSMhuWQlhTGseRg/mWMoBTUwaL2qkoAj5LQ
         QINpk75VZXq6BAuhrCD9Tv33T7IFhs9lFz1exGc5QxsHrtCay/5Ll32qMIynSn1nkrld
         qpxtMYmDDzO3baU08g/E9wL6QHVqiFEoeS9vYXY11GxIoZjYMt2W90ZB1I5oE8Zo+kji
         vTdT0Wicn5n7QXVspnkoE2vCmQREdpD9r3nKsHomzom15nC6FxU+jK7pRmhAtDl1Pn5+
         92VD/nal6VD3FQadn8Uh6bbPho0tKUQTY7a5fuKJJ+bdPGX6i/motnZ3Uj8WAqsnYGpa
         NsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293257; x=1797898057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d82Fqw/5GZIhgsy7nQag9327TQJPBY55QoqEohvBD+g=;
        b=lImGGMPwFcIhzSraClBbWdrEvaBNbLICfa3c5GXFMthmv7c2O9/R975d77gUji5kYL
         zKuHkJpSGn7/5wtw31AK7KqvvB+Lx9ostYNbiU5mtpKCD5bG/r76lfyVA+gdbKP39xWn
         RExMKpAXVkNWzf+xkGdlWrKE2szR/NjbHZIicXARZs1R1WJIvJncUtnhBvzbW7xBRhaC
         6rhbN8h7ntGGehgF6nWwtab8cVtu68NVswf82tZfLEDzcJ31Ww/AC30DkKhbG4jc8QaA
         PrgkwDpFuxxs4gM6BHwMHyJvZp6kXTKDTnjXIuUoJL+Bx/BUnf8nyPTLZ4mfRARkosRX
         gI5A==
X-Gm-Message-State: AB4q+uFAGDvXiQ0syAv0bEU0A/nYIkjwAZNE81zmlBAn4Jico8kXvHyY
	gZotiDWb8Cq1zOrX7fwE9/MjO/TSD9v3wmVZ5jfFVMmjmhKQ8up1mbs=
X-Gm-Gg: AZFdTZctkbkyfJYOi3mt13CxQjYfO61sfTxti1a8imPRmw3dsy3UYZPQBELravPzYIa
	3qJIrF+AJK//O0pNZwxfzMUAIN7hxcP57hmuqIzTmOlYSszN0ymuIcISHAbDWbCmMMFa3uGMA2u
	SKxOF3rQNgIYHNfRMNwP+ywJ9K3jTgQJcr5aQAhDrHSpfU1NP16xrpWPB1lQrwDr7Q5uw1F4pWb
	Ax6G7V7zkgIIXfXx9kki9k66OoAFUodXE7NxyPvt28B6mx4TAGcdvOWSN8o2JOwj4cAjhIHHs9M
	iCV1u2+XwfeRVZtbpWIm9+6I76dpDZIv3egwiJu4nK84obyBQbx4rl6n/0HKhoYtjV/F6LNf4oG
	b5KSYu+RLghBhNZhrmSZLrLJ0BhPn+AqKKPXyIgwT7zX26jB1eFIgY/d+y4tMUyrpV3Xr+2iz7T
	ZmrFT83puBDtPs8vAtFACbHNQm+0uFUVDo5XmZkyXfMlg5J014P/034IkY6QXivjO3JkwC4ZpSQ
	/4GkQB6b68d9FqC6+jidf1nMYTLwQNhXx285NjntqP6vhIXkOJZLOw0YTXNjzlhd7P+UWvv1b+K
	LrAL0wJ5csRSE1ZaGVb3cqfbeLmcn2dMEB4mWjvct6OUojH43MyqjV/Jv8mzaWAAvSDIFhRJPwA
	HFwWB7q8=
X-Received: by 2002:a05:6000:4a04:b0:492:cd78:7137 with SMTP id ffacd0b85a97d-4e90bf9e96cmr822475f8f.8.1797293257421;
        Mon, 14 Dec 2026 16:07:37 -0800 (PST)
Received: from localhost.localdomain ([178.249.211.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043acee9sm1236617f8f.40.2026.12.14.16.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:07:36 -0800 (PST)
From: Andrea Pesaresi <andreapesaresi82@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Zong-Zhe Yang <kevin_yang@realtek.com>,
	Andrea Pesaresi <andreapesaresi82@gmail.com>
Subject: [PATCH rtw-next] wifi: rtw89: chan: run RF calibration after a channel switch
Date: Tue, 15 Dec 2026 01:07:32 +0100
Message-ID: <20261215000732.2212542-1-andreapesaresi82@gmail.com>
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

A station runs the RF calibration of its channel when it associates.
When the AP moves the BSS with a channel switch announcement, mac80211
reassigns the channel context of the link and rtw89 only sets the new
channel, so the link keeps transmitting without a calibration for it.

With an RTL8852CU following an AP from channel 100 to 36 and back to
100, both at 80 MHz, uplink TCP dropped from 734 to 105 Mbit/s and the
AP received HE-MCS 1 instead of HE-MCS 9. It stayed so until the
station reassociated. Running the calibration on the same association
through the diag_rf debugfs entry brought it back to 634 Mbit/s and
HE-MCS 9. A second client on another chipset kept its rate through the
same channel switches.

Run the RF calibration of the link once its channel context is
reassigned, as on association.

With this change the same channel switches leave uplink at 649 Mbit/s
(638 before them) with HE-MCS 9, and the RF calibration history shows a
new entry for channel 36 and for channel 100.

Fixes: edba3f107844 ("wifi: rtw89: implement channel switch support")
Signed-off-by: Andrea Pesaresi <andreapesaresi82@gmail.com>
---

Notes:
    Tested in station mode with the same change on the out-of-tree
    morrownr/rtw89 driver and kernel 7.0, where
    rtw89_chanctx_ops_reassign_vif() is the same as in rtw-next. On
    rtw-next this patch is build tested only. A channel switch in AP mode
    goes through the same function, but I did not test it.

 drivers/net/wireless/realtek/rtw89/chan.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/chan.c b/drivers/net/wireless/realtek/rtw89/chan.c
index 6a4ea1c3f..9338f0598 100644
--- a/drivers/net/wireless/realtek/rtw89/chan.c
+++ b/drivers/net/wireless/realtek/rtw89/chan.c
@@ -3546,5 +3546,7 @@ int rtw89_chanctx_ops_reassign_vif(struct rtw89_dev *rtwdev,
 
 	_rtw89_chan_update_punctured(rtwdev, rtwvif_link, &new_ctx->def);
 
+	rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
+
 	return 0;
 }
-- 
2.43.0

