Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151509;
	b=qqJAQuRgtgn+TeqKQDwsMOUolzJs/P3WYWgkmaJrk+PEIIZa9rxxB/33QalNlRbw2On2
	 vuU/FRcvrIcyNDaBaa7ve8KCFXKA8BlvKUATJweJLi4rz/oAkf1c9CKwSDmNG8r2MnIiq
	 B1vweeB2IYedYhBGbpyFMyButDW5HIAW6ILhcqgthZkxBVUa+xgXaBryJWii8FEWm/mm5
	 2diQax3kfniiWc5EMJfBf1P8yumIRgj1/12UyEUjnsERRuokvT80xhR0ymr/tIxyx4tyh
	 60k14isUirndwk62Xa9akuDiktRDaUrHPGhkNBmpgykpPIrkJERnbDwalt4AZ5gjd9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151509;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=AQ9QNkCxDUIfqr6JkxxrmwKpNR0RSmzCSI0x0SnG6tY=;
	b=k6b6vVqdH8JWfhvd10xRPPEvRACSfwu8S5aQFKF/Ft0R4ejrlisZIsu1NTjpiyGicusB
	 EujJimCmkDVv8HNSiYdg6KjAIxr9rQ62wokru5zxTOTMnjJRDQv0ioyDtsnnV4+SCHDO8
	 khV2Vw68cNxbdpn4Z+jgk/6OnXmOCyOqYs/C7J/Qypm+DL2ar4m6QsJ1wVvyBqox78qXU
	 YhkPIxnW0f5g7a5WQH4HIEUwxkJAQ5UFAJOW8DdaBerynw+QCaSDKG1tBU9uSqI8PIUSu
	 24ruU38C8i5d+85mHDBEwDNKzziJNMbZNf8ZLKZVHjr/4zOSlhdzMOB2H2tEA3EaBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QTLjF0fr;
	arc=none smtp.remote-ip=136.175.108.169
Received: from mail-108-mta169.mxroute.com (mail-108-mta169.mxroute.com [136.175.108.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9825606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 22:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9825606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QTLjF0fr
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta169.mxroute.com (ZoneMTA) with ESMTPSA id 1a2aa2e7632000b42b.00c
 for <linux-arm-msm@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 24 Dec 2026 22:31:41 +0000
X-Zone-Loop: dcd1580c7cf81356522dc11eb81913027eba7e5537ab
Received: by filter007.mxroute.com (Postfix) id 4jwNrR3XMwzWZYy;
	Thu, 24 Dec 2026 22:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=AQ9QNkCxDUIfqr6JkxxrmwKpNR0RSmzCSI0x0SnG6tY=; b=QTLjF0
	frOI2sE0bLjaInwp5dcnfJfzorn5GX8C55Q4kvzc4ICrAl3P9ihL0KhqI3rWnEXUdQWKWUsG31jW3
	ld0jktyIJKJDVN7jGMmsatkj1VTh6VXiKizSD89RRSsERtqtnOudjAcDK0JDqpyv1C3YdVL0/44i+
	I6Bi82Z44v0k0DSYzhNzUa35H4zcaFQv6PhnmJfFfZ1ha1i1u3xQSEjb3dLZ9TH/Sl2R2LJt3k+Vf
	z12oX516FtTk0cRdTOacBWQQZXBVP9B5kolrfyTHx6IMKQpekx4iIYTaa9PUDNUrri9xMXROx0N5r
	vKpgKXddCP970GKgNH8bGlFpqf+A==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xgrLP-00000009ukz-36Zo;
	Thu, 24 Dec 2026 23:31:32 +0100
From: Dra <oss@bydra.dev>
To: prcups@krgm.moe
Cc: andersson@kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	taniya.das@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] clk: qcom: Add the Netrani global clock controller
Date: Fri, 25 Dec 2026 09:31:21 +1100
Message-ID: <20261224223121.97870-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261125-netrani-clock-v3-v3-2-9b19d320f422@krgm.moe>
References: <20261125-netrani-clock-v3-v3-2-9b19d320f422@krgm.moe>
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
X-Authenticated-Id: oss@bydra.dev

On 25 Nov 2026, SignKirigami wrote:
> +static const struct freq_tbl ftbl_gcc_ufs_phy_ice_core_clk_src[] = {
> +	F(100000000, P_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> +	F(200000000, P_GCC_GPLL0_OUT_MAIN, 3, 0, 0),
> +	F(403000000, P_GCC_GPLL4_OUT_MAIN, 2, 0, 0),
> +	{ }
> +};

Is the 403 MHz UFS ICE rate specific to SM7435?

I'm investigating mainline support for the Motorola Moto G57 (SM6435).
Motorola's related parrot driver lists 75, 150 and 300 MHz for the
clock at the same register offset (0x87074) [1]. Its device tree
specifies 300 MHz as the maximum for core_clk_ice [2].

With the ceiling lookup, a 300 MHz request would select the 403 MHz
entry in this patch. Do you know whether the two SoCs need different
rate tables here?

I compared the sources with AI assistance and haven't tested this
driver on hardware.

Thanks,
Dra

[1] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c98d59eec120854b9c68611fdefe/drivers/clk/qcom/gcc-parrot.c#L1076-L1103
[2] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce2c479de36e0fb0a4bc036cfd2780cd182/qcom/parrot.dtsi#L1918-L1947
