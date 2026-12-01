Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135247;
	b=a4cRd+lOLNporZb0kfqk3QS+c3tVtBQVHXv0FXGztxokXI4dw+iIm5X6scQrrlv52wE2
	 /HQJwasR7IeZQOMRuikX0lLTc1Dqzs1gC0qfVuSyt2wmdbzJoMn5z4/oI/lxA5g6crCgm
	 xLCe1rmAhZ//qQIw9NW0yOjnAePqrM7+GQZ+PINAWBYBN78j2vGai52eJwpQm2GnLHpun
	 ThXLURiLyfMEBoRgv+culCHNJV6+9j/fztSIgBzP+pW2EcjU0NJue34PL0YyONkJTCe5C
	 cHm0Ev+2w6zExRBYOpDB+DJjiRtNEDTO9AHs1zMFV3bdUppL0fzwEijqN+uDDc7kqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
	b=qewVVCnswdZGOYucr7ecqYaRVlqsmJw1b5KyCFG2YOs0FS71kLjec1RU76qE3lt4tF+2
	 CtgDbAFvLRg6m/3psaYeuAGFACkk5VPYP2HItRdAlx//S1XnvoRavYUsvnsh0hX2dGm2n
	 CeJFVUxO5gw7po+HYQivEh28uCXIvl8neA9tB1zur/MTOj9JWs4q97+x/Raqoi0RNCYr/
	 MPNbLE7/XbX2DGeiSw9TjXt4k2lX5iZc3hMwhrYuOlfNW0LGdwlB0w14qkIm5pT2HXErr
	 aUtiz8P0DeyCEFed3xsQeam1CYGDsyRKLhshU+PGlhndFug6QLCcIkoeSWoLMLp+L1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E3C606A33D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E3C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adef2bf7acso9308361fa.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796135242; x=1796740042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=hAOh1ADFo3gSnycvt91m4FkxCQl79t3DT1BibgG+eRV4LqCpRWN9kk9i3DO6cRG5+E
         dXuHkO1ie4zmlCM+/4fr8aVEaJVwqlTxjZUGJa/lFVcI/qbM1phRxsZK+FNrsbhiJ1hh
         W0e8ZtqDiKQopO1bqvQMA0FoIVuoshvMyP+mB7c0WGodIL+rT98HMwaNE/p+5mDirLMH
         I/bEnxLelEHxYZk2beyVitZ7tGMljfok56NpZhj2rskPJfA3H+PIFfxZNvVG8+rOhS9Q
         iVf0GR1IRuthNGx1iSush0zh+z/moAd6iZuTmYxO/mgYlopHHPRGYnVU/nmI3LtVDqrt
         T/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135242; x=1796740042;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=ayJpGDiuGbw2aVSE/eHehC15+dCfWRyW75e7ALEedYyJ0og8RJaWfxqZg1h7U/oWRZ
         txv11fZZixZjVsWCJ+V6Ppm5Y39cuw3vLDNcjSZIrYlIX0icUwO8Y7yCHuutbcPScEmG
         MflAG3PfxKIdSMc0pd40Cj99wEhFr3Y9qk/X/EBywea+V7S7Rt1OynlBQU1cuxvYRZBq
         FYSjRCEPRZc6J95weAiijsyqT91/cEQzMcfY9CGZC4Aa1s0fbQBMRBoDWleSZmb2htKq
         PIdnaa9vlkHoDtFETlqkvKxVGTAf5an0EFqd1KHEwQZ5TOzs7yJg1gfOYusbKUEoL98G
         EpEQ==
X-Gm-Message-State: APuU4Z/C83o6hHz4sBdHLrUuucBFNJUl3VayW0Vp6VER7ynG1ijyIwoi
	ivvEBJ1R8x7LK8liOTyf4xjW08Y+Frpev1RuR7o7xlYXvfjVXv8adYVDAN9qYiOB9EM=
X-Gm-Gg: AZFdTZdJHuAj3F8v7Y9ln1/aHwptRgqlvBjM1jRjWsQfsv27ZWKslJxxGm9RVyFR/uZ
	e6R6/B/izSyEpVg2nA/ZBS6VvNwvn+cH996y5m3EnuMBu9Hos1MC4NzziRv3YftG32Gg3L9wwVw
	MshcGKNRYoHXGrs16G/z1SM/qK+QBH78DjViBQc2z+GyUPcaLNCPmOv55BogbLmr3L1AOSoqNbz
	LN51qsZCSnJScTlPBKD8sVl49UTZ2DYAssVK19B6hWONQVsSq/JL0iq9ICmtMv3YF6cJiVTeuQb
	pFYh9ZG3cdNo0+E9i5TC0uk9E2lG24CQb3Ein/XEbAFc3noR6H1RxnaT5bZz3pVhXqSFvRK+YCy
	OxEtaEtGrv7qOVZS5LtojD7hwUafR8Xr9/rN25J3G99EIflFM74tFvBdRupO3wE2cGpfRi85rpn
	A8ZVsBCxIgrMgJ7GFhViDjKyiX1HbLCgBiUiHvg+8fuT8cWBnjSgvGFVUVDg9mDTYP5Ho1m19Wg
	wQBNTdZ0iy14V+ss1Kio4R6cU71/2ntP2DsQpKWRrLLss3IQDT/Mm4L66UtNCgavRsKW7rFzw8Q
	YwLZErPb+Y+NqRHeY4QtVmHFYtHvl0A7G3DBaChx6hgdARCYkUav01tcn0jz+kJJIxifSo/JvVt
	RzbMBrg==
X-Received: by 2002:a05:6512:6719:b0:5bf:ba43:fa67 with SMTP id 2adb3069b0e04-5c1bc935c91mr11036684e87.6.1796135242151;
        Tue, 01 Dec 2026 06:27:22 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd018b3asm9010037e87.32.2026.12.01.06.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:27:21 -0800 (PST)
Message-ID: <02cca4bd-b57c-4a3a-aaee-8f50e85cdd57@linaro.org>
Date: Tue, 1 Dec 2026 16:27:20 +0200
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
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rajendra Nayak <quic_rjendra@quicinc.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 11:24, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
