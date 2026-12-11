Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997629;
	b=uqzkoJboAHgE+AKZqCcmHphrcd02XOh6AVXtlm8nIkkZgEup0a+Vyaqd6PFDo7sZ2eEl
	 bLkTQExBh6HGgvWTL94EMytPBkK10hhQ7BTVM1KKtpNJhSn+0jmYabnnqu8NDIgEjNh83
	 A4+vV76wfaSnGo1JY78fJzaBHcVX5l+G/qb6imVh1hgDh3Il2MIQcwJ2NAlTrfwLB2kbg
	 aDJwAevCPvZXD5NCIbXX+J/LfuSc05t/aRAWB01HbSGpWVWL8c4g75OgQLJ6sSfUEDnlE
	 3fmGFfEaO1omCtlgZg28mdqhVv5dymg1VKyQwRAv9BYc3z8CK4J5wrxJquw8SD3DPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997629;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/a2mmvJVxSy09YWWWDTqf3Jx/6c8vwGjPzYruo5bLsA=;
	b=4Uxz++JZ2CqM+8aAPdnHvFW7D41Sy0ucUKR/+uTsmH7d9g0i/Nuhm0RIKokOrBUXVta3
	 JU8JJoMgbEjddHPFd2h7jfCBwn/Xs5NoBHKYcWe0Nu2JvFK29bRJzTRLkpKx12gntpPti
	 AjmHEblf1Owa8iYQkP8oThOxBchqyn6xLR1H8z6dRQXAzskYCtqyN6Y8miZkP8exTTSRI
	 eT/LnV0H1NwZ+ZA2Qa43okRbJZRS1g/lYjZXyja2inLydhJgQr3i+Uzg5P53m0XlyHgSE
	 XWhRFB7U77mC9X1++YTsEuZyFYW7FqwNrS/9uXNX9AHtn/IAhFNNKpKAP8kF1pVBSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MWpqXoAr;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F98606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MWpqXoAr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=/a2m
	mvJVxSy09YWWWDTqf3Jx/6c8vwGjPzYruo5bLsA=; b=MWpqXoArSEW3O7Oqub4/
	GY136QcAWlRxSt02D6qXx1M71708/WvT1rRmWfuUjX46OuwVxGwd+uZwxtyg1Jo2
	vITiCf6F1d5RkEQlIbik6dkJS9oL76drqxp8rPMejWTU9dkTs8Q68fooYO2vw9W7
	aLCHZUE3Yacym65D6jxmX4CLBztBhJmeOM+IiPdWLcOIcwM2Z/ihYdsqFsRObQ1V
	4aNnR9pO2+hFvQnkz0lE5SzEQ5W4xveONVRsGEBEpU6IADNcwv+DW2A10bq8sA6c
	7JOD0BFDMcKOHoeAOKyobm4NHDHTApsFEybthoPnjmdXW4nzbxJh65cSVnzESjA2
	+g==
Received: (qmail 1426652 invoked from network); 11 Dec 2026 15:00:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 15:00:26 +0100
X-UD-Smtp-Session: l3s3148p1@L9MvHVxiTtkujnvP
Date: Fri, 11 Dec 2026 15:00:26 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: mail@andrewgigena.dev
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bryan O'Donoghue <bod@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-phy@lists.infradead.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/7] dt-bindings: i2c: qcom-cci: Document SM8150
 compatible
Message-ID: <axwB-pBD4J7OCslM@shikoro>
References: <20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev>
 <20261106-sm8150-v7.4-rc1-camss-v3-1-0103e8a0bbcd@andrewgigena.dev>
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
In-Reply-To: <20261106-sm8150-v7.4-rc1-camss-v3-1-0103e8a0bbcd@andrewgigena.dev>

On Fri, Nov 06, 2026 at 06:35:33PM +0000, Andrew Gigena via B4 Relay wrote:
> From: Andrew Gigena <mail@andrewgigena.dev>
> 
> Add qcom,sm8150-cci as a CCI v2 compatible, with qcom,msm8996-cci as
> the fallback.
> 
> Signed-off-by: Andrew Gigena <mail@andrewgigena.dev>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Applied to my for-andi branch, thanks!

