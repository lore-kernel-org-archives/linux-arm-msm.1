Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=SU2xuttVigP0CzYfO+jouMyjQBWVIiORkRk0Pd0tblE92JLKIpXjk7ECkivcxeKTtOBA
	 Xvyd5YRhEot2N062RcW5Rsuq9eanElP0koAjtZV21WCYHK5q0rs9HVaF/sAnIASA+v72c
	 BvX4BKu2CFfcXQjqHWKMYdaSYWpHTLZkQWQGeqVyGntXa7ERajk/E6kg8ViH6loFi+tXs
	 X3gcr6vC+azex4C+yQu/QdbfJyyt61pGRxlkC8GypiAiIhh9zQy4Jkm7O6wur1D9xhP+1
	 gZVhCRFldKX5TAvzGSp3FtkdfMaOMT8XDPLNOQ0iU6/pOKRzEe4/KiqkD7AqK1cIygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=TvVJjtrHbxtdejFn/98saHLsc2QI9h61xJFHRTKyuzpQT3j1d39l9/XdwrGugd4fAYGn
	 0y07w4C5BTNuLc1kZsDI9hQNySomwm/WxzzkMQ2iKG5I/bgtErUJ3KTifhKAfKlYpgSVz
	 +JRFlI4/m4YIgBQ6TSqpk1q7ROaWYWA7xP41+y+71sBOlFbMedgLSZgNTy2XgImt5hSXJ
	 WRMnevw9nMgCybk7okzj7VpFmni20PiAie9ajEQ/jQI9OBw/JvwiCcnSbvkb1turABNq6
	 B7lBgvJaeneC5N5wWxJLPnOao0uB4CwyGXrAvV9Dys2CL1VzneqjPfMpDQm82C5BDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC07D606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC07D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286197eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=Ew05vELldl7CAmWmPnYU1FyKJRedvNgDQL9HlBS9Jj4JPm82eGEQn/6gDWGiOoUqRP
         5/m5hNQ69N7GLBYqTE0PrvLJgkgR5H9RPwM11ZjxQWNicmFhlm7q6+Wazd0TiODMqF5Y
         /yJT/AeuqU+sz2zTRtEx1nov73Dbv1TdvWeL7KQAjGgo5/X9/hbdc41v+Y0N9lTox/Ea
         qtTpZIuHfvm4liZf/2F/1gNzpB8vjVsRFQhOpOJFCrlLqWXW4saT5J59kOU3le3TCfYf
         +cuyzDkTtPME8i8RyzhQKBj1v5lD8kUBI4eIhx8unTFPRHoc9y9Umo8T5dZatRdOs5Be
         v/TA==
X-Forwarded-Encrypted: i=1; AL+hErHUuFRt/TH4woz2rr6JizblKMbgDkGNCVtobpH+Npx8Bo3nXKatVlT1NK05GHlSZe6GFNxOg4mThzBZApzO@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Is7HJ2kcOyGJAo6D11jpXe+Usw5JGxOiHVqoBEIgJZ/81zao
	kZ+/FluU8z6ZMnrEm8vkoch8YxJT88Vg1gkrDjhU3tqe+zzfJfNJD018B8Vlu1aoGm8=
X-Gm-Gg: AZFdTZdWybr6ForMbQDNOWL6nwtSRWmIeNASpbgSEo89N7cLyR+bWgVUvgnXQ9aIbnn
	jQ37iFN3k84h8uqj8+exJaq4W9YOQp6BEBWdx7+hBcmBROBbEYJKGoFJO611HESqyoSL/peUucJ
	KDphS7f1Ef/Knk+Xho3VLrkf4YUj3GkowTfVB5+MmtVuFTMcLoD531PGZWC4rjeqsqA2DFhXw5x
	pPPPK7seq7c4Da0FxqsB1U0FRJBmvJNR2Za+p9UZqea50MNFOcxAZbOsqOmkQ8FobTx/HnCcdNi
	9OLsnHxGyqESe2D0Si5A6UFvqbfJcIOnJetoEbpU9AAKNzZv1cAz8ftkxVaGoT0vBXLmrI+OA3h
	BTTjiTX+ButczrAYhyBTWW2m9Q5R0O1C/FRM/AbU35AgiorMq7Z8C98dCwAduCwfQgwXGRMy5Jm
	uTLkli/+yFq+lQg3Z4fmPTLqb6WCMnTNoxo5bTSAqDES4qftTchiqJ4YBvsKZ6+b8O4dyHRr6ih
	Nmz3PWWn5S6VSWZdc2h2SpwFROm+dI2MxbaEDAUQaj6/C/wisIW9IaoKIeix4CzCttNLduZm5cr
	fm7PTRTAdUXazL95VnzK8nuaGZWavqu0u22fhAR4jOcifUaK/AZY
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
