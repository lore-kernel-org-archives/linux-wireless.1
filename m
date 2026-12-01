Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115706;
	b=WOXCCz+9H/4Kn6AGcCCJvVo+gn6m5EdvTFMSgaeEmlfbtOnUG6yAE3I2yI4L5KZBWIGl
	 U8cDa/m8dYP2DnDLZEcNlwVuNfrdsOM5ZdQkhSZHxQPK43hUlTIx73KoNLYvPNm6MM28d
	 Y/PFB6YgEfO9/KIDWK7QDMt+Uesh5iwoclUNRfR1G/Racia99xMdOwsGWRbm1yTkS8R0V
	 jWDhMGp8iv7yOfFCOZTlkv7fK8cn4RoX1Eno2N6/OhyUDacejDJ/zZsE2jZvCF6nBQANZ
	 am/1gN+4vLzzNaS1FJpUp2XvZu3LJZb19BX46g/m1JTpGrVfsEi2Q0uMTNew/GdSZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0LErl+wlP6/SVbRJ+5VfJxueIagaFdZXkkSpvvnQ4jA=;
	b=ubrj9O7xzhBysRGSl1zVuMu81L8rYSR4SJiiuSpkVC3IaEkzePmoLWFfO5nsoAmKMMPR
	 bUt4a1tMNrumI90+dZWkiQsf75AeSpt9GpxehXnQNQzwAX6yt9EbUoFU/3pmOvsPDSdQa
	 o37lqeH1NgfVGH9v1Jijy/Bd/LCaPD7pbExfVpxf/wlSLslPGJfrwdrjsAxjhnwx6tIUR
	 0QJjiyU9KNpWZH1qj5xDwAE7/PsxfOXFQBrGeNYlDEDYsWy04l/9cHxzE1xaakoi+8PW4
	 Ck6Hd6edQMeUAQRb68aAst+B8PbzW42q/AIlD7UwVlQHrn8JjhJA2WDCM8Zkr91jGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl22xQ7e;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F3E606A32E
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl22xQ7e
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so354587c88.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115705; x=1796720505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LErl+wlP6/SVbRJ+5VfJxueIagaFdZXkkSpvvnQ4jA=;
        b=vl22xQ7eXBBbrZq1XH8Ntw6P/2R/rwsu17OyJjRayPi3XAP1j7JozZhf7sgUmb/XZp
         A4qoN3n5PSstbOx8liBLz2GfTcP1xk0r22ifKs4QQvm2fLK/EC8vWtTDlnN+rpt+fPTN
         HSo0Q1OKczvdUcASqEZgEemhxQlBeoIJFoQ72sCB9gD75xTu5WCKkGK8/BnO3XfQ7gEW
         xg29RNXQgdsSte4lA9VQ8XB9678AchuPAjo2DN65X3bunk7E7s3ocUmL8SuLT5CjR0DO
         c9ktiz06hcUhWm3GdWcbW1GjdeRmuCtjk1TyvpHp9fHSq9MDnZBZ7BxmRwaognbZEXjd
         SHLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115705; x=1796720505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LErl+wlP6/SVbRJ+5VfJxueIagaFdZXkkSpvvnQ4jA=;
        b=ICfgB14HA6YLxOMEAS5h5Jk45v3ez+1jqt7m8j666oH2tIMipDn2m3EMBmzt2k6c/O
         7/7TclWMZM6Olzb2OfjCzGIXhPhDFSWCHXvS/2SDnin/f7ATe820ARPSWlPUQN/zHxAA
         Z+2WLLLCdM5d7QIYy1ZjXHLDXmZfK0Nb+em9KcAXi7ea4QeiYmNhnPypATeDQq8cNYU6
         QzT9L64S1JkuQ+Nmd5RzT3LmgMziRK6ygZqmfq5S29+M0NMs3Smd/o1qyZNWcp0e1YGF
         kSnpPgUu175fAuqOKuF4noZLm72OC2KFhUi1mAcIwT4EixR2EsQoCXVxo0SzA6QVdteD
         Yjiw==
