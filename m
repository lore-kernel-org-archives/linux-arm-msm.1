Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114811;
	b=1WPf+/TrxdXEDYWVba3b/6LdLA4QMzPVRSnhj0vUQ3/AC5D9YUSPwGO9mGM35fn/dVMx
	 SsUd3Q37NiLeygk8ilb2Qstdzu7AW7+T3pgMDG63tW36YsfMe8repVIhPmJH6kFpxEWox
	 vuasrhodW1ra3orbo0ntoGxZivcrre8xaruQi5RH7AcT2iBbI0Ph2onNf8A8/uYRkXl38
	 pu1NE45IC4MiTQwcP3eWiwvitIiEQq2aEvohY30mhiec+fEBFygp/YaqGrp07BUe65921
	 ZHS6rxQapF2IWpvXeNxL2phTOK7fQ9GNs65iQZnZQai/d7kjkNoAubX4nHhFjn8F9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3z9gPO7JTNZ8vS9dR0V6mdRNy7kRnjliTSGfR6mqQgQ=;
	b=txaVjwQdxHaU0HqnFNSL836fJzOlawGQszphLWA6hW+JtBFKWNEu3w/aHwZJ82pBeNf2
	 kiAbhLsrbf4Df/x123vB4xrk9ktZDd5Y0MIMCDqFpbO4JHm7Yao93uqksl5vcT4Pv0GhX
	 nzB/c3moZMzrF6uglfbF0sILDHAF9F7npC2ILJf7EYrwBwqnSfPJyXW5yqMRChfImSy2h
	 bXhNlOJanqgGMnmr8JYCUQ3eZ1IcTgghmHa0QG+XSCFWV3wSJ/BHtmdZm5MX2i1dsMgoc
	 0RH+68TwHrMhAajTh+sYVaCXb7mWRB4NLn/IM8XlbbWaPM6hSh9g3qM5ERlJoMPz0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUV2E11C;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35237606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 22:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35237606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUV2E11C
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04f61282dso11166995ad.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114810; x=1797719610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3z9gPO7JTNZ8vS9dR0V6mdRNy7kRnjliTSGfR6mqQgQ=;
        b=fUV2E11CI0RTLWFFcIRUqy8gFpscdMSPw1qpV9OLRHuJYf067W7UzJDaQe5LaQk4mK
         eXHfTET1c/YSZ6vyAlSQ2pSh1jj42eI3HBQnODd4nFtdbMwM8JvvbDp9MS2ecesoQx12
         aNHvNRmy2X0Dn+v0LOkfF2sifPiEJuGCYCBn4RiBQ8hUjdYfjfA/QNr6Iiw/I3GdeFb/
         Jp5UWfyYnBBYw7xQ7A3mhJM9g3fpJku/AQtvpIcC29jUIJ14PHwRdVcc2d7c4XpIgZss
         J9yIehJdDJsnScSA6citUplWWqbCTbXsGyRexd27tM9Ak/R86N447kyNPfqNclZLsfkc
         bjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114810; x=1797719610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3z9gPO7JTNZ8vS9dR0V6mdRNy7kRnjliTSGfR6mqQgQ=;
        b=TN7fuLfYU8GlbNzfmhuQ9jGtSny4e3PbW4vk+jtrVt2IoPE1NX4t5w/J/b9zcr6qWt
         7+7hJyfqhmM10xkuY52e6afhm/mLpQKud8pjdecnrM2BB54mk5i4maiKcOw4bFtcl+NO
         WBd+btflZkg8HFYdqbbYxPFi/8X1exnBzx+zunn1WxJVM7beXHW7nsLxO0E4cqD+nyad
         U8Njv1eoXzKbmUEqzZApiG1b/8ga5VHBle6h7yRjnBLq5vSzxmzjIsRWVjHYvjx2mo9R
         1+kuE9PQgXP3+Jv2rb7qQQjVdneZbEdP8IqIocT5HXmPa4UD1+mn5TsF/FqjC9yMX40J
         azQw==
