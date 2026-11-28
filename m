Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908373;
	b=G1d6lVpy8T7taXhDfv0iPpd9om2gICj99h8aBDkHr0snvMzE7plwXeDWGOQ2EakFrFmh
	 qEhyK08V9JZ8glzGRpbTFz83TyrI4iqJq2vNJUWcBfUuC7bUYIuaD0UPKZVrDKI99356n
	 pk1Lf1GY0Qds2sT+MHOY5ovCSVhVsiVO/d04oD1e7MElsc/3vGyg3w0zl3WPccjI/1j/F
	 tyAILcku3G3GdUrneMhAdO4Uzc6FqeGfhUonouXtCsbs5YqdNX1jvq+80M9V0wLGC9xqg
	 nInIoCvhjK5yA6yYcsAIz7Fpuo7Ixn362vwB3wPMlIg5k8HWpsEDE9oXvBaHFH36Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+HVTEyXND9gMU3VULy2GRBh2eUoJOeraE2C2ECFCquE=;
	b=lsCMPKX2dfTlsQLCYtOJTtoMVgRPZFAt/Hg9OFG6DiAxtmgaU7wXYj9SLabLrbB/D8Cp
	 5YX666asi7QNewiqjxcUqVVGlIAx3Kbx2O6XC33VqsHRRULuAdn1pXzvmHNc63LBBBpw/
	 uaHRh+f4IuUUjpiZ4EfxU+zPSRc8fdkMhtqysYBlY+ANevJHgHbl91cN9FMYSw+/L4BN1
	 ftWnNE29S4/u/4QFNFr79q9UASZrrsjWCKnkYaQGP7Z/x2XIWfH22qz5kt2jHhySBOz7d
	 +k2YHPgl74pf6rXLB09cQwckSkQ43Y0i5RW1PyQhCp5/IswrTcwecuS2eCvbcBAqW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6c6ABQ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ED9606A31C
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72ED9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jn6c6ABQ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862d919fb1cso4483307a34.0
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908372; x=1796513172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HVTEyXND9gMU3VULy2GRBh2eUoJOeraE2C2ECFCquE=;
        b=Jn6c6ABQm1Km0FzjvOvjTMbrGFbppSPOug7MnHfFg5I0vO3ksb6Jlh56HrZptelokv
         GusgtX1IutrgNErJL2ZyOhsUn1hHTFqyNg0YmMYWLhUAUAafmHwmyPCWBLXaLvRjG/sW
         5KhKvOCUhqngqdiBRGtgq0JhLRbHIE6x5VfU9L8sLUsh8bBnz0LcW/nM857YRdmTEyHH
         JxTL9xZuIArZPcr9PxwaURnpd8sHa7a51RHvfssf70lbma7IBrvFK7JU3EKtwuKgSTow
         pBhMcaodO9qI9mJbasE/HDQBdhCYMlZw/0TLtyG3Uyq6TvVcD3QVKRWXQd3vylTZi9pF
         1K1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908372; x=1796513172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HVTEyXND9gMU3VULy2GRBh2eUoJOeraE2C2ECFCquE=;
        b=O5lhPW+5Yl6Z/6+2fy2DYX5CLiwUUiR4GhEIOICLTx3eltlY0WFg7MS5DFqLjHrOJJ
         /5ZGxGkHEdH+rVqFOk4sSElbI8u9wfMFLV5IsEem55kUeUe8KNCvBMxbU3WrkSV1Ra1x
         uegQ70+P6iGvO1Ml/ek5CZZmzAdTSVXNqNotnJqK9gfQvMuAmmwl1Fbem3uYM5RP2eJK
         rCKsx2M9cL+uUuMNzrxEzHsju0fGjyANy+5/hVbdgn7seHeMj7fytlMg1iDBi8rTYgw5
         TitHDgTEUCxC2Ck44p8gC6O6w3TngddpyYAeo0IRJIfHF4jSONA7J++bBcmFz8wvYQoa
         RirA==
