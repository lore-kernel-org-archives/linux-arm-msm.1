Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=hiie/oZfnFQ5YymVA66a+2+TzwnLRtfchau0WxEieS07zEgpCDAMaQsezSbXPTSNlXrA
	 +W/lhl4gBsMe3H9hNoUimYhF9LayQSwzkMwv9N7U3UiNkn95fFl086zbeZ3d07I52nF6d
	 mkr6QfNlkcBWG0yuekCZEkjCnmhsECnN8U5siLKBc5xRioPKTY8CKPz8kFFzH6pbmpPF1
	 8m9RCmIdY+tYUh9D22WerPFD/N3qTXVYemjex0xn580xiXk91wEPZyMyRaJPF9+Y1+nFn
	 9Z1Rpyn1PcTADHsDSNn6bmqj7U/wMDdsA0MH/RxgV5leD/sE50tWqe/7ByAs3nRIb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=X86c8Q20GFZMO2DNshl9zaPXIErj4VaWS3WeVYqsswo8eSOrGNn9P8nDOntmUZ8nA/pL
	 X5gn/2z7Ka2WiA9mI4WP2hthqElE84t8i3nayYG0GPmK+f1jzRMDFeYP7MNsjAFvUpl/6
	 KnFLkFdm8OKmnjd4Xd2yKF5TOyd1jTN+BvTlwLcZVNS59+SiCoFqL3B9A/5f7BbDvR9ob
	 h4UqaTRKt70fTZ1r3nJxkcrUlmOrGla8jfrP04qj7Okwrij89Qj9hP5kIyA2PZef79g+9
	 e5jOOMJcKpR9u5ceXXIoQEYJVshypZzL+tPZaJ7a2Q4Sw4cfmHIlWox+K/TVl8A0n9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E28606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E28606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b10d24345dso114595177b3.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=HQ+Cvk4KdIFM1Zt2KryCw0XD6xEeXHPIdYYxxcm2XnBZmlC8BrQL5B28ixex29Ex68
         wnvKlpc+NaPVDdhsgXEWNGdECvFlAv2tusEIWiM1tnI3ADo0ekWSDwqet8cAbR2khNUg
         QH7zGVot034QZYO4/E83JqjZN0/OlYIdx5vrFeSP9d7cJRY2CSLAZ+PYlP94LVkcbs93
         owgARjXE0d9Dc0plqEJ495E9stZA+U3gztO6BEy/huHCKHniQBpXHKZH4KqRTxO4POz9
         jzy0MhnTP03lpiJQasyD81XAR1md6L8GHH2wi3OCnCCuLqmrOAGfWIve8ladS6Ki9VnR
         crwA==
X-Forwarded-Encrypted: i=1; AL+hErGNY1PWyolz2gAOUot8DY4JqLSAyWC9C1RYHwVZuUVQFmtuOfQp/CRTQbmoXpzvGIKskPDYfJfxQQfebh0l@vger.kernel.org
X-Gm-Message-State: APuU4Z9w5whegiw1tfsouYcctk+tN8rXzheP5imTid6BjRIBqiY09Baf
	J9tFCSnTL2xl5c+NUYx0fJTLoG977Nb2g6Sube6BUcJ6tINky5UrR8Y1
X-Gm-Gg: AZFdTZcyIV/zjoTj8FRWszP5R2UVs2D4TymojlKOtixNLPJqFbVjA5kpFn/xfov0UzC
	qbrYE7QXPEBqIkSkrWPNsL/CittcpwyKukqU5MhqWQG4ryIkeSIUh/cjtnPA7D6hajg4rhUDPJm
	cxTyoO9bRhZZANuLQScdxfbKQtx6dqXhSnHi3uacAUc38evjP30Mg2pe5zil7RhR5joR9qOduvn
	UmuJ21SpaTpHSoSCNkMT41HIeTthio5PnZEIzR/+kUSLYhJWoVD28BM9RSRr7H2FaQwNyjqwRxE
	ydD6g1iIUdIpS07PiuhIogh7+RNskaLySzg68oQ2FLKjzj4FiDIJpWAppoP2Xlufo4z8UoutQz+
	F57chinbMdAgvdyS0Q2X8GhveOZUPr+eBwNvT34t92iS3Q6ieM63UjJcqjpT8a5Dd67f8kmjQ95
	HTNbvygLtQ66ZGlyeLX0Ls0Ffza5E2lsb0OdHCbd5FRgphLHrOP9wpND5/LmpFXqYJzwTYbD6Vg
	GCnCNTU+yeR/BhWufbyM2IWgKwKBfTjXTmFph9O844yY66E/KIfXGVD6eCsb7XefJSBXYXmZUKT
	61T3+0knipq3mTyqnm2wRy/g1gwt7qVz/yfbvHiRr+Bfofezcb/U8YypSdjZET9YoRmIBZWOwuQ
	U2sZzFWXKQleIcYQRRBQBfqqt3EeVZIZyPrFMvhkebp9+oOSU
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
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

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
