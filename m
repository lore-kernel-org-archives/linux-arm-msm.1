Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=itC0t5smUHHPsDLelNUpvP+ki+0PXMBHQCLa5cEBw+vKQjK8sbxK4iBXT0bMBGtAYe+S
	 0XuzriICa+Cacy04+VNPgWSyWlorBgtK299kKhjMQsA5Z/LTTtb+Z6oDuCXOILNWgoRaQ
	 4tRSmLYIxN45bOzPJIo8+6zH/uJpixzgV7espYOa4dy7wZwqzjSPYfw9ETsRVMn8heBbJ
	 EjItdLOgrdtwtUN6aiXAZsYxdWmIF9z2tlNYfqr+cCaSWnPL0rRIcsage9cBVTQu+aOTy
	 SmC08wPIe8LIZIIe0DIAXFcAS/nkKnVk7UssvDgWdHNfHqy9HX8+igAsjiWHv9tlzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
	b=pAF4711vGH2mm/3ifbXi5cMmeRQxQYTILVUQ1LuLZUE3TZZpiOFhKD1SAhbgPMV9irSE
	 sOEqdP+b2yS4ORJQMVAeXFW8XIkxmPWlSFcJ9+haz6K6HtRK60bjY+hQgK+EkoZuBedH0
	 zmeX6KL/Pw/biQ0oK8YcHZ+QtK+dt+RxD7svWHAAai+ChbXHE5W+7ZS0MgUQEGF9EuZAO
	 pqXiwvr1FCSppZB9cCIriDHeO3auKSaPdNWbRwRdE+5fM/LsURcvXbs7iDcr4kBSwc8e+
	 Pp82tcLlUqBGuvaleyTaBacc+3LnVD8Ptu2bmZhfdlf2csF3KYb0rdxJ7L8VSzexnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F29606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F29606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so65531925e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=LaIYadAEL2DK/bDd8Kf/HcCDBCjuR7OB3wt+tRVHbDl+mO/OPeSRWS5tFpoD3emvFi
         TytQGEUZDBv180grtYzyX5djf2QUqKv1cTmeCB51YrG46hRAQcJO0jQUe1971XGKkGbj
         gjBomzJAAFRRYTL0jG9o/Bx83idv0LakoyI72liWQr2T1XxkZzyplxsNVmWRv95gIm1y
         c0+hjKPcD2Gn8eydzOpcw61KTWChoLt3KKqbCIiULBmosu/auR5i10iNeQNPLMH2v1Ry
         V93NywIAVMFFEY3ZNU5VxFp1xLd+pcrnaNkgfgidXC19iyddcASoze4abQqQQ3oMUjW0
         T2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=Wa1iU/wagpzAFvQq77IP7ajE5eOOxdc4AZiVq33JuXAMcLpcRjh4aTVYOzFDqTD36U
         iG3MYBhdx9BYry6qm3YzgelrDPqbburCNGBka4odxE+rPv9lJ0I3AT6mDs7RXbumDI/P
         w4/DdrwymceVAleDkCd5M9HhErEP1BZJQUq6OSwCTekVhp9DRVJlcfVwXpjco2fjijA+
         EQVBKEwVMxh1B1r1jMZBqpNYkp9onr6ZXLrPL+L85qeefKeiApIUrGUMdHtFbxUdYzCZ
         bTQbybHLQy6a57Xb6hrrUuKvjbnEY97TzTQaEIysfk7K62DtrB7LMrUg+e/YBqNMTa4L
         Q3vw==
X-Forwarded-Encrypted: i=1; AL+hErEId6d70fbQ3LY46H/sVSRzYtZ9NFWa5tdjsF0MCKzrESk97d98ELrW2qHmSL9gMtz9IxI3zFdoZWKmETiT@vger.kernel.org
X-Gm-Message-State: APuU4Z+SZu9FEWIVYpLYm2fcx9wQjz9eleGLrb+GQVcl0Iy78FCzngex
	a19dlT2KT5sc0i7n+MvJf+F/+GZF8rMqeIp5JtylCOlJGZWtTQ296fg3
X-Gm-Gg: AZFdTZf7tB7uI822OHScYTYSOys8Gk95rJ/zJ6cHr0fFwX/H45vGParMTSaJNRBFdRK
	Oot1MezfGlRre2k3d5GrYSG8a9d8n7GQQ4C83/yNn4O7kVpZfdGmjQxgTRh+SZ+f8wPRbKUzAmg
	BzH0jwjnaUiAD/JPcdCycPWSrWCq4B0gBd0SDN+VucAXDtM5xMnCxzDodNPRWTwcv1AMOSj/D57
	K91ORfnvAueUemXBlnYPU3UsIJ6Tl7EtBAya4wsuNEnNdviwcw4qcVLGKbUEyYHhPEv4P015wEU
	DNutOzVWUf3x2BvdjoOOAhl2kJuQSBQRFhF0J+1jIJEonObkEzJxOaM39iFzHMC6gTqeCH88Efi
	ZIGHvbu7bQWgyRHstb483tULMmY+a3lCI0nKo5jQMhOmWJ0vLO1wdYFWEDXMjqnsOAnwoclsSUN
	bOjnGGJOG965Z9vxLyD/P39fJfw00oKP+385sbno3NXOGjePeApr+vRP4Bjsa7gFBqyW9BdcKQz
	AmSyRT84i4KnZ6+FMmvOYvUEFfvPn3aX4R9dpkwqTCYZ1fT+M2AAIuVVzWMoGFG+wxtPDXGCoSg
	i+NVQ7mlGekX9IOVOsWI7GP0Roe7O/KUi6boFXwg16iuXcoj/2r6uWo13WP4xU+IXym8BsuDrT0
	ETcqPWz0CrQ3ncLqNHxtCAdIbtw==
X-Received: by 2002:a05:600c:4e94:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbb79667d8mr227528085e9.6.1796058558574;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] interconnect: qcom: implement support for MSM8998
Date: Mon, 30 Nov 2026 18:08:51 +0100
Message-ID: <20261130170855.3784416-2-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
References: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 8 patches applied on
v7.3 (b4 shazam of this thread), together with Konrad's "Assorted fixes for
icc-rpm" v1, which the driver needs: msm8998.c sets .qos.aux_qos_port and
does not build on v7.3 without patch 4 of that series.

Booted from RAM. The providers probed with no error in dmesg, no oops,
and interconnect_summary lists the NoC provider nodes with
c900000.display-subsystem and a8f8800.usb holding paths: neither MDSS nor
USB deferred on their interconnects.

That is all this shows. Only the display and USB consumers were exercised;
gpu, sdhc, ufs and venus have interconnects in the dts but were not
measured, and no bandwidth or performance was measured.
