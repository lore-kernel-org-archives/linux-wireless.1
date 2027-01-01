Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788313;
	b=xnx3slQpM6WiqLL1ThovkXXkSeC7gagsuvy++0TleEArPaqyAeh2yD8ISve6FErN9SQT
	 NsxH4rpocCQdj8sFKj2Ko16xvMU7XEsyZhQivxvXE1FYRyLdobyPdJGkpqK6eqAPJC43T
	 PL4+MemOj84BvF9bxz/CwpffPt81MJlzdovCKta5GJoC6TvshPf1ezGRFznDnwWNVVATG
	 T1BGq6mLTKJVGCVx6j+lSnw3plXJqlv3K8AWQmyRnTYGqv56GtPoNyf4onw2/IVnjE1Wv
	 1UFkHW4AFztAh88YpTdQqdbB/BV6BSW69P83oiQ86FjgBG3T7rTzQSqq18TIYvNHCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788313;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zAoCHNDhLWanCiglmI3fukQuNCeq2qyzdqRGvYO0IZc=;
	b=auwefVAXEZ41LPyAU57LahMPcWLEM4Y5WxMNDuVORXEOZpStIe/KmbVnWgEcN7AH+YZN
	 uQt1p8RlOS7qjq0EX2UK9KHdOKBLxR9OCLG61ttzRdJda2fR5oaI4lDKK1UvLfUm86+gV
	 e71y0ns6AA6v3UpAXepn2jY6wwDNf0U849MKEg6eLNdfeWa8UnO26JXIh+ScOf+Foho5U
	 8LjQ7zdF/xk0co17on+RFULuz3PYZGe7fFH+eGZrtpD1nrdSnZnTQeq5UJTGU4MNSQdD5
	 GHBQpFSmyvz1AUNSExq/spMf3NmA9bQW2URjjSspiMsMFmf1l490k4QlW8FS4rOqfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QGaZUUnd;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCD9606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 07:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QGaZUUnd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=zAoCHNDhLWanCiglmI3fukQuNCeq2qyzdqRGvYO0IZc=;
	b=QGaZUUnd+1MStyLkVx6DyMIV1bUByqL20gqZG/zueeM4mJFNeMJTZRgwqOzl3I
	Vq233WwfdBIvsNLfOnfu545UDH0zmFapNkELudpPv8+Ah0AoiCl1xzpCO6obQKn5
	wyfAIpWK3A6xs5plsBT5FebrJ/aki2DfxlKbJMgmULfj0=
Message-ID: <ace63142-2780-4300-9ce7-8092c8227855@163.com>
Date: Fri, 1 Jan 2027 15:24:39 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: mt7921e: failure to reset causes network drop
To: Devin Wittmayer <lucid_duck@justthetip.ca>,
 moosager <moosager90@gmail.com>
Cc: linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>
References: <anG46qbvCqCHGF-f@fedora.fritz.box>
 <20260910055018.29328-1-lucid_duck@justthetip.ca>
 <aqVwl7fe5zHVYXT9@fedora.fritz.box>
 <20260914212726.15728-1-lucid_duck@justthetip.ca>
Content-Language: en-US
From: Alex <18612298931@163.com>
In-Reply-To: <20260914212726.15728-1-lucid_duck@justthetip.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnr1C3VDdrGIkMUA--.13833S2
X-Coremail-Antispam: 1Uf129KBjvAXoWDAw4UXrWkJrWUZrWfJF43Jrb_yoWrArW3Jo
	WrK3y2vw48Gry8Xw4Iqw1xJwsrGr4xAFWfJF1jvr1xKFWUCFW2gF4vkr1fCay8XayFywn7
	Xr4vkrZ5Kw4Y9a4kn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUU4SrDUUUU
X-CM-SenderInfo: rpryliqsszmmitr6il2tof0z/xtbC-RnrrGs3VLkhLwAA3c

Hi Devin,

Thank you for taking the time to provide the debugging instructions.

For context, I'm just an ordinary Linux user with no background in 
kernel development or debugging. I don't understand the code or the 
debugging procedures myself, and I'm relying heavily on an LLM to help 
me follow the instructions, interpret the output, and communicate the 
results.

I've run the commands you provided. The collected system information and 
diagnostic output are included below.

