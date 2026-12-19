Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667538;
	b=Qr/bQg7KUy+/wA5zAN//x3pSC04abJaHJV07zCLz/rXM6b8MnRrUQAvN/mI/UKZoXz8C
	 tsJsKutinlvVsRAz3idmW8tp3+zB5b2anui4jn0FPYp4K/pkhpbMOE0qF6Jfm9jV5hPza
	 bgLBexz5A4NAMAY3iPKb7oErLuQZbH2lIHrYPT5AH3fdC5e8UD+u8idaimcD3zUbKnfBW
	 t2YSSYqgYqPahsqOL5Nar62ktKle9RxkK8+C8fRkf5rS+AmCOOtt94vhHUoxf2K1O4ihK
	 reF9Z+9Flur81m5WDlGQs6+FjdrRHfmKOoGlJQUaV9cM1wdhdW9/AEnU8Txo8TBLZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=;
	b=YltaGr6XAL6HCHBKiG2FV3mdjjncHdvFy6X07z66kSLoGHrApd5FPNoNBS8mwVLul/In
	 O7Cz9trXz6xOnOXXAxTquEIUbjnNui+KqaX1uT3o0U5kbvBAKaqBFErogD2UtZOsGZI0m
	 t7OhCMuE5fZFVAt+/JSMJm7t777G9Xx+xn+shVUL1Frjjw+qkPpvW3YqCftDfEgE2xtR4
	 vaQPPFad4W5rL8m3r0PKxGQRcYG2dpgDadGll5Omktlo9s+al/o+oZAGI784RLH3RTqxT
	 lIG11xYohj5cUxLuYhH2if6+QkLBniQ0Ee9tm0xyEBPuqTEg232kfrvqMaENdGRN8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o0FcDp21;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477BE606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 08:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o0FcDp21
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a574bffso473221966b.3
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797667536; x=1798272336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=;
        b=o0FcDp21lK+eWckiQz+Cn2ueBkR7gwkazeggVOr7KNK8bXkftzCcD/KhWiJcbEgc9h
         9q3I57wUpywWpLzVUu6jCRBTsnvpLjUcRx/04PYz/ex9YTxyYEA5nCXrIeOTtYQnGcuT
         GCwPe/B9ZC3YUBN8pthgip7n6W19By8WVFo0FBszA8nC7ST3Kfkxeh4xuq678oozHMRP
         rwA1TEdseuDDpcZNe2+RQoNFXDIAgWTIB624+PVea8luj/e21USZPqVu8xvZC0+G/r75
         Vm0Y57V18KFvuANIa8+PphYIAlw7G2Ob87ZpmOJES31v1L24UcH15LoNlonPX0wN+UkD
         EpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667536; x=1798272336;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypQnIc7uThT7dHaWV1WXb0hi1XxNEcVMOR4U7PeNws0=;
        b=CLtl/brC/lzwxYo2G6j8dI/LqoLo0ER8r+M4yJeUM+vwwvEPlPs9tG52Z2WEpcRKM2
         ocX4Dghm85oP39lrAjWzJmRVaCHttY+QO9+GvppuBMA4v22qufs6LaXFwwr9UEa8CAi2
         HcKvZ7YzdOY1iTOIvUvkk8+nF9Rozqh/J9qO7/aKW0flcoB+Y/R3DgU+aOKZknSVJtf/
         pLLQbK8Z6L0MvLLV+AlhHdjlbzww+JciLYPteTjKG55Dw53g+RiIfUvqKeWXjIfJteP7
         jce9TejV54cZcww6/CygIwQ44l88cwqmclBmXEP0bQNubIRRX2p6U+cRVT1hQkpFHN9I
         8RYg==
X-Forwarded-Encrypted: i=1; AL+hErHGIj5aB6m74F2wnjE7EADBJI2VR6pjmBFSQg6kp0LCwvUrWs0f2J7YbBzibhQKk4GnO7DdInAH/kocCpO7Kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEO4flD4oR3Tn5qwl0ZHB0CjGpV47Ga1hefEHjtl8X2LVSX3P+2
	cxU3o/bjoyrZau6xWloeLFFzZ1IJEzIu+jbnhr4ltEi0bpBO9n48d4DKNLSXqJDCAw==
