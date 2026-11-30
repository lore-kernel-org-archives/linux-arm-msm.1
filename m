Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=gYbo6JXnZSQ3eWVXr4r/MWBAt1xyOjXUChTeyG5Bz7+Pztyfc7kvJPeU0Q8PEQ0kCKIT
	 kQjwh7le/ANdTe/mHN4Ggk+B96T78DKuveRwlK0X36mFzhU6xQkIuE1BFYBvjnyX0PUYq
	 MDVCItXx+kup2slQALuDp0H0hxz+VGHgBhB8UJbqbiYPu4qC0mGoDXGKTqbfzIGG45DXc
	 kprBlsy2p8Z9/ZJdp74hCHbJ4hKrGLwwTwXPz5YVIxxTf9+KEQj/CMHIUvLTFM8pXmBGD
	 iUFZRRsYPyOziAxLJe4dN+ZJP5ZvBrm/OVvaKc+qjQ1UazJIQlXaI2kDNQnXvXHnUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=3UN/dO02StB2RB2S3bBaIDraba10IpXbZzdAxDDFypH5KBY9/bUvVziKeFthiFF/j0XU
	 vQDP7WMdV87+Q74KnTgSl+6238QgDiewoSPcDHK2tD594NWtAZMSiWHsrgbnJAQV9C96X
	 xElEEuJbrTI52/oYMB+NdljxGXtLqfzBGzEhqu5mvb17+5e+VlPRo2f6uhXcPCaTUtZZl
	 Jd+xhYIsUMuOpkfKGyJLHrDpOCuV85wz2lhl9TJgIJgBoISB6BJ8r+FbFZOSRjDRIqI6D
	 M/A6ogDGxnWIJF+fTxfdhIz3PU+a3XleGuaj4IPDRXuIEqm2Vej3VkpgURw5c5GoHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CF9606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55CF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ace304021eso104787401fa.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=NmytAgLGADC/q0IDQP7ttOY0C31K2vtMtj//525xL/AICxxhWWs4rsAG/atQ2SLM0D
         CpDmVc5ditz+n9pA6NN3ut/yp9cAqS4hcgb7cxYvg3R4H+gHWoXeO7jSXN3MHaJGimxz
         ucr+AOG+Y/iwnU6HaPKlt6MKyAPWqee90mX9CFjpunxSV4+cYZADbRQ6n5mNmIYn28fS
         567l4aDC2gcVdi5O5RibT9a4eUIA/Avrho8oeWbTuPrGjVKff5MUVDX9dn40r5hAeGm3
         yqo8m1xd7vM0TKh18+KVwkyHuAVMVkHELIhDdFNSns/TAol9/tJBexMnzdmYCc0vAv1q
         3jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=SxOFB15yZvaFEdZ9Sfs/FMOVbwJYAVvqWstuPkLIxSq3p/3bdHrmB+kml5Ze1rN7h8
         CL7KOcGnLyzl7goUjQpwaOi/dt1aN3SwrA6OSOyw2ltzbk/E2yf6ROP2A/cdw7XDLvQj
         CtIQh/KY9ZmfID6a33brD2nkr9b3sTe6v1rlx3+Y2GNEmIypYSHk3RfdA9Fv3kxGxNvS
         lAYKFSJN9EVOV1jD7f77twgNWeZrviJzpXJPxL9BgxVuwB9GPvMhdoLC9ugm7GH9tL2w
         VvEBCBvOFlgcyta/lzPX3RjYmMmbfWMk1u8eijUtMTf2TIFti8xmvZQjp/cKrOw/FkhM
         VeYw==
X-Forwarded-Encrypted: i=1; AL+hErE8YkhIR0jHM/M2uNRqKCeqBB9S3z6ucIrszTrPrAHYQvPPgQ4r3qqvppc9nxwga0QOwXLw/c5H5+NdPOP0@vger.kernel.org
X-Gm-Message-State: APuU4Z/q+MyciPOXYZnaaBCu383gXL5FbnZlFT2Xc7YHIyNQScLwCmI+
	wkNYAL6VqfvDsFEk9G8hFSNpySWebfFyE7LNQGDLKNEm6/A+IN0y6D7p
X-Gm-Gg: AZFdTZcGuxnyntZIe7GgLny3ZbUFm4Mrn5gdb7PQajtqj/XL5gJt294SbbFYckNXeb8
	DQUgNERAsQE5KOg/SGv5QAPNnUyca3ncsCueINxd1OVrNTXlWI8u+OWvNcNE0NuOJexjP0Jj4ui
	PwnD8yRj2ew1NpDm2T3CW/VskteNn45PxCZRF/wCxsYYWQe6vk3/d/qc/LIFkoSjQ6ZKeu2fA95
	tuIu6qVNptJVFFcZQPDptxfK2edC30MvqWwws8ikGT2MHsW0u9b5jcQzUuVJKIVp1wt/3br1hKG
	yrWP001J7OHc2ETlIp8ri2hc7P9v2/XNj4VekYRxayqSZMwGLCsPT3XVgn5ca22tzkjniZGv96l
	AsbUpKPAU2e0T116mZySp8NZUtwgMUk2EAJlgP7RoYq5uVJCis/9wzjOonx4U0OoEtreCnz4czW
	VNsl04uHaVD9wGBCaCanEY+H/D+AktAN0ZsNSMq5gN8e2QfBPUAOg53CgPOPHYVvszwLrJLkEs8
	ta6jo3MrIMOiBC0VnO12Xbv+eVJWqrSUjdO4rVDxX68hVykF4B+zgR285/MspoP8h5UBK0xQcN7
	V0OWxpWuN+/xfxd+Ul3zZVbnf0zYb3YBIiemBDAwBtZlA8YFuwbltOleFc9f4iNve33b1QqvRbv
	GUkHb/2Wzj5pTFxJl+y/3oQosQQm/2F0JKw9HxOXsFyj4tY/yt+l+XXh9WqbNbyBhsukK3BOBD+
	/cD2VZl4zHdRW+iLfFqwSr9VSnWYm2gE4=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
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

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.