X-Gm-Message-State: APuU4Z9cwzRIPBYBYaY6S8MrfX6PpTbPV5FoCuHbHN8k3cU96C1XDME1
	I4kNuOUlqxxpLhBbOY7eMQXe1gxbapRsaA+we2ImLPuXM4gDCoMKa7d5
X-Gm-Gg: AZFdTZeubW3XP+/2O7nuiyenn8wNslyUbQKdWnwQ6YxqKx+Hbyz1P5dga4KTLr8/STE
	3fQZnS/DwesjaK+1RSIMKZJ0PGQjzkr87kLbEhq/OsnIgStLKKmwOWfaiDDaqe3hBoWUvJASYhK
	XAPrzPt07PrPEyoZffXuR+D76/Ch2om6DgXb0SFnQQrE1ZmU8jVGr4BkMbky37+x5oE/jkcrxEw
	bYh/boSzb3qGrjXCClTHWpj8sIfNR5NrRpHgpYsufN4AfFbNKG3peTtE5QhC5BIPVS3CA4WEhui
	0UATt73/BJp01U+x5KTIYbCPGM0BuLtTh05B2pibUPW4uZbm3AjsdaB4wkIkI8W7qNKNaS6drz/
	34YkGvYYX/lR9geDjeFNH8Jo+PSGCt0O04rR4Jk8aqXdilhBliivFSei/sR0vvXulgSyuJiV26b
	petqTEGefvZBZZGD22ziP+ep2nodaxhgWa8ZcOypbsYcPwHenR8MSsbZBkWE/kUZo5ZbHTdOymm
	AuC9SZGStwNkGvfaynJIpyI3pea6ibvs0Ve+vH5Le/4iXH7I8YDP82FQC4FP2acqNCqBr3NBEsi
	QojCJQdEsJFQzVTQ4Z1Z8pA3cZ/l9YQDEuCGVxYV43MCc8zXKSfjew==
X-Received: by 2002:a05:7300:f498:b0:386:a716:916b with SMTP id 5a478bee46e88-386a7169544mr30741730eec.31.1796115704703;
        Tue, 01 Dec 2026 01:01:44 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm73973147eec.9.2026.12.01.01.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:01:44 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 1/4] wifi: rtw89: pci: reject oversized RX packets
Date: Tue,  1 Dec 2026 17:01:35 +0800
Message-Id: <20261201090138.3652600-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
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

rtw89_skb_put_rx_data() and rtw89_pci_release_tx_skbs() take the data
length of an RX buffer from 14-bit fields that the chip writes. Nothing
checks it against RTW89_PCI_RX_BUF_SIZE. A larger length makes them
read up to about 5 KB past the buffer.

Drop such a packet.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/realtek/rtw89/pci.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index 76523d057825..daa3a978bd31 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -298,6 +298,12 @@ rtw89_skb_put_rx_data(struct rtw89_dev *rtwdev, bool fs, bool ls,
 		}
 	}
 
+	if (unlikely(offset + copy_len > RTW89_PCI_RX_BUF_SIZE)) {
+		rtw89_debug(rtwdev, RTW89_DBG_TXRX,
+			    "oversized RX packet: %u\n", offset + copy_len);
+		return false;
+	}
+
 	skb_put_data(new, skb->data + offset, copy_len);
 
 	return true;
@@ -674,6 +680,12 @@ static u32 rtw89_pci_release_tx_skbs(struct rtw89_dev *rtwdev,
 		return cnt;
 	}
 
+	if (unlikely(rx_info->len > RTW89_PCI_RX_BUF_SIZE)) {
+		rtw89_debug(rtwdev, RTW89_DBG_TXRX,
+			    "oversized RP frame: %u\n", rx_info->len);
+		goto err_sync_device;
+	}
+
 	rtw89_chip_query_rxdesc(rtwdev, &desc_info, skb->data, rxinfo_size);
 
 	/* first segment has RX desc */
-- 
2.34.1

