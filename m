Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.232.15.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869533;
	b=rsszW9lGaGxJfem/FnnuXjlgsUPclmtq26nOXV0tUJW2xLtSaYhUhLo8YRipzMNk0Bpo
	 aLc2TtyR9QpF4fNa1HkJdzkl94IsdRVSVRI+RkM3dRxBgLl8OuNB2TbI+7N6dSMnoswzP
	 /Stvcy6Q30SAW4Xq3czSEYMzy705cB0CJI8un1dq7A+07nIJX7scby4fIcNfXhFfQ4wBM
	 6iucLsryrVja783UwYYmW8zlXRXWShJ6RljCQ/5NS5yFMmGIRE+BGvfYCv1W3Mgsepg9i
	 Y+S+vuWDnHwAJ8XYy1LiRz/RaLJE8rhIpBrLWXEdC1RxS1exMyjpgeKdDV6PzOCXU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869533;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4or8dMQZnJFD5p4S+CfjmPYYwW6HZbzwI2dxKnRxUWA=;
	b=eP0+qrmZ3sH3CdGuyoe8oBeBQCBWMLiUfdGmbg58yGnWvNxVAIKmw1h5DWCT6ZzLmOCv
	 AVQck7TlEhoOoqHUO3iAGm5XnTQZoZfX4c0pDaEoh3iKiQs4HHFrK86BnwQcJm7ozyiht
	 TxhmgC4Npx80hX9DdoDy4y5fs+Z6ISRv3ftWR8qGvG/FKJC53Leg4sbpr22p/YTTBdo5c
	 aG4mN+LlhTx8behd9j5bHbTn5sLBclZA6qN1SMPJi5xtJKmc94SBDb74mBHi7OVTKX+VG
	 AX/G6svTczfH4f5tCDb8SUp39DyijWF87N/TDvZfhNAC4uShh1hedbcK8lxBy5Ks9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unwrap.rs;
	spf=pass smtp.mailfrom=unwrap.rs;
	dkim=pass header.d=unwrap.rs header.i=@unwrap.rs header.a=rsa-sha256 header.s=202503r header.b=MnMvorDM;
	dkim=pass header.d=unwrap.rs header.i=@unwrap.rs header.a=ed25519-sha256 header.s=202503e header.b="2zRNZ/4a";
	arc=none smtp.remote-ip=172.232.15.166
Received: from mail.unwrap.rs (mail.unwrap.rs [172.232.15.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD8606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=unwrap.rs
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unwrap.rs
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unwrap.rs header.i=@unwrap.rs header.a=rsa-sha256 header.s=202503r header.b=MnMvorDM;
	dkim=pass header.d=unwrap.rs header.i=@unwrap.rs header.a=ed25519-sha256 header.s=202503e header.b=2zRNZ/4a
DKIM-Signature: v=1; a=rsa-sha256; s=202503r; d=unwrap.rs; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From:Content-Type; t=1796869526; bh=4or8dMQZnJ
	FD5p4S+CfjmPYYwW6HZbzwI2dxKnRxUWA=; b=MnMvorDM1V1SkpDYsU6yRS66PfCW/B5SC4zGV
	Uzwc5wdl0umNi0tdRibm0u+mGcwiTrPIrWTGAri22H2Drt09WpzGt95wbRYuZOd8/j08yKe0UJ1
	2TFDXbfQRnX5btxg2eHGfoM/W6vL9TFP2RV1HfyRvXZPJ6x6asrbXkrgdm7gdltsQ7aisiRxZdz
	nj8s/80WWnJ64IvQS0CZqKxqgmWrKH+BN2mZvEIrwiMCRoOZTIZ0Vcc44hHCUKTif7C1kOnyv7Y
	0TvOGwR7lzUf5M3KUiZ7EwD63gRwPyJxfpbp2eUqA8Invt6F8eDCZDpumL894ITz15SF7/7kkwW
	pwAoA==;
DKIM-Signature: v=1; a=ed25519-sha256; s=202503e; d=unwrap.rs; c=relaxed/relaxed;
	h=Message-ID:Date:Subject:To:From:Content-Type; t=1796869526; bh=4or8dMQZnJ
	FD5p4S+CfjmPYYwW6HZbzwI2dxKnRxUWA=; b=2zRNZ/4aRsZqHXluqbK/qkuN/4qU+DmjWV6oB
	HzoADMjjIoNMkkL3NDspuGa5mSXG79V9+cYt8XIG1uWi5AICA==;
From: Cole Leavitt <cole@unwrap.rs>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	Chris Bainbridge <chris.bainbridge@gmail.com>
Subject: Re: [PATCH iwlwifi-fixes] wifi: iwlwifi: mvm: correctly check the API version
Date: Wed,  9 Dec 2026 21:25:24 -0500
Message-ID: <20261210022524.367971-1-cole@unwrap.rs>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114193144.ab54bc9717fc.I8cda260e2ef7aedd790915a17cb6832010f82aa4@changeid>
References: <20261114193144.ab54bc9717fc.I8cda260e2ef7aedd790915a17cb6832010f82aa4@changeid>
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

Hi Miri,

On Sat, Nov 14, 2026 at 07:31:58PM +0200, Miri Korenblit wrote:
> The check for the firmware version for the reset handshake
> was wrong. mvm->fw->ucode_ver is the major number itself.

I see the same problem on an AX211 (Alder Lake-S PCH CNVi, 8086:7af0)
running so-a0-gf-a0-89.ucode. The TLV ver field of that file is 0x59,
so IWL_UCODE_MAJOR() is 0 and the "<= 77" check always disables the
reset handshake.

I tested this patch on a v7.3-rc7 based tree (d398b041a17b plus local
unrelated changes), with iwlmvm built out of tree and reloaded:

  - unpatched iwlmvm: stopping the device (rmmod iwlmvm) logs "Master
    Disable Timed Out, 100 usec" (dmesg count 13 -> 14)
  - patched iwlmvm: the same stop logs no timeout (14 -> 14)

One run of each. This machine does not use an IOMMU, so I did not see
the DMAR fault from the other report.

Tested-by: Cole Leavitt <cole@unwrap.rs>

Thanks,
Cole
