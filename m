Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363495;
	b=XdoBdbArckJP0BJxWPMcMc9ppYpdJkDRevHXfyJIytNBkUCdaB6/fKUW/HzItnGlCugR
	 p0BG887fCVKDrJysCSv7k0+BxkonuSNbrQVLOMk+CHOjPB3gE2/YZhfaHYR6LGdca0PyZ
	 2iP3/3TO3Ykpfv1E7XIfdhgc58Em4yKvdT+FESrfvVx94OsPoC1Ks0qNWltCdsR1swghw
	 b0JgMBI6O2Hd5CCt+CucwMbpue5IIsX3rFtJmahoJIk0nez9lHs97tC4jTbYAnHuOLA+O
	 sYAqoUr7NEa0Wo5b79VlcHrBnsN/YPQOztDJ/xHRc4PqnAjNdJXtrrE6dpnoNCv1lkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363495;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=cHedYrqTTXjSE22dc+U14Mx9CQkRb7WQcOIGmNOwG0o=;
	b=nv439Ut0xkPeKvYFl+uxN4pNj/R6WUmYqPiLRjNrDtCagNVGrfPBAPfo19RCiqDCnsrK
	 0O+xtuLOLlgFtHU2/JF2Fh/Dv1D5GVpDvbfCCWX0byD+4uPPrefccByUKRa1CMO6kp4FC
	 wJGlmG5vZNrqoEuggVFMg/vJ33uh/n9rdmhxvjAbhlFrIYqWpST0dk48TDJ/PbhdFDrF8
	 To+6V2SCVmN4TpN+2aLMc9KTmrb3QP0lP5FRvIP2I8GF4dc01qgbw9oHUxzqmMg0G6D/1
	 u3RSv3llpJksCZBt5FgF9xK1+VF8SWl0G++LDwA6NDZdc6qyM8S83aCO0hLwML5NqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ehTjovoT;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F61606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 05:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ehTjovoT
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45pUFb92568551, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796363490; bh=cHedYrqTTXjSE22dc+U14Mx9CQkRb7WQcOIGmNOwG0o=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=ehTjovoTrRv3eG4zGdT1uhGwbSmXtvAzWw35jxU6rzaexaiGL9xvY0MP3OwwC1Fi3
	 gdoA3tJWuyJ6xpygG7OcV4Lo8CTDljuRcD5acMTzj2/YhjRgQHC5RVkijpHh1BWaJu
	 0GtzO3R2sEJght5h6J+hGIAGFN0HQpBKlvj0HduUULmQDvAj2Pf7cVZuq2h7B2Hauo
	 k4wlXQN/H25rONUZbGDRYME/OEMTNBmPMnFrXqKoS/kKKJlkTq5z8kbXTEO+3BmkuX
	 RPX/GItoi2OYIr/rCk85TIJJmaSQ/RDEtricl1zz3qH6unJY0eTJrExSy39GjTkUpB
	 fBW05+3/Fe6Jg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45pUFb92568551
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 13:51:30 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:51:30 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:51:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ping-Ke Shih <pkshih@realtek.com>, <linux-wireless@vger.kernel.org>
CC: <luccazoppi@gmail.com>, <kevin_yang@realtek.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: leave PS mode before switching chanctx
In-Reply-To: <20261130080808.17741-1-pkshih@realtek.com>
References: <20261130080808.17741-1-pkshih@realtek.com>
Message-ID: <c7194a77-c523-4af1-9863-c94eec493fa9@RTKEXHMBS05.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:51:30 +0800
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

Ping-Ke Shih <pkshih@realtek.com> wrote:

> From: Zong-Zhe Yang <kevin_yang@realtek.com>
> 
> During switching chanctx, driver needs to configure HW settings for
> the new chanctx. However, if FW runs with PS mode, it will backup/
> restore HW settings when entering/leaving PS mode. So, there may be
> a racing. Fix it by leaving PS mode first.
> 
> When the racing happens, the following logs likely show up.
> 	... read/write rf busy swsi ...
> 
> Reported-by: Lucca Moura <luccazoppi@gmail.com>
> Closes: https://lore.kernel.org/linux-wireless/CAJC97KF1omvgtJ=jsQpauVhrTdpr_WgiVDxs5eRCby4fU415hA@mail.gmail.com/T/#u
> Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
> Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
> Tested-by: Lucca Moura <luccazoppi@gmail.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

97eee380fd73 wifi: rtw89: leave PS mode before switching chanctx

---
https://github.com/pkshih/rtw.git

