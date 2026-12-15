Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355121;
	b=gbUfNL7fFNFrDNSeD7VERWvtouuOsumMFP6XlRKdeBFyxw5mM+T+nIxQBcDs5163xq/m
	 Fg9eYiyq2HdL2Se/yq17wTZCFtJ4gzCFPYJ/ud7xelwXSlyNaOZ9J93zBP79FA4BZ60D1
	 vonzQdQPMg9O+HWUr9PynyZuUvf7Mfqt0aDe22oNK+AecURGGbOQlluuM1V9kG3ZDV5Wj
	 Ksb6Jg03gjwL7RjLyc0mgw/OgG3wlNsOQuyFJ4tXOwnRa1KDOf1XZWy4hVP8qGSkLI4pp
	 y3BOOmwJmqEJIUSDTa54+k3BmgqwjEOYjl9Xlnc4eXvtQxk7++HwsKUz/KapSRNqPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
	b=MztHvblM16/Qh6puEN/wRnVcqRQ5rNmefn0TVWRo/Q8OZZY+JrznkDDL3U9B8RsbQ7Fn
	 dOmQb0xXySWkLdASZEF+A93mqKqUGWxkgy9oH4ubpbljQ22UQgSv0P8OmgRx5todbQY2c
	 EvKcHaBNTcNlf9DJYdO/DSmW4rUPpJ4VkZUUkEQ+5fHZr85bD3E5Q+pK9nYgy/LIUaO1z
	 MaK42985wfsCvHAOsfF+qmSZtsIBniOd0Mlr+DHVg1vCkEQCKoGDYha9Z9R2lCxS+T/2e
	 eSBpi5EcbS1LAkJCy1OzgpcNqbIVL84kzYZ2WRaBd1L3aclJS3vha8ANujQ/4TC5XZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YR0CIRLy;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517FB606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YR0CIRLy
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so508385a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355121; x=1797959921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
        b=YR0CIRLyEWQpSnIRcho3Om63GxaCcsCDJUpmOtLr2pC0ku1EnccydJkO+5/YXSOTRk
         iZRaRgGJLqkhqIaJ2NcH37Flp7Tb4JNBMkawsn10KLM5kHdgHWk8CrU4i/ZNiRvhJfGE
         3k1bz1jIcxssm0YOr73RqG1Du1nXsCtkAtrcD3symD1G3iLBDRNKsJCnrTsuBz2yswan
         uRbGXQbvESy5mQlmS0QdpHWWFG2U64wNt9muCC9jMn9H42MWTDfiiuDOxrOb45R6uNVQ
         fkhtnv5isilzzxzX1Ndrvm2nRB+k/XZWbOpSg2W/jYQDn67TrGSXwjYKKGWCq0KDA6Fy
         Qw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355121; x=1797959921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiltq1lYGwtnV7bK8xwEVl6FjJSaihdc61eZiyLfx80=;
        b=tEAOM7IEcuPAiFi/Ku1rraUJotA0td7dN6Jt2xECQYMaAB4AOyyw2JEOMzRj5gRY2u
         J7fP/3/KMKl0TFbqpUO11RLYj5LkempjYbtd4oruDrQzhIxEywrXutsvWUItZLFBvxZ0
         ctNn0/CMWida6+npQyfje7zqGpdEjEudBA58t3Hk0YyPppac7IfoBXKu6fQwZk96V6hN
         0hhukDDJs7njseau05cHTLmD2ZZGFXd5seChXang64+5YDwTvj1mqRQ3qqkCH79fLiHL
         2b12A/KMemUuFjv4k4Y+iJtxxuqVZugwA8nCFGeP5+NdODrUJ5ZK6UBPcsGqRekBvh2o
         a5Kg==
X-Forwarded-Encrypted: i=1; AL+hErF+FpL06T7CSk0anwkzGmvMjVJuijClbli+vZYvrSII42hyCS4tEavutFewLB/pG7u6wW8o01IEqFSXa8Ne@vger.kernel.org
X-Gm-Message-State: AB4q+uFgoRDlMkOPqXLFwKRhp4dSBGt7WoJO84pWye5cZbvnCSijgzRT
	5JyuRyo4ljzWS4hsUfyh+/M+lziPI2tLJeyPiYWPxa6STZauOb73gtig
X-Gm-Gg: AZFdTZeNjzPMOJNw+tm2/kkWXvIeRJzlr4+A9JcINMpW4Q+4h5mmamGFrYr93/QaTr/
	kFOIF5MfX6BAYmkBO1+VjY8o119DaaRtZpfGZS7yRSPr421cYR6q0qM7a9/X8QVXmYgaBEyNrAI
	6le59I1f+hYQwqfgbuP2XF1Hvtu6Ba2BqqIBOJlKRZ+pcUQoilWzXjh7OOEQQuUA9tp6YVI5m/l
	ddDGZZT4bLFtuw/7GmTATPikjO28P/mgYhuiCUhGD28+WXmsDQ0jqC46IoS/MSMqrtjt+8Lr7+m
	K00AZ1Q5UJ97Nn631fTWLu1QrI7+FcfRhmLPrQJIYHS5OAENN9+oVtPJSTKDQK/boPdvpHUx3Eo
	9le6wLFC/qqZyio5HQQJBAhuh/pZgPmkA/q7OCHh2RehdQc/YQOQ6Ivxhqi1WIMVwuhoN2VttfT
	QCJ+/SYrxxBZJqDveohVOlhf4zBIKeO1IQudTfzv9vuQTzXnSqvBZUlxZ3iNqxB8SD9NnfPRFbm
	O3GZjlq0fpRuYf4SxtMI5O/Y2UN2tSY9M8ZHStK46YM89lhTCRCvehzAzc+0Czrq6EHWyKWUcT6
	kgYe8DBmLrKDUAtLivyTBUpxQghg6wQusI0WKO+w5CKDoqvLRLde8A==
X-Received: by 2002:a17:90b:4a43:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94606d21dmr143260a91.10.1797355120597;
        Tue, 15 Dec 2026 09:18:40 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm146928a91.1.2026.12.15.09.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:18:40 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: greg@kroah.com
Cc: Thinh.Nguyen@synopsys.com,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mahendrareddy0435@gmail.com
Subject: Re: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Date: Tue, 15 Dec 2026 22:48:20 +0530
Message-ID: <20261215171820.278808-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121534-aerosol-diffusive-a382@gregkh>
References: <2026121534-aerosol-diffusive-a382@gregkh>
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

Hi Greg,

> But why? What needs this?

The Qualcomm glue reads the USB2 port speed during host-mode suspend to
select the DP/DM PHY wake interrupts. Low-speed devices use the DM line;
full- and high-speed devices use the DP line. When no device is connected,
both lines are configured to detect a new connection.

> And didn't checkpatch complain about this line?
>
> How was this found and tested?

I ran scripts/checkpatch.pl on the patch; it reported no warnings or
errors. I found the code while following the FIXME in the Qualcomm glue
driver. I also ran git diff --check and built the DWC3 directory and both
Qualcomm driver objects. I did not test this on hardware.

The review is correct that my patch only moves the HCD/root-hub lookup
into host.c; it still accesses xHCI internals. It also doesn't add the
required locking, lifetime guarantees, or documentation for the exported
helper's preconditions. I should not have described this as fixing the
layering violation.

Please consider this version dropped. I'll rework the design to address
the layering and synchronization issues before sending a revised patch.

Thanks,
Mahendra Reddy
