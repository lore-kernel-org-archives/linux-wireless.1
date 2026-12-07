Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609448;
	b=WSuKbvjuBftj9tVAJzis+9IGcYbd72pgs4ZDLw+W7BU1C8T+YTG34RVXYXErxVsFkDBS
	 mlhCIEpNZC2MAUggkksMLJs2TbXSrtTKvoGoS8/rvGecpbS1HrWejHDIHvSNf45y5HHW0
	 Xhg14kBM1xxROeGCbS6yAt7YtWmElbuPuZ1BTF0i2MoJaVS8curDrs0gagyIv4WUyUQSM
	 7iyMoi/jqcJQwJW/1e1HbV8C2ccxwU0+ByWdEs4hVdy5w2ywEleViBZ4uQ/w3Ud3BB2Db
	 UWW1QL57MXAWD0pwgqF8NsJPh8GhT8FhUkzEx27ikl9MIDjMYIeL0w5Rbgle6TyTFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=O3ovqnHd0F5GqQbL6uhQxlch1GaqvLN/BpcG++jWt5k=;
	b=eTHu3tp/n71GOpzJOFN9BBACGamLO585jwXW0G9JrTQEg+QnUhy9x03mWeSppzdzAGNm
	 GXUf38zpdiFbyzggpYVKvQYjZYXe/Xs2y9YrMh0Pf4WC5ePsDmfoTDnZ8DXji+iLsq57l
	 fdQf7XYTmTsbGvEn6E8gSgGpNNdI6AzSnV8h42eNqokemdq8hkBjsUvnSPGWtJ24lMqcV
	 cf3mhgKrcPWfJCZsKxIWKMOOtukPnrWNMCwDFAAYYILfcksr8Od0FdiQxMw40CWayZZ6y
	 a3AnCazAfRlzD/it4gyDkJ4+6Do5OTlQ/Jsf2jqBrse6B7n1R5uX6iYXhw/R79w9X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hWhgKLwP;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD7B606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 02:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hWhgKLwP
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a070781f63so1201512b3a.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 18:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796609447; x=1797214247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O3ovqnHd0F5GqQbL6uhQxlch1GaqvLN/BpcG++jWt5k=;
        b=hWhgKLwPaSS5cOfvRwJ+94OGTGsnUFsTMoHe2y5mMmg7bD4GFm9/+2fZKpgKfrZBwz
         JAPRWVECuCBDR/7M4wH4HdNtgB0EuK0zCCjerIvly36VSTbDUMjJvABSD5HrR70P7/in
         0QWxjVjawPZCW8dK1kK8dZldcuoO52M2CZZMvyMk632xi5NsvZ+Lq40MF7ybKzVBCIo9
         etciY1R/RmovcFS2QTjGEDXipXIfj+YIHdvZVBjCBOQ+zo2Jbo36RG6jV8v9Fg6SSULP
         2rIo2VG/k0n7hKACbk47X8o4sWHi0WBrwuucpZSHbuwtlb1PpBZdulyfrJ9kdIL6rH9l
         w05A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609447; x=1797214247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O3ovqnHd0F5GqQbL6uhQxlch1GaqvLN/BpcG++jWt5k=;
        b=C8YFze9Ztt/hp4yf2kQro7oSUhkypzuGd+wMJeVEOCEEnwUEpHSJAuv807Lpgl/lOd
         7k0wlX4v77vPmIvytt5Fk2oOA/a3BNC4IHoFiPDht8JOcIVsxlBTXFVR05INRst7Js8Q
         2Uk2yhX9XvrmFUsIhSg5ne3L4535KFxvbSPn9cc18jhjGc1Q4LwPgC70es7fKp8pfqhP
         q05tpa6v5dxgE9GlyQbIAqEI/jY3ELB5WZCxhnbwnh0wHzIlG0c00sx3TdbXmOy7jeJF
         t+Qim/mMVWPyASwziWO1ASOlDF7UZ1J0wT3HSGoqQ7VT8OCNRcASExyDoVSsU7AwpmS2
         eYng==
X-Gm-Message-State: AB4q+uFUW3XroBvntfpfPzBEDpbiSLm6bJ3so+I1sxVZEZZ5QT8+oQ0P
	YsaBJlgzEIE7/7wDjemUNL4vJ/nf/jH/TByKWT26Rue9FTWWhuSbXBQV9lkLBDiJESo5T6kWzzP
	b+siH
X-Gm-Gg: AZFdTZf/xZko3ZUY6gl7vbWAyp8IxeT5KgECEP//WlRqkixpSgv/FaKKBnCvTIczNI/
	l9dGgzRbbuups4zKRtCg2PmHxP83nuBy4a7fHF76hO6E3/3P0JNxAH211IUMpZg0RdTmgcdw8r3
	Wb1wrr1Sa3BDKScy7TNiQP+tIrW+/iCPj8g292HR7imRHr5lyudcVoWfFCGhlHZBl3X/UYJlwKo
	x8XIX5GA2L2hQCmPR/MwQFJm2DbWbmsnqK2xWPUtSDwhlo+OanaWl7Z6G7Q2/uarGh4xubOLqER
	Xhzce/cxPK77FbUorwuSNYI+ARDBnCd5LsM6ktCiPCz7kqFRyxGwiDX43yI7maULGWmFh3O+crN
	jkGRxEhRJpr+yTZGgs0xHhwpwQPe5ymbW5dTFuhHZ4ngJyLIk+QC2HmokOWSfRmRYUGqjHGyJZf
	8tUQCJT+Cwb1NYD+jewv+4IGENh65xyKkTF+vabBeaeMlKnHEi/d5gtEc/980qUQTisDE67CSzc
	8AzpHTJwYVqn5j4V0rgi78i7sjGPNdpofw38Lz24qzythtMB0mRXFtAjSyPmtrcczOeKerRRhs4
	/x4gqh92oQk2jlsiHpImeeV1+T3OsU1e4tL9BNQ7+QoQSrxsOsTIwQ1cueDTkTBjnk4dbJQqSOB
	OLBBlOKkAKiU4o3DZ8gWKnDoNgg==
X-Received: by 2002:a17:90b:248e:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3b5e061cd12mr5797660a91.22.1796609446575;
        Sun, 06 Dec 2026 18:10:46 -0800 (PST)
Received: from localhost (60-242-93-14.static.tpgi.com.au. [60.242.93.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm14636067a91.0.2026.12.06.18.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:10:46 -0800 (PST)
Date: Mon, 7 Dec 2026 13:10:42 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: John de la Garza <john@jjdev.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless-next] wifi: zd1211rw: add led module param
Message-ID: <7unooezzqsjygxj2up3k5mbwje53s246yf6lquttavpbt4ssyd@ewpjg4yu5s6p>
References: <20261207003914.68815-1-john@jjdev.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207003914.68815-1-john@jjdev.com>

Hi,

On Sun, Dec 06, 2026 at 04:39:14PM -0800, John de la Garza wrote:
> The usb stick has a bright blue LED.  It is nice to have an option to
> turn it off.  Setting led to 0 disables the light.

FWIW new module parameters aren't accepted anymore.

lachlan
