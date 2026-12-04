Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416500;
	b=uroLEE5QpbHV5JOmHVpauW8D1Wo55iwTjLFuYx1dtuPUwdt24PoA1knGuxAc+h5Pgxv0
	 QwxYIBq7xXerYJKRMgSVHukFBQ8uKBZ+XOQepzvW/mpWQUgJNhNBVoAf1acJBm4R7S9VM
	 ZvWUCDcIYxV5lcxBIdkKmEJP1UaWegAsPLW14WKxt89bAv7oi9wAGT7PILvfOFzLKfdAP
	 9bHE7pAtaQiRBVagAZrbQsh8NHREze22kO98MvUInc4yodE3RdZKnyFW24M0fXvrTQI1u
	 JyTBOQLwMWk24tE2c6A7kzGesRC/Ehj95Sp5EpeJL2Ujs159M6CR6Y0f/gHrejcDRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
	b=HuOXROe2tDtoAArnpQVWJDr/wF3FLRHJ2VILPF3Eran4KaQOby+fXJDwz4cfM1/B8lHK
	 n3eV+aT1D3XWFmb+r0MjW2EGOOEi4SF41W1LA2fRF6dOzHMmkJod7CiBr6nbludM2zWvZ
	 DwqWEXIV43xybuHPxD+FvPcpjeokPJL/ekxflT4+Sq1m2e62B4K/6A04+Iua24AW+PGHl
	 UgwgM7KLPRfoGVtN1grCUPX7LspqVTUI2t/M0+zkWlp5Xj9o205T9rYEcHD0vcF+7kp7x
	 6EOgJD6M89tyZiCASFQEBgGe6i8P+0/3mLH+08rRsJrwFah5kQWoYQHkFU+zBy87t0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E4F606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso591674b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416499; x=1797021299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=SQWFrbW4tM3YfJEaFu7j3aMsUHUAO5vevqGyZpeSysV8b25BML930kgvk31DmSeNIA
         pr8QJW9IHdZnOEt8QmDAG6gHzIygu5PgQpA58SOG0CetXUPC4d6O1UMHJbyM25Th7g7V
         Nw6h0WvNYsR2uMQtmDX1m0TcnNVVKhi4OYl+7onDZxNskpZrsDfOT/NOorEppkJb8x5Z
         /WBiC8oWds65UM0CYGb8ERPN+3Xfapjd03EqEqjPvTB/5qtorf0miNvZfK7rHIMhX55K
         myh0jIweUheIC2o40va7vXyYt+qWmCKYT0Xee1hnNcAEsC3z9A8AIshpGUftkYy+a6Ij
         h/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416499; x=1797021299;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=bo+wCKOONfM6qM7jf/pBNYH0C0hMf3/SPK2HkFP0cAxAalDmmNkN8cZlUZFdbJowdD
         1MT/PwLWZwK4x1DVTxXh4aByL9IVYQOhUE/42Kl7DyYgwDfZtsDBNQGJUOcfuLXj3hOP
         uZkQjcRvWGEZ6SFY2bOeg1EZr5QBt/dNLVXwIs2nq0Ll8cij7lGzIH9nxTn2Jq3ssTng
         JcdIS+pehpJkn5+Pq61s+PBCi3Ikjv0MuTu5ERrF+pzspCWP0+fq2Fn/5CZ4ahiWi/a1
         oAdJtZYEJBMyJ+MpbVXFnFH3+Uu/+VTFzwdfWB1NvHIPhb6UXT3fY5ZDP7bynm9yrYvg
         SfnQ==
X-Forwarded-Encrypted: i=1; AL+hErE9leCPmkEolvyQrMARB7qtkK+kKTqQaOUu5wSW+6OVcFZ/5TtbpQOZZfQwAcAcoImuVcR1lVPQ5cmVdfJD@vger.kernel.org
X-Gm-Message-State: AB4q+uEVeA/ENxSXZ6L5JwkiRk0pH4uxG7kIyg+hXbsbX2vJaXJ9WH0z
	vuSURGr5gW1TGMEvFXZdfNboSc7LD3fJm295d45t2b/GZ+Jz+nM+1AlQ
X-Gm-Gg: AZFdTZeu0SDSBkbyxB3idr17WjtSXJWRz8skkUsC6TcYWNAsiunFwkxUMrdhMXTeAT3
	AZjOFy+/zgGiThZXtSlhZVSFHtf15xpSj4gEM69Nr4MUFILiIGYJ6mdAvELa3UUIw31ciMocw7C
	maa+K9JsR1QPPpI33cz+RCSNSITV7WtdJM0stfUGQCou5WO5iMRkOUGGi5lcJZOyTWhNwD4633X
	FgPgW3zowu+S89opLTJKAQEdE7XesZlTQDJ1zpKGl/15I0unR/bF4smNZP9K6LJJChpJ8viQsCk
	U/5sSrvYZkNpf36JVHN2PMmEomKKaHq2v22J8hKGt1IjE3hhWxHUCV1czYqndYiIwLt0S+8R0po
	gvwzwHCXq/y/9aw19Qe0C7pXY0vKo494OEXiExY0+r6O05aYlYbJzJvGv2A1vHPOG6j6l1wYzCy
	Pva8TDgitGGW4Ze6m3lH3ICmzJE1oh7MkXH4nhcNe/kXK+EfhJAb496ccLjzqUJOd8MaNFXivQJ
	TAWfwjA0QKY1vOUkQzTKg7HuNWyj81cSx7OvSiUyLuUUuv9tgaQcl5ZdAaYX1tvacgr0K02IAX5
	KHIAwBohndaW+Z/k+qh2hn1lNmo+zYgyu92/
X-Received: by 2002:a17:90b:5292:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b5e0622d37mr2306964a91.35.1796416499156;
        Fri, 04 Dec 2026 12:34:59 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm5323987a91.6.2026.12.04.12.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:34:58 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Sat,  5 Dec 2026 05:34:54 +0900
Message-ID: <20261204203455.16-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
> Do we need such DT bindings changes ? This is indeed a documented
> property for AMBA (arm,primecell) and is used by the AMBA bus driver
> alone. What is the recommendation ?

Hi Suzuki,

Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
does for its DCC TPDM, so this patch is dropped:
https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/

Thanks,
Joonhoe Kim

(Resent with the original Cc list; my first copy went to Suzuki only by
mistake. Sorry for the duplicate.)
