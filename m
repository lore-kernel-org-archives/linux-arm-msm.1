Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228897;
	b=D9/p06B3Y9RH7WBoUMV0Ay3wDyLhHk+RugS5z+EfHvAQvZpYEGLnRs/JI4Kf+Z0hsNGf
	 PMGF3ZSYf+Js/Mp16qb3gcabOW87tw2E6tnR7mxs1cgHR+Vhh7Xzs/Sp2XzhkDPaZOJ8s
	 jp/nZpiNsHVquGWd7QbJWmLBBZJ2GHNTqL/a2u1qjZxsipgBk+I1CuWvqbXzCTdNKMeIH
	 fHnE9MFXBGiDMFFMtemf1QeEwnvaCcL8sKVtFjn7aTMdAcd2YxuIkGvVAl/CrLm/o1Cqp
	 uvauwjkoYSTmmW7Gl50+uW99b6I5422f0yb3wtaWtwIEj2GghZq4tcD7DjS+mIIRjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
	b=sh/y41R9kwb9/MopGslcyZzsxV14KfLEpx6Mrv/YRt393zwlK9iPMvXg7rHobpdJ5iH6
	 pfLEDbrBs0PLmeWBcXWPoDZJ8S7uAi6L95VAZab3c+szXZ0xzK4lmDRmIa3nHQ+0GgVAn
	 pqzlyNXMx2d2sauy/tnGwhNzaBFDYhKlB/TwrxNxnHwcqO1Mh9CQYZZt2n1HooJL6T5+B
	 m3VnsXDDCWsSU2w7oymJWmQoIO+lQD4yTDSYN40x3dYpCy1ShOJz9yQ3yrT5RHyZHPZbM
	 veKUG4yqpYqDehsUI0q8SUBydS7/Hqjzk4O7+CvxQgw0cmbvHqFcmlySJUweiDFdEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8f68ViT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3rYHEJd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6600606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6600606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8f68ViT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3rYHEJd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3gNgd3207628
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:14:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XDiRCYxdaQZ/Zg7uc1tN2rWU
	Tk3h9ppMqmWZ4T7ZM8E=; b=J8f68ViTJWl/LroxBdiGaTPIvH9R4OURc1FGQL9U
	Z8HdzHb0S/fDs3YwB7Zf8b8jW6zA8tEoqXaQocTZr/aj+vb/jbVnbjboyo3ZpV/2
	tOEjbNWYfLi8s8R+s8tZD3D1jgc80MlOjnl8Q1bsS7+CHt8sM12jIj59GdtxnYnJ
	XxBz3ojUK74cRLZY6iPT4s+KDR5CHS/XmIIjntfoz5krerllBgQkfAfvzeCm9OBs
	iHiFhb/xz5LlrORQQAKrbhMAlqqnAG2zlge6RAxBg5d3BuSdm4PVbR9UnVGFSIKM
	nNOEu/Qp+a7MpY2OcUJStnFL2RBHw3q/6H/4OCBUtbE/ug==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnvnc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:14:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386df943355so2381606eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228895; x=1797833695; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
        b=Y3rYHEJdC4TmDqfsP2tYJiAr5YNQQff2KPlUdChaDqwTYHyQAOZGmSKWO4B6XW1/Ka
         OY8SNJWcV++kAdDWxcd6JlotIj4xbUCahWw0/jp7XzL1zTJXglD39Ujgbh2m6i7zUZNa
         Fb2S4gEC/OEAA0UB6EOwMnxTbu/Xgsaje7ZhBfJHmUqCpR/SqtqB/Sj2kFG/MGruLC15
         VJJoH8lCR5r7Zibhej3XnLwZ30xjToYHgPghq532QWVWV+pvymImyUwsLthMbZdnfbhk
         1tHTEy1RFflrmV5XY1O2yCVS4SVtCdGijMMpI/EsJWosZy8Iy3Av/td2xJe9jUkp52Qj
         8JVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228895; x=1797833695;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XDiRCYxdaQZ/Zg7uc1tN2rWUTk3h9ppMqmWZ4T7ZM8E=;
        b=FIyhYy0T6d3RFC8tvbzasRUGcxBZ1bPn7z17U/SnqFzNp5D8W/E9HXy9ysFVYzDxSW
         4aQujs+ShE4bab/m+t9PHfYJIPDKG/Fa5pZ4ExRgJlODY9oDrZLz/2V/QcvWntZ+6oH1
         AbYL6lFflvGE5BUvw7CjUzBcbZxvZd2tkVxJhCN8okQvMY5oShvQTAP/7/Lwj99/u/pY
         b2K6QXTCvhsM5RFy0Llsrt7Ydh88YF6PIQTKLailrqXYuScOQHLgNSabhLi96Su5InMs
         3dVJoT1MHND/a8xQp6liJKeU1z+LauXmHngTTsDLX6c2tMY2Oupu8aCNBZbcm19boXjg
         hrbQ==
