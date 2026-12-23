Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031840;
	b=bkyCI+EjRtd+ChjAZEprBuKZ6RXW4qA8iIYsqXNtGFvmHjg8FYMSq7xKSCy5VvJ/4oGD
	 qO7L46sgobAgHVVgRQ5MnQho1SYz8Y+2Ob255FuHrVUAPiAfTfB7RwCX5hc/gyNd0aOI7
	 vYMhb32l5q517iQcYKjjY2LvvAZ2WJzDlTiYXJoKkDcVzzCqRohIkzFcEFhBj4ZeYNOPG
	 5iuPCJZamVTTnEIZNgnrH+vYnU05yN9/KKjHu2bzdgzjM+ld8w9pS4rxHr99YrRu8T0IO
	 7Yas0RQhqbjrXuwvDBo4Eik/Y6BxbSaWl188ebJiWW5ZNVVPVT4X1kWNYlyyJGYUIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031840;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aYoF2GQk4PlHEr4icJk6/OeXVR1g3QWZkgcpQSw/Mpo=;
	b=Ltd/EIEG9oKfyOx4ErL5MRch9y4lyvtOKRbnUgL2EAweZzeq9yTskBWKLISBcC4Epj/E
	 SGEkwWFAyKY2zthAGeHN+9LRQtW+VDQee+JxB/eYRyZOaHnXNdg2df9FtkneZTCo9X+jI
	 QJM++a93jYjRzNokBAKppGWSVLbz0lJW8Hk1j7gKCMzaVubu5DE3dG3qBvwQgdnpzNSu1
	 cdbQzhdf1zeye7v8hVIotCigX9m3FA8ejWlTX2jhe/Thd3HKk34Yi6/AVmIbTluK7OAko
	 P/JWBVK+u88l6zWIWkfkBLiv3nceB5/+t26eG0lhO5G5xF1w16vF/XyXq9hStIz7geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaylGmSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5B9606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaylGmSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708EF1F000D9;
	Wed, 23 Dec 2026 13:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031840;
	bh=aYoF2GQk4PlHEr4icJk6/OeXVR1g3QWZkgcpQSw/Mpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oaylGmSgYC4VwrOsVo0R4oKwTAvslWrgAW/v+IZyn2dTp853K1on+uyGBfhPr10AL
	 M3quD9XJ0wZzhHHKAK9zSKu4sr1v7NaG5xVYDfxKLjmYlc6+7ihwUE6WCQEVZGaM5v
	 D5RAa+xaSdhG4UjqTitItsgv34y0nHPnRtTQ0GV7l8JxjP/ssiMgzQ3CdsCAQpfZAV
	 TjP14+OFL+xFMLTGycerco5qsE4qL3lpYQkxV73zcs43nAkWmE9ES3fYmwKBo1qLdo
	 ZzQ1m/4AjuKFYXOd6Op0yZdjgQisEo0u0jX/dORajh2/s1iXDAcOCad3rBg2JFe7Tu
	 RFwF/uWV+thPw==
Date: Wed, 23 Dec 2026 18:47:12 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix missing shared
 vdda-phy-a/vdda-pll-a votes on Nord
Message-ID: <ayvJoHKl2k3W24jQ@debian>
References: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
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
In-Reply-To: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>

On Fri, Nov 27, 2026 at 03:19:40PM +0530, Hariharan Sreedhar wrote:
> The regulator lists for port B, C, D, CD and BCD only contained the
> per-lane vdda-phy-x/vdda-pll-x supplies and never included the shared
> vdda-phy-a/vdda-pll-a rails that back the common PCS/common block.
> 
> When a board enables only ports B, C or D (or a combination that does
> not include port A), the shared vdda-phy-a/vdda-pll-a regulators are
> never voted. The PHY common block, which backs the DBI register
> space, is therefore left improperly powered. Accessing the DBI
> registers from that under-voted rail during suspend/resume crashes.
> 
> Add vdda-phy-a and vdda-pll-a to the port B/C/D/CD/BCD regulator
> lists so the shared supply is always voted whenever any of these
> ports is active.
> 

Someone really needs to add devm_regulator_bulk_get_all()...

> Fixes: e397c8507e36 ("phy: qcom: qmp-pcie: Add Nord Gen5x16 PCIe multi-PHY support")
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
