Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114274;
	b=lqeRByAd5782ZKWaKD5ndguTpfhKxNGMkfFY00dZNZnlCYg2FbtV/vKiLni80z1lF1+X
	 b/9kAgh6bFqTUCAK29okpJv2LrIXCDUliGOF01Fu6Q/1GsVrwrpUDtgpr4h2ZMxrYRzA7
	 tEUXiNn50RHcXjhMYvt4rfq2WVHBLqY+tO6F65YNbDQrNIg4S30BXP3YKUFhYuOg5rcbo
	 Y1fK0IMRZUTUlzLdcXqEX8whS4yDEGhVW6vhGtjDQTzgr0ccEFTVvcrIoHS3Yf6DnZetv
	 ynGsOV0W++mG1qU4o4emLfvXOTshJLGk+ukWlPZGo4HYCLW6/7Mgihni64rYBBBFk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114274;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=wulwFLZToAr08UxrTrpWkG2mdrHYAQoZ4bLSRDovumU=;
	b=OPzZJ0lXSi6ALauuGHT8oN4uQPSa17SBTA/YHMToA55tdATNnyDs7C9Ja31xGgRu7Nq+
	 nEFwvmrFGcoTIsOGfOqWomL+8eSQ4a2qG+CW24E/gwi+O9cr3YIZru6qrtOxaomhFwz9i
	 7nLMz546s6qVldQhqQBhi8AMsgJp/D8BpjRBcN/EYnIc4PyPJ3jqJjI6KOzHFyNrat+jN
	 jW01tDyEs2PhhMkeOcj5uCuYkEMGc+DsQECkXXNYYRBcWqCY/S/wpjohWnL74XlwcffgZ
	 ADwJ0soBClqiq5f4zJK9I5x3T5vQkLptvVwA/33/pYZYzQhq6TfH9MNQ+UzQvp8rqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ja5ILXDG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74632606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ja5ILXDG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18bnDM34098095, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796114269; bh=wulwFLZToAr08UxrTrpWkG2mdrHYAQoZ4bLSRDovumU=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=ja5ILXDGBiyfckl0PS0kpz9nUoBzcTM0qxVwE35dcdozo3og5EaB54VtkGQ8vRA/d
	 sEk5ZMyfal/0JI/QyDUSZ9V43lYNBShjm3th8ufIDrlbxB2nYJjGkdcNGB065vsALq
	 Tnd+4V5cKXqIpkxFYNjr1xdYk2KkPX2EdmCpw0LB6/Mi3LrWj5vLsx/bhqi+/fyv3g
	 d7lH9XFdIw1Q/JMxd/hc13AND3hY+GW+yHnNSzTCfzM4KyXUMZ1b4RyVxK8iAF5qs1
	 MKAAPCBoFw31HnXHO6yG1ZP9zv/C0EV/22wMv2upLUd4ySKw+PY7VV03cb8UJ0escj
	 nNxp+sDy3sA0w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18bnDM34098095
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:37:49 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:37:49 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:37:49 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next] wifi: rtw89: fix 6 GHz peer rate lookup
In-Reply-To: <20261129084440.57834-1-pepe.schlehofer@gmail.com>
References: <20261129084440.57834-1-pepe.schlehofer@gmail.com>
Message-ID: <3f4cc78b-a1e6-47d6-98c7-35b1b0bbcbfa@RTKEXHMBS05.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:37:49 +0800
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

> supp_rates[] is indexed by enum nl80211_band, not enum rtw89_band.
> On 6 GHz, RTW89_BAND_6G is 2 (60 GHz in nl80211), so the lookup in
> rtw89_core_get_data_rate() reads the 60 GHz entry instead of the 6 GHz
> one.
> 
> Convert the band before indexing supp_rates[].
> 
> Fixes: e5307c9cd7ee ("wifi: rtw89: set data lowest rate according to AP supported rate")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

b64d6b5ae79c wifi: rtw89: fix 6 GHz peer rate lookup

---
https://github.com/pkshih/rtw.git

