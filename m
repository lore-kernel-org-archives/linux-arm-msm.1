Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594488;
	b=cbc1twM0IN4yPI0emWSnlKy3He57DXucZY3706d3V/aYK3Dtc59FifQOINxd2WiAQgje
	 ITSTO44QYbK92rWby4exycL15cdiRnVksLg1JObOlVXP1AFvkMWsJbeISrIPueFg8rO0N
	 0nZTFx869hWgA5rNlQtYxJgai+8brjyjAnpOxVS39BCDZF9WZ8f2mChIMmZInPRsFDhGc
	 OoUBttb1mJQGS/Dt9rzENpe5IOeZyrHuGPStMXHZleRSe5/YkOCFr21v+hQUoLB/i4awL
	 B5ehHfMFV+p0x9u21O8g0JQdYmsea0pOhx5cGFqq6mZqOzjyjEKP9t6kBvkW+kq2KMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=uwwiUIdkCmIOXUpTyF2OGueh6BMJ9T38v6bSw54dbYI5sdrqu/niuCDjz72459QvoHUC
	 H5XnwOVISlB5EHuiR36OoRcF1MVPYXIBQdCKCRiaghmEDlgxInnVpZHQHyVk/BvJu1o37
	 H/j9S0+CdnO11kW0VpiKpwtuDrHyA9UwiTYWjZtSI61/g5r63QE4ysTtaXqSyJGfiljnO
	 S9jNJkpM/hfZ2+wT0Swd65IcwkPfuhF5a75f08S9FMZWnuyidkSy+PypoxNG/OC1kpd7G
	 b3PblfdA2/AFEnzjWHTiTR6qaeE1g1+wGDC33Wtcq3T8OHmOQoi0NGLzJzOc31IFSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2385F606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2385F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb1bEDAs
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso2627070a12.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594486; x=1798199286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=cb1bEDAs9/YoCVdxTgndZmK5MC3yN9adyuDRYLDnJTn85+gFBEVxehPnSeg1ggg9QT
         gP1QwsuQEEe7FzyCmGVtf5yUxp3yZp02UZ3cwvB4ldxxk10GVk1bltNPYJ8+ZYUaunx9
         z4qWBp1g8w+yQ/74Dngj40O9zY4tjGPKtuTavb91RhYMl1wZSLdaHHKudtBMSDbi2Oxu
         dgOGtq9z6XFm3eWv8rRqBBLgK5PIC5IRgFcQa6L1SelGiGGkDbWYpGr+vuSrHEyMC4MX
         wjDO4hb4cgdZJmgibccIG2X+F/7IFLYd8faeSuLr27lhq2wZQ0170SOL2f0EtfOQhQxb
         Jm0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594486; x=1798199286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=C+r38z84bYwBdeKiomtqyhftrBTHNWif3a7pfiwzceYsd91RGpGDPH3jLf8wN2srnP
         gdRwPFJ5Ue+8mJRtf6qx4naG4iK4X1CGKXYm/OFoU0xoui8wWpBtMe0Tye5meUIq5WbI
         XFqJnixW4kLQW8VmTlAZX+ChqeRx5xn73kr6qMSqDUkVeSujEI6Fh7AEBaq67Sqvrv6f
         dnduBE2e5Ju2byF53YEhM0+c7WmoXP7dEf45jGZVbIcn/Ro5pTAu7DalhmnqMxRYoBIg
         MNhR/ROmTGl+x1lvqEAvmx1K+V1UWx/6r86jwcwWfVLM/8szYBqFChSDy2s2RSBs7x00
         oT5g==
X-Forwarded-Encrypted: i=1; AL+hErGgFYEa93QhmeN9LJS8zc01jUNP8/yK4RYrK0yP3f1S4u2FNNCGD7t7OXotPxLl7w86W5AMvCGW+ife2FQh@vger.kernel.org
X-Gm-Message-State: AB4q+uHp3Lz9zU24YW5OdaDD9UTwJWH8GYAXbY9s6XCoynyuE5Sa6l/I
	R/duu4n1q5r6wxvtuXI7a4uubVr96LTCkJ5NgWj5DzGg6cLg0sTVqjM5LmaaDpjx4A==
X-Gm-Gg: AZFdTZc+vnM1HA7ZqVgL9w3BIuD8v1bpktQ5KgUaNHiTz4WxWYwwzVsvgfbxIcIH1UF
	haaSvGgEntbafKjewz1lbjTohTcdQuEA2TBcSk2SqfDYDAA7pnT4otIV6wczM3/UWLahYe4Rk35
	ujOKcVydqvp4Pm3uFnMl4L45qPR3we//ZfPOjjG9oS7yQWyArFZW5PXWYHm9NwRFDJOwYKcSQka
	A6SXAdAzeox7sae4JXD+EUn7o49YSy8JviovkDz/6oJ6e9tEJwJ0ABnTeBP90b95Zq5NNKrQ0Lm
	UBiDtTT0P9PLJ1UBcq1vdmXw2ueHuc97vhRZpEOM+Dwpe5/LMU71lrJiskLFPPoM412qDObszVX
	lxu5/OqkPWRNuE4lKjtXrjsQZUvJGtKtTk0L3w6B7u6HGvHOiOo4wEucg/WLWAyr3SlhuxPWgVD
	aCvWjmfXF4vsyekzZWYVhJppkzt8L3AVLZLEG2bRp0kwjzRlw+voQKF9xERwDay5u9VKON67SlV
	mwUjoq58gtN0cMhMByONSAIGY8anWTNkLj4eBBvcrFg180ExEx+azkKQWSz4DThUuE+Rx/y81CH
	hi005wfvxzXENyuYiaZ34Eyr/QxfSWfBA9A7+M8nvkCaMzReFDnrYlth72utLqaa6H+VdDhIedq
	IS4xq50Qbdn+kC+fWjxKhfU7wveOhE4wfHNKNabbRhXlaLx2Kxj9DqMyHic7tyQHCLc77/RBrPE
	qVp/BsoMwrPw0pAaQvjXCBmDU/ZQJfTUTOPFI/5TmDoDxo9uI4nvTWalt9h1ZPSoFNyw7KJGVUe
	jTthBeL4EBOCzaDJbSWIBglnMr4xYloSNE7W4j1xWdovXjPsZyePJH2B+KeVVLGWvoXu+QlC1jZ
	xDc9/GdUv4BxKpNAPuPpFzRJD4siYStOTW8OHKX0D1I54frgcATeWJNF
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr3159062a12.7.1797594485696;
        Fri, 18 Dec 2026 03:48:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3814084a12.7.2026.12.18.03.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:48:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Fri, 18 Dec 2026 12:48:05 +0100
Message-ID: <20261218114805.1395321-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
