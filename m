Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671425;
	b=bnLdZz9n3tuQhUIgL+UO1Rm1LJHdg4gq1ANufPsbtHo/ZKQsl25gZ6e4JNoq1SZ4sr0d
	 GoM8vs/MEy/zGNQKIiVsD67Wwl1paQWNYbyveN/VmH0gQfudUjoUmPS2BVIWge+pq969/
	 0NTLBYOPZdiHdyeqkbTZ3dbXExmNDv2+Y4VZ7skDz2MZQGoV0kVuhWeixBia+MLKp9mLS
	 qM6zKZBOzTkzx1j2XUToFaTQJFRuUglrp7Cq94yOhPygIeIFJWosB57b1TkHmmcQzySBr
	 LGRjijCmaSHWjJsgo2hBBFIZ23JKkvO8X21x4OzYx3QjDtxYbFS8spG7HwrlyOiBi8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671425;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vPB42t7Uwll5JUYHtw5uwsTDOD6XiEfS3jIBR0YVARM=;
	b=j+sdlyUImwcu3XJZvYI0sgetiDUXw6mZPH0MtRVmHQqzojLerqWB6wQkzHgjCfeiwOHt
	 aSuhHhbPpV4wbOYjiMrQWKB+/nFYRmd1+a4CbnkWY9NHYfcnGUAXB8FSjJgaNnGJYAcvS
	 yUXMMtQVkhWhCkJNl/pU65XhWOwFDYHdMyRi1AM6eUBNb+4a1NyiLSE0kKiEtpCsQKbu1
	 yDSHDPRt/ZXXv/yXyvCTUhbhJf577/A7R7SbSw6CopcuQtM6ujSGNFGRDfNjTFoD/ikcu
	 Ym89Oy1ZS+7TCbxdyYFAOAHB2BXbGha8DWAUK2MFbizp6jr2xkV0Nc0rOew6TX/5qbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=UCQiYCDq;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6882606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6882606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=UCQiYCDq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796671422; bh=OpwZ45GSkMGFE8FkyWQc3LfTh5McGosn51OxX928uaQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:From;
	b=UCQiYCDqmbwZFB0fGZ07aMdrEJ03wnUiAVYbri4yNmJd/t0oPaIwUfehcJc65ZcNt
	 9ncoqfiHgE+vAM65cKwlcvR/4M0NaakNrxCJp8cNbuNeyGPcyvCZtZAhr2O7g6f6sL
	 OCPOi3FGg/Q7MEwf5Jg5mjxRsOXI7VP0Iys7PHecDdMj7K1hVA/eG6GZhQF0Qm7TOF
	 gUbdAAl4hQerTF40VTOYd/0U/VapebKLoFktgThSVBSc2UPkRtPh+amYWuwaYxfNqM
	 bUl/bTvim1bOcodOW0YYnaOu33L2HqF8aLO863uL5ig2tofCYKiljmWXCCLx80YEUS
	 w6ldTAXYJxWZA==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Gaston Guevara <guevara.gaston@gmail.com>
Cc: linux-wireless@vger.kernel.org
In-Reply-To: <20261127220325.8666-1-guevara.gaston@gmail.com>
References: <20261127220325.8666-1-guevara.gaston@gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: ath9k: don't check CSA completion on
 station interfaces
Message-Id: <179621957595.1174657.1973246795578338203.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:52:55 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 19:03:25 -0300, Gaston Guevara wrote:
> wifi: ath9k: don't check CSA completion on station interfaces

Applied to toke/ath9k-pending.git (main), thanks!

[1/1] wifi: ath9k: don't check CSA completion on station interfaces
      https://git.kernel.org/toke/ath9k-pending/c/2a37d6b7cd53

-Toke

