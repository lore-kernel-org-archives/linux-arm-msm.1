Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327246;
	b=SjICIVc4tjd2ixIfPSpKBNEVMuctLDkNMkC4xXRucoEZ0XleKMHnW6UCZrBA1Sse+SIX
	 xsv6/3sMrWfGqkuw+Eg0pDMmeACzjD0wtTEtoVobfZykxt/h056j8QPqV+blvnKG0nw3F
	 5EWORrrgUJgdTzwKe3Gt5FV+bD82yjnJeZVDbgMri9GbuGtYj//+0yHiEr8XKeWy6hcBa
	 zWsF0USHpI65NiNdTZ94Fz0S0B9ndMDIpnExxCHlIia+9D8J99foCxRqygRfuQWg9X5/a
	 ylAnMimE+nMJuBJKUvmBGoB4B2qAC/ieN+Juw30gs1CxOBuqkL6dW9OHjZXMzFdTK+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
	b=theTwCi7ILPuFzsuYkCeFWaLKe7Ou2Ds8/gCxXUwoIg0BbowJRlDzXi9+QCKH2gA2h/L
	 5C6cz5TWlYglKPs1ZgrIrXgfVaCAJvMjOWcXRlBehEeCvsr7BWmcxlt8idIgDTwIvs2l5
	 maU87tmExHz8IwZRG8G18F+0hvKk5aUHmjehGrNzyhoXJRR+1aEqBpzUQvBN0piiV4+Gm
	 QxQ5i5I9bbZVmAhe+yvCIEQ+6bvfmJ4I26BIg2Micl83ydaqKoRTxlAnVXOVVLZ8eP+Je
	 uJj731a3AIymzbNvHqyAv2rXwonDTAXdva6+O8t6hkaajPJ2gyWVn8tQC/NFMnbtlXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nfz+vHOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6579606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6579606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nfz+vHOq
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5e346b658so5548387b3.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:34:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327245; cv=none;
        d=google.com; s=arc-20260327;
        b=XGEo+HIW3qyknKi6nu3acb1DHRFgIsnm4UbgcVrK+JX8TxXeJraObFygvnQclZAi6M
         7OWydI2jCOxIvK3K2WJQumGerlbRYjdrjRSHx5bX6FWDDsotrA1sfCNAGH14XqjDUCG3
         m1WrjlLq2CIR/InoNm1RlxrXs/qn53kBQUrpY6Vpm4Nrk1IiOGYB3SrGwfJx4Z1CAvlG
         oC2VQrBricWotk6S5zlU+o1WNZrOAvuqgnwUrc3kqa2nuNN8sW2PIF40Vu096aEvUmbK
         xJORY7vcg74Lbgy7BIuWJYYXcXIpNa+MaI6uSrJ+ezQcLuFNd8ZXRNDMQqeOBjxpo9qw
         fjLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        fh=gKcmeyW4Hc7Ylr5t6A8FjFoEMMu3L7XejEyhF8Wxvzc=;
        b=qKqiioIVC5pZpWKS4eqstYy2a5nj02o+Od/y1dXWWXTzkwAvzubIGfug/Wq1IKLZQs
         XlRQ1d3CiHyoIgSK/qFZo2rdF93LBmRUlAesO2k4YaYyYjQMLrjhAYCMH5yehkqAt1qF
         mpgjSEtuQjAvvZeVGJURHMqXpUtdKYowNNnJy5r9E6W0ddmqX4ZRd1AxbjQcyrWiAtDx
         GcZPUQWpnhNxxof/Oz/K9ulSopg+kHcpT7RlNJrDMIlLb/rCgJM/eh4nCvSgi0S3fjAr
         JvekgEwmHCty6dNk1SwJ9TgYGwHmIBSZG+CU+FB8gfSs14XL0L6Ymymeae0w1ee+VJau
         YQRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797327245; x=1797932045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        b=nfz+vHOqP92m/BnmjeIr+A3Ax9uBtMjg8Dz0UGoCvPSELMBxYKxEF2A5LjzRLUbXvU
         7PM4HgMzLMViaoCXJkPPlm/57Bn5GQJrFM5VBVYxSRMTZoAYqVJtJRUoYPtgvAD7KOEg
         b2pBXOAh323l67QnZ6XC9ldMv4/qDvmSEigD/VG/Wd+7VsXb55VoBCN5ptogV7ZdFbFd
         dCLPGOxo/YwRgqN+iPoegbngqODh/PQA+zi6GQTPKKAt5GzCH5jOFeyJs9dYOdkOjZao
         f5W7ZFOHB+D3uF1ZOmB9Gu45PQhYjE11KrGV/3ICrflaw+Io0mUwHjbDL3jJXvBr2E71
         ADhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327245; x=1797932045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        b=ZUVvY//Tj8OJsm6p0u7sXif8AuoNiw/fmrbb35AgkoEu1vAZu8h0T3A5TC2s5jsMQm
         3oL31eX3emkKqIWe7N8TU7R/gSvjEz/RFIfQRLfTOV65m1GKelzS+YAOru5oxdWwQYkc
         br/loIS2Nuwlehb+lrKtrRylxw49SZUSJRajx32KrzAfxaXn5FiRIEWk1SXW1GNR6dhG
         /1AFHwVY0zI8X6yqAMMq8WhKwaGNwlwbw+J+0ZxQyYVycSNkaC0VgveH28c0klgl4QPL
         onaVNxpIbAdrhnGQvdZGI0Ti54UlyRLCZ+plqzTqF1KxNdzqmHvjll3HMkpRg+fY4Gi1
         XNOg==
