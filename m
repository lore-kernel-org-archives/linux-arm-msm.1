Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427342;
	b=jhA7j9ZiV6YZvJnU/lguS8mDMW6KQdB/+ZaoKC2xFfiai8p3Pv87lOzZxLPgGy8Omvhs
	 d+DDA5WpAqDcxPlL2c1KUrl9QIUfJhUf+ic3LB+iUC44h2Q2X6oE9M51PNHAl6Dfw9+Gd
	 pvd1Y/+1xJ4ENKavTL2LHHvaFimAyZHId0hvBhQKJ/l3DlIbZn9zhp6NaNoa/AIlpQhFu
	 z5JjddHey4i/Pz2mCz38mjOutNCX3h+ga2JE//9D8jY0tnYMxnmMaX7Tl2tfyWU0zr9am
	 65TCPYCKow5IAd7nA7j3RU5xFgcUFTRlGwEUBxrH4lJGtb+fytAv3nbCYwXHd8woOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+B16b1CTql7dRrN4lX8DWPNOoT9VSmBZ6LKfeDFl1Ks=;
	b=LSuj0PE3lUMSlAoyizQGOmh5eco3Pm6NW0tkfKqp5lFwsDO+mliystqt66B5doS0knI5
	 /HBV9w7XTOrYf+gPIsKIAFRiCI4xHz7e5EjQ3eRYM7/jwkJBiZesC03GQaqg48QDb6JmW
	 ZmkYEQjX3Kj+4FJgi5EhzPpcIox8j/m8z8r/1q8UvcMln9FMBW9ZwZuOp/qp6HuJiZPV4
	 LjIbUwCMDTDab1I6E1oaVcsERtBbe2XIyJ+4nbyqmqdtmGEZrm2JNeASQ73XrHzo8AGbA
	 zsoPCcdIlzdL5pOkjxJcdQVc8nVG2DwCX0GkoLFoAkca30QLDYDqz/GLb65ZCBeWQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXZBtxIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E47606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXZBtxIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C701F0093B;
	Fri,  4 Dec 2026 23:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427342;
	bh=+B16b1CTql7dRrN4lX8DWPNOoT9VSmBZ6LKfeDFl1Ks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QXZBtxIGktyC0+1OaCw6G9fhlkdyCiUfsOi27Kv1lBm+wMDB1V/imVN9nvtpHLMGW
	 wW+RPR1DHWfV4KKkqRPqq+96xYiIL/3LHxPs8mmPOpXDWwzAQe/Jj9pNCAoTQdw/ZV
	 dfS7hkqVGj4w3qBSX5b+aut+CcxJAIcn9UAvpgzMbO3PSTVOR29k2da4zj2uylHdMY
	 IFkvKZbb3P7LCJNBnbr1atvbBEPWcbCe4YcQYaXtqEuVfT35c4RR8twN/aPqyHc/Zs
	 w/PddTOPwkrftTmdmQSv2O9fmOOXmnQeA2npdlkWqz7LGY8o9HNEXPdgtjsUn5v5a+
	 RKusDjney8Rlw==
Date: Fri, 4 Dec 2026 17:35:39 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] soc: qcom: socinfo: Use GENMASK/FIELD_PREP/GET for
 SOCINFO ver helpers
Message-ID: <axNOJ2hMh93oAeuD@zenbook>
References: <20261203-topic-socinfo_genmask-v1-1-b38887d793a6@oss.qualcomm.com>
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
In-Reply-To: <20261203-topic-socinfo_genmask-v1-1-b38887d793a6@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:18:17PM +0100, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Define the bitfields explicitly and use the compile-time-checked
> helpers to improve code hygiene.
> 

I think this looks good, but it doesn't compile for me on ARCH=arm

Regards,
Bjorn

> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
>  include/linux/soc/qcom/socinfo.h | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
> index ba823a0013c5..0a78decfab97 100644
> --- a/include/linux/soc/qcom/socinfo.h
> +++ b/include/linux/soc/qcom/socinfo.h
> @@ -3,6 +3,7 @@
>  #ifndef __QCOM_SOCINFO_H__
>  #define __QCOM_SOCINFO_H__
>  
> +#include <linux/bitfield.h>
>  #include <linux/types.h>
>  
>  /*
> @@ -14,13 +15,12 @@
>  #define SMEM_SOCINFO_BUILD_ID_LENGTH	32
>  #define SMEM_SOCINFO_CHIP_ID_LENGTH	32
>  
> -/*
> - * SoC version type with major number in the upper 16 bits and minor
> - * number in the lower 16 bits.
> - */
> -#define SOCINFO_MAJOR(ver) (((ver) >> 16) & 0xffff)
> -#define SOCINFO_MINOR(ver) ((ver) & 0xffff)
> -#define SOCINFO_VERSION(maj, min)  ((((maj) & 0xffff) << 16)|((min) & 0xffff))
> +#define SOCINFO_VER_MAJOR		GENMASK(31, 16)
> +#define SOCINFO_VER_MINOR		GENMASK(15, 0)
> +#define SOCINFO_MAJOR(ver)		FIELD_GET(SOCINFO_VER_MAJOR, (ver))
> +#define SOCINFO_MINOR(ver)		FIELD_GET(SOCINFO_VER_MINOR, (ver))
> +#define SOCINFO_VERSION(maj, min) \
> +	(FIELD_PREP(SOCINFO_VER_MAJOR, (maj)) | FIELD_PREP(SOCINFO_VER_MINOR, (min)))
>  
>  /* Socinfo SMEM item structure */
>  struct socinfo {
> 
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261203-topic-socinfo_genmask-4cf16cd87d82
> 
> Best regards,
> --  
> Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