X-Gm-Message-State: APuU4Z8Z0txKGdfMgWvCJTGXSxvscZkqJVg+hXWwptLCX5ihQfa6vb6a
	LgVVcnXTHFtAlXWJWXENNHudYWR+W8DLdY+hitvePcjLIY3lKebm8b4OlSnbHQ==
X-Gm-Gg: AZFdTZdLj0gUAY/ugOB+vywZ9Cg2964w5hqz42p5Etd5yISFvI8pGGgHyJRxvN05RDM
	zXp4ldTnrEMxDnCzg2UsLB8KmZuF4a5sTmWWjFqxiCGWG9opOu8yrpE7iATKmjCi++uTQ0amL/r
	IBb1KF8FxXH41isEVkLCJZdrTGSPjEtg0qGFC2dHngYwJfd/cLqk2LJA+Q34la7HuHHavju9bPh
	mhaI4rVcErkinuV+bgbPx1Iki44N8rrjwNULT33cjpUovtd2S8sji+E1x4gKeqS8Q9kYGQGbLzU
	9mCFl0/NhVOvnl9csBfk1dkRwtEDhEVidAn69Ln//zLZG4zDBPKFRtGan+X0/bbHH7UajeqZZpK
	5chMibxQvn0oZ35gh6Oxdl9hfSfMuv6rAKppB/uIbCBXmdaWyo5AKijLPW4EXat53ojTIYkI3q6
	IyzsA+HTiNn4BYTyH1hWXPdu3fMuScGPcYnsJUrdfVc2dAh6LcGjE6JZVgWUDUj9HD/kG93zXk9
	O+dQrNwB8EoJR+W16lRVoDCSL2bn/R0H6jgBi8Fvfh+EaqdWt2j2vEpl3QCyGl0G3AhUzKC5wcC
	tSFe30/6QyrB8F8srv8cRA2xcehbXLlRHZjbYQMp1fGuzQVBIyIx2Gv7aT9OuyKXd17S4fFECVb
	3dNBAxtLjXaDssK2rLNXJxhV1JIGZWgoNzfsPDA6MKoGHyyVwB//zzcnLKF3uDBlZmo5U
X-Received: by 2002:a05:6820:c0c4:10b0:709:f34e:e46e with SMTP id 006d021491bc7-71b39299164mr17399899eaf.1.1795908372347;
        Sat, 28 Nov 2026 15:26:12 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm26567316fac.17.2026.11.28.15.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:26:10 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Heiner Kallweit <hkall@kernel.org>,
	libertas-dev@lists.infradead.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH wireless-next] wifi: libertas: clear priv->mesh_dev when registering it fails
Date: Sat, 28 Nov 2026 23:26:06 +0000
Message-ID: <20261128232607.849415-2-oss.patchbox@gmail.com>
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

lbs_add_mesh() stores the new mesh device in priv->mesh_dev before it
calls register_netdev(). If the registration fails, the device is freed
but priv->mesh_dev still points to it. Neither caller, lbs_start_mesh()
nor the lbs_mesh sysfs store, checks the return value, so the driver
keeps using the freed device: the RX, TX completion and multicast paths
dereference it, and lbs_remove_mesh() later unregisters it and frees it
and its wireless_dev a second time.

Clear priv->mesh_dev on the error path.

Fixes: 23a397ac821a ("libertas: add lbs_mesh sysfs attribute for enabling mesh")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only (x86_64, LIBERTAS_USB=m, LIBERTAS_MESH=y; mesh.o is
clean with W=1). I don't have Libertas hardware, and register_netdev()
only fails here on an allocation failure or a notifier veto, so I could
not trigger this path.

 drivers/net/wireless/marvell/libertas/mesh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/marvell/libertas/mesh.c b/drivers/net/wireless/marvell/libertas/mesh.c
index 686b2e18a0e9..94e346947552 100644
--- a/drivers/net/wireless/marvell/libertas/mesh.c
+++ b/drivers/net/wireless/marvell/libertas/mesh.c
@@ -528,6 +528,7 @@ static int lbs_add_mesh(struct lbs_private *priv)
 	goto done;
 
 err_free_netdev:
+	priv->mesh_dev = NULL;
 	free_netdev(mesh_dev);
 
 err_free_wdev:

base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.56.1

