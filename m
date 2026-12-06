Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526311;
	b=WNkHjcD8wvWW4UsrBwnAu1UWf6dVaKRhhlrCdk8l2MyPKwsINJsUt13DyvvpnVUV0zZ6
	 DcBp2Cjysn4zd4fcvIIGYvtkWOeO0a5ayb68juHF7kSBJMgSlvHNKn8UDuOVfSRpmVC+n
	 /0dei8MvHOyJdcrDEcY/sUrstdp5low3HHEYnAqV2aHEvsUMisuyFREAOGKn5rxXYN3Lt
	 N6QsAsCrW1IGmlgmkGacPGx07LQOmw5z/UIkKmCvxC0fFK9Lop2SSsebZU8DuQpuyMT2P
	 CeYJWUFIGFG15ZC5Lxe0cfb+agdw78OH60t2BhwJg9Vos21hed6qJ2qR0ihu5n1OgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526311;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=f4ZJZ860XM+X77OwKGmuZ//095Wi4OPHU55w2usd2vM=;
	b=Uh6ekXCLLkD8x/HUs4iMdzrX6hK/or3cf4ZTDjJS69fwGbmFne8pxMJoWzl8/ENZGPBz
	 +4Nct7v9B/CcLpNOWjoHw3/IVhX8DW3eJIdA0n75ULvBeqIOaf21rydPpc+p/sF7jIxde
	 86g+gEyZ6l6sDtjoTiXXM6GvjFVWIO5c3nbjSueV7BXSjbB79T/OqdWzTVVU9S1D1SySr
	 4nloTRjp1oZpO5Iu8XyAolnDHAK19zcP0iyqyeXJmSxiXvDBGWr4vHyBYxYisidVR1kN9
	 FUSQvwe+bMifaDu8Da5O7cD/UX849E6C2LXIUUsSr2t53WHJ3v4MzXvmBZkZJ3nBmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jtg55mrD;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15A4606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 03:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jtg55mrD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B6356OH04053453, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796526306; bh=f4ZJZ860XM+X77OwKGmuZ//095Wi4OPHU55w2usd2vM=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=jtg55mrD3TdIVXbpaWbmuZCV1697nstZj1Ab/mDtFm7ej/gR7sY3scZMIREKqhoch
	 wbHjbZ5+B0IUcF+dfdxipHETvhhZyjeddee5YRYFkcTrVu4Fg5ZSXQ3vzVXeOyiF5o
	 khHD44MZKCcuzDv2dZ2iIT65Uq0BU/pdYTwYZSWOwN8Lcx71YDe9DUZQUvRXGOmVn9
	 R4AU3qQpC4wN5hv0dPZdS2uuzuucpoN9Mfop1UNdAC6/M4Ahos8glz16GqJB61wulV
	 icAtZECpR+v1ddPFFhl3G15NHi7f6Y9D4O5FtOip0JMKNSFZ9g3nuY6TRBIM/G1JAe
	 B2Rfnu7aUKO7w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B6356OH04053453
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:05:06 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:05:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:05:06 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:05:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next v3 1/4] wifi: rtw89: pci: reject oversized RX packets
In-Reply-To: <20261204074944.2942452-2-maoyixie.tju@gmail.com>
References: <20261204074944.2942452-1-maoyixie.tju@gmail.com> <20261204074944.2942452-2-maoyixie.tju@gmail.com>
Message-ID: <8bd34556-26ef-4b8b-a253-b400ee8fefe5@RTKEXHMBS06.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:05:06 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Maoyi Xie <maoyixie.tju@gmail.com> wrote:

> rtw89_skb_put_rx_data() and rtw89_pci_release_tx_skbs() take the data
> length of an RX buffer from the 14-bit write size that the chip reports.
> Nothing checks it against RTW89_PCI_RX_BUF_SIZE. A larger value makes
> them read up to about 5 KB past the buffer.
> 
> Check the write size in
> rtw89_pci_sync_skb_for_device_and_validate_rx_info(). A write size
> below the data offset makes copy_len wrap, and a single segment then
> copies desc_info->pkt_size bytes. Use that fallback only when it fits
> in the buffer.
> 
> Found with a CodeQL-based static analysis tool. Reproduced in a
> userspace harness under AddressSanitizer. Not tested on hardware.
> 
> Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

4 patch(es) applied to rtw-next branch of rtw.git, thanks.

889630e2196b wifi: rtw89: pci: reject oversized RX packets
697f31d8ed9e wifi: rtw89: pci: validate hardware index of BD ring
1797ba652033 wifi: rtw89: fw: check C2H event length
9d02643d769a wifi: rtw89: phy: check cur_idx of TAS power report

---
https://github.com/pkshih/rtw.git