X-Forwarded-Encrypted: i=1; AL+hErHnvKK6SST2rwLVtycv133CZxY8dZP6RIseJybGtbFl1UyIp8jS2RNoa+5n6R2ziSNMdebslwFlpb1wllkg@vger.kernel.org
X-Gm-Message-State: AB4q+uFNQVNowukks0nbZsJVB0bduj7+tiZt9ImfiaBt6jaDHvJSABpc
	ZoFTWLF4Uw6OYDGPsbm9PkIANyOyvlbSIUFJfvJAfvBE3rCZeGo5LFeSatut5y8dLdEHh5gyIQ5
	prirertekNGwTbgUQKGBxKd60W5rvyZn/6bH8FddyoxV2Db0A2Z5D/bIYTUid4fHkN0+e
X-Gm-Gg: AZFdTZdtngQC8Oy1etWXlDzdBewg0N4sLSpeAd0iP54SzodOI4PIbaUxsFLpOAKamqa
	6aRKffj6w4i5RdCldTco4RCs4PdvKsP3mRBt1tvx4z+TEOLuW+8RBDchL5W5OboGWTw4SnnpwNr
	9DP2EIo8TColZgUJ7ms5bq0g8uKe87H0JE8PwuStzoUeUZd1dQkrfKsY1mK7LD90FyO49GKrKOO
	K4f7WbgRp0xIWgmFvUyUrGiM/XlnrmtOC6hZU1dSunump1xu5fvCM3K4J+ivPM0Ou+eC6MQxj9Y
	4j1LrFhZaXNbh+InJe4xDFMUQo2t+fwrGoZr7ps7Cmj3uqu+64iLVRHXLKjEfnTqOxujKFwiSES
	3mceJuAxprLwynrJ8oHATk/5aoD9LagelI/tnW667rR1azA6+N07QooNuVYd6hHZWojWU0zxkxI
	xRvUs6YNOHpNWAsM1Z8nQ4ZbvvAq0=
X-Received: by 2002:a05:7300:e789:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389f4c872a0mr10102669eec.12.1797228895103;
        Sun, 13 Dec 2026 22:14:55 -0800 (PST)
X-Received: by 2002:a05:7300:e789:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389f4c872a0mr10102635eec.12.1797228894446;
        Sun, 13 Dec 2026 22:14:54 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm28339139eec.27.2026.12.13.22.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:14:53 -0800 (PST)