X-Gm-Gg: AZFdTZcG6xHZdR8jmXTm8fEQcqV8OozghzyEKIHT0UmENnh0Ya3+bJgSTRBf2RCFmzm
	J9NnZ7BrwgoaKS9SAYla93duJvD5PVqBH3nRu4tDolLWZ6hp4K3F8t/puIRuTnCA38PgVkrBDdR
	SZHhxSS0qUn1Drr7QCL2UqwNd09ifGy980sDvNaJlD8Gdvo68jEOdSPbXPrpUN4Qe1/08Dmvuys
	3JuDMr4DpG46YQ07ahnjLL2dDwJpa/QcCDLzaQCVLzGkD1isfiyQ04a36RZPCVjjYpvQt+vwDWb
	zo1gL2F03IRPXSt6JLiivLxH0Bwp6f3YR5O8NTZhf9ZpdbzLfHl6SCbu2nOBrUiMzJ9R6beoGqq
	Yd4R6zWK2z4gyReeZu52GOlZGBfV1z1BqfH+yadiWBWdWG70WnDBkm2FnmtgrSF7fFVM9KEqSip
	ARaJMzi1WRT3jkhJAiBei7nvxLgWfro29s8lroJSAFEpDUxnmF+FFpcQkEgsdjHdqHiLvtr28xI
	QFMdXHVogUA9DwA6Phrdg7ONfi4qKb9R9W0C+H3ov7eJm+bKMzrEJYiMQAoAO8bCYb89C95ZCMR
	5PvXsS6gbjRZ5p9q6NERd0ldfM3zXDpNugQL5uRMSBHFeEb8ljkcPOSpZYjrcw54FUXhIhqkj4i
	lHA4hhQSygo+nd8n1NfQd8pLgiJ/9qGU+Yx2v4Lmf73m6+zAGXSr7jmUYSlVMCUZ2Xpse8FH5ZK
	JdHjdFPwYmj2u420DcB/8IEZ9H65EDS46Ynz//HDCopVXKzaflJmY0mHVw3ZzjyebpaxbDIfzPJ
	VnWorlwei6Vmo7ZognOlpqL9nh1q23JGL2jx115zF8ydiNDXEcmFUwl90m8iwOOnkPUYhYOCV6C
	q/PeSz6XjZ+txyn8ucg0p8wtXTlkRPHgCw==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c599c20ddf0mr47108266b.1.1797667536512;
        Sat, 19 Dec 2026 00:05:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm24325566b.63.2026.12.19.00.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:05:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: praneesh.p@oss.qualcomm.com
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on CUMAC setup failure
Date: Sat, 19 Dec 2026 09:05:36 +0100
Message-ID: <20261219080536.1283951-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 11:47, P Praneesh wrote:
> If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set.

ath12k_mac_destroy() also sets ab->pdevs[i].ar to NULL, and removal
still walks the pdevs. With this patch, the MLO one and 8/9 of the
DP/HAL series, as in ath/pending today, a recovery whose CUMAC or MLO
step fails ends with the hw destroyed, and removing the device does:

  ath12k_pci_remove() / ath12k_ahb_remove()
    ath12k_core_hw_group_cleanup()
      ath12k_core_hw_group_stop()
        ath12k_core_device_cleanup()
          ath12k_core_pdev_destroy()
            ath12k_dp_pdev_free()     /* ar->pdev_idx with ar == NULL */

> Use test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.

The flag does not guard that path: ath12k_core_hw_group_stop() tests
no flag. The next firmware crash reaches the same ath12k_dp_pdev_free()
from ath12k_core_reconfigure_on_crash(). A device setup failure in a
recovery takes the err label, whose ath12k_core_hw_group_stop() leaves
the same NULL ar, and removal runs ath12k_core_hw_group_stop() again.

> Preserve initial-startup cleanup and the original setup error.

For a recovery I would keep the hw registered and allocated when it
fails, as mac80211 keeps a hw registered when a restart fails
(ieee80211_handle_reconfig_failure()), undo only what the failing step
set up, and leave the unregister to removal. I have a patch that does
this and can rebase it onto your series if that direction is fine with
you.

Julius
