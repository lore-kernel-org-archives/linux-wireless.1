Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883119;
	b=Ptgw4aLmCH8TTkzEOy9l3F/atRrjs29sSHkljBb0tasxwgTQV+TX6xv1kzkRIQKIw/3n
	 kLPS1kpoOiboOePBJkFDndiy+caNS7rjYAbMOWeLDhlP112xfLZzSgcFL10OJNlLqmwxd
	 xgUGIfulJmWy0K1k1bYyZNWdbFa+uGPHY2eZHS1XXW2pYDF/3nmSl3B8vY0p5H3oa/j1B
	 ErIiII6HXIA6/HDKgw8S14u1RsbuCXG3GvKPNMqIvR+HnEfTwBbcZBd23bukHcLqYJecb
	 kgDSf+ttmwvi4O550sOJBlaLJMc079PlFd5V2WRptk6W3RY9KG/rh5ez1K8b4EXUmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883119;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=PZw7d1pcbKKmx6P/2TLtmbfPXHdRqRuvU1DaNhvdhb4=;
	b=gO3BOQULDjrOzjDOqtA1fb7FUatwj8bRFGQpoR+0M0i3zOcvHIkbNLWAStTEM/TCKHM0
	 ddk8goaQdQKa/RrU1AOUXU/JmeC22nYLaPZF31858SubPr1K5Z8O6pTxS+xaRjTJz35S2
	 opKAzUIzOmH6lOlz8vuHb/0tfO131R18ZrrEXDNAhy9zR5R+HQObwf7UrwhMymJoui8Tl
	 igQsr4vPyUZTGASQfYZHYg7mTRTSm5Kpk61li6UhfGhiCcHLsxlD6E5Z6kzclexqJMjqa
	 ugoOUGwdA2zzyVdGAoooE3OU8+I0FNsGsfJ3JimtGem95X5O3NVaHEDHhMXJsE9WRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Erwpjtmi;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D142606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 06:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D142606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Erwpjtmi
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA6BsPD23416997, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796883114; bh=PZw7d1pcbKKmx6P/2TLtmbfPXHdRqRuvU1DaNhvdhb4=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=Erwpjtmieqa8e0JoJEkBTGf/NPLfQu13fwKoYYbOUxTCBanc9ou0kxPIeyBmYsecs
	 oPk2PF+JF2deW8j//NOqKgq1iL8fa84jnrctoNUXeFP+dtFYnclHY0/DqXIWGU5E0r
	 8Oua0YfQ9TpZy9rOgRC6ZmViH6rAnXhCUEkxUhsVHhZeQnSWhScDE2Jm4ocgoy3Oh+
	 V1UmKQZeyU3Bytl16kj3gTkXOSDIayvpPZ9nfnbiMlToXxvl7Ichot6CGVxzD9/ADC
	 SqTpgg8oOF5i2Fd5V5K9s/oAuy50gS3WVDNeZ2nU48TXyj/hj82637w3iRrywAnfSw
	 LbiLjlfCOfBTQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA6BsPD23416997
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 14:11:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 14:11:54 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 14:11:54 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 14:11:54 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: Zong-Zhe Yang <kevin_yang@realtek.com>, <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next v4 1/3] wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
In-Reply-To: <20261209152812.61713-2-pepe.schlehofer@gmail.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com> <20261209152812.61713-2-pepe.schlehofer@gmail.com>
Message-ID: <ff12a880-f409-4394-bfd1-6a2a73c84a6d@RTKEXHMBS06.realtek.com.tw>
Date: Thu, 10 Dec 2026 14:11:54 +0800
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

Josef Schlehofer <pepe.schlehofer@gmail.com> wrote:

> hostapd by default requires the Rx and Tx antenna pattern consistency
> bits in the HE 6 GHz capabilities and refuses to start an AP on 6 GHz
> without them. rtw89 does not set them.
> 
> The bits tell a peer that the antenna pattern does not change during the
> association. Set them for station and AP, as mt7915 and mt7996 do on
> 6 GHz, but not when antenna diversity or Tx path diversity can switch
> antennas at runtime.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

3 patch(es) applied to rtw-next branch of rtw.git, thanks.

cd9fe44da8bd wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
68d1e3e59ebb wifi: rtw89: share HE and EHT capabilities with P2P interfaces
b866fd20c907 wifi: rtw89: allow AP mode on 6 GHz

---
https://github.com/pkshih/rtw.git

