Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255590;
	b=bppdwy3F+hpMX79bQzkNnTIbHAiJqU9prfSON6Y74SFYGk0G09emq5gBsleAsdAB8l8b
	 sQ2dNOF52YvHb/SiQUFpZoSiBuU9LYemtikmxWSKM5TnbRqVNTGNam4KCgIHt0ZZPlB/w
	 GlLLtgCvQ7O32xKbbXQrD07mr8pryICLKi7IJ3UOXux5Q8T6q7kUkII+Eogx7L6+9Hxb4
	 KxjOWTzLRwI+s7xir85VXe2POTXcJfLiVHOZYxSpFH5s4TI9zoMefkz3NMPmpKBSqFOOu
	 BdW6wgMGaUV/OdruJF+pffck1yn+yNOaHTyaYgzzHAViHnZVI3h0Mmph2QjJav2oiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
	b=X+04VDyH+GyWOSrxMsjlrn0d8Ghm6AjU3hNxUufiEXs5xbGqXHbBUCzYvecoqiRwcbCU
	 vM0nDOQhobc+I9n4mY2e1wrMsJmKsQyysoVUq6JsJh7D+HeFiiFdQM+k+WHf5JnSNzOER
	 SPSHxKYEhYH0gDr7B7Aww6tjlqH4OP8erguyNv8KTwEPsaXapIPmU17t66a5y+OEmAGdC
	 16Hyxvc+oKiFfgvHX7x7An7miq3cFhQNl2LF4zDEBQZVVIjWtBwvxtUCUMEpdWL9hyqxh
	 E894+fpx0ZjRll/qksmRfoMiF+gru1InH0UJAWxuV+WdsklmwMUQwMm+vpyuuglzDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F0C606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F0C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLd63927310
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:39:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=; b=hBhSqA0XIWXY2KHd
	R/Yt0mhzbF8sf3mDWoFMDZvHhy9TBsbustk00gCLjsAb+syDdG9rSwjWP+pbhu/C
	ns58hhul/b2f0fpE4/c3I78aKtQ/BMmVxzRPeAexiiBLbjUUEESfFRMhYSKPJEUy
	FTUXpy/si1qr7Zkwl9i0LLpxTZXH+G2SPLwifX5+3p49H+1KuJtiPey81fuiO+Om
	pIaeKkqfnuqnnCOX5TAe4zAr2+ULO8foKp5VPTWGgzwPRJBsW02BjlxdhnumQcNR
	DaeMfRw7xPOz0MVLyZ7qbFUwo7XINoYzkM++mSpmmVDZwcJnMdULRXXQg5dGmyCm
	1z8Zow==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgpgc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so8351901cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255587; x=1797860387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=KZuV32min0pAKdZkgya9Kn1+zMHctO7AkF+c8EIDQk3nle38HzcHHScevoNkXfmRW4
         A3skFHEdUUJvPEBOZmuj6tCAyJS/pFukdjidLkWgHop1y/UWis9OllnDDKFZS8LqquHE
         KKVY1pE/0fnvDHH0wFl+VuPJSslU9Q9Clz30lHdqyqa9flxKm4VJNbWGamfjHKdztYSF
         bO2lD39rDNwD5XfWRm/5S+0QZwyyqnR79Q3VPL/Qpik9DX9dUoz7xZb6jRgCrMmed/aE
         0TojWJLOqLGqiZ69oqj7Z4Uv8pExoik1NXDiEZrTl9dGaaquJ419RbQfEI7dCpPLq/oZ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255587; x=1797860387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=ieV9/xPaAE2fTMw8jBugesTabpFyPwP16rg530i7esXfcyH48CcPb9TJUSleapqgg7
         MopW0qJ0OzCn6cAqfGoj4VjgFYPzdVFZv2i7YxoCb0aVNtVTZVrzzlSQdK1Rq0rXCmfg
         kuj5riBkbkVaOeBa85ceN0OzCQ8A0K3XKcVkdAtzrOy7yGMO5Va5cq/hnGo38GdG50u5
         cB4gOHbtMQWdPLzoocICu/abIIpB0yMVqEEG3wqMwQaET82sox6z5dE6MQqdLqWIy2/V
         hf/3jHyjfvEZMMmJfK4UjKo3B5pFOWOJTrafpJYRimNum+08emrUqt6arE/ka/iLgTZq
         1FBg==
