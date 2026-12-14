Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285568;
	b=ZVfPhSB5cFR6YuE0tLxgQSSkJoGP5LxQkylPPwagYUNo9K5/iWjlt6TYtVoX7RgNsTZY
	 l1+pgfrEzxukrVrePLJqzE4xTkN7uyGywf/frhhoCZJY2WgSiAZHHlrzcBkw44uTzvIRt
	 qccg/pV+x6GQFx74OPgXxYpa+O/Hfkmn1d28+8Qx6cty8S2zkc2eBVim63/WMOo3W6wuy
	 VdWqrXNMktZtzCfv5hf1APA61lmgOMi/14WZpyRxDF4mW62cr7rqiTV79XZIoimCpKrLL
	 Q+71fs6SXzQ2asrf7L2ZAbDLy8a7/BJpjw6fGlTIUVBGXYmDBdtZ9LQCT7JZ3yJBJFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
	b=z3BvdB7UX2MEELzPoea5JvIUJOZfOj4cmyvijpWmqTW0ZGtLE7VCPQJygk6IhhOy0wmn
	 Coth2EMQBynemQkxs+N0RC/S+YT3zAfwgX2fTjw5YOdbZImvjWnkm8h7H7PMEwzkywGzo
	 RJmiG+sVYNrzgbcULFapnF+S7kAwdYMvYI5d8IpfG5Bs5CuKKOj8VPt9JrCWXUm2m3xIC
	 q6L+PFH/zGoNYHOZpGAtO3/8UuVFsXbKbvyC1Wo8fKX1b0OwRdC3CIGlk/U606FT0L9fb
	 pCgKiT6hLlgwbeeVvTZif+zJECY5iB3wg/aT4Q4pcaNEkT+V8WMCIU3yvXUckXl+ocQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A23606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4112906e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285566; cv=none;
        d=google.com; s=arc-20260327;
        b=pebH2uUwDNl2Yt2wnEZyo0Y5COHWrcPAEKG3BtaTWT7qks3H7KEenc7sh8PgYGHkFv
         O8b+A5L83ygW/g/NgZ5pVJdxUkSB2xiD2T929XgKxLW/GkQBpA6f2A9/wqzBFKNZgl7h
         VKF3+rRGrLFjqcEGlogPPYgHscvBd2ZnSRzBhhdYK9REXlfzSJ41zKv/oIowqju4i3Ey
         fISz13N3RawzK5TuRTVIvq2F1ro3ijNAE+ZMnp3ZqgLCR1jmIDSEdgCZHbS3tYmEOZEC
         8qpdm19U/Iryf2Iggx7bsPNPbM34t0Mt2/m87BuiGU7Fq+3H60U2wLpZl5WIFE0jD+G7
         /lfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        fh=wSsdC/rTDTPYA3UMlo2dltvQUenk55tA+L4iL10JoNQ=;
        b=jPA8VRSCe/eWoFGKSdYApbOl6nKQQ4wG4vwqcWlaUevjzmI+eVSeei/nybwN/ko75F
         Nl5hzCpQ6e2fdKgbcKoWJ944HQhpeorhoXu66lY9OU12+FUx1u+4ZttfNzGHqJ2qsQeS
         +ElEX8+zZhvghV5eCwM0lfnDOGAhPkchijNVktYGEhgFWZ9wmJp4Kh8lLPUch5gfNeMr
         DLrEJFjsCXxYty6AnnGr7Qecl9H6CyonBLl9jJtVfCvEfq6qpnTcYzfp8CzmNYOaNvPS
         x5x5CJJOh5zgB8OLeHoKNqZad9wk5EsfIxZFrQR5w47bfxJAus5B+JMmumiljhR0ciRE
         fVHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285566; x=1797890366; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=vDjL3TEFChvGBCXm+lPAsmVqnGGL2VGlSz2ugkANPD1Xqx64WfQuljSM6p50byqZhC
         Rt2g4RzSDMtKdYSx8wz3IxfNJupx+gWmAtCKoVsKYqD93O8CfqtHiYm+OceuFEebgYay
         JJeSdvFnGt4SC+yMh+s/t/LA+4w6CGX6ZXo3EZIhk+x/Eh/5nVL5tascnJ3OpAWiiw14
         KQx2rXc1m5gcJ48AxIz+GVvaQA+rJ4+gldB8tUsDuIXoGrp2uYgRPZNBLk5e7MVIkf6+
         Ks8tVh2mckswXI28I3dh8vhMSVwasqMnU3X774PkdFHuO5JeE4STcnuz3e2dG8f7bEi1
         1Ajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285566; x=1797890366;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=ISltyq5YlXJWv6L4JOBNR4lXo/j3kQzFJEKFxc44u6pJhnoDRCNMnDObxf8sa9zcfi
         XVT1OzwitBm+SmztQiiNvIiX2QMKue1OniBjS2ZgJMA5PYko0FoYkAU5xGBp5ZGFORoN
         QcEg5wdClXjVW2CaGCrN7x1hfqrHLS3vWWoE631ZWKK0LDveqXvp7bW5JJhzTdTWY9F/
         RRDfFtAIwfNXgTxyfmuAEi5X0PZcM0q3+yPS4Ce2tZsfkmrYduyjYY96X5t7HH3JlsKp
         VEv79fFUwORVZ/RHbf6e/IV3DYCc89eKg1Bn4C2iWORWZVEdKTSsXDF6ZGlfyMu3u/Bb
         CqTg==
