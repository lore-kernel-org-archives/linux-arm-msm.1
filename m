Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908854;
	b=UThKpPwhxk1sopp3zfi2vVrdp4Od3mBc+K0FcgOO/fVISC05S9BQhfiRgirM861E7IZJ
	 wU9UeIvixmtcW3m+tpJ0+Yx40W5hxJwXchiqaTO974crHagByLPmUC4OVAmY5LDBlU2lV
	 x3o0DPhGhkvfQ/T8dBzslPmeIHQ8gU914IkDzaayiA9CImf9JhGbRjixTDdXr48XDHpzJ
	 /hlfc3cGw6gip6wwMZAt2dwaXoKKQj9gSOWAyfbSssqdIt+QdQflm4Zr2MTN5R3ZZuK8o
	 aShm7FOwHSZN+yqBYgWMupUb8ViFA5efK/QWzbdyT81eN/27FnYsbeTq22FzVoO5kFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
	b=IwuCf0KIBDtzpmihurV+LfC4xq3GAJD51ox/OJrZfdPwToP9Xr65B4sVaB2Sk+cVjQgd
	 9tvvw7d5fMFWPMrKLbkLhyLvjtGsnYcNuTXbvvQxFnFYsP32mOOpmaOt86MApuhcOi3zG
	 fAJ2pJWyVbDA+D1JXMx6wZZBPPGWFIAv1ExZMWsbc8ZdpmW9sMWNf7Gev6jeDmgez9zFb
	 PpbfFnvjlak5n4jpciRGWnB0nCbjXYsLjBl4cI+rxnWZmjZkhgbg8POIoHVYmPb5r24lu
	 4kUnAYftU3Bo7QholZd9WfYTQRnpyl30P8M44xsOkcJO5Jag6QCl8OVNVRYIOgVPdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879EC606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879EC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4cde045b023so474495fac.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=KtBS2zOjaIzFj0zIAy04TZZmZzu/3/R0bTgEqu8LydQwOkV/zHtNDYoE7pgmX5MvqB
         TqBb3t5eivqAfPrLEDKLYCxJcGhnpzxp7wIKu4zo1D1QUpJWzfNhfaTBbdSJi0f3U6Zn
         7PSZcWLKIVaEuGWJ1DRs4+oo+sTLNYUglZYH1pP/WECXkVJ3r0y+kjBruQHCbJihNszS
         GSLDBDhsqgCVS6Et3xY4NpHSn3mcSh5xVJawrslYUmaRhjvSbWwuI7t9unzSvwnE/b8k
         4VUfVQIA81QkafjOaHDM2A/DS8O6psUYoDoCU6C294vi8XH0YZyOQQWhHLeluOMEa3GX
         nUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=kgeZ+Hnmil4z0hqJ3OSLlAhaINw16NT2hnyjX48rdBTgetvA6JkLv9Hq5gEm6dz59U
         mc0qKs0C0yUr5OvjKC8Hhh/jvp3YjWSFS/q6QkTaR/FPNOeOfn8L99O6eRKz6qhA2AB6
         OtSHCJCiXn79cdk6m3lYfZiWufL8aJODjmYTNZtuRmu42NRXDXKlEdaFG96/D9B6T+s4
         cXWp2Kwk8C8fzjP/d+x5LQWiAFCpPhlmtjDJn2J9xBh4hXZ4qhLG+vNOxFdzPf4Hvno3
         SEWJMYIFr85uAVKdKj7tumpOUndN71P+yFg8RJVgXjVKPvgU04Duq1KzLv0MzPuo3+pJ
         jIkA==
X-Forwarded-Encrypted: i=1; AL+hErFNn8h4hpXEg4FVZOucy1wx759Sv4dLNvU5NS5HcGLJ9tXjVGVJFgq4lfcpqdNJ+7btkAi+AsB3PyoSqJsV@vger.kernel.org
X-Gm-Message-State: APuU4Z+LafNhvneG+uoyOrGOXhxbrNmFw0L6TJEKL6qqLIAKze2ZCqlM
	HlgD5GeWutFf0QnsQUutLi+fDnJF3eqPT85OVfYONyUH8Vm6M5arzz0MuywAc4RRkds=
X-Gm-Gg: AZFdTZdYeIHibpo4U7CRwu59tZ8Kpa10PPQaLwsB1XJlbDdWG92wZ4ZVfVZjI054Ai5
	kfdsPvC4FH7LZpnd85r5vjxPtMV7NA2WO62hBeRzhAMJ84EImnN8XVOrjLW/oLr9eYEawaG07ok
	XyDJSijc8viZnvQKtZxqIhUpRJWhtTagP+f93pwD95a9lZ4p3vP+XGdfhoDzm8qvhEHqkxgNdEA
	2KuVZVQkc2U+k74eJ+tV/qE5vAGrF4HVStMyYgsSIWMDJLKCmmSHnatU1VAqEfkvf1+zNwfZZh4
	1MhJz5ow/Rcdg0YX3aFWAJ824bMYy3nhwfYkhPq0kNija2zpwhMiFIQ+f5q1tEfJ0sgkL7Yd0EX
	7XVHJOt+XD42CZRxrNcSENu+7AeZbhMVgAi0LmrTH6W9AxfzEzyUWZkJAYthVTeWQWsAhay1Kxw
	LmDV9LpM7XoC0z79TawArc8bdoJ0VwCQNzKup34dZyx+QTKN1Tz+AhxkmpDzIm7eqztATdlYgog
	2NRJiN4Hu2d1r7jpTTfkolLV+lXVvdEgI4dQGAedkz4wjrJRmuB1Qz7z8W8xEdS74Io0j7A0HG1
	dAcWFxgoBxdiv9cCpanA42egKxQVt1OF
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
