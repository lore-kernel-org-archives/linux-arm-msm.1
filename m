Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045137;
	b=nfvB2gr2gGdLQhhQTyaLiUcOuASez8svllOnYfJN6ZHgHlvKkpxqYfOYnrQomeduqq93
	 GHaLuclaTjd+hNLavt7aGc33wPCsdqFSha539BHM/sXAht0mo96Pt4SZ1n9y3Lpmv73Ru
	 2qEvgrJl6369JGjBjZTU8fxcaqWbJ1lWOq9PSIThVQSRxv+tglhrIVfrv8PpmP2Q3iEEC
	 99wDiHI+K7MeMDo2mZqHZJoSWOQyFFPAQMBtsfEePUynno4vkIs0resyeGKTgrQmy5deb
	 le+vhuAd+w4ENuagCXDKzwsbZkjd2X9AP0sY6NA9p22Bh1awwy8gtqXHvyILqnfs2qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zdrPmzKjRnLryDtk21K55PkqnEXkkZSrmMnACty7RL8=;
	b=3+n2KD7tsiJIXfu86e8nZvHJVsiZI46ll553R7knQkBupmIpPFU+KVICLbVdDB7qIgin
	 gKvwHvOJpWpnAOnZMnRA+l9B1dAqOaP9L0sbwxouFbDQ2aMgDDj9t4RhywjjcFfb2IIjR
	 eHnCfFZf4UOh9JfjdCyj8/YwsSV23QCemC7Evf8E9EQKgxrwo0+9ENPS1JDZRsA7Bpd8R
	 rc7afdqxhAd6VJF53aQ9e6NPYsar9urCOAWBl8usKw215WHyBD0NU4X94i1H91/3UtKgu
	 nI0IC6q4yuxLiJPGAuv76MWxBLoW0F8hrHltAoaWWLjIArrL6mv4YJbBmT2az1XTLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDieUFMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96255606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 16:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDieUFMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD6D1F000D9;
	Wed, 23 Dec 2026 16:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045137;
	bh=zdrPmzKjRnLryDtk21K55PkqnEXkkZSrmMnACty7RL8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lDieUFMiUH9G8PP2Dql4Noz6rWQjxJl2ulgtO+p2x8f73vxYuBG0XD2Z9vLsr94Ja
	 g3EoCINPt6woLdn/Rw7bjATnSqYkccL0FG1CtIHrsCRX96TTTiIf72WNPGcmIAqEjL
	 VJuro0e43+RawC9rGXPGhoXL3uWV5v6u1vZ2Yt0L5HenlCQu+fCFO8zb+u1jiwgO/E
	 /ejqDwC6952oojnCC0+aj576VeZTCVoR8Xzix8aPz8VRyHtmKjObjnWkvaqaARe88c
	 Bh67onh5R98+fVw4+OzdvsZIKHySDr8bfnGxdssg6Gc49f9et26Pq69qciK/nq979m
	 fTgRi6NF0yj4Q==
Date: Wed, 23 Dec 2026 22:28:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Christian Cortner <ccortner@gmail.com>, Burke Cates <burke.cates@gmail.com>, 
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Message-ID: <ayv9wldh_7iWeDE-@debian>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>

On Mon, Dec 07, 2026 at 01:57:25PM -0600, Bjorn Andersson wrote:
> The programming sequences introduced for v8 doesn't work other than for
> 4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
> 1.62Gbps PLL lock isn't reached.
> 
> Update the driver to match the documentation (and Windows driver for the
> 1.62Gbps PLL settings), to get past the link training on lower
> resolution monitors.
> 
> Changes in v2:
> - Write swing settings (DRV_LVL) to the correct register
> - Configure TX LANE_OFFSET
> - Fail when asked to perform after-PLL with a single lane, since
>   expected values aren't clear.
> - Correct confusion between LDO_CONFIG and LDO_CFG, make sure LDO_CONFIG
>   values rate-specific
> - Drop 0x20 bit from LDO_CFG
> - Initialize correct DRV_LVL registers
> - Fix bogus AUXLESS_CFG1 write
> - Link to v1: https://lore.kernel.org/all/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
