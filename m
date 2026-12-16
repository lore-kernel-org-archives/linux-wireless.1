Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422907;
	b=XRcJytu+2Jq1Afd2qaz5Jp73sps3PLNbs6uTbgi07MeiTaqSSK8hS9czLfjBH50nZ+Lo
	 sSN/eMY6Y6aB66eMMJPzMG8Oxj2jQAaBKBEyKhYQGMUexI1TEqdpROCqOBVRrCxL8ZA0Z
	 9fXz++QIyAO3n0fN/DVSBjWxnyT/ZgNmWJvkUDBueX1BenMVYYCP6oyaIUVfOn5G6CJTf
	 dKvT3wfuljqtSllCe6M9vAzDUnMtVFbTpq8fGsPjy0B8lXlankOyEo5hq8/KV/qHXh05j
	 ItKOT14r9DttKdxsbOuWTXAscuGFPzrxeMlc2EfOJE/nyGUo1NSNbKlPTesudtB6uaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422907;
	h=DKIM-Signature:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWmEIcKr91ODvf7M+q6jHkdyw6qGd+QhpRQOXYzFGIg=;
	b=p0/vNJZCiCRynv8Z2gyNbnp/CNs2uoTSUMOWfDLcPEjmJmFica2EwdkKgDLEBhFaS0wv
	 Sk7LAU3CtKnDln8z3AgVHZX7REu7dWGnWTSDoKkxsKKVQMTm/lMf58zVj+ywKDH7LPFv9
	 AWquMiaXo/2BHdCgLUOuT5nmzKPfZmsjk9mIlHOSvdANUFszV1iplxtAibykzHSjr10gF
	 rRG4l9+4guzWYeIETZcASEt/6hpfCOt4Ib5KwDde8e8y3CzlYKOn9rbRJOzwaEVmCB7aH
	 0xcasCl1DIE5KU5jdRV3oCIX7g63nU56V5qcg/KhVwtGYjmdLj5ToITdx+3LVSU7Otg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=FduZciEd;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B21606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=FduZciEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:To:From:Content-Type:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=sWmEIcKr91ODvf7M+q6jHkdyw6qGd+QhpRQOXYzFGIg=; t=1797422906; x=1798632506; 
	b=FduZciEdeRL5WVua/j+D/ZFL5UhnRngRR+lnoekOTkyqVEmnUnYkmRkhThgcypxp0nI/mwHlkVN
	60S6N5l7iU+fjj+Yv7KHkiF1UHk1yw93EmYoFEmo4HSmOKC/YjbB7+GAdUijFY2RQrx7gBV1subRr
	AU1jooIMmS6lAeJr8CHlSCCvO0m1qRIQiDdXXTSQgealvvzYWK5sLv+xBrvw5oWNRrEFH50+DV+SK
	JbFA8hLABTatCRXK3eFz2EYNIyk2BmKTuq9d5hKfKD/Wp6y2FO5+621B3lKVA6Q0LnKlZl/ei0A8b
	vbsYMYJEZCB39kBLKBBx086tF9l0qAFWQxkQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdno0-00000002aom-06eS
	for linux-wireless@vger.kernel.org;
	Wed, 16 Dec 2026 13:08:24 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Subject: [PATCH v2 00/30] wifi: mac80211: unify frame queueing
Date: Wed, 16 Dec 2026 13:07:01 +0100
Message-ID: <20261216120817.121243-32-johannes@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v1: https://lore.kernel.org/linux-wireless/20261102203831.1058362-32-johannes@sipsolutions.net/

Same cover letter still applies really.

This is
v2: to address Toke's feedback

johannes


