Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692457;
	b=DwCyiCia2nelEh3t0se4WJ13bXKsYONwJCDUaCIM/M6rUMr3NAYHtybVxazWSDilqtYB
	 h0oI3hZav7WDVZ5t3rFMg7KPAQaIzany/EqILS+vWk5o9F7yBv76pApDrBLrWdYgB3t92
	 Dj+J2pXRsCYmFJ5YDXX8rvqObEkf0PsUfbdYQwua4fJlXPbKL9WC6ABk6TOxCiCkrGc0b
	 5E8PjKM9gNMZdwvIWmqsPqfkrQrvOA8FPY0UDAaifMKpWQSNj2py+KCAo8SqqgLIVgLja
	 phoz3dU4rlmn+LcRw6wEtPp+1Fq8JIkZylCXIv7hPscXN7XtYQ1+6tA9q9icvYbPA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
	b=SsruM5gAgX2zFlTbBcO/hE82g/TkVLN2L4OBGAj/+XRjQr0iUf1FkxfWFeLU0xwDZGE8
	 4hJyo6zNUqOp5U/N0AY1V15+v9l/0vTyWufGqOpYxthmpzCGMyNFk7K8rMfeuzKelyGTH
	 IGY7EzlDz2V8sUeMYzcnrAT00NfmtaKzqjA+oVCH6+PXKCU/3ZFGs1Ksy1QHH5U2xmQ6t
	 4kBgDYvKqzLnwnAXEpdX0AdF+4MpTWsdHX31TswLSdgOk71yutuBjbheJRgGd26uqSgDZ
	 sGIR+DSV7c1obVVHdrXwSHdA6sEF5m6ijZGrj02LivxaFA+55FdaXk3Yw5iTAQyLWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgCUyJOz;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D5F606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 01:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D5F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgCUyJOz
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9214032a2fdso35334226d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 17:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692456; x=1797297256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=OgCUyJOzDNg8XiTFTnKPW4c2Un2/K5zW4iS7JesSBSAiXVXSgmUqNPHy6qL2fEWhUO
         v0xnLMI19BYionyOG4h8dvrbrKIYlBl/xKtX6i3eb5cI60Q4oovvsrDn5Ftj4+KGu3HC
         rIfvCcEtMMSGHtgoPKcRZM5u8UUle64hIbjcTvczkaxjqHz8dPAGPUo1DJe29Vw9wNWj
         d+OzpxKXcqWNEK+iamJLBzctd0hqrxDXEprKzpr86i7oF6U+R8cA4a3Rackdd8aTir2Q
         yA770mJyuQheuv4HN5K0Dur2KR97OUx4AD9pOAS0IBCfDse94LITHtV6BRoVUcKcjlcF
         ifZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692456; x=1797297256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=AgOsXyZ73+xTnTWXVKmyZ/lDu70aXvmW3WFTdVHyceY4Run0YgSTo65v6uFKLlwSDr
         dxTWASybrpRX5XbtVUWrA+UDc6G1uI35tWVbyco4apVxHP7jilHyZELOz8dGuDgnYi9O
         Bb/RND0gjHArzl78S0cqjcIErqKvZvkZJ8eh2ilBWC2dDovgBPbSQlQlnRVvOjMOWQ2g
         6Skuadta/HCDoeCxSbpMlwqmAJmTRfMfHk2qHzdh68U/vA38TeePYhEG73xPjiZE1euS
         aDfemyfVl/ygtB+cXOV4x42FJs8IddoZnbOeXPvR+nngH0sXcpF8NgrG8QHynAEmODBU
         CyGQ==
X-Forwarded-Encrypted: i=1; AL+hErEeHGEKcRDd4LKIlK5F2QsCwMWwd6MC8iV4gamTuHZGqxRtBVrA0RJHs9kTCkLOKTOZeeoM+CIpdJcRbYtc@vger.kernel.org
X-Gm-Message-State: AB4q+uGVtLzsp6LiY4emx/NAaVR02IQzOzLE+k/73lkcF4gxWq6Y/71R
	VLiRFB+mOViJE0olIU38UNcOTWegDRRGKTewOGB59/hV5qq3BzsKoqde
X-Gm-Gg: AZFdTZePwE4To1dfI7TUuSRb6ay+dWpakwbffMpNPpZeqSW7sUXahF0y29yLPfC/uXx
	8sMr3ehqm3BtwtoWAhf0VNUj/0JhzmsjThxzyXt8YVW+VdEFRbH4o/ZoDn6UTfGDPr6dEBcvR0A
	n/hXhGpG9SkpLgbyf/Cb4/zyRLcjTYbvsQfXGV9rEPDZpQPGNKmFJgHYciRf+YguQHYUeGBY0N6
	rG7yjBvm7yLPPSQZMil6s5+2K2ros9bPXTiapePm37E033hFOzBzTZLpcExlug3rnVXsgJ4mir/
	R0UNnfoBSC4Vf5f4NRCd8xbLsXDhocmTC5gthM9FauPYG/zp3Mu0oh1vgyZnmkrkRpT3+K3VJDH
	atB1JlZGs6NnCRnwSlWS+shr2uL7tb4WZq3Lp04NjBCSEOH5EaRADCUXKl8oRAiUrY3fD52cJMQ
	fbO2a5HndulkctM1fadaZ7qmLPaUgUSsZTPZv7LaqkEJH/CtspB/O/vpQVBcfbShcDoVVhqeONk
	9nKVRbf3npo/OIqXvSdg9RcVW5PEN+igiR7sFRlEKX+jwrDkjXlQ4pO7SVklDon04XxxrakXg/a
	AZNfDtI3Hl11gr/ZUZEJsYU+WlHWGjufNjxyMPFdIT/Sg/UnAntAUXPAC5EfwSVaCIG1gDy0lC9
	HG3WUuZUZ2RuDue5xLsOvbYAZXNDYaMiaWeYoJDiardo5Qzb7MkXrFRwDFBzZ0nAlQt1KjPviUA
	wzR2qXJKKcKMNaAiCr9QYkLdofCtYSz0V1Plh9uOVOyC/q5Pj3n/hg9P/Z0zd6KNEgcg8vTbCM/
	QbOBWCvemO2ynsybDDTVRSp0aqz25CEA0ouZOzVxPDuQg==
X-Received: by 2002:a05:6214:458b:b0:921:d305:6408 with SMTP id 6a1803df08f44-921e244b8c3mr189346106d6.12.1796692455691;
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:7d5a:9547:311f:f4a3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm104626686d6.24.2026.12.07.17.14.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Mon,  7 Dec 2026 20:14:13 -0500
Message-ID: <20261208011413.3515-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
References: <20261204173950.21188-1-jesse.casco@gmail.com> <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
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

On 05/12/2026 04:18, Krzysztof Kozlowski wrote:
> defconfig does not fix the issue, because any user or any distro will
> set it to module and experience the same. The drivers should be simply
> fixed or made non-modules.

Fair point. What I see on the A16 is that once cpuidle is running,
SCMI Performance replies no longer raise the mailbox interrupt, while
Base protocol replies still do. Whether that's the CPUCP firmware, only
Qualcomm can say.

Until then, would making QCOM_CPUCP_MBOX bool be acceptable? Its only
in-tree consumers are SCMI nodes that carry only the performance
protocol. If not, I'll drop this patch.

Jesse
