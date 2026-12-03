Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269745;
	b=pxG4dqSBgMYsbkwA6ryrxhOJdi09lT7mxq8ZE6F1AGkQEyYdT44ymR381uVftnpKlvLu
	 AhQnOa7aUXpnSM82wiHx6MbJCiU36xDJ8gueWi6Q6LkeHVGnU2zk7aMS3GrJHaSt9P/UB
	 9eNAI2Sk63hQc1GMSTZl8gxsIKIu5E9q9E0cRTxz8Vo7LRpprZMwQ50Gpx0cH6BJVOOP0
	 sjjwD83O1m2RQ/F+VJMzotR4VQ5dkj678JY8F3K6Wp9xkY4bfRQxXZIJMZmd6eRv8vU3+
	 9Ue6VhE6bc3pY2tKCKdu7L4ipx+POAeiZny46+y46Q+Y5lg8L/2OoNVmCMyLpoXmWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3PJ1E0PcThlml2GHcTyM4XOSwtJq2CT5vJD8KrxGGdE=;
	b=mA8z9QHJ0TZ/UkleTAJHjmi9ymdesOfmWQoMux7nEbG7yxTQu6EgklZXFx2UGnLBz4RC
	 cR3zFgw52jIhSKNg5rCF2RyVhj8AJDUPS1ERSos/mTIhk2LSy8uhNtlATkZLY8f6sR/+T
	 yopdSxTfQ1YrANpLWfZ0+EYEYF6m2nS/se5rtZa4fT/0gJ9cR7H4o7Fw22c3khpJtHr6V
	 I/u2Ftfym47v+ohSsgd6Cd9+PMWV3Ma86dX86c2ZA3xsG8dpgQ9dKMkbFZZZJX+k5kXxb
	 RMO6Odt48k/RYna1mEO80waHxa/j2/880tH+on3dq0Or4/NZw9dfVe5bmzO1zvhFVVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0zXwcya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B80606A6BE
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 03:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0zXwcya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B281F00898;
	Thu,  3 Dec 2026 03:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269744;
	bh=3PJ1E0PcThlml2GHcTyM4XOSwtJq2CT5vJD8KrxGGdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0zXwcyaEm/HVEDKCgoMST+VfZj9i2FmAU9n8yyrPoSoN4CmsaD4LfaZPGNl81RGa
	 vFjETH2fWObpoLwYvcGwYXdPenJdnH1cI3X17LxKO89BClc2UbNQ9tLd9w+sNVEKy2
	 DRnxfzTBid5MjnhBxLtYCK3oHBnvsB9zHfVRDsqnrtdINM10YcCTDfmUs/ITGLsYGL
	 cbLF0K/g9L8I774/ccwTdNhyBc2iWVBepBD+TpPafIJKg0399N2HNibIDFi/caxYvk
	 lsglJmyuL9K8v2mvTgm1ENEYqRpo7QmI6HNrdQyqeJPsUoG+Qfal+w3YYxyjHM2Il3
	 oaH3lBKdiArgQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Aditya Choudhury <mail@inferno0230.in>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: ubwc: Don't use swizzle-enable values as flags for Milos
Date: Wed,  2 Dec 2026 21:48:33 -0600
Message-ID: <179626972555.564856.8567504939182165670.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-ubwc-swizzle-fix-v1-1-2dc84e31e22a@inferno0230.in>
References: <20261123-ubwc-swizzle-fix-v1-1-2dc84e31e22a@inferno0230.in>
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
Content-Transfer-Encoding: 8bit


On Mon, 23 Nov 2026 06:12:13 +0000, Aditya Choudhury wrote:
> Since commit 31e1c3248586 ("soc: qcom: ubwc: sort out the rest of the
> UBWC swizzle settings"), the flags field holds swizzle-disable bits, not
> enable bits. milos_data still sets it to UBWC_SWIZZLE_ENABLE_LVL2 |
> UBWC_SWIZZLE_ENABLE_LVL3. Its BIT(1) is UBWC_FLAG_DISABLE_SWIZZLE_LVL3,
> so level 3 swizzling ends up disabled and qcom_ubwc_swizzle() returns
> 0x2 instead of 0x6. The downstream Milos configuration enables both
> levels.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: ubwc: Don't use swizzle-enable values as flags for Milos
      commit: 7ee1c0cb51d2add250b4a1c9f21913cf74788c86

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
