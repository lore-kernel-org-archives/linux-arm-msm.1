Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591787;
	b=rjOt59oPk6Fjeyvevxve0F9CrKKz2f2lHkKfYdnks5cRLghjGCBFWsgocOD06Sm2X+WI
	 X4ZKJllvFt9OiiOvEmRA1NMzFHA5dp8mgKfy4V7Sy6jdeTunjs7fSqyO/ZksLKA64r9O3
	 pGAerStAJjDMLCf6Mc4L5URRKHLygzWxGpwtdyrT5b8v4166vE8+YuKjhUA3uQ97FxP4I
	 hR5HHYvSAQCQpgMmS6ZtwJBVyy/i6QLkbfT98lhj11hycDB1DNkD2tW2UxtZ0cewdtuyu
	 YTEuTl2Dt/n5jmvtrOEo/iIsHlPSWJ66upNhf94+mw66VRJtCZAsIw8VTpAhkR6r1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
	b=IY3JPAr+plJieDMqNfwtbARBuY5WzWohImEQl904iI4zrdVnRkMfp+OSFx5gdKAnniKm
	 ot6/Pru6WVhRbzaQiwLPmhNXbw9BGCfc7smWCpIRJ5UTd/aGxjL5g0zso7KKZjr1e8SRy
	 G1d+uzwsD2DgN8CS1GZH/f/Z9x37sBcYaSN3SxSahw6ngaoMmkI8r8hwUNoW8VvR/zT6P
	 BXjzkIYMNwH05Il5Ffh0Q/HJU3Mr0mY2o4zNETkArGsRWCXa4iO2kixMj2oPnloa3/e6F
	 FCP39jQnh0RfCeVFokou5CZ9141ZfP0HOmivMVBiyyyblebgEZAITKkQqbLTbm9TaHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbl8MgUc;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AAB606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AAB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbl8MgUc
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso782644e87.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591785; x=1798196585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
        b=mbl8MgUcNkVms0WlY7BGYhmMWLHpja2S3wgCVB0tE7V71OWzS+CQiwfRnM7fVPPgui
         rzRaAEVbefW/9xZrX5Jh8BiBIH2vGK6IsnfjFF/DwMQmM/OJ01YX0dt4jO/p+USGb0uy
         IOjOQj4MOU5PWjocTHvns9mHBnBG3KqT1d8IFjnMGNZsPgtjNvl7/fbdRroDHAvjYQwy
         QqXclgLtRwUG5bH53AhV7awHoMo3mD+NrPUya7nrn3yX53FColDIcg61b9GCCet0opmA
         EIE1dzjZZtNmgX5B/M/5f8C1PHRg9q68jHeQtAIaiRGOjsh/Fgb1iGY/14nEJyKn8W18
         Bmkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591785; x=1798196585;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
        b=DPdNdEfIP+IEVLKqi162LVY9oMEfAPdv+8vkp9gKqiP1Mgxvv/8JkpD+56389QTSqM
         rsMiTO4Jf67BLK8ucYrqs/xkDw4K5SIWy8EsmnWDSv6mYfLrmpX1qjbsyMzi+7xaCIXc
         hjeyshTfliakb8ix+7+JB/MlFeg87gL3Z99jJJzN70NgtUyKmbj5UeHcrJaKCSLY28Yg
         /Any5gb4l3sR7rdeDD8mauB1EOtsPORQsqVBEPIxtTs5wnsYxPb0guLLjzhtxQK5lVBk
         fX3+/5Qv4TUqs8ANi2DAmCD6qe65amJDqYCR2qvZOsb5RYRoKzsUNC6BDC8BH5mMVSR5
         41nQ==
X-Forwarded-Encrypted: i=1; AL+hErEvh+DOXO8+nnkzz4X3n8n8lLyYkGv+VXhyXOd9C5Pq1Y0e1n0PX3N1n3EBJ7cc0sFYyIrCeyxFkBX1/upa@vger.kernel.org
X-Gm-Message-State: AB4q+uEwPqO4OBqF0bG8oSKLew20haBKt7IUB6b2ZGnA4RAyUMadrLKf
	wj00EBh4rvSh4+Sxgg4hR4tMsvsyS6yPTSlyM/FiM71yMbkDfW6SHjB4xnE2iW4xxXY=
X-Gm-Gg: AZFdTZdMdXQQgrULRQLAo5zdcliFsv740OmP0w5g5f+eBTJ6kzYwN2bv4Ly4ow+ABMT
	MjNNEF+RRjauUuOMtqJxb3AIJstbvIKSA5upy8nJLsRz11Q8zvKv+kkVqvAwqfjI18FW3CU04qR
	KMYFBF0b+WbC2RC+WGhCTIv4fJtCxvbtVfGd/7Oe/a4fFT6xnIMpkNZiRZ0qUj0nult1qEO4dzf
	3cuyxyvF+WDEHQnl5lq0GHHNzY6JYFrv6bSjuoC9BHXFdh6ZL3VbGJ1hcnD1D3DhyJAhLiHQKRz
	RrxPEwndv3T1yc8349E6IQYjbZ5pJQE2Bi/q99ONEqS08/nY5eI+Q20G629wOyQyp68Pytn4x6d
	FxyK+kDai76njZA6cHvVE3xWlGYaHGqnw9pvAokk3k3Oi/mw1jwY+Yh1LlWLIs4XYha8Pji3QVC
	TElYA1OhW8C2e7S/zjO5zhuZMgq+9n9GRhOGB/fVlMR0SR31skY2KmixjvNsRffeUT1QoTVaCM2
	IDQLs/oDO5LQ5LCystbIZXnKnKmNOIr8nzl+9DDF8VWSr26y9vQ2TihSqPXRgpD9u7z9SAXRSlq
	0rvBv+S/WK8tbHvsqIcd7L3ekgQNLFw+AnNbig6ozqdmCDaBr7bYaYIXLBGfC8U=
X-Received: by 2002:a05:6512:2507:b0:5c5:6eb4:2464 with SMTP id 2adb3069b0e04-5c56eb42563mr395666e87.32.1797591784639;
        Fri, 18 Dec 2026 03:03:04 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm18041803f8f.0.2026.12.18.03.03.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:03:04 -0800 (PST)
Message-ID: <fb16ca63-f49e-481d-a336-6340111c4ff5@linaro.org>
Date: Fri, 18 Dec 2026 11:03:02 +0000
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
Subject: Re: [PATCH RFC 1/2] media: uapi: Add an entity function for test
 pattern generators
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 10:53, Loic Poulain wrote:
> Several camera subsystems integrate a test pattern generator (TPG) that
> feeds synthetic frames into the capture pipeline. There is no entity
> function describing such a block. Drivers either leave the function
> unset, which is reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and flagged
> as a bug by v4l2-compliance, or use MEDIA_ENT_F_CAM_SENSOR.
> 
> Neither is right. A TPG is not a camera sensor, it may not support or
> emulate sensor controls such as exposure, gain or blanking, and
> userspace may want to tell it apart from a regular sensor, for instance
> to decide whether it should be exposed to the user as a camera.
> 
> Add MEDIA_ENT_F_TEST_PATTERN_GEN for entities that generate test
> frames and have no sink pad.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
