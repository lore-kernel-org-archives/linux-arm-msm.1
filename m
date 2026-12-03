Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301375;
	b=CRH9WDmlozVR2YefbeF1Z1WYdUwPQ5teeBflNydOS6+wsXnI/fNZzv7jYjVe8kmqZHvy
	 AgNr+CUfRkgaLq6gU4BZwgfgJYyDAtHgMuTPeyQ0D8INOQsYgI5c+bSFU8PKbbCj8pVdl
	 nQMSUspusciz8UeTJxT2bMmkweh2uEweS5Z5ZAj6uRYwkMxawjUrjw/bvuDUXiZIJGfnM
	 5rJ5r7J8AJYfzukUuCtVpzAoNjcEnRtdiGSe1eoI771TDlty+ZUk1B6+ynvLMZ0tErSW0
	 Pv5yG+REawqpQK9IiWVGGpBWh8G2P+Cv/2Zst9UMr0OEBGXThTesdGp6oDUaWqGDd8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301375;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=ms5OKR/9AIhlpNhxMilu7C3ooLqN9vd88Ho5bTAJrwE=;
	b=XP7kEmQGkWhiMtvtvtMvXwYwQMB9ofdVaHzCxd+K9F2Uk9yYT9eqNTgeh8PpGGF/8/HY
	 TQ7kklJgTLpOLWEJIoddkfTyCiItuURoKtUPAKjAQOpXS9q8oWLKma7v1DkhMzDD7EMD7
	 86ZV4Iofs0FZr7vjOV0moBR00wLq07HbMGMWmlLD/0DvE9TucWwe8ykNkqEp+6UEecdEL
	 j+jy3IS9ckTGMikAYbibBy5n1M7sGIXYYWxDQpLgi3nnRPBlPWsSFI+QopixtU08Q+Y1q
	 KHDobQ7blVGHiWNPkFNUJHX4MDMbqU2VeU2jRC7wRVCkUFs1JUhP3bMxO3TUs5YmLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=T2zFMyAd;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD91F606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD91F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=T2zFMyAd
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203123612euoutp01d2a5940406cd6b4096ba3e2b253135d4~tvpSt8tMH2130921309euoutp01T
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:36:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203123612euoutp01d2a5940406cd6b4096ba3e2b253135d4~tvpSt8tMH2130921309euoutp01T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796301372;
	bh=ms5OKR/9AIhlpNhxMilu7C3ooLqN9vd88Ho5bTAJrwE=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=T2zFMyAdLa+xyaAiBEtU1pG7uPYyHuUqeNhlg2K2osTAC/l7bAfhKybSlEVLYMmsu
	 kRKymSVhnprxV+FMzOVdmS7R3oSgRMSV8UiRdm92tTNRIK4YX3HE2DMA/fRdflKShe
	 EPDSLTpWlppu1W8GJtJyajqddT3vognrEva/PpQ8=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203123611eucas1p26d86a7891600360029fe938c8225c567~tvpSBXArR0426304263eucas1p20;
	Thu,  3 Dec 2026 12:36:11 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203123610eusmtip16936946e40816e636470da1c2de81832~tvpQ3lq9D3160731607eusmtip1-;
	Thu,  3 Dec 2026 12:36:10 +0000 (GMT)
Message-ID: <8e78d465-78ed-4ae5-a34f-a3a31dfc9d0e@samsung.com>
Date: Thu, 3 Dec 2026 13:36:09 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
To: dri-devel@lists.freedesktop.org
Cc: Laurent.pinchart@ideasonboard.com, andersson@kernel.org,
	andrzej.hajda@intel.com, jernej.skrabec@gmail.com, jonas@kwiboo.se,
	linux-arm-msm@vger.kernel.org, luca.ceresoli@bootlin.com,
	maarten.lankhorst@linux.intel.com, mripard@kernel.org,
	neil.armstrong@linaro.org, rfoss@kernel.org, sam@ravnborg.org,
	srini@kernel.org, tzimmermann@suse.de, Hongyang Zhao
	<hongyang.zhao@thundersoft.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261030092527.131154-1-hongyang.zhao@thundersoft.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261203123611eucas1p26d86a7891600360029fe938c8225c567
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1
X-EPHeader: CA
X-CMS-RootMailID: 20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1
References: <20261030074518.516993-1-m.szyprowski@samsung.com>
	<CGME20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1@eucas1p2.samsung.com>
	<20261030092527.131154-1-hongyang.zhao@thundersoft.com>

On 30.10.2026 10:25, Hongyang Zhao wrote:
> On Fri, 30 Oct 2026 08:45:17 +0100, Marek Szyprowski <m.szyprowski@samsung.com> wrote:
>> lt9611_sleep_setup() writes 0x8023 = 0x01, which overrides the ADDR
>> strap and moves the chip to I2C address 0x3b, and then configures the
>> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
>> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
>> becomes unreachable as soon as the bridge is disabled: all further
>> register accesses NACK and on resume the bridge fails with "power on
>> failed", leaving HDMI dead until reboot.
>>
>> Skip the address override and ADDR pin setup when the device sits at
>> the low-strap address.
>>
>> While touching this driver, also fix the misleading error messages in
>> atomic disable path.
> Thanks for the fix. Tested on RUBIK Pi 3, and the patch works as
> expected.
>
> Reviewed-by: Hongyang Zhao <hongyang.zhao@thundersoft.com>
> Tested-by: Hongyang Zhao <hongyang.zhao@thundersoft.com>

Gentle ping to DRM bridge maintainers...

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

