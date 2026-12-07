Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=w8AbQHhLlOXTrXJLwpZ3EtMJ6brcx7jhXmsyt9veuSdf4ciO214FdbpiBkhsZrXvC95G
	 NDhXEPdKjTZAdzBGmqRbKEw76Ll0vgmKr3A0KKbJC6iS+MnIKtlkazcdEwtDwdVQkglYM
	 PD1UKSMUUzioRNpHi4/QVpdYjWb7uHklOr2Xkg8EC6Mf69kaKMgFhOqseIIN0krKUs8pl
	 VpjPLt1+vuyDzlyliPJlRbiI6EI5pc0bqrMwsRLrrGbUTcf26nq+vhEprXfapZynQBv9P
	 igkGJZcZa7y6jtbqLXRLMx5tvFKEwZH075D84/vlTjpY1utToD2/IPHC0Yk+uIMfW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=oe/3H6/cGDZ8w5DdNg2PyxYtQq7ToxIHgcKJMt/sVkXPs2T9BSRE/vE9U5pJQPDVKJPz
	 J2+1LG9GiyekGRpCDcOySHgvXn3Kd9kfaqs4CDsk3G79ziJopLZ6nhGaBPFjBYuG/hT+S
	 bt4y74K8haL6r852f6JFiYv7HoiNVNhW78HXQMuFKZ+4bhEny7BtROHJjzurCWMVActLV
	 bM5BFwVY5l7jln699gJWhPq5mck88vLmJ1BT1aMH2q5rY/ncOX/CQP73t1EgOMj2jsOYJ
	 6iZh0CG7p7hPFmOKhvhu69ze1W6eb28kJx2WLyoKXoQstzC5PLwp9jMDXWpbgzyzGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87062606A332
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87062606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d59aa5d2so25644736d6.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=gFtPqjmv3KWMhCW7wgLZvLvxrVQnpjcLErdqlZY8wnqbpYApeffdBReM//miXW1bVq
         CkX2RRFtUmeysMKw1hZWsB0ZdAbAdiboKNZUG55G46n3NvlpO2pCyDaD3NDtbLZKq/eA
         QP7SwFrXEIaVGT9fJZSKwhDhbD6ZN914A7T4dvymi9A8OoyvtFofE/9YIdc1IqRmKxaS
         l3VdHPG+k32sj8CeFLwSQqhUvJkpEA3Wy9ORvnqCNwdw/gXkjkK6QYMaiZcmY0QfjQh1
         jRlMcl8AOB64DHJ6wsi7D+F2Q08jSmI9mZtbE3Ll2JOOoYjywU55wpWLFg1BVv+F7FZt
         sV4w==
X-Forwarded-Encrypted: i=1; AL+hErEMl2gNmm3iq3AVM4nBNkIjWVUJI93XZgthHFdi8aXd/YnhqLlMNqeDPlkmq18faw4MruwkDSKG4pZ5+gnxCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFB5lRulrVPKvSHFudh2KfBBwLE/FucOczLyk22F0z1O5dIlwoY
	3sFwrscmf1xBlM8wnioPONgD0ngBgy/1l/ynHdvVPVD7KPMSYkP5yPzgROhgxPDElVE=
X-Gm-Gg: AZFdTZcqe9tnikE7W+5xXs3zpTEJMpVUe6BWPLAZngaeajCwCHpvZWd3zBcLoBx/O8w
	suf8sjb/A/hlFnAAAJ9Cl67Mq4l3rbf5CIOAhuTaoGfL3AnhzVLvWLskFRgP2/dcDw+i4QOfkRJ
	g/4w+kAn6OKByaNkczQjstNZRr+DMO5fk99KnQUiM8AyINBkW0xuSLZx2vVd851K4/4aACPMcMv
	4i0fBlq2PQWJT8pKkRO/pnEiVlHZCe8Aylq3vNvYBJO6y4wf7j7T6R+OViY8PTOx+KWqersuZSP
	ysdDA3kHX1FFqk4OmFVHbiMmChPaFbs/B15aobPODoEVNHzWaqV/Y6zVIIiYVNSt/bCrJIt2sm5
	PydR8xMhE7rIBb+tV1P3L1s65vS8P0+QLFycHo0c6SNPOUN8WYRcqRL4SFc5IbPitE23E7Adauy
	bMHzU+hslmWwBIemDTIEyy/YWVfVqr8cLcTob5yGoSd4vgl7CEShcC3/Kd4qNoN4BCeCQJguoQA
	sNAXtvSp+cSSI0kOSz3xOdfs+cDF+wK09ncssd50dUmw/tE9kIawCWBUwZuKuNqucRNNee95dyL
	A29Z0+J1xOxQvvVHbBXczcjUgU7HA2cE+RqyPaWQTwdZfYJkwpNNl9cjqi2cOGQpN4GKfBZg37v
	wxRAoEb3SBtzdGMSVfWDY5Tc3R68pIdQ=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
