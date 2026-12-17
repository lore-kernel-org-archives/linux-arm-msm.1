Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=H7pzoIC4kGVGq4a+pAZyKYzs5uENseL9UTLHz6oWFaqQbcHhYbvMxs62Q+VjVDNW7e5d
	 3E1n9fedYNMrc5xAk2ZILWnaNAfd2eIf90pbGYim4M0vLD0jPXncH6euViv7YXJcauAJG
	 tVPwbUKwCi1ChXvwpVB1bXbg0sj6mw3fmF6AnIl9tDRBvx6renqotx9yxh+I3FNeKOn8M
	 G2Ctq57dqbduHRKdmCqGHrzwMD6hOZ/g+XrRW5poj/iQZKSpcNaMDkccFSg3gBaYuYlpS
	 Pm0wAwfuZWETT6kab1Yn7Nf9aDmgSvfmEMhld1lm2HbaHdzBcmegLVaBQjcs0+3ib9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=S1nyEr91dXQ0M979oZv+8nUxF0eqSNQFxxO+7G8qKi/Y/aqSCpc5rCoGYiUJJ6izjO64
	 80R0PjJPRD2Hf9dDigvG5U5AUlPKwAi+FRihOlekHUyN57N6fItFwvf+lKdJwBKDMLPUs
	 bzGvm3xQMFMe6gC+rofsnFoX/0Z54DetZS6Z/2ULXpPtnVzjlNFYVaVTgY+wMwt7kh14m
	 L/sjrlpJ0/Mf+2w49WP2rAOQNM8pv8/gKofKPeQOG+EvCwrESoM/3PoSqPs3rGMCy03J+
	 lG0Xa0Mobjr/nFXyjoCRtmm+BBuwgMfet51+a32gmGcxApE+5N57rf3gv4HlLFWycLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B42606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312137f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=cakHTqAoOX6hXCMC/Yz0a86nnW7oJ8cbLWJgncpirRHptUhVntny7NJIyXay2pnFCj
         X2X+ezWsp6N2yVfF6KQ7YBa5Vfu7070qSTVMUTzSouT1/MoYF8eq+kM9gSeLd/5eu5DF
         2gWREJR3p4TI9KXOoveTiZErtpGIVrhj+aey4bWehEVo3iG48b+Rr0YC7Ug37ITWQI/N
         etJUkwIIk95bSMNaA2ZrMbtmy6Lf9kVXi0jw5hMMUMYBWq7LBS1ssNm5NTWDuarloIa4
         YKM5zL0NWshkAj+E0OYYsgpeHC7hLURbAZNqtaYA71AJWdS/0yNLtqnFg549trMDExCU
         4Olg==
X-Forwarded-Encrypted: i=1; AL+hErFp02MJl5CYneFte0/L5Lf9GWwwf6HJeD/q25tmjKN+2ybAh25w021U7DMfErkonsJ90XC+WEC+bwgqsmHa@vger.kernel.org
X-Gm-Message-State: AB4q+uEHxQ09mLqi4ku0/bJ5AR+CytgfdEJqfapGQ9DK3bHyPC+Q/6tx
	hvrMV7HbU75ClZ3D4bPmOxVc3rG2+s9BHra9VIart0aB7+unlF07g4hT
X-Gm-Gg: AZFdTZckscXHrg6lhOmueGBe6+hnA0IB/UPhHQhLVSUShz2pAtjn74tcXjbkBmmw62L
	Ff4OqNSptcqQFTmVVFNBS0R6jD1rhi/RbijudnNMbPMs5fi6xI46/cs/TBmsKuwbOO+pMfmH9OO
	NlqQa8I6DxB4UmwOif2zvHc4orNk4Kh87iZ4TTL7PfYEi7xy8ScTHGIcbeI1CqKp5OhKXlcLUeH
	62C4oT5wOpZMjlt1pnuRATNxA2UBNtp70Dm7T7VIIzm9aLwQMJtaw3Y5gDrV9OJce6ZPaZvHxa4
	zQTut/Qy4aoHiIce8ebuo3nTcqB3mqTa2ivIe7Uxsu5h0Stdixiozh2spqyB8APydNO3zgvJdpY
	M88d/CUDGG2rLDIDfk2IB5eifP2f7sOJ2CqAHNSDKdPpsOb6gDrliHi9oii1KOCAoWaZVayY66E
	Luo9nntQZS51nSDTd5au4C/PiOw7N9fPo1ykEhBy1M2b4L8oCp6vdJViS8Pq357pwK2T4iMUOh9
	KiHHtaEuFdLNGNKACMVRr3hHrvWjpYMIAHg03bubaTJNrzI9L5sZH8EVRg4ADqb/t4McTD8r0AO
	OsBKHB1MwG4om2xaG7pysgv4yAAHnYWd+cdLQTa0lV7r6TpsPoc0zpiN156w+Jl4iR8V7Y8JP7g
	o28Xj1xINvB3ANGh5KD4fExQ1e2NtNoans1yffbBtNTd615HeHOZXKecGOjCrCBtObibndpl3Rj
	tVo7KbbuPr1qh+0g==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


