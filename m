Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219700;
	b=eOkR1x3/n60gvPHWhGmJipjGl8SlJdFZwA9u/VH4EiZdTdPh8VVztOdvmIAZsyYiE04O
	 fgOCkVsG4RqvdsIiukuVi6gsPw2TlOZRmnkL2pZCGgCRWYnH6mkgVkNjwpGpI1LyCDq6p
	 X4ps7P9Mef8L8lfkdxdLveOhekfGEeDSyIh5LkOzjvXXg972Jj8GEr1dGkCsHryzbuZYO
	 LiLqvIF3KFZPZx28cIR1sL7bPl3XGqU3f3YO68E100u81wy9rz3KBA+yy5zlfI1dbYGu0
	 BCFQAA668n5P+sY3ejO6ZzjseLPlYtPmE/bIPma6dLeMf7Q/w11UlcFBctRnowbWa/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=;
	b=WbLRcc2S4xMTrI+TQ8ydoMCEC3DqXgrNJ965NUpVKNLUfwjLHl/RTQFBV8IJ0v7OOQIt
	 kqxGo6L7YxiW9bvswbp8u8ZysvNZG0rPIRic3szTELKyLM2hkjeLF75uySr/ZNEaYrfuR
	 Txe6eQww8bFg/P8GqGIwC4pr0wpCW6Ftu5zZlRKTV8dOyJgwXj3Zc8GQG9pJ1IGf3mOie
	 tEruZlg4ppcmNViZywe3njnoswL2m4HDacYJtmn4dvl7XIu9+mCYFqmhXhGVWmf+2+O2r
	 bMn5eVBiMsbZea6Uu1SIIw6+2AUkdAl/xfik5xHfXcxIwT6YIJt5Gjhqwvux+0CUC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgULqpyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F209E606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgULqpyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2CD1F00924;
	Wed,  2 Dec 2026 13:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219699;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgULqpySmajbK06xx4AjVjhIuguuV4JkWRvFK4P54bf6ZoOFPq+4ghTpiQGxkfK0m
	 6RB/cDG1VuipTLyiIq5fv2Bg6Jh2rgOqchTONhijqZ+pt/J2REJ8qKY/IfFZBqYJfY
	 Xu3AC0WdIi/qdj/3SidvgAmZ9KNXoC9IyOmODNu0e7OzDPXx65Ve4K2qbHxZT+var1
	 BMpY+IZ2euSGOjceysa/UERDEQAauYZGSzQtbhe4bNJtPBAGCeuO8f2JwhxVHud/jJ
	 VT/XrRSZDTi6PFsKwM+9D0CHzr6+QFbPZTIYoSS3GdD/V5mtY8yRkHHEdcQD0LeYsb
	 Ck3C6uDgun5Rg==
Date: Wed, 2 Dec 2026 14:54:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Waqar Hameed <waqar.hameed@axis.com>, 
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm Arm32 DeviceTree updates for v7.5
Message-ID: <20261202-feathered-merry-camel-adcc2e@quoll>
References: <20261126203922.14074-1-andersson@kernel.org>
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
In-Reply-To: <20261126203922.14074-1-andersson@kernel.org>

On Thu, Nov 26, 2026 at 09:39:21PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5
> 
> for you to fetch changes up to ae2005cea2e4f84692268e54199bb03f5c6f4558:
> 
>   arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm Arm32 DeviceTree updates for v7.5
> 
> Add initial DeviceTree support for the Qualcomm Kuno SoC and Kuno IDP,
> including the CPU, clocks, power domains, interconnect, pin controller,
> shared memory and UART console.
> 
> Clean up formatting across Qualcomm Arm32 SoC, board and PMIC DeviceTrees.
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof

