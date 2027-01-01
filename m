Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842078;
	b=IcYiXlCPYuuG+C9oHxddP5hsTEJZjaiBonx5MXMMY1IN5rjxWzAcvup7fXXqYVYxqBwD
	 9GmYqEYq0llHiBLuZzfC1laShrFb2Rws90wycaUKLG384Ci0Z0ITN+6lLGN23gI71CxhG
	 NbvxmMGp2yDiieL327OvXmBk7PbuCISoLMVOkPALbGbupBI9ujtzDMN/Sx60jiFaJcsjR
	 xKSSllaige4NKQ86uPlhemOoPxgldRmcSjZlszvahyKVflRaf8IFIp8DsA+Qt/Zp2Oyqh
	 cxJFgoC1LbuJXnZvPE4wMLoMdk3qre4gJ4h34+TqCard+Ewf0SEx73jmotRZpQUe3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842078;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=etCW1L0dksVl/f/QvuGWmFqBh5lG+TmZvEIZnAW0020=;
	b=H8Gw5onHBjn3sLW6A6bUo7tcaCxMR/6aDKUM86MNi0EqVqNegw1urjnUq0AAophLkbk9
	 qJD1vESTZmHhFP4W4dcI2PdGJgXAlevgENEa5ImfChrWWXP5rXy4V+O7wYp7IjPRgsm9b
	 6/mcNrHPdx04Gj5DZmilpiljWiMQoeOQEsAGjlDSpGCi/16oPvGpDf8HxVByhs4KQe5qA
	 daDDDiJ5ur2dsgmOkuF1hDMtNh5BxzrMqz26SgaQmn6cQ8BekykANETDZ52BcTX9VK6sz
	 W/TqBM/DNkJ0kcT2LGipn7QlaSfZtKtUwk2HEB8JTEwfU9JIZ2zQsVJLGQ5imUd42RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KU0WLLTY;
	arc=none smtp.remote-ip=95.215.58.50
Received: from out-50.mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A71606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 22:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A71606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=KU0WLLTY
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=etCW1L0dksVl/f/QvuGWmFqBh5lG+TmZvEIZnAW0020=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798842075; v=1; x=1799446875;
 b=KU0WLLTYnjCBlaA1ufMejC2m//WfPvw4oVU+9GkZsbCPQS/j6WywHfV+LEyz586UtkKW20Ov
 NJmpmzC4F62ehYCZluFzEmb/bw242avgvefOUisX57LkXLsrxRPt4YGSpZVZTJ+3jNMQDQoTgdr
 6h4v86fu6QOZT9uPI9LAtYl5SQR4h8HxJPyaSkilkFrNHqEs4FLF1luOms2kK8nmYueMhSD80qT
 nCQ+yFa0l6U953SSP+Qzje+DozQnBsqVjhXQ7Fm+a9IpKcsIBwIAl97l4Bfu2dded2e5H5m0oud
 dkQBDH0hF0FUEO8V78brtKMpEy+Xi1HuHcQe8VG6Vinyg==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 82951ee9167faa88;
	Fri, 01 Jan 2027 22:21:15 +0000
X-Mizu-Trace-ID: 82951ee9167faa88
X-Migadu-Flow: FLOW_OUT
Message-ID: <30f08421-1998-4918-98fb-64b59c982b2d@packett.cool>
Date: Fri, 1 Jan 2027 19:21:04 -0300
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dsi: balance the PHY interface clock across
 runtime PM
To: crimson1984@foxmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/30/26 9:27 AM, Sirius Crimson via B4 Relay wrote:
> From: Sirius Crimson <crimson1984@foxmail.com>
>
> The DSI PHY driver relies on pm_clk_suspend()/pm_clk_resume() to manage
> its "iface" clock. However, pm_clk gates the clock only with
> clk_disable() without unpreparing it, which keeps the display clock
> controller's MMCX power domain pinned even after the DSI PHY is runtime
> suspended. On Qualcomm SM8650 (tested on Xiaomi MIX Flip), this
> prevents MMCX from powering down when the displays are off.
>
> Manage the "iface" clock explicitly through devm_clk_get() and
> RUNTIME_PM_OPS() callbacks (wired via pm_ptr()) calling
> clk_prepare_enable() and clk_disable_unprepare(). Also hold a runtime
> PM reference around phy->cfg->ops.pll_init(phy) during probe so reading
> bootloader PLL state runs with the interface clock prepared and
> enabled.
> [..]

This was already fixed by:

5d803e181196 ("drm/msm/dsi: fix AHB clock staying enabled across suspend")


Thanks,
~val

