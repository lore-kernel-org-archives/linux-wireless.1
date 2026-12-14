Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245082;
	b=zpS9ylRPmYsk47Hkuum+lIaPwWgKjzkcgh8oVu2RdhHWxz4WlfkoDhlm29cniog7ShT6
	 U5wJSLn08o1t+rHMIrYtCmIHqyLPt9XMIm36sTEU60XEbQVYh8lhxOcHmbDavCrH7aQMY
	 jtGPvaXsJxCHx5tZ7SFWrcYpm3e6EfCdOltBSmxJNbnDZW/zoFjCDGB8V1Wz3f6ps0T6Z
	 hcJ3sQa93lViG7CxCzzte4qUp42iquEUsvE9tdL1ji9/GfO90HSoV/VTI0P/kB3vSp5sF
	 8DXFHntmtrVKOLT/pGNyDyd1yvOWilfiUrOdeSPwNWLaIBuw/LukI/a3aZ+AtEHYSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245082;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=r6JeBFTHjwOR/OlvXw3Q24xSH0GkZojqqy+cJ09sdL0=;
	b=dykpJOqZy8u6Spyd7TWR8RAWKYuY7Og0/aHvF5ieC0fjSQ0QGM2H5tNvMrjay+e7SCLc
	 eKBXiw66rm/Ym9/idum7AGahzLyz7bndS4nVfmiWk3CKiAOKFmYbLTwFO6KslT/JL8gPi
	 /lenqZ8756NWQdXtwj/XPy0dvEzCxpieVfNRmZO7xzqCzNzJexHjJqEt0mWVCbt7x7m2l
	 mgRTUbbDO4I8aHfVDFA5xa+OJ2E/3XjfgDzGUWHRfm/FVMOMRoIVI7jAenCHhlTBI6iYg
	 YVwIMdbxClM1S012xm7+dhXMmci4TZlEhLPdZ4ZjoC97H0qsCpxTs2HAKRcmA5J5caQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=eJum8fAl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jUzzPbr1;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F17606A330
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F17606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=eJum8fAl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jUzzPbr1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245082;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=r6JeBFTHjwOR/OlvXw3Q24xSH0GkZojqqy+cJ09sdL0=;
	b=eJum8fAlZd3U64D+17tgiMHfU3c+GjEKG4P9Rf0qbIeQfKJObUPTP6Dg5eOGAINQ
	Rvwmp1+eJeKABoxbdHp6wbJ1jnc2svcEv71K0iyiw5HfRsY+4WYaQaDhwj9qwXkwz6k
	+fXj+vHBz1/FmWAIYcB+szOUAI3Buey9I7AEZx82G8/fuvF/0zxU4Rs1WArsp294lZP
	zLUvwt5xPNakBTQ8LdqhAzAPhWTqXZI2qC4u8Fh1GPlLNtLMvus88ct0OJreZF8sacR
	uVRc0b4x2XxEHpkkpLp52Kiv1CywtW4iegTdJ0ChsLaN3l4eoRN9JixRlX2/Ym6FL8E
	V6Lr27e9Lw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245082;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=r6JeBFTHjwOR/OlvXw3Q24xSH0GkZojqqy+cJ09sdL0=;
	b=jUzzPbr1II0t5gcEEQi+3el0LEPyxWlNdyJZA7kuyGeUwxWC6W3byj+ZRmyy8fK3
	E7b4J0jkEk4z5tUGmUwvNVxE/fnX1T3/cW9LD55LMfkGQMsgtSFqOft+J4NB2B6lCrM
	OmOHGSv/qi4ebnVueJZp4cmkMwByzFSyypB/R8ik=
In-Reply-To: <8641AAE5-F443-4109-9AC2-EB7679431978@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <010001a25ad9fa02-69fd32e5-8fba-4eb1-9f60-25fde2a2d962-000000@email.amazonses.com>
 <8641AAE5-F443-4109-9AC2-EB7679431978@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 08/10] wifi: rtw88: add 8189e register
 tables
Message-ID: <010001a274279a74-cfb08baf-8f9b-43c7-a6f8-ec3967da0fab-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:44:42 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.14-24.110.104.197

Hi Luka,

Thanks for catching that. I removed the two Port-1 dummy writes
({ 0x0700, 0x87654321 } and { 0x0708, 0x87654321 }) from
rtw8189e_mac_init_seq[] in v3 and verified on S905X hardware that STA
bring-up and operation remain clean without them. I also updated the
Realtek copyright header to 2018-2019, 2026 per Ping-Ke's feedback.