Date: Mon, 14 Dec 2026 14:14:48 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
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
In-Reply-To: <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX2H7/04F7Ew3N
 vRTduic3iTuNEcLBnaSf0WHyeFsA+LHmiNFLFIPDPEXpPDykcuVsboaUbyMsIjj7sQ9J+hmB4Qh
 cMIUyQ+d4BxzFGwYca5OvOg0Z5Lyn5fUjztUutH3cxfzsg402iVudwZF+/KPOj/jeN1M22Npg7m
 U2KnUW1yt5HBG8MgH/47c5jTgEcfgBx7rN3v0aws0zD8XUArv4zK9UAUTpZcfkf5ar6cwdGwHoD
 tJTw3mYtKlicXSzzKT6DYntfa/BsVmyZKEZhy+eZKtXnoqGC/s4rgjF5tY2BWIy4oo/nlkpVZR5
 O5/GKerQIlbb5ULYOdyT1UXiW7LO28bKHb/vUCfeMf5/bmhclzi8Ivkt2cKXCv0ck3Kj7RBExzt
 NCMC4mJlyuc6D9TDTYCVNdJ149Skrf7rv7jQoHoFLaKWteonKTksMmD0PwBHVRzhhg+fxrPScQl
 wSBTFMHCOilxH7oZVzg==
X-Proofpoint-GUID: -GGKKcmRPKtjXWJW3XQJ29BoKSIi2O0r
X-Proofpoint-ORIG-GUID: -GGKKcmRPKtjXWJW3XQJ29BoKSIi2O0r
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f895f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=MZsbh01-Yzh68rFe9m4A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX6qBOrmyICltI
 EY0aXDGrJPE5Ut1wF+LucGUv5s18M3Qfrf1Ylz+RhNlBllTXLsuv02dTf9OQg5hruFgQWi2viBF
 gF2aDb8JEV1jHrX2u5dhKLADjoyYrVw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024

On Tue, Dec 01, 2026 at 04:25:41PM +0530, Ajay Kumar Nandam wrote:

[...]

> Hi Shawn

Hi Ajay,

Sorry for the late reply!

> I have been working independently on the same clock-controller lifetime
> issue after an ADSP restart, and I took a slightly different approach.
> 
> In my case, the clock-controller device is still destroyed and recreated.
> During the new provider's probe(), before the provider is marked bound, I
> re-add the consumer links using device_link_add(...,
> DL_FLAG_AUTOPROBE_CONSUMER). The links are therefore dormant when probe()
> returns, and device_links_driver_bound() subsequently picks up the consumers
> for reprobe. I have validated this across repeated ADSP restart cycles on
> Kodiak & Glymur setups.
> 
> I saw your comment that you tried re-adding the device link but the consumer
> was not automatically reprobed. Do you remember where in the provider
> lifecycle you added the link? I'm wondering whether the difference is that
> mine is added from inside the provider's probe() before it returns.
> 
> below is my patch so you can compare the two approaches.

Thanks for sharing the patch.

I didn't re-add the link from the provider.  What I tested was the
initial fw_devlink link pointing at the clock controller instead of the
remoteproc device.  With that, the consumers get unbound when the DSP
stops, but nothing re-creates the link for the new controller device, so
they are never probed again.  Your patch fills exactly that gap.

However, it only works for consumers that are already unbound when the
link gets added.  With the stock fw_devlink link to the remoteproc
device, the consumers stay bound across the DSP stop.  When your link is
added from the new provider's probe, device_link_init_status() puts it
in DORMANT (supplier probing, consumer bound), device_links_driver_bound()
moves it to AVAILABLE, and driver_deferred_probe_add() is a no-op for an
already bound consumer.  The consumer keeps the clk handles it got from
the old provider, which are on clk_nodrv_ops by then.  On the next stop,
device_links_unbind_consumers() only unbinds consumers of ACTIVE links,
so it isn't unbound then either.

I tested your patch on Nord.  The sound card comes back after an ADSP
restart, but playback still fails:

  pcm1681 0-004c: Failed to enable sck: -6
  pcm1681 0-004c: ASoC error (-6): at snd_soc_pcm_component_pm_runtime_get() on pcm1681.0-004c

After the restart, pcm1681's only link on the DSP side is the boot-time
one to the remoteproc device, and the codec is still bound to its driver:

  # ls /sys/class/devlink | grep 0-004c
  i2c:0-004c--platform:sound
  platform:4c00000.remoteproc--i2c:0-004c
  platform:f100000.pinctrl--i2c:0-004c
  platform:regulator-3p3-dac--i2c:0-004c
  platform:regulator-5p0-dac--i2c:0-004c
  regulator:regulator.32--i2c:0-004c
  regulator:regulator.33--i2c:0-004c
  # readlink /sys/bus/i2c/devices/0-004c/driver
  ../../../../../../../bus/i2c/drivers/pcm1681

