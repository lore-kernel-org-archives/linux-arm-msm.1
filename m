Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804512;
	b=TGXzuOD4LCKWGOrhLGsjSnS+hqpWhXwWI4Ngcvdv/GGZzvnOGmsTfEax7BrHNmenD5Qt
	 k5z17J7PGW9XL/8TXdMsyV0jh4P0dg9EgVgut17aPzNlGHNWoJgCSzHA+JBArd0Oi7JmG
	 hOfZcjDrYLIkmyiLpyl0K5EnRtqm7sdzuVDtNmTMsdve8a0ZM4lOPnJBij8wCQCtZZtm+
	 CLY1cQZuUU4du10zYLXCZSihbwcj12DYzSutsnycNlXGfSsjJgPnm3qXixtNX2fPQ5bAI
	 oPcxN0eoxx8ySM8dSUL+K8LmvD05GryHG7ShfQA7hnd1LdEJJJLyzpG4Fg5sYZg7X9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804512;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=M3GHBH8Or2ipqwdSHBs+ranrfv8ycaKgnKwFSqTX7iY=;
	b=v060ALjY+aXG6Zsjq3tG5eje46R64W8PhCav36XgZUHNLyMVtaktTX01WnaO5ACgbf05
	 iewbdBtYmUWYdbKrlpK4NyMcmvuvmphqVZf0piQoOC+qoeyKjuflas+ZtBn9uZVEJt8nB
	 50mn9Nl5GAwL6G69dJ2Xp+UoAAf/1xt4AsJcHdJlI8D+OyCSTQLoIxV5P+GLp4Ee8U0xF
	 wIQGbN9hDIorOIVbbZ8D2p2+qYeuOruEiBKggJNOlJz1MTnuvV6wz84xJ0rAa5m1lFqNB
	 EWZpqXk1Z6ANxFL7ZLdxejf1Z30Qn6a1TrNfuvt26nVYGUxspih+1wJt5d0V+YGbhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=JvXFqmKe;
	arc=none smtp.remote-ip=136.175.108.67
Received: from mail-108-mta67.mxroute.com (mail-108-mta67.mxroute.com [136.175.108.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D837606A684
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 11:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D837606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=JvXFqmKe
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta67.mxroute.com (ZoneMTA) with ESMTPSA id 1a2d11a7a3c000b42b.00c
 for <linux-arm-msm@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 11:55:03 +0000
X-Zone-Loop: c4b6a3f42a046caa26b440ef3477ff8a849df84a8d3e
Received: by filter007.mxroute.com (Postfix) id 4k12L913rPzWZgj;
	Fri, 01 Jan 2027 11:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=M3GHBH8Or2ipqwdSHBs+ranrfv8ycaKgnKwFSqTX7iY=; b=JvXFqm
	KesekEbyTzy526ONzRZigi+QQWaXfQA/haCysUb/SoRdi2Efbb5UIHn9/MQI/ieAWy6winMLx8Adr
	x5CLuxf009VQCILmcs/nKh0zrEDtUeovG7KeF+OhvJ2DYbwRW4t5Q2IdY4i5FyyDFiOlSQenMpdTR
	Y4MGMw22262Y7fB131kacFtzskIHqe9UIiRsCnM+Z+APnp9okvpFAZgFG9jm9BjfxHlJqf9ZacfTr
	FFlYUwf1FyWTJ8gPoSlI0c36KRILSAWdS5L0pNrydzcmPzYBX6MOqiUyLRqCKrWJIB+loam+jjiOO
	9i4DZxXjV3YyS+2iGox2s8FhKrSg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xjbDg-0000000EP67-3Jwo;
	Fri, 01 Jan 2027 12:54:53 +0100
From: Dra <oss@bydra.dev>
To: SignKirigami <prcups@krgm.moe>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] clk: qcom: rpmh: Add Netrani clock resources
Date: Fri,  1 Jan 2027 22:54:41 +1100
Message-ID: <20270101115442.37233-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230-netrani-clock-v3-v4-4-d9c833c70099@krgm.moe>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe> <20261230-netrani-clock-v3-v4-4-d9c833c70099@krgm.moe>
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

Hi SignKirigami,

> +static struct clk_hw *netrani_rpmh_clocks[] = {

All 13 populated entries match Motorola's parrot_rpmh_clocks[] [1],
including the clock IDs, resources, dividers and active-only variants.
In particular, LN_BB_CLK2 uses lnbclka2 divided by 4 and LN_BB_CLK3
uses lnbclka3 divided by 2.

The additions to clk-rpmh.c are unchanged from v3. It looks like
Konrad's Reviewed-by [2] got dropped in the resend.

I compared the sources with help from Claude Code and Codex.

[1] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c98d59eec120854b9c68611fdefe/drivers/clk/qcom/clk-rpmh.c#L876-L895
[2] https://lore.kernel.org/all/59c63049-8996-4b07-b3b9-928c810f928c@oss.qualcomm.com/

Thanks,
Dra