X-Forwarded-Encrypted: i=1; AL+hErGq7ljAMTX1/BJDCaIR8MdA2yfeJR3i/1+lSNqj3WnSMUeXvppALME6HtqEl5NSXUZk9RQTXE9NzCAMZFtQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+gastWJXRvE/eBsJMopswk1OkOpDfp9PLEfUBRSWEPeLfQQOOV
	gKAQsH93SEsK6LH5DOLq2hJ+3R96qWGqn/AsjieTuF6FOypAvIX4J86d5k7umhRJscvYdl2Tfed
	WqrrZ1mHzliLbq70U1G8buwjACWiUSsSBraphb3dNjJ1G+xbw1J7W4zN5MBQ6w7tA89+q
X-Gm-Gg: AZFdTZdmEzaOBzcYmXEPQhyk51t79ukuF+v+i7Wxypj/WSaIBeOWzMnx3kS0BQ+pdOq
	jVJ2gMybW3K8iAhgW3sum8vJCQt3GC05tjCkVem+hbfCLY7U0oKEMlSeGreIrlphSXaLDm+aR8U
	t/UwpZrz08wx89n58FAVJxCTBRbH0GMJ39/sNbKLWKAETwY73wylSjvQkDrPTJV2SR9FrNQB/KK
	bI9MnA2z9RaFKgeGH781wp5dDoMKHBcRNQ8ArNrmPl8/B3ZZEaDB6gbe9t6XeYD/OSN0uidPHfn
	8ifav8zwauIZf3fByGM8WQ74hK1sW+LaGXVpTK1GYVblDLuvJW3J/y8lktawfQfGHgqxAoS1FSB
	u6DsMRXaGgxkZ48sUT9zTHrbtw4qMdGHC1Cjx+48MQ+nRQRkvWdaG27xGXg2p1n5t6Y8dGY0=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176523321cf.4.1797255586891;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176522691cf.4.1797255586191;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2054431a12.5.2026.12.14.05.39.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:39:45 -0800 (PST)
Message-ID: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:41 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cKRk_osd0ClTSR65EDmoWi5q1F-hbG-2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX9vo4QHUwXzsT
 AgUzqNFmpobIdp+Ljz5WGVwYvO1wUnkCgiRKuGoe4QDhqhKDcbf00rnmqBRpcRrFEkGjOljfxEp
 8ewvGMi9EchjalcwbFviUUfEZR3yTtFx7MXABxVCzI978AmRzIQqH4czp9HgnUcSvQ2HWiGw9um
 5OcurcRWydJ6S8H5K7b8mQIr8yDpUtc18IbUxL4y51LZBFRbvJqdICOstGgzV7DjAW7dFKXXaJx
 8Us1WdU9t58l7jBR/nn5mJwtm3bybRPqbSFJX0STcxqvAZ85XkF0Gu/A+9nAxNcuBeoDGohfW88
 409HcvkkZnlXso/gohhZ5l+ugpWPYP+lgKujBPKzShvfdbEaH8Psa+1S51yBjxiPPSjpLHTG3pq
 k54mf3Mt0M+uvnzX/DljnXhmiIsQ2k4hh4hgDdOuWbymiVWf7FiNEfbWQnAkk1N9uSG2sGM7BWq
 G5FS7qdP8xTyY9O3pcw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1ff1a4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ILMF8DMdDITuNzN3PyAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: cKRk_osd0ClTSR65EDmoWi5q1F-hbG-2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX+pNBDA7YPGe7
 WgY9sBaDVw3XOS8oeRJ3ZI+7lset1rq504xw7aRdLgMH6oOP4xhNf2wqsQRQJVEW9CAYF010E0m
 n0wLIcQ+Up5kKfLlTVHu5kAC/s9YAww=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Allow scaling the domain rails with PM OPP, which uses the pixclock
> ("extp").  This allows proper votes depending on requested HDMI pixel
> rate.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
>  drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
>  2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
> index 6c41d064b440..ca3966b17a53 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
>  		goto err_put_bridge;
>  	}
>  
> +	if (hdmi->extp_clk) {
> +		ret = devm_pm_opp_set_clkname(dev, "extp");
> +		if (ret)
> +			goto err_put_bridge;
> +	}
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret && ret != -ENODEV) {
> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");

ret =

[...]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>  
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

If this fails, we shouldn't continue

>  
>  		ret = clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>  
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}

Can we keep the clock lifetimes bound to the runtime pm state?

Konrad