On your Kodiak/Glymur setups, are the consumers actually unbound when
the ADSP stops, and if so, what unbinds them?  I'd like to understand why
it works there.

> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> ---
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 53 ++++++++++++++++++++++
>  1 file changed, 53 insertions(+)
> 
> diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> index 94d96130245e..3cafdfee4e7e 100644
> --- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> +++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
> @@ -8,6 +8,7 @@
>  #include <linux/device.h>
>  #include <linux/platform_device.h>
>  #include <linux/of.h>
> +#include <linux/of_platform.h>
>  #include <linux/slab.h>
>  #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
>  #include "q6dsp-lpass-clocks.h"
> @@ -126,6 +127,55 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct
> of_phandle_args *clkspec,
>  	return ERR_PTR(-ENOENT);
>  }
> 
> +/*
> + * Recreate provider-owned clock links after an audio DSP restart.
> fw_devlink
> + * creates these links only for the provider instance seen during boot.
> + */
> +static void q6dsp_link_consumers(struct platform_device *pdev)
> +{
> +	struct device_node *prov_np = pdev->dev.of_node;
> +	struct device_node *cnp = NULL;
> +
> +	for_each_node_with_property(cnp, "clocks") {
> +		struct device_link *link;
> +		struct of_phandle_args args;
> +		struct platform_device *cdev;
> +		bool refs_this = false;
> +		int i, n;
> +
> +		/* A disabled node is never populated as a device; skip it. */
> +		if (!of_device_is_available(cnp))
> +			continue;
> +
> +		n = of_count_phandle_with_args(cnp, "clocks", "#clock-cells");
> +		for (i = 0; i < n; i++) {
> +			if (of_parse_phandle_with_args(cnp, "clocks",
> +						       "#clock-cells", i, &args))
> +				continue;
> +			if (args.np == prov_np)
> +				refs_this = true;
> +			of_node_put(args.np);
> +			if (refs_this)
> +				break;
> +		}
> +		if (!refs_this)
> +			continue;
> +
> +		cdev = of_find_device_by_node(cnp);
> +		if (!cdev)
> +			continue;

of_find_device_by_node() only finds platform devices.  pcm1681 is an
I2C device, so no link is created for it at all, and the same goes for
any SoundWire or SPI consumer.

There are also a couple of more general concerns:

 - Even when it works, every consumer of a DSP clock (macros, LPI
   pinctrl, codecs, and with them the sound card) is torn down and
   probed again on every DSP restart.

 - It walks the whole device tree on every provider probe, redoing in
   one driver what fw_devlink does in the driver core.

That's why my series keeps the clock controller device alive across DSP
restarts instead.  The consumers' clk handles then stay valid, and
q6dsp_clock_dsp_up() requests the clocks they had prepared again once
the DSP is back.

Shawn

> +
> +		/* Persistent managed link; probe ordering only, not runtime PM. */
> +		link = device_link_add(&cdev->dev, &pdev->dev,
> +				       DL_FLAG_AUTOPROBE_CONSUMER);
> +		if (!link)
> +			dev_warn(&pdev->dev, "failed to link clock consumer %s\n",
> +				 dev_name(&cdev->dev));
> +
> +		put_device(&cdev->dev);	/* of_find_device_by_node() ref */
> +	}
> +}
> +
>  int q6dsp_clock_dev_probe(struct platform_device *pdev)
>  {
>  	struct q6dsp_cc *cc;
> @@ -180,6 +230,9 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
> 
>  	dev_set_drvdata(dev, cc);
> 
> +	/* Recreate links while they are still dormant for autoprobe. */
> +	q6dsp_link_consumers(pdev);
> +
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
> -- 
> 2.43.0