X-Gm-Message-State: AB4q+uF/asv8POmq5ROcVRBMHfvj0mIqa7C9md59VIgxJalDpju1HL1o
	iY4LYI2mUeuZeqVrrgxB9xiBdH8cUDBjIkT/SwAAD3wECTIbHCCzDYkbbSei8rjBwucbJK9QhSt
	bZV1D6SHc6iKDNtY4L/JRN3X2PITC/GxgHy/qixiKLA==
X-Gm-Gg: AZFdTZfo6wgPE32A/uIQnEjVthgxKkSXUgFFc1vCHIkjS7LI2woA1vX5I88xJM6L+fV
	bSzyBCisImjDZrgPloWhqn0Cze7N3+T/L7uDxMNQDWxtLjlm0E9x196wSius9J8b//NB4fEDbaN
	KHnGqjZzVp0wA/EDeWuvmFZeamZ7wQmmfUZ6Pweg0nNUhZ1qWi1YUYDpnMw2gANu4+1qW9EBZ57
	oaoIPQqGEMi2YUGIKeQXkYf3+4fcmTPIdzFV8lOLdnyiV6dsV8Y+2aGIs9VWtz50ooQ8niaoz+y
	rLNkxiY2WK9eLEi7tQ7Kre5TvAHmx3u0Ej5Qncc20ry5ymWqBlwmmCU2UWxmq4+p0SGHm+DwM5b
	hmz7xwdYXt/YTMiGqosGQ5ggDbmTq4W3BajXqP7fxCg==
X-Received: by 2002:a05:690c:c617:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b7a5cdd060mr5892257b3.44.1797327244671; Tue, 15 Dec 2026
 01:34:04 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org> <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
In-Reply-To: <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Tue, 15 Dec 2026 17:33:53 +0800
X-Gm-Features: Aa3M54rMVvi9Lb0CzPT_R1mkXaybcJZvqxNIargfneROSlH9Wh2xV6pTkj0e27o
Message-ID: <CABymUCNN+F46Mi7zX3bivvp7f_gu3N1=cgjPUXGJzTsoBRhjaA@mail.gmail.com>
Subject: Re: [PATCH 0/8] drm/msm/dpu: Support dual writeback for quad-pipe case
To: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Any comments on this patch set? Thanks!

- Jun
