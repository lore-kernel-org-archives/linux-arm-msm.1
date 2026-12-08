Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759409;
	b=FB6+nUfPOAW8516GltwmaDvXiuhgKPZrZ7qtlOZYVBXTFbyDI0SLbOdQLGzkFmQFPTep
	 7delMGyBqJZpGORg0QpkYl4NBcKN41hSR94RZ27h3POw7k+CIN1a9Rbi/qJlDpmSmsK/k
	 OdFB0IniAuDBoFeWB1d3l9DP+H2CiUrN1mXlxteVvYUQB7oW6wpJr16yMaWdVFfiRdJAk
	 5BetEly2Zino43wi3nQmsqX0xEFM15EDmgPjd2B99Hs1N/gpo7KTJ/ttcaQ4wpWnNLM60
	 dYFT2sY+Evk5IdUMnWszHKmX9SAncE5iBsusQNB9z+07Fwi+VKs2B8rrlKkkjJ3RRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
	b=JXGFlUfKsBDPycnqmsxxyz7Ww+0/5iCQQx2r98TNPd/lERdLq/XTWn8eY6B2A8C9HXbG
	 I6sa6klVTf09WeUmH8Nxp/ltSAZsp4REHliMx3F9AmPqMe56Poo23eyxpKmIQ+DSGe23c
	 0Ge7qgfDjcPAWd3f5ADUbhTys8vFg7ExC2NrRHf62h2d0RRkNpG5vx7gRtNILCHOXXq1w
	 lRXKUGClD4edD1MdAjJ3E/VempEc0nNHjJgrnST9OhratLgmCpQ+kc0FRLwgq8qD+hI0h
	 FGnGAhPeramvTXL3puHZjhYbA/2aOwgGAMMOGhwqvP8BfudqRCV69yOQXQ0MjqJXoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WfO5GdJM;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31557606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31557606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WfO5GdJM
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-943e8d35f74so25854385a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759408; x=1797364208; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=WfO5GdJMGW4+lp9W1iaRn/zlmAkC2JdtRpxGlofsYJs6w6JQSdL0/Gwh0SCC/aEUe9
         ewS78Ox76RhOshgDg2pWIEfN8fnDmjbuyH76Q8N+FO/ylbbRRz82fwwC0dFO0QslG8Kv
         PnC+zaDbHSLp6Fi6kPSSC3CoUnOp3RBDS/vBEWBOT21jybTPyDAS7vZwbiKN6ugnlH4l
         6Uvf1y1FlEnE2WK96DoPYFx1kRGCpOCCJNv3tAIGMOqVX9bMKoUSmmhp2vx6B7EOtuPq
         DA9h9rpCBnvaN6uHbxObVobvqIcF7OaW1GdcvmCari2C3fsMgTvsIAw/rfMgbcldBsct
         DJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759408; x=1797364208;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=d4pN8aBYJ8qNS4QTJebtajVy21Wi0WnkLzTEdTIfPQliv419FP5FXQ1F1TqljSFZeo
         rOsv4ZTVaZUaVELiWiDrob1Vj6CvNQcgG/iyrsDqwzVH3av3mTzam3YOIIkp1+BBZOYj
         R3XpBMl4m4/mWKH+ZuVVDBu3HYK3z3tN2Foh7PBH82Zr+QOTmQWDNb5nmhJ6S0grNzSE
         L7CmILsZ4ZlPaObf2ddQ2qQFc2Qc2y/h6X+KarGhPjDAZZKPgPM9PatOQSLx2XCMfh4e
         5uTnxDoIw41eXd+4WHYdS4lKZ2GUEVvDIrCMnzWh8EVQAMrDu2vLHOwkO7dzh+K1++m4
         KSHg==
X-Forwarded-Encrypted: i=1; AL+hErHw/xfyjbLWr/T9AM4Tmg4qH0klHfpPrbVQros55G2eITVf6Mf7+dGXUmDxYgwAAUjA6OhzL9xoUCV5oR3Q@vger.kernel.org
X-Gm-Message-State: APuU4Z9bGXj3B5vZP9685EVn7dZJLwjXkevVlQvuRimGdVHmreCH8y0H
	95ovBujZ4gCif4Tdx/ePxfza9IF+bmE+2qkHul7Yf+XvpWrsvPozLuhE+j+ij1W8hY0=
