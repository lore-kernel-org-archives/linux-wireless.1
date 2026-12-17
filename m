Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518681;
	b=AheskERJ8wiZ/5HeHW4ft6udP+thpqynFDwqQjjNXWSgyJVCiNyMgzBdaZkB1ek6fEva
	 uin1BgdhOstP/geOAppjeCLOtv0yHI9gcuwsI7JcYJJ4o+kxwIZ5PyPSAT+dXSAe/KpBE
	 XPWuAOs945e2qk74tc6Er7OLfnVROR/RflfB2XJE1qMK9NY+SvC1gK1PA90KhvSyfCYhW
	 vtGGdvP6FEZ7OK0F8DYxQV4EFkVHUjWCcagmxJn7/Dejot755lsCZCyZiz7L5rbJxrz+k
	 nVfDKM0dA7ldZs6YDhKORWsz5Kp1EH1NslEiZ43dJEeaJBOIOuVe2M5KU8bM9sNK20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518681;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1gvnBpPWHYb6qd7HI/E8tKSGdBQ3BN9AnlEDgmsXx4E=;
	b=w96Wbus9CxmHcmVLocM/eqX1aSID6YBXVkF2TeFiNefFJzHI31b4M82nQRQnZajcs21m
	 vj6fi9vvuxMW+nN+nWegY2SLI4RTJAhOxcGW/Kyq5WfKnA/RWtBcWGKc6QXiI+D9s5wQC
	 LkzLQBh9zUnHnhE/4WcIrlaqL8NikXyYjkwuHHfubBYJqKg+4bsuw1Nx+6+AklIx1DRZX
	 rPm/NQ6VlGB/6oO9Lx4ACMwYqQNwr1WihZErZGMOmTGRzcyjocpDMyoVc83ElzNL5uTbH
	 2y5quhMrdtNakN8MQfRIdnkxOXaEzfKlHIzqg0ZtEXmYeC9xNUfC3VBmMv7YT6ni4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="XScB9/5f";
	arc=none smtp.remote-ip=95.215.58.165
Received: from mta1.migadu.com (out-165.mta1.migadu.com [95.215.58.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A7E606A323
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A7E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XScB9/5f
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j9emr4VWBStA7w5g5EVZhxyg49ycMkzZ++S+r3RUn/A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518677; v=1; x=1798123477;
 b=XScB9/5fGMEH5MB9UP4IB3NSlqof5uEV2CbM+5fSl7FQxC5C7/9IwATjKYVk+veJqvF4Epo1
 1M/vD5/ebowx8tJe1gGfx+UDZPdl2tq7hftcVOZG9UkvVuapj0I6h7bxQW56cM5Lw6eHwfh8nVw
 GKKEWHQ/aMiNPc7cuRHjUjK4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3f6e1f610497b77;
	Thu, 17 Dec 2026 14:44:37 +0000
X-Mizu-Trace-ID: b3f6e1f610497b77
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next v2 1/5] wifi: rtw88: Enable Wowlan only for PCIe devices
Date: Thu, 17 Dec 2026 15:44:34 +0100
Message-ID: <20261217144435.56521-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6a1208b9-a899-4c96-8ec6-63082b4070c0@gmail.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com> <6a1208b9-a899-4c96-8ec6-63082b4070c0@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Bitterblue,

I have one comment about the SDIO change.

On December 15, 2026 11:02:27 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

[ ... ]

> -	hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
> -	hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
> +	if (rtw_hci_type(rtwdev) == RTW_HCI_TYPE_PCIE) {
> +		hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
> +		hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
> +	}

As far as I can see, RTL8822CS also uses the RTL8822C WoWLAN settings.
With this check, userspace loses all the advertised triggers on SDIO,
including net detect. Did you see the resume problem there as well?
If SDIO works, I think it makes sense to keep WoWLAN enabled there.

Best regards,
Luka Gejak
