Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=3VzjK9FNfZpbkvsLyo7MnLNZ7U+5oVHoMGpTjzf7BHWKi7pH399DQHbPfMvAfSBhyY8C
	 yOtcvyMQ+tTDaN8Z+Zmv/DmWi/EuZRNP5XiPwTZlS4ncnUEHuqp+EWNV3IkxEYP8V/CyN
	 +DoIcoruSCnRAR66AMxrbC1QQFpXfnUqTMyJPXHDcNcz5Ga+/MeWCBb5NvskiKSB4h7MS
	 zDnd91I1RVRpsqEBuGwYlvNjtBMsMA3h6/xilO+htjud4iLhVQcKwJ9Y6jts/AGJAOnVA
	 5M2XzoqJ7A4ac4AfQnKq9dNNwfTwzM3GMH2BnzNFDIea6F9TTfyihpk29Hh11lDgAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=eB8+7dlI9naydlDbMIZI0dYA212bAWuyG6ve6FTh+dhUalDmgCcOd3+jTuwu8o3TRvf+
	 O5D7id+9yQTakojFa9cXik1Yn75Lw4H9uKj2AyZYrLx4l1Th2SRbp1Hz0Pyq5MWu/N6HZ
	 FM7ZI/lvPoDgdufoU4rtH+EV4AqxXSXYZ/w3bfM6MiZqebenx3qL9Iagogkxzy0d/GtTN
	 d1UEAbikbm9bcQ1FELNDJusfRkoRoiZq/pcSNv0XR7zrIh6Jiu9pgEg6U5clWULtpzZsk
	 TbTFPgItgT08tXowU7hWkIgEsOwAiSoV/X/+3oUtm2/zi7ww78rOx8qBZR6u/xmZv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE70606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE70606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271460f8f.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=BENC6lDUdXiu6ICDWGk9N6+gdWODxm1wF/NVuvdWcZHSp9Rddir2Q1LRIGrgTNSQ10
         UeFOMbZlON6yEs2L7Kyl1MzQRqEdpzt9TznIu6OY7cmxzs9FKMW0RBXaS5r+x7GOChQW
         pbXxLlw08koEv1cqeTqA0HLH7fRmp76cDnVlcYJL6Q28+PhIBJXO8G49FE5TmCN7IOq0
         +c6fZvj33VbCnnaV8FM80JpYYLRG+T7ryD5yGSACdaHo5hgljG9vKyRzxnUA6v64gQd+
         Jv084m7+E6260ln/9kV2urynNueSzHS8SVmO/LYPEOah+ouJ5aLkX5g48UShvr8e9WFg
         dBig==
X-Forwarded-Encrypted: i=1; AL+hErExm8Zg4fjhLJHjAm9GFLCYHh6C8IJEjoycSkSPRFubFr9+txC0rFgFzME1iIybOnvhI+znzM+lw5qOndEQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFvTNiPiUEH7qNZaAn/SALPTal5ObBPOaFQRsLE4UnS9yuAAqZL
	x00BQMW4/D3XdE5C9X8fT3Xy3Yg6XaNAGPli7tE4jYnV9a7kneOi3PYk
X-Gm-Gg: AZFdTZdI+D8/GycUDqv8nK/SXHoLLzh7vQ2/LkWshWYmEcAncUCb6de6L3jnTom88fv
	zcwQKZmaPYxjoojWHWbc3Fqr8aL8uiuGjhJV5T0XGMWCefiJpzV3m4z5L2OkzhI6eDrxiOGoGC2
	XiyFZjXMCcij5yyjdEswqH0L6ANfjaUMM7pnhn+XOZ1AeelXb3eb+OfH3k4dUgOWDUf+56nLS1Y
	vqruD5QWPAGtGUleSk2gqNZiLqFTebV8eKUWVljqnqOIy/Wfu7GrdR9WZ8cAB2fJgiu1mXkYDhG
	Z4oblHf81J6OcD328fjxhRxhWKYFNfVBe7ldzxFF3emQqd2S1mD86fGxvag7r/EkKKDmxTM/8Cy
	rqPuJREY5YZI9xwKmy/Ejp5L0BxQIuAY++AbpPATf0h8JY5IqsvBgklX0NxHQX5eDxb9DKEgIFj
	EnJ1CULuGl4r9sd5JLj4UP60vlnvBSYTsnXx8GJwCySpqjdid56tXpseNUgELtTqH0CDLj8r+yz
	TB8B+fJwUOPfsIzUn4anAJnqBFsGi/AMCnSCVkL0bRNRQMAzo1F1T8ZsPOkI+JILA3weEmkGTcX
	HujgbKxzMnzQDAE7Y2RYN23Nay3ONFYLHGot2pbIMDqOoN0jg8gqtopfBiIlArYeGPaZNaA8zIx
	qPwMSSeikbXqwbxnTnwseVmN3rmVifgCwbQbZ9qyCmscEfFC4TcGmLXO/0pWK3/xb9SkwqBxtxx
	MO7T5mu8BcBiWATQ==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

