Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222762;
	b=byI8HRJKmKHyLeqck4xXZZfV4hJCwXbZ+mb+kdPOvKtenDnqHn6rI+5KI2NvGVpnb8li
	 hfBg/NglJhHs6JAh1jpo7GDd8FOHAtD/Uo8qyNmNUESGxdfEs0GXieUkNAtARxr/WhR4t
	 JUtEhuEVHFm5by/ewdmaIgeQs46WLBOUXoeNsZYMGbANy2NjqbgGja22q4+GHD7RQNEXs
	 3pf431ijq8odkUO1kTImeZelMYHpxEgWQC4cMXBjIhtxiYV0JeU3En3Dd8phzqOx8A0M8
	 auzMZMPRi7NFUtXA8/3QwvxZak/yBAgYVKIMpOX+yTwvcory++E84DyH1WfikaGM0uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
	b=yyVpKFG8bHSeOkrm/ReZitFfGSL7/u8jeqJkkJKkSzL4xk4eq3jSsIyrEk183p1phSo+
	 WXASHr02Z+p3eTxqGFvrKzrW13dnsJZXK8Qbv/vyz6x1K65L8gtEYWL+Ray7vgLB1r9EZ
	 XCieogqREDe42G4GWci3L51zvIHiE41Cdw+Fg4Xjv7e/y2c8feFVyNj3VQvSzqXOUFtK4
	 K/lRhLK2q+REpwzp4DQ949CO9ikOnhmHvbrQlGS8NhTGIoBVo98NU1u3O0SF3sIQewTio
	 RezGJYm3fg+ojCwt1OJzWLtX/xxCzPC1w1NgRvsVVv1GeULoJyy0IuAxxyRKyRBeGbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AE6606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso1593126a12.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 20:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222760; cv=none;
        d=google.com; s=arc-20260327;
        b=R9V+0Y5IVQdrRPwwc8qU+iPYJxFdNq/MNIfkWx6bQ1/fgz4IIig1InfwRUCVsgg79o
         6AjjJCGx3fRHsyspHUAxAaLmPL+bwDXvaQWqyoji9/Ciz9vHlB7bphm0JIK5qHu56bPy
         kqOdWR60WU7YoGQ9pzk367voESA1wCF4HqhwvcmhXeOs/TjMFGIuHDgAooTl+OufbXz6
         KIur0lZrEmhhKV7QZzPSDj47x1w9phZAjb0DOheEFkngDlse04UZKVhOd0rQ4/vDUjVE
         WS388AoowdL00auwUKq8rfM1Co5lR02ypkZRqLJr75oFp1SeNAHDxEQMRIXZAicvTmes
         KvCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        fh=knxATSb7Qqb4uedN265AKS3JVprdOdY4s1Yu2gRW1zo=;
        b=TC0qZuUep+e8jRNUrUB5AXR/LanbMxTALDdvWK4M8xGd6Suw33BWE0QwXCGKJGWaOs
         ByTals54AxPKeOS2VC+n+MEXgvKYoOmHEwA1ZsCe5mDzCS0tMI+WfY3bK/kQol9w27L2
         Ixb1pvVaNppx6RR00o5f1G3FW7cF6xSSJOLPj6ryEKaHmlFGdq84VzN7FsxtjQGqQkeH
         QbRusB0j6ezLC//quVdngAEUOMRdD14bFzSUBr3UJB9BN15cqEfhUnh+7zM1rAz8qSgJ
         xyQxnuapIiykwOV7eQulFHxBxXFDDlRXEKv1arSSoRBVaU5fwUlHFQYgTr81lCfM8Eoa
         guuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222760; x=1797827560; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=DndAeBOKhEB1CEgG//sqc2f6bKbQY1ALPqKrIexwV4YN6LixG0OWLZ13LYjaMm/cOz
         gsllAB4Oa09lW34JARRySEBzw7v2ShkUl1zy+j1lH+KQp707K/0ZpQcb3TKVwVaBGt3V
         E0RKRLsD8Ca3UY49w34e1MGsyLzJDKY2lN8ufYURWJ2SFGbYVXhSOuWxLT2e/Xmf59OO
         Y/ioBJ7RPcd+FLvKluZWF4f/wJCRJfZTX8q/lbk7+IFtWOiXvJegrbkS2kirsX8g9ynL
         U5T8900UCJE+mSsqYMzeMS3rbtIXbvzywjaEyeM56H2Ezj+ct+GYH8Te+ZCAxpiMSqTN
         Ettw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222760; x=1797827560;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=Tp+BNQ0j6maZg3pMnPxMM+bUiDLc5Xok7eu6YEvJvaKau3avDGO+wtPoiykg4GRC1+
         Lg8NjHa/HMRwUN6kPHe4j9CU0OloEmsVHd1l1dbeett00v5lSp8cx9tHZ5gDLCVA/EeA
         eubm3x7kusVJBFYwohGh8xsC+AeaRCBw6PVxtziq8HxtmxaU0OenV+pwvxn/0KvwEtNP
         axwFB+X4ApI1CfOA7jGs5tkAzH13Y5819nrQFM+5cKzNqRE1bW+SsIkaGcpDscjk7j5n
         4nhCVqInrG6dhduorDfKDRfSczx5lajj/1JS1WutiAu77hn9LW1EqSQNtNkmTSzrsjPG
         STtw==
