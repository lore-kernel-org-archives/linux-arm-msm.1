Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326609;
	b=s/KZWxvgKV2S3mKHk93k7dUhZcyANtcZgkQcLmMuivVQAO/Q31XiM2EH4UZtd1Da3E+l
	 nPsiKBVwR0jbK9RqCQuKj7e0Rxg6ponTHI2lBX1W03ogT11XADlQ83cyAAydN/IxVDBh7
	 azurmyzU9P8MHYnaO3IEC1vRfwuBqB3XZMFLNaxInyTcB6CayDOPtnthworf+Xdw91Srf
	 MQaujFn/nYd7kFfL9rigQVOGiRaoC2OI8v+uBdW5XuhphVw47WR36V10vSDxI84zVvLL7
	 x9rDzVCxo3hsIFTfLEj/lay6hj9LB7g+ABzlWnDYZk55+0uzbpeE3dCMDPgBh/lN6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
	b=q5AFIIreUbia9JVC7nKoi+UbyVNYNK4tooNxoEVjEHfuROh8GyPEGm16a03Z23oRzoRj
	 rMG6rXSd7t2+HrqzGXiVmp3yo2vFFoU0qHTojaDTIfQa+QX7LR1X5cUaVFF288AgnIcse
	 zYDKdWndjnL77tcP2r0wGCq9mCfqC0ObssxUKPUFZ8iYcLWCO6fx0hhFRuvCQhYRF4Y3s
	 5XHR4zAU/jnTvrInl7UwdazlIg8uL5vluQCRxcKnUUi/1j0pEvpu9SBOePFAUIzYjqlpH
	 bkmEnf1PEDA/MlencYaX8GzqscuvQozUvmkOrAhZl+nuwB2QCgxhaX5kGVhEpWLTJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A0E606A6A1
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 19:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A0E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso898395e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326607; x=1796931407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=LRR4znlooI72wuEkbIVIFrwkWsHmiYfUzkIRxISrJYIV5qyySN6Jll1RbSnG1/u7iA
         tyjpWtK7Cd3MymY8whAJJbmf3ra4DtdbYeIS/TC1J1MRmmbYQSLiv75YA+mLG4v7ByA0
         6EQEm0bcPAGi0bCTq76tC9QsYJyH2+BHndn99Oi0/d317VpybzomGzbpWvpJ85eG8z9j
         9iail9VBfOD8sgCxqTUdaAerz509829TLj528vSaC31iXVdM5JoGuG2kUlnhHVkiL91T
         /zxiua7TSxRDN/ysb0hGsIo9zdItlYQHL0dLOv4YqQ2PwQW94I0Hycmb/UuRyM4f1Isi
         OMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326607; x=1796931407;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=nFsWt6c0Zlkef9ikyL8OotytP6Bb6azxkCiIhYGDVXM1Sux7FutjUb5npy+/Us5b4B
         IpWywRIqZCOvxxhSaSdgZqXVCDcbSTW0cjlkQAzYRRq2vPfAwzpwBLdvcP+P5h+tnWxd
         O22gewayIp8LoZJIkvfA2D65V3kX6lF6hcVJnf3vbU0gSVyEMQdFNGbVGKIllNzC96PA
         4c12S4Mq4vaDkgKcVGhzHf4Pv1jT/D7EXmFWEsoRxdCO/7VfOySusJOUOErCfwXP+1e7
         GfsOcRaAyrBmSIUa0chj4bMpBlImWkfOp9xRVGGieKPar9JmcLjo1UUeEHiqAiVVCrMm
         kfww==
X-Forwarded-Encrypted: i=1; AL+hErHP6Va+uqGyTYvmjy7ZgfdvUuA2onYQLA+wj563T4VkyhEQh4jKDYOaoYdY6Kdgs1LzoR9AuSz0h7qsBfxi@vger.kernel.org
X-Gm-Message-State: APuU4Z8j2tQIGYzX56e53kXWLvv4Q2f4Pz4XVpEUqJJJT6zBcfL5CWSu
	zjkZmT6vRrDTC1MEdnV5Yl+53/uZtmE7nI0CfyzFOdEDZW/UipofvYrWCKOffl4Oxcc=
X-Gm-Gg: AZFdTZcpi8jG3bASbIyLt/N02N/V4OhwItKBxul0L6NOZ8k4tSlDrqUW0OAwTv20fjl
	5O2HGulan6a3TRVHHiAHkxjxlcYshe/jy3gHkBbp9lGEdg+st/akadJgyuxzBv4vEnafeb+DvWr
	R8YF4hilKHHTlCxLhYdJv9s1rpq7ba+IW61L/mgnIjBc3HQJo2ieiAd9Y1i5Zw/b57ckWXvr+Y/
	F9hz3JPRcVwOChQppKD5Tsvz/0bjdrA03AfFp7FBig6edDpCLWgMahJzDlJXIrcJhVie1I8P91l
	ZV2+E9Ze7K4IkkmNJ00jfC+TN2U0yzFR+a3AAEheQkKQmpyRj4mN4+GHwG9QKtB4bUwhZQMlSGx
	vwIYRzD/I1HdAxYxOdx0C6TKA0TbUXagZgZyMVNHGGVS3I64f5o9ECOaUCB5joeGSqr/awNU9Xh
	ry6HNs0buj+wsApQmHLgCM1HsPzn+xTR4OED+Z6EtzM3xcRaSYA2J7uK/HslWbouNchowxgAeJE
	/VCQA2Ll+ak3stw+qR/afzsLljN95b3pk03oeX9S1XJbxER6VGdaOU1ToXKMLLzqkRhpnLtJ5hr
	YcuBXmMW8GGoDMtn/Zyf83QnvXAYj410/FHl8GKcY4dyg39ntA==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr1017697315e9.27.1796326607405;
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Message-Id: <179632660653.1541542.12377092224886458793.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:46 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a16d739987d029d76025e1a57a06cf63ba1034ae
[2/9] dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/081bedc7cf324211011ea3c77e2a1ce47c826c72
[3/9] drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/9b1b064eb3c7e1841e3a34bf59283a4c2177659b
[4/9] drm/panel: s6e3ha8: Prepare for supporting multiple panels
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f092969d56bac4c31b4ca5dcc8ee4d7dfb28a494
[5/9] drm/panel: s6e3ha8: Correct the polarity logic within
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/b42a60aeb1391e3fe1008f190af35d8b6435c826
[6/9] drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/d50fa31a7069000228bcfc6ee7e507b97cf8856c
[7/9] drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3475fc73c9382a0bd3d54632a7969a3aa7ce5835

-- 
Neil

