Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931654;
	b=Hq97vbUsUNSGKF/nRFZyR60QFw7ZbCkO5r24+1M9OugPB0oaBuyxLK/DukZpvG36K1rt
	 mxBgUU1dKA7Q1aN8VvTlEdZ63lXMsZarXVwQP4aGZEO39ca2YOez/9GVaKokE/fCdwjIE
	 Y/Q1FrAZbmE2syW+Brw/J5aMA6oT1rHGEFG1oEKdfPWJnNafX0o1nW3H9YjXQclMUyQoa
	 1d7siZeU5g9VHo7BpM6DteFpBxZaD5GyKyoiGq6JoWTOHYG04bLFLEylnXxNdkB5NMWNj
	 pH+ePBrZvISw1b3QGVn8/X644Ctsb3o9V4nuFiqNc5HnLlIWIv4jed/fip89vrUIxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fBAZYce22ft41St+cxqer2A3zQriHLlvXkMLMe4np1M=;
	b=03qUu41x8Ngb6oIYbP02Ci55YyCl3mjO8gevoTj5c9HCDyHIhJ8oJbfoNp6KxwC3g61Y
	 S8Xq+SCTMDXg/gctneFQAeVGjhxqAGcXbnd36L/dWE1UANcmvucZFGwm35S6ifXuWxCPD
	 FtjAuuV2KMKyQ9FVIfgTY43r8nLl/iWSiQDhctRmeQxf35w7Ev13fOPbFTHKiaMWgcG3F
	 6M+nY51zgT0kI5y1mmdSj6olv61vwS9JLQeex+gN1Sc/rzO6WEbqokZ5OtBsZ8pm9fps+
	 csp8HG6LR9deerX7LVnK03EWvt2Aos5jqbbDZ/B6FJ0ZcPHiqcPKurpqGoNEEhfb0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Mkts6JLX;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA1D606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 09:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Mkts6JLX
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797931654; x=1829467654;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fBAZYce22ft41St+cxqer2A3zQriHLlvXkMLMe4np1M=;
  b=Mkts6JLXPXhx5KpeLdV16ct+SQT7hgLx4YR3nSWtFIGFadIs1DAQOmgK
   H96Kl/oDo9uv4JgI8FisuWtW0WbfKEb/q/t/LXtIr+T/JOuh8zPyUvFh1
   1QCaqEgISxyo9wdjQ9BWrXBqo4FpiSKb33zFQl5GE6vrTiqkSqTxWzOl3
   A=;
X-CSE-ConnectionGUID: 5vv5q2TySUyDI59Mdlw3aA==
X-CSE-MsgGUID: ltpCaPw7QfazXI+yhFJApQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="123355503"
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="123355503"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:27:32 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:27:31 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:27:29 +0100
Date: Tue, 22 Dec 2026 17:27:20 +0800
From: HungTsung Huang <Jason.Huang2@infineon.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
CC: Johannes Berg <johannes@sipsolutions.net>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<wlan-kernel-dev-list@infineon.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Message-ID: <20261222092648.GA1507945@ISCN5CG5251XQT.infineon.com>
References: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
 <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-ClientProxiedBy: MUCSE815.infineon.com (172.23.29.41) To
 MUCSE809.infineon.com (172.23.29.35)

On Wed, Dec 16, 2026 at 11:59:06AM +0100, Arend van Spriel wrote:
> Caution: This e-mail originated outside Infineon Technologies. Please be cautious when sharing information or opening attachments especially from unknown senders. Refer to our intranet guide<https://intranet-content.infineon.com/explore/aboutinfineon/rules/informationsecurity/ug/SocialEngineering/Pages/SocialEngineeringElements_en.aspx> to help you identify Phishing email.
Hi Arend,

A clarification to my previous reply: the team has since explained that
89459 corresponds to the CYW5459x commercial family, while 89359
corresponds to CYW4359. The intent is to use the commercial product names
in brcmfmac rather than the 89xxx names.

Therefore, my earlier statement that v2 would retain the 89359 identifier
was premature. We will revise v2 to remove both 89xxx names, while
preserving the numeric device IDs and keeping distinct IDs separate.

Sorry for the confusion, and thanks for the review.

Regards,
Jason
