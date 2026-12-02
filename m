Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180230;
	b=y6VjTvG/aDkzwagXkCuwCe7pG50rbNKHA7IBwvWaGVvf73LVbZLZKqc/5f4cjTvvUwKv
	 J01xrYf5H7ZLwZGWw4gVnlV/xB+ldlRMDkPd3WmF9ovn/tV04bSyuhJ0S8tkEUnqkWxsU
	 lw3C4vVSO46TiSuEfoBiowKVzXAIW3vgQUsEic5Ea5XElXXYGUvlDC8lkuN5YrrcbXI7z
	 NjLTX0wF3yx4KBIkjNo6Vj/3YbbFKdy4GjtiN2P17NkJXo2Rk0wGskOGkHbgJQ6neS7Fl
	 dLAAjhVzC/zmaQtWeLK3E8aObRl5v8z5DINM2HscwNdWfTZH2FxhS7JIpdA9EuqhAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180230;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZiKzhq8s/uplFL79CM1qjcJaZWEuY0sGL8oN9wU+OFs=;
	b=ysXea8NllDX7bjsQlQSH15Zrd/pgIeiuYv79u4rHDMbaqY1KNGAJlPY17P59BF97s7xF
	 YQ2qVlH8tZ/NHhreG61agN1MFFBckIBRhotm/hdHSnOrOWwLMBXR9Z6eXHxdOovz1d8+r
	 l640aUDj2b5dB4pz5M/QmZNcArmyXxo+lvivy3wxWZDpdddRzFzr6oYCjpy80CynRuQA6
	 oeUKKsjSkBt9QiKUkIKQoLciNxF0JR0vDOoD04HJeSc3ZdE4+DsGllnnnE1nDiuEKhs3u
	 epZgM0jJxvQPAHX3zlw7H3Dr/cVLor39S6SeQhTk0yYXeMfk7Asp4qTB4WXniKarvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=loN8Zobw;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023B6606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=loN8Zobw
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22v5My9643737, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796180225; bh=ZiKzhq8s/uplFL79CM1qjcJaZWEuY0sGL8oN9wU+OFs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=loN8ZobwB/JWIELyn15Q3Oxw46dWzSD5o7B1AL7L0MgccnPUguthOv7Jcpr/nQsDD
	 /BXpmEp62wYjJkwIPP9929IWt3MeRMLqtYRKGS6FZyGLBmXsIJpKRf/LlVCNiXfTr4
	 9S7ZKfeQ1Kg7UY3bIeFroY06iHV3XGrh5zhlY2ppVebvGMPv9CfDKXWmCWws+mS/1Z
	 3TNFgn8jp4L4z8PKtZtPZV+qVezK1/SspNNKhTIqekCAgWDWiEusYayqN9l73hMUrp
	 rdj4FVQJ12StawUHVVNxKtpQ98Z5J1DlbI3Kn7GbNXcw/frkfVoqttKbX4ApC6N+06
	 lA5tJZURi4wsA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22v5My9643737
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:57:05 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:57:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:57:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:57:05 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Topic: [PATCH rtw-next 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Index: AQHdgXKbY8F4uV7wzEmeVgkq3uZX8bdJDk5g
Date: Wed, 2 Dec 2026 02:57:05 +0000
Message-ID: <ceaf79575cf3456d8ddc0d4ab0ca70ef@realtek.com>
References: <20261201090138.3652600-1-maoyixie.tju@gmail.com>
 <20261201090138.3652600-2-maoyixie.tju@gmail.com>
In-Reply-To: <20261201090138.3652600-2-maoyixie.tju@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Maoyi Xie <maoyixie.tju@gmail.com> wrote:
> rtw89_skb_put_rx_data() and rtw89_pci_release_tx_skbs() take the data
> length of an RX buffer from 14-bit fields that the chip writes. Nothing
> checks it against RTW89_PCI_RX_BUF_SIZE. A larger length makes them
> read up to about 5 KB past the buffer.

Can we validate rx_info->len > RTW89_PCI_RX_BUF_SIZE earlier
at rtw89_pci_sync_skb_for_device_and_validate_rx_info()?