X-Gm-Gg: AZFdTZf+aq9XS53loNshPzPR/JcoqQ5Wmg5SC5kkWd87z32DfgO0avN9yIMPyeqrBWu
	GBgnODk7HrVDqmpT6peRhS2gWICtAl5gSXAuZGUXHRwlHwtx7mGakwuJWoEcvrRe5NfVOGyq3t6
	1rscE7cnMpjbdZmDgDYEyQfydpKnxBiyojFTKQj0MILsNI+2NoEsSEnvIdLMHhkQ3YaG/kNRO8S
	BFAIlgZQzO4nZm2NeprZ37kDqEe2HxbXcozQQHV4ZRa/PpskdJhq5FunLTM9l+A0ocGEluogIow
	0SRD+rtPEvZbFE76FGp4ULW4bZKWIjEthgcuLWKNhWzqsZpOcqBzfNQztmVdqu5EV1FqquCtEn1
	SDaVKfS0uABGnUPBTfWf+a1IKOMuFbKlLQ2x8qheuZL6NE969I8M9fRISovGXsnDcnc4XcvsOfm
	w+cgL+0h7Yg2od3s+Ueroi+BVhMhQyn5tzUDTPVsHfKLJMuCXQhE0YknOb3JYGtJgt8Moi+P2S8
	bhT431ydGLaosQ6IOMN4wRbeNXVYF+irEGyic4oD4yaSLqpp2zvsKLnOWtpe6ok340pJwxsc11/
	ycL3dtLpm3MIWlR1wd3EafpZUJ7zY6OtiDR1a8WgV/BXHQXvrfyHmEXzqtjIdcJ4yJZm+FksS9v
	4JD45Vgjl
X-Received: by 2002:a05:620a:410f:b0:949:77c5:a57f with SMTP id af79cd13be357-94ac2f55bdcmr108144785a.47.1796759407999;
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fcfd3sm4184985a.10.2026.12.08.11.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb1CQ-00000004g4A-3Et1;
	Tue, 08 Dec 2026 15:50:06 -0400
Date: Tue, 8 Dec 2026 15:50:06 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Prakash Gupta <prakash.gupta@oss.qualcomm.com>, praan@google.com
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <20261208195006.GA1074888@ziepe.ca>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
 <axhZfqgvg8D2Enkn@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axhZfqgvg8D2Enkn@google.com>

On Tue, Dec 08, 2026 at 07:24:46PM +0000, Mostafa Saleh wrote:

> I have been looking into non-coherent device assignment with
> VFIO-platform, and AFAIU, we need 2 things:
> 1) VFIO/IOMMUFD DMA ioctls to handle this case:
>    There was a proposal on the list to do this [1] which basically
>    does CMOs before/after DMA_MAP/UNMAP ioctls.

Yeah, the issue is the CMOs. You can't allow any unflushed memory to
leak back into the kernel, that could be a security problem.

You can't let the DMA read an unsynchronized memory, that could be a
different security problem.

It is not useful to map/unmap after every DMA either..

So you need the CMOs at least at map/unmap, maybe more, and you need
new API to manually do the CMOs.

And we don't have any obvious way for VFIO to do that since it can't
run through the DMA API..

> 2) KVM hypervisor support:
>    Series [1] had patches for x86, for arm64 it should be much easier
>    as the hypervisor already does the required CMOs when FWB is not
>    used as the guest CPU can map memory as NC anyway, so you'd need a
>    change to disable FWB in that guest, based on
>    kvm_arch_register_noncoherent_dma() for example, or fully disable
>    FWB from the host [2].

You have to run without FWB at a minimum..
 
> >  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
> >  drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
> >  drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
> >  3 files changed, 57 insertions(+), 1 deletion(-)

Show how VFIO will work and manage the CMOs, the driver side is
not the hard part.

Jason
