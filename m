Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374382;
	b=3gNA8e3klrBrgNWlFl8owDjZPXvYdB/IeIiAwZHcrDiWPObUmJCjWZ5XzErYFJlR8Oj6
	 Mblu8Wp2PkTnwY/t3V5NUKCnlBkXCXk0oB3Kid1l6PRN9faEeFgIvqt3behUjQNcRzqGY
	 C/RuAW4jZwwoUSbXpUTPvXRUYk6TMCj6Iv/ttYqgWlswfP0sS+czGwG5I7Gke2VbXar47
	 VplzGnI3P3+Aybr9kwSBJIo+lCnfuuEO05brpOwoix/Qoh5Pq7RmtYs2Jkd3Qj2SNvfUL
	 oeVmBfnyhqu0yhmX4Bb9/UaPKqBCDZpzvNPO1mfeHgAS4skN06GkQVlomLGWNTfFtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
	b=rfirkE6ZiU02+JqjzwB5lNDYom2vJIvB0IqJMy3KRbqtATIhCaXEZOGX3x1n+qwpN+VJ
	 Kiyow1zxab7KagnpThoA197cQPCaXDzVQDoWLZyRPrF8y/pPEgmXCby27nwxOOVkILQWt
	 Db8CMIuyaYk3NHrUh5x0IHvLCB0pCpx1bfLdtzU4huUx69UOUpSMiQhGFHNVrKwHBviq9
	 CAHZ5jgxmbeR+Pm6dLijPWPGNjyMzsOkQ8MMgwXOcWVu2oCBofDZpjLVCi6CtFXnX8SLN
	 BxOHUivPVE7kuFS4E/2uftyBXQu970mmarKgswLqp6Wz47WZu72aduKzoLT3KXnO3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAnn5LNa;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65639606A338
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65639606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAnn5LNa
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so958592f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374381; x=1797979181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=mAnn5LNa448xxQnqIwckO8J4tYF6qmvj9nnt86CYeGeE4/bsPugKtDJOhJ1QOP/bi+
         QVcumvModJgMAifdM4DBS2maHO9UxMfH71Qn8WQsyn2/sPJwMxmYpIUdw1exQi1urwHK
         kx/IkVAaDHpgQF1u7ZsDBtSllle8wc/35r/PByVSXYWoGMtHnlybSc36LwrvpfbZ44Mv
         FuVP0tdTw8k2ffoZptO4ISxTGHtfx/gfj68CCaC6mTS5UQN/SN/uHA89QKyUMI3NH9qa
         LPfy+zWFkS/KBYL9o0v6gRXTn2/Kj3NZogNiPuHAne2jvgIqDtD1tDzH22MCd6eO2NyN
         W2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374381; x=1797979181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=ygIaIYXxf7SWR4Ys/0YjS6YdVRMd9+fY195coTKPGqPyxqJS1iLLjx+PRAGqgoXGYv
         jZDeep4u7cRrLpAX3H5GQlG1SDIiSRcBrw77t/IVlUHxvllGLTRTX8LWDUT8dWvnP/ZX
         u5UZ8zWrMeMenQ6rTuqPdiHINHFjyP5a/3jOh4i+KSxijKWrd6GRjdQBWUU60GO7i2Md
         5sY/dsWBEi1+FJbzoLEmaW4VkJBj8wMQuGuGoKwY3NMBVXIhWn8ThBKvqWllln2l4XNG
         IKzE6nSmy9e7iqZboB1alcAR1NcBhqHu+aJbnp2MY0Zxs/ISJOEmDOEiipsBESewV8m3
         pJBw==
X-Forwarded-Encrypted: i=1; AL+hErFUHz+Fr8eRU6vIcSfFTf+4dCr57oxLjqa/XDu/LByqiAjfyV4ocgS9nE0PogoF6ZrTs7igfg41LvytxY8Rag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJ0K+2FW31qDe4l2zUz4xYvenIuoCZBvL/AVFwohqjyhj5K71
	gKs7d7YA3PaLa9cGtjQqdOrL1OQPKGkNX7KSeJLg/9tvnWJ7ZPr8BmC3U89csyii
X-Gm-Gg: AZFdTZcngs3rgxdeWqTz7tlUmoa7br2alAEpQBBSvUEvuoB0IKpfFm1dhky9EXTgfr5
	gVAmptAMiZcmhOJA4ukAMGBB7FLwqlz2F2lgw3vmPt3bPzNRaT+7Rkjn7K/XeRE1rvBPXBZ+Xr9
	HrYqN+W/ZIwo4R2w6enn8ZFZaEzwc8u/LlSOolY1D25kV/7PF3KLdVqwSMLdJ8zRoNjsDSytytL
	XRMZJY7Q2E9g6jnkOSfYECUKJEJ2xljkWaGRITrKfZX8V7hBg9NBqo5jYyH1v93sBvRv/zBA2Y/
	THjOEzad2VGk77bbwBweq1ZLZb86nYLjKtc0R79rMExo9HVueDBiOt1lraJAWBO2RS30++vYn6b
	4HAeCCFruI4Rdw7aSkuFtSQvzzm4mQOWpCgNJZmlx8tBb2SX0ESFNDcmJUPP+QPawMwjXfPTFNc
	rf8f6lgWIdIqLg4whw/QPh4ro2RwoOjqHyuY/z0veUSSo27+dkv3XW8QbAcCZtbmzsl0yZlpj5o
	sCj6zTNHYqg6inUqzBdcPNh0Z5CNi+WvAt5655FI8TjJB/JiD9oaTntZynjesnvRNpXOs4z8coc
	IqhARDAHGgbVTclhRAtUyWBzgQM=
X-Received: by 2002:a05:6000:18a5:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ea7c946ce8mr544986f8f.18.1797374380800;
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1291752f8f.11.2026.12.15.14.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Tue, 15 Dec 2026 23:39:39 +0100
Message-ID: <20261215223940.179326-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266727@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-5-wafgo01@gmail.com> <sashiko-outbox-266727@kernel.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- The gic stub in the example has no compatible any more, so it needs
  no reg.

In v2 the binding goes together with the bcma patches as their own
series, without the driver.

Wadim