X-Forwarded-Encrypted: i=1; AL+hErErhgPmHp2zqZz59fFkND/OTU60WVcTfOvLxeJFw0rZf2m8esCZ7nXIS0Oi1pyOg+CSq/KOPAkh6mKqNb/d@vger.kernel.org
X-Gm-Message-State: AB4q+uFl5H69t5Fsn94E6n07WgIAL15E0wYvmRbALD5u5lQCNy/s+XH+
	V2m4fVXzPGxiKZEk0f95j+Dvnha6fA8FW5xRh6InB4cjYVEnC1J0qGzgIo9p75oDbfT83XloKzC
	373A2ndEZWTLy0Yc2oCTR4alX6pHs+mQ=
X-Gm-Gg: AZFdTZdC3DWlX48i/GLlzMwmsghJowulFJASRWWpNCbU7dScSpGV4WiVTkCwW6FDkjm
	gYD5RohtD2cjvozC8QNrFjgJ22HZXjg3i+FjCwTs7ah4fFwvDgNU9RDfTpcVweXJg5P+ACOgUHI
	rosRMnXrqwTj5kHhaogV1JE/QskWT+TpjZUSNVu14DvoVY9bozpPgBfB4VlGGvjWuXrCQNJ/C91
	7+LRDEOG7svPBXDXAzJQygI/ofclOm8EF7gP2+MgTYV4o7qpxYPv48/TPfGfGFW21+rq+Mqf3dU
	lJ+aKsAENEvdNDKcj91EwcFQDIZseBdz+YXjnifDagSXDx11Z3zIM3HQXcqpFvXsFOD/3FPhghX
	ECPgB5MkZ6YYtmV/+YteC+szk7YTokqs3i6qXfY9J+sHgAd4kyTSR1JiELbZHP05Wo9EkRKcm5o
	+mF6HIm/ZbVJxRsoLPi/ifHQAsVXlV
X-Received: by 2002:a05:6402:551a:b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6c3c61b3764mr2265731a12.19.1797222760471; Sun, 13 Dec 2026
 20:32:40 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722016189.1367844.8269469647512611580.b4-ty@b4>
In-Reply-To: <179722016189.1367844.8269469647512611580.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:02:29 +0530
X-Gm-Features: Aa3M54rlS-moqTEHX9UxwAvuSgz2a6LXYtuojqhKRxA67wPNxSmVe3Zd3wfWtQs
Message-ID: <CAA-+ukJ3WN_jCmra_CN2SOoZi8Uv-kneSAbVeo55Y1D3dALEHg@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:19, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
> [6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
>       commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
