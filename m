Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628762;
	b=GDqcvYBRCf7wHQIQDbkaNmnXV90RoEnj6vfg16JSEWTUNWSE876s9fPlClYJn8W2Xnf6
	 ASDOS92eq4vNA9gliHFLhd/FWtYSMcJ7gdBoT6F3WQ+tU+pgyhD3SlfXDgjxS2CpCz4Ex
	 Ncxm8HglvfLly81pPoQsSqpVIa+tQqXAWD6BMlWEBHpFcCqVF6w1gIgq5HipZUe3Zv/xE
	 L5+m6/ua9kOprQWiwEz3fRDX5j9030pbl//pUR8h+d8cHyOvFIHdQVOwnpRp9HgsgkQF4
	 5hLpXNj5smmGov1L7o8cIIQw6jiIoqwLBSAHyYrzOwoXRBnhTyZQ4UqmyEx8F7s4LmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628762;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1wXn5YToBgcpWJiWMAWkuZyhShHcNGCQGeVD0R9801I=;
	b=xO8LxWV+jywNXER0uAOPBvotoI0xvv5MjIrN2fiZ2LD4MscU+ctUS42eLHpsGAG4welB
	 2r9N08R6SJ1FKAepu7Ha8eUG+hy+vGzc1xifk+Bnxf2z6h/EdV9h0axLVARzcK+6gFAAI
	 nmVz+aNtBgsMgITWh93bc8F1dqNPhuRZaSoyQVgwshOftg2JPyTwR13k9sXBeBt6p4TeA
	 oQALa1OiKF7pbodFP2WD9Dw9n3pUjxnqIaHU3F08cw4qSY8A/V+qj2So3EfHq8/MMO9W0
	 eWzD7hwMi4hJufqVkytFqLrK05xxN4S9N8uhdUbdLNQlLgdxH5BiZ/cZn6RfjyXK8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="gDkuV4/3";
	arc=none smtp.remote-ip=91.218.175.242
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67683606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67683606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gDkuV4/3
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tbI9Xdt31bLQauOV3LsVyE4exzW3uYTtGvv6GKDaOF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628759; v=1; x=1797233559;
 b=gDkuV4/3BO6oOsU5WVPkeorAvDYs1dQ/NNkZFajvLazDBVD0o9OTZ7fso5+W5tmYTtBjMMiT
 R+KnNk0Wj4Kj8LR4cNoB2nIXkJHsGjmm3XVZ59V4wT6hfFw7n48p63h8eUnymywJS49YTLSLlkg
 gndk/5vj2bsb+esMOlW+/Sk4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3267bf5bf0df176c;
	Mon, 07 Dec 2026 07:32:39 +0000
X-Mizu-Trace-ID: 3267bf5bf0df176c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 07 Dec 2026 08:32:33 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 =?ISO-8859-1?Q?Pablo_Mart=EDnez_R=EDos?= <pabloriosmartinez@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_fix_co?=
 =?US-ASCII?Q?existence_setup_for_5_GHz_authentication?=
In-Reply-To: <c55a5937d06e4d5390e65a6f5bbb722b@realtek.com>
References: <a373bc703fcf4ffab74861176117cd4e@realtek.com> <20261206094821.143089-1-luka.gejak@linux.dev> <c55a5937d06e4d5390e65a6f5bbb722b@realtek.com>
Message-ID: <9A3FECA0-B4C0-476D-A80C-6EE88805DE1D@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 7, 2026 2:41:50 AM GMT+01:00, Ping-Ke Shih <pkshih@realtek.com>
wrote:
>Luka Gejak <luka.gejak@linux.dev> wrote:
>> Hi Ping-Ke,
>> 
>> On December 6, 2026 2:57:42 AM GMT+00:00, Ping-Ke Shih
>> <pkshih@realtek.com> wrote:
>> 
>> > For the FINISH case, should it add COEX_ASSOCIATE_5G_FINISH?
>> 
>> I don't think so. COEX_ASSOCIATE_FINISH passes COEX_RSN_2GCONFINISH
>> to rtw_coex_run_coex(), which checks the current band for that reason.
>> So on 5 GHz the existing finish case already selects the 5 GHz antenna
>> path. Since it also clears the connection flags, I'd keep the patch
>> as posted.
>
>Okay. Can you add the description to commit message? I think it'd help
>people who see the enum in the future (weirdly). 
>

Sure.

Best regards,
Luka Gejak
