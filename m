Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591811;
	b=5OATP68ieBQ54rlyj9hkprjPPQ7lI1Ur8Uuo8A9QfMLw4qTmgBXSkkmQzgcpATBvWxd+
	 R/oq8E14lWjYwJU3Kf2g07+CZnf8/2ojK8UvF0TS6V198bc25o1KxqYzNC1OIFbVBeLCG
	 Vq4yf5yN+N5oTw/1G/At0RBhkdIUPDGsK4febHjGro4mltP+B2Rd+CUPgRbineJA36CCh
	 jcDry8rM16xhkc62I7gE5jWtmpi2tM7Hwo2t13yAE6ug01tbsSjo9hDqA7mfPMYThqM3M
	 ddO+zaiUHy1oWDhNx4USDDuzjO/iS+Db/G8mxW3AVae5qb5yGfUiE8kzsbCXXFs/ESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
	b=UywvrGxV1wzjJ+nJLfCf3fV3RGvNcaFqkPfTwS2kbn5lJSe8NUn1BLDMH9WoYM/89KIz
	 HS+xVV8LA18xuXFS4bzR/ZQw945CKCtG5jdnyeUaImaBC10AIS5kkrk5n4AwjV7tnXbef
	 xSfv8YmOPYI0gYyOXLcfWxtGKm5+zdb3ny6F9jgU2Tjz7gCNDhoUKEx8FTTTcA+X08Jsv
	 rfkb0TKgOixj9N7jdgXTuB5vBpOb7q4oAV1IagfvgN4nx1oyl0g8mVYAg2uZVSD50VLM0
	 DQi/R9CdOgtP4YKl8D6PqQapSqcmTHzFtYECxN+F6phR8F+p3fi0oxirva6LRRShsZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LF8gCfLe;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8520606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8520606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LF8gCfLe
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1082203f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591809; x=1798196609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
        b=LF8gCfLe34NDXysy78Uv87MPksX4LHApTSpPh4/OCeU83k4Co0Wbk+7oHbsLw5cfNA
         oTBMFhPHPph8hqHzeUohhOPATWMwHi/fD00LddigphnOfVVnCxSh8l1V7Nmz9eIGO8JB
         lYkU5ev95D+3z5HQoebaqvFs65VWgGab06yXE4vSZMheCr/rnOfu836zcCPYu3/zFKJ2
         rQZCIZ0IiBeR2sKQXed9n/JEQumdi19b6dPjumqgnx2Yw7ZLtrRNiLsUcKovuBVxQ4ZQ
         8aHE51iG6NQdiNZtmADVG7PTrQCVLe5VVV3Dl81D0K6t9CUU1d+4U8mElPR28GDlfOX8
         WHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591809; x=1798196609;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zrgx3ECJr+Ll/vz2X343P9WlfLqABBXYZINHl0gogiM=;
        b=A2RNFRCVlY68TOW7TyqLQx14j0iLzvavvY0DN+cdz1dVqyc1Zz35tT2H0bQKvcXj5e
         GL3/R64bhIBUShy2qIPNipn6cHVw/iEEU3r721spUkYJ4uZJbEOFledWbjMDGmsDcjYE
         cv6tUDBnpLzYC/WNxdTEBTrRw1fMqKH1MIas6meMQ4BeTHPZPzXuBJQzOyEr0IVDcN/r
         bYH10xNHQYydXzItpDEPPJo5DBc1DrdQ+xM6TM1bCqfKpAgdkzH6Cg8NiT4qdZk7xh6Z
         CPbC8raS74/apKdLi6NYhAIfhieZDI8VWzJV9sBC6GZfxFiLl9/scMwd34cylRiY5Bu0
         TSew==
X-Forwarded-Encrypted: i=1; AL+hErHEUuQqg86jnKLqWG85aMRbbRtKS9FqR7QWUxWsz3+xslxPFL6xmfrsMHdnTl8gwJ15PKGH2iLBz3Am5E1I@vger.kernel.org
X-Gm-Message-State: AB4q+uEMEVDlShnumuR+pdY4xV+RJhVRaPVNoCfo3J05Js/D4HBnXyzY
	Y56uHsKRAbKpGE/7P8i6z8zDiQ41Ne90oeLSIpzfvx/ZFalWqddy2gooY3jW2qCYukk=
X-Gm-Gg: AZFdTZdj9MrpPZWECbXoWUA1SKFf3tAz12fr0AT4/K3JBMV9qNp/S6AUXULA4J9kcZw
	+t01AInLgFsB5eFxGZM7lcVbgy/B7wyKxZLPo5WOb32/5Bzg74eVFwQuzZWdHg06Zu/qncdQGCe
	NSA1GNHSujaNRqdp4TyB6l9we2/Ji1sBduRqv71GeEyCbuOPnJrHJHUtamMkCgO+XNFGqPPE8iD
	CGSCpJyu5ck0qSbqQTuuu/lU6BtuFzCBUllr7UP5LiMZPxEEXby6VqCamT2Kcah+TmdMtlfatUM
	6+B6JIsCoRPjXyjbZc49RmkhIp8/iAgBKGdbHRNukTaYgtfFHNFvisj9tc+0uy2uM2Kp58WfyEr
	b2FwMutmNMWVnIzwSITMapBrL/GCI9KB+D+vmO9qWBeoEGNKuYcQpUupF2MVHcDxDTGd0cmScqh
	tKcx4HWr172Jjo40DGPnMA67SNgP1oX3DdMkPC4aI3N9l0aX3H1jdpQvHrwx3FIv1lzkUpkcvd8
	LapuM26ElB42v8SOF24w38+nky4KP9qD6yoqse6KJRd778d/m0Q/U2xpVUCrhU0STVbRZq8Z97B
	aJZS+jb4hFRXvNZUqICcqerdvpRafDXq6NPQxXbzMHnkhRSC9GxtgQ23hfpqlA==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bd9e0fdc3fmr94968775e9.13.1797591808888;
        Fri, 18 Dec 2026 03:03:28 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm8633307f8f.1.2026.12.18.03.03.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:03:28 -0800 (PST)
Message-ID: <04cefe8a-b5d0-482d-809c-46d233883168@linaro.org>
Date: Fri, 18 Dec 2026 11:03:26 +0000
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 10:53, Loic Poulain wrote:
> The TPG subdevice does not set an entity function, so it is reported as
> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
> information test.
> 
> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