X-Forwarded-Encrypted: i=1; AL+hErE9OM8a9g2bXQ8INR6uO2CIivpjvdDMA67eY8ku71mFqx/z8lKaCjLXdjmL247te0Q6EmAuLMJDtEvrESm0@vger.kernel.org
X-Gm-Message-State: AB4q+uGkW2eYNNfxFsNDKNn6DZWh+8GsTpssT+MuuJDUEOsoP+eSDuXI
	RqybPLlvZzgWidtJ1y022/X8+DfMca+NmZIEnsUTOfYZomeQicXze2I=
X-Gm-Gg: AZFdTZemyiHUvrFNjmMgZu+kDmOQuXNge1dhYrMy36CKsMY+khpYqQHIg8iUI4/lV8m
	4DLFn/s7L7K6lBv7gyH720DrR1XqytyXPpDfuBaEXzfwYrmHXdN3CIU2G9AM/2x67TFVY43jROM
	Qu4VybvGHsuPkrUi00DTeCncYSQdcF1fi9mkoHuHo5oNKnmaefZcOJh0+Kd8uYiKKf5ieMtDFeA
	3dqoCKpaD07DZolRJI/+YpISJrgX0v36vy0+dv5jwIjXJiFY6OnI0uRiK+xfdYG8QaMRbOklMB4
	Qa1R7O1s3367VUvxeFiZxn3tbPMrTJao5+jvO4x+KlOrHs/o4LCrilQtMd9SOOEsNF7CyagkVlA
	j0F4E23si+XWNOC7p6LcJLztJxL7jtcWqb6VtWXY9jNuMeeeHFwYw9LC0rGCQoRHOJASAkgHofV
	e4U0Sb+8PJjSoBby3B9/nSNkUYqY7L5KlMHLq4Bojap+EJWbPbiWECQpPH3GWOSrsUcAQUn+kfI
	ucVMjOosnL3T+XFXfK/azmJOznFlPlBcuDKKhNbz+HxLuFVClpklB6ICFcAIChre6PJweQiacgM
	ag18AHNjMmO39oqA83Qfb8NxkyFQR9ewWml8yplDZXl9tsWYosZSIEAGWbuGTxx34y8c
X-Received: by 2002:a17:902:dace:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f4a91f1e82mr16346445ad.5.1797114810460;
        Sat, 12 Dec 2026 14:33:30 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm8833675ad.3.2026.12.12.14.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:33:29 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Christian Cortner <ccortner@gmail.com>,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Date: Sat, 12 Dec 2026 14:33:26 -0800
Message-ID: <20261212223326.1146244-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 01:57:25PM -0600, Bjorn Andersson wrote:
> Update the driver to match the documentation (and Windows driver for the
> 1.62Gbps PLL settings), to get past the link training on lower
> resolution monitors.

v2 trains reliably on an ASUS Zenbook A16 (UX3607OA), internal panel at
HBR2 x4, 24 bpp. Both patches as posted, on v7.4-rc5 with out-of-tree
Glymur platform/board patches and a local msm/dp patch that retries eDP
training and logs each failed attempt.

Link enables with at least one failed training attempt, over console
blank/unblank cycles and warm reboots:

  v2:                                 0 of 500 enables, 0 of 20 boots
  v2 + four firmware register values: 0 of 500 enables, 0 of 20 boots

The four are those of Christian's five end-of-power-on values that v2
doesn't already write. They made no difference here, so I'm dropping
them. For comparison, v1 without the five values failed on 30 of 400
enables and 8 of 61 boots, but that was on v7.4-rc1 with fbdev
blank/unblank; I didn't re-run v1 without them on v7.4-rc5.

Other rates and lane counts, external DP and suspend/resume were not
tested.

Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)

AI coding assistants helped run these tests and draft this reply; the
results are from the hardware runs.

Thanks,
Burke