X-Forwarded-Encrypted: i=1; AL+hErEsPXM/4kWhDVaP2vLjtqI3Vf6u8hUg3Uki90ZBlDpPmQ0Ou2ryCDxJpmSWugX7vcbDJR7nLFd7MlNYj/+z@vger.kernel.org
X-Gm-Message-State: AB4q+uGdhmJni92muBeeoz4uZ8wo5XrBNwAaJoKYeSqtxiBkGCs3V+DN
	OlixHk87UNiQhKY9P6J/uo4flMap//vyaCNWd8eS5zseC26h5RbG/lBQnnty8CvI96+PVqt26B+
	manVI8ssskNaH4jXS2YKug3KWHnQ/2FM=
X-Gm-Gg: AZFdTZdcBirUq9bTntssvOarGLYcLnK7oim2jH/9M6Tla8OOJz4yVkd5zABJjox2xMC
	AWq4Vbo22fGwPXCVeypEfc91BxyYSHIBr448otiZ+pZ70wIDplrJSkmBNjkH+GDXmFu908o8fTV
	I/VoNA6u8Xl5cl+jvi9aNNDPlbTDgQ1tkVgulzoIHwCrOQEs9TKgc7i5g1ypQTrdK7HWNkXNOiv
	i3ffx8wyYY4nq6FYOoSCOiywj9C4KeEzpC6Mj8maLzz9Hmw+5H93AVvzib26pkbySMjzavt241+
	Pqpuc9pJ9kYUUhC56kp5Cf4Rku71bbDIE5q5v8v2HlA/oc2/wB8PjJ70vUEUZcisLQAZ1szNzxG
	MALbhHqqdNhfD3EKDxFELwGJtByltyMxPCQxiywmIUIRKk3xNElNh5D/u/FQuvQjVwaH6zuOb6N
	OX/4fzjoyJsxLuTqQ7SpIrHC18+WIB+VtKs4dVygQ1/nw7855brkoi8lRSN6zCV0n04cKFre8MD
	g==
X-Received: by 2002:a05:6512:3a81:b0:5c3:9b44:e4ba with SMTP id
 2adb3069b0e04-5c5189d8cc9mr1813644e87.58.1797285566008; Mon, 14 Dec 2026
 13:59:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <H5Aw3PDfGdDJJyZe_iUkxsynBwtLIovXTQrGexk7jlzxstZXtCgEOEfMRotr7jf1Vs9MUDHfKjC3IrTeR0HOYg==@protonmail.internalid>
 <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com> <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
In-Reply-To: <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:59:13 +0100
X-Gm-Features: Aa3M54qwr5q1e6q_xciAiIal1UVOcR-uwGBPJaRz6XOmBAXwI0kFldknMtQb3Gs
Message-ID: <CAPcTEm9csfCjEvjJQEc4utyOH9M9k2U3zKE7hfBDihCZ4iQBTA@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document SM8150
 and SC8180X Iris VPU
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Thanks. I'll list myself as maintainer of the binding in v2, and fix
the dma-coherent comparison in the commit message.

I should also have said this up front: v1 hasn't run on hardware yet,
so please treat it as an RFC. Sashiko also found a real bug in the
interrupt clear path. I'll test the series on my SQ2 and fix that
before sending v2.

Thanks,
Robert
