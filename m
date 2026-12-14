Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287344;
	b=Zjc1Pa74z0QTQQeOrGU8zBRXMxeH1l0L/dmDhEcAgcwjvBgS/hlgbN6oEwgEIpdNCGa4
	 56co/1/rHOlAku/azi/4FizPRfvtDKEA0fIVvnuu2/1Q/aETtUAJmclsSxSFecbGMUyhI
	 q8M5K4lFYN5JV4A9JorPCuNQ9+o23HAwHcbkdwYssHtD9E3PvCvIUjZcm+Ek6RMsnqMqp
	 j6wesbozVB3C5eYKezCOH3QWWBlk9WiX47LYzkCpXt02Pu4ZACOe8qU3YwIRRD/6wEp7x
	 YPCnegm2vzOdm/iH4xHOKVNIWyeiOt0H4Ii81642blXtFXgVrGHtG0woe6g4FkpSXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
	b=M3h03Ds2kk2mQfPehoX+eLgbGbqPCjDF94CKza+PhwOKdzwUVyMsCrLmw35C+o4oKtXT
	 u8Q32UPZUlpb2PZ3gRod4tNpXGBJekHd/PNBlHYLcbPH9uYnr60wyv86Y4SKGjv0TIx+g
	 iAK1ZHPnWPbbUMOS6IrVxtmNG/J9BBIMWSdu4KVWv3oAAQIBdbLQHryURsrXooe8FSplv
	 gAIDgYXBi95P8t/wBrRz/PXckDkbcgOVmAzg9H0OHYcKIPwudjesXh155ptgGBiLeDztN
	 pIFuap65AwMamstsrKZMD+notYIGIrDpUE3knpxjgZztoPLx3xgLDCzvxaPFHB7vxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ega6d31U;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA21606A321
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA21606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ega6d31U
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8615cc92488so8401a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287343; x=1797892143; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=ega6d31UX/AChbzrwv9C6Jo+/wutqvlfyHwAMf+LVvVqvmNklD9K7ArvudkCjz7pai
         iHje2xOp2PEFx46qNntgV3AEoQhVjW8sYZsi3Lynxwm9ZCNAGr07zBWhRiF56eWhGhp8
         yEFMR8tsa1Sx+GTyqgvKAqzYEZroUPYgwvkhr2Vr3MfHkJQJ0kSayLg4S2FY9UTqr5DV
         BR1MWKbISxfT8RkfzHGCTy/UtohCJIVnajmYt0mtZJRornpgzD93eXzSR9/5WmZspE8f
         C/HiJSM2FnT4woGl2PiVJCv/R5o6LvhlfqoHJK76xFJvQagFBQLhNzonOeQUM+xw9t2v
         oFjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287343; x=1797892143;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=fEnTyMFwxIP8qd4490+Xh7rrfsTr1pnr8/+v1ZKSUr2ZAUmAW7NdPyTQT/UOdvc30h
         xd5e9/h6eehHntaHz+kl8hSddgFedTSRZJ+XNzAh5l5E/Se9YKuD0lz/zQkkIEJ+6FS1
         EU3Tpo/0f1xf7ryjSMek5ppolok7NH9I/qbmxpcfGgc/uBapwnhcPOBv4KzICYkiFMo6
         +oQQtgNnaIyvDt9LWYeR5m25xWnp+ywgCaI3CDI6ThDmgFyiDWmTkNwk4zx4qxF14PAH
         ipSpyPFocxlwk3bEz1JoEGrIQabGZQBmL6ARMd8/1eJ567+UJ7MY+4zpblGjXbyyhB9n
         SHrw==
X-Forwarded-Encrypted: i=1; AL+hErGR7VWHSjq8oIl9ZEkzmnOyHHeFroh9LN0b8935u0TzMUbqvJslE0gVVMkkKh+XKBJQc5LwXKKKtHD7QlVRTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Cgx6lB8X6sUG6AlViMi2RerRQjMN4RR/7ymCpmYUu1fqrKFqp
	lsJ6iKeftizdk9/+15f5BDtAQHpJD2700V5AbIO7LyXjcmg/7DqXFOisAUqVr/vwyvh0miOtNan
	a2Q==
X-Received: from otjr2-n1.prod.google.com ([2002:a05:6830:a202:10b0:822:27c6:efa8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:b14:b0:864:3d56:9f4c
 with SMTP id 46e09a7af769-8657412d140mr281823a34.1.1797287343120; Mon, 14 Dec
 2026 14:29:03 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:00 +0000
In-Reply-To: <20261125210038.1277960-1-elkin@google.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125210038.1277960-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222900.2478372-1-elkin@google.com>
Subject: Re: [PATCH wireless 0/3] wifi: mwifiex: fix UAF and ext scan TLV
 bounds checks
From: Elkin Cruz <elkin@google.com>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>, Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Brian, Francesco, Johannes,

Friendly ping on this 3-patch series from two weeks ago in case it
slipped off the radar. Please let me know if any changes or a rebase
are needed.

Thanks,
Elkin