root@server:~# modprobe -r mt7921e
root@server:~# modprobe mt76
root@server:~# cd /sys/kernel/tracing
root@server:/sys/kernel/tracing# echo 'reg == 0xe0010' > 
events/mt76/reg_rr/filter
root@server:/sys/kernel/tracing# echo 1 > events/mt76/reg_rr/enable
root@server:/sys/kernel/tracing# modprobe mt7921e
root@server:/sys/kernel/tracing# cat trace
# tracer: nop
#
# entries-in-buffer/entries-written: 511/511   #P:20
#
#                                _-----=> irqs-off/BH-disabled
#                               / _----=> need-resched
#                              | / _---=> hardirq/softirq
#                              || / _--=> preempt-depth
#                              ||| / _-=> migrate-disable
#                              |||| /     delay
#           TASK-PID     CPU#  |||||  TIMESTAMP  FUNCTION
#              | |         |   |||||     |         |
         modprobe-1733234 [008] ..... 204414.650294: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.650297: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.652184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.654185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.656181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.658178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.660195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.662185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.664183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.666180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.668176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.670190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.672176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.674180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.676178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.678180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.680176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.682176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.684176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204414.686190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.688184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.690189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.692183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.694179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.696176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.698176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204414.700261: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204414.702183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204414.704174: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.706605: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.708318: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.710180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.712177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.714179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.716177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.718177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.720178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.722180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.724178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.726181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.728177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.730180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.732178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.734181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.736179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.738186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.740179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.742179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.744178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204414.746180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.748182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.750182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.752178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.754179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.756178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.758182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.760177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.762178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.764178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.766181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.768179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.770181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.772178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [003] ..... 204414.774180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.777276: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.779245: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.781255: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.783180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.785269: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.787280: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.789190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.791176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.793176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.795178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.797185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.799177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.801180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.803177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.805185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.807184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.809182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.811186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.813185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.815181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.817176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.819179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.821178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.823177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.825176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.827178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.829176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.831177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.833177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.835179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.837178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.839178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.841177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.843180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.845178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.847178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.849186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.851180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.853184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.855179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.857186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.859183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.861177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.863191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.865185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.867199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.869186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.871177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.873185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.875191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.877185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.879184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.881177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.883194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.885178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.887192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.889177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.891180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204414.893188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.895183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.897180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.899179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.901179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.903179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.905179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.907178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.909179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.911178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [018] ..... 204414.913177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204414.915187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.917200: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.919193: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.921183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.923172: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.925185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.927190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.929184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.931190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.933176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.935190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.937183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.939187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.941183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.943176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.945178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.947188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.949188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.951185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.953183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.955184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.957185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.959176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.961182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.963176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.965178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204414.967188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204414.969188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.971186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.973178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.975178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.977184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.979178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.981185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.983177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.985179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.987189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.989177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.991182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.993177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.995177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.997177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204414.999177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.001178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.003189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.005185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.007178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.009177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.011177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.013184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.015177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.017177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.019183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.021188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.023181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.025194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.027185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.029179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.031186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.033198: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.035178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.037180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.039197: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.041191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.043186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.045190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.047186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.049186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.051181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.053187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.055192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.057179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.059181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.061179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.063179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.065179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.067179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.069179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.071179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.073179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.075195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.077197: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.079188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.081227: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.083286: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.085181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.087259: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.089265: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.091203: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.093534: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.095198: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.097191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.099188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.101182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.103188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.105194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.107195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.109179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.111192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.113178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.115178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.117178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.119182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.121196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.123186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.125186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.127178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.129179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.131185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.133184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.135177: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.137178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.139178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.141191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.143179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.145179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.147181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.149178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.151186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.153185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.155180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.157188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.159178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.161186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.163178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.165185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.167178: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.169179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.171185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.173186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.175180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.177208: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] .n... 204415.179189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.181203: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.183179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.185187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.187187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.189182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.191191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.193197: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.195189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.197193: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.199179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.201185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.203185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.205179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.207192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.209199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.211195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.213188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.215192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.217189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.219192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.221186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.223198: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.225179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.227186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.229192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.231188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.233183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.235180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.237179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.239186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.241186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.243181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.245181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.247184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [002] ..... 204415.249190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.251191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.253181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.255185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.257191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.259183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.261191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.263183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.265189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.267202: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.269180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.271196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.273185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.275250: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.277185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.279184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [017] ..... 204415.281182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.283279: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.285280: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.287287: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.289263: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.291257: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.293180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.295187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.297189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.299182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.301180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.303180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.305187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.307187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.309238: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.311201: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.313209: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.315192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.317201: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.319196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.321189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.323180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.325186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.327182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.329179: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.331180: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.333186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.335195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.337185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.339191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.341201: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.343188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.345184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.347183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.349183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.351184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.353197: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.355182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.357226: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.359185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.361342: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.363190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.365183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.367184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.369183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.371190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.373192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [016] ..... 204415.375199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.377190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.379190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.381188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.383196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.385191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.387195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.389188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.391188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.393192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.395188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.397191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.399201: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.401182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.403186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.405183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.407189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.409194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.411224: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.413225: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.415255: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.417216: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.419240: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.421255: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.423224: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.425267: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.427228: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.429234: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.431233: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.433184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [015] ..... 204415.435186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.437191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.439195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.441192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.443181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.445183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.447190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.449194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.451188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.453190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.455186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.457195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [006] ..... 204415.459187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.461186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.463185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.465204: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.467185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.469184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.471192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.473182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.475191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.477191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.479187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.481270: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.483182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.485187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.487181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.489195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.491181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.493192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.495187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.497183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.499183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.501196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.503181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.505181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.507189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.509183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.511189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.513181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.515181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.517181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.519183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.521181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.523182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.525188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.527192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.529192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.531183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.533188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.535182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.537193: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.539188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.541181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.543235: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.545196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.547182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.549199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.551184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.553189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.555184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.557184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [000] ..... 204415.559184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.561192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.563185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.565193: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.567185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.569255: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.571275: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.573187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.575272: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.577187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.579183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.581183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.583176: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.585187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.587194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.589182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.591181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.593183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.595181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.597196: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.599181: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.601192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [004] ..... 204415.603189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.605199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.607187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.609187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.611191: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.613187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.615194: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.617187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.619202: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.621184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.623186: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [013] ..... 204415.625199: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.627227: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.629182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.631202: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.633182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.635207: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.637183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.639195: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.641189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.643192: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.645189: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [008] ..... 204415.647187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.649193: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.651183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.653187: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.655184: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.657185: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.659183: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.661202: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.663182: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.665188: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [010] ..... 204415.667190: reg_rr: phy3 
e0010=00000004
         modprobe-1733234 [012] ..... 204415.669190: reg_rr: phy3 
e0010=00000004

I'm not sure whether I've collected everything correctly or whether the 
output is useful. Please let me know if I made any mistakes or if you 
need me to run any additional commands.

Thank you again for your help.

Best regards,
Alex

