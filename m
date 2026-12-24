Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108552;
	b=m8Qy4mTL+TXTcBxsJriN1LrJJ9SvwFmEEfRSQqCLWsaEBSJp0q4vZNUBoelX61P8qG3U
	 +To2lqqPfr2mjZY7LjZQwFnFNqWKBhnQ2UvVrmBv5BXSUsfU2wXNSyRoQg2bZUumGYY69
	 SHYNZjJOpkn8T5vcNQMeULYWkF6yn6rA3PlS8eMmtwjc3pohRoSWCTH5TT0WKytVXf7Mo
	 ib476Ht122O4rr6ena3w14Nsu81PLx9T9Q75h/SyzpuMHfiyn7zAY9dN/0X6PMeovC3an
	 an+dbopltwcM2ac7/EyKwIdMlbyO8WteW9wCyQ/M1RwYVIz+s1DjaDxEb+XgaAfPICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
	b=tqLnPPHkR6zaDKaEEpYlsltapcEkvECqiaRLqdy7cOiQ1rb4dFpFGCG5eVkywAC9b3re
	 l4Gqf1k0e2zWdJ0tGsRoDxGkNh8VneuZ+f3cttN36QsTjENq5VaY22qsYvPJgdYwyYvRd
	 yZI5n6usw9Mx7bGHiewtn+dI57wrDdUM56PYM49+CQCsI2Cp2fuMYy3stJG6rpEsaFopa
	 IrTSSZzbKduCI+iYZsINIKeLGkSNfNQvvY9jZt83N1rmGGPHH9NIXAC+QBL+/AfdEHvha
	 JPdJJhcyShQPAnxbudX2r7GNxV+7sgtgdSZ9/tpZAfZeJfR79FwWbNYS/jkOjplnaWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F218606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F218606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KxlFH1bU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso26256645e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108550; x=1798713350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=KxlFH1bUMtcz80LrHnBMq6RGpzIAHGDXUIAfLPxH+ZgdXA3kvIdO433Vx8Dv0SNW6t
         +S5HliabGgH9ENvcoh0MPCZiDthycOQ5p1e8xfo/S+YkQkD0QGCW9OXS0YB/Zb89eYWd
         wfN9BRzPaQ8z7amnB0eLH1d8t+UBRm1Yur1t67BMw5FdRujJBQVYZrVgSbB8Tu2tXUFN
         lJjhoubnXwGnq6HSasTWkfYnG8bjDm4WGvvZ3mYM+tVc8Pyhf9BkEnG/HfIVOUEI4IQ/
         zPZO5fVkxLFejhfinpaegZB79Os7AwpvGG7AU+doyw5OuaOsHS8+QiiwetPR5hSOzLh8
         q+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108550; x=1798713350;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tGx9pNx7HQWMIdoQEd7r43pqEiExwR2dN3D0NqiPVA=;
        b=KYKh2rFNbcFFivR+wDthj7gZVv7hdgJJyqV+BgUkgQT6XrGdMVED+P4d4omRkRwQbk
         ABXqkx4+ODrra7gOHJizdqr4Qr5t0ExU3S/SlmteQ2E3+eNkmwCOd+mxJjHtLTOLMfIZ
         aj7vV0stCcYDHleY/ipw5t3kyPaTn/wG3KFoTBOogah9bQ7zyQwinRI+ITSQoe/Hv49n
         OguGsni/mR9FxlJJ4c5af8Z8CEyEjrABE9sJ4//M/b2Dap4AASqvvI9SWzJ2ujJqm6su
         2jmwuB1kVQeABsy2qeIelJPcQtS0nUlH4QFaqYRn4IGs4LpG4AURzBeXataZxqIKj45f
         dNrQ==
X-Forwarded-Encrypted: i=1; AL+hErHfxaJpfMrIg1ur9S6ujt0B2trIOHV2TkjEpMHBdNwBOxdeTzPooDAQILEanYnXlsq12hjdE67ha/4AG239@vger.kernel.org
X-Gm-Message-State: AB4q+uFJI0ZeVpRLs7tCSMNJW2gYAs/4jBeyc6HTgZo5dIdgrmSvbGP8
	zTjorXCwmXpMLl2UMoNV86VnFCkSeIJm20g2b/opPr6NP2rLk1dAHgNajCd/+6kLHyU=
X-Gm-Gg: AZFdTZeMG7PBeCKHggpuUCWzoZHhLQgSoQMieqDIVkDaYHC3yevuR0yPhHmkgxFBRO5
	k2KTUMVBYv0iq/6KIWc4FJuiEHwQAAJPfFlxI62nyj38AoE+z9MN2LBkESWAsKr1W47NLXBIv1i
	XyOjWr3aqnJaYSLtrmtmUOJl5WiRLo8pAWrOVPcR1LebaZh03toAddXoMMVJF870Aeo7rFSseJT
	ZW+f6DW8+UP6nlmJZTz64GRJKOxW35FFynr7dMzj7wTP2WD2Eoqfv6BAmm1OEckqylQdX1JqLP6
	9VujX0vPxJSXUITHgndi7NhzQlqJR1hU3flyMKfSgkaETHRTSdx19bPoMXcIGoT5EC4oGtcFWgG
	YkJ3Dftw76sa+zpzWcVCExnirkfl7ZbnUdQBWAaYMER/l3wp9VF1NPs1Wl9V4lUS28yNkPEAXVz
	7T8XWLhkTVDq1VWcQo4Ur41hskwbnQm1ARrn4MRbhjr0MjIof1gU2JaglZ/aS2JTotj/jAXMJ0Q
	j+iKzB+Fqu1viKBthgKuuSwXqYFk5/ox7RiqK0HhcHSVqm8XiGmiEQC81Iaj1YQze9+ncLPS/5C
	S6rRabh3tFZ2mZwpViGFNHIfeoJWn1OOZU0LxMaADcVsaAe4b8NAkasAHro2Siss
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr96738665e9.29.1798108550457;
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm24528185e9.0.2026.12.24.02.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:35:50 -0800 (PST)
Message-ID: <6d89caea-6da8-47ee-b23e-57856d85d678@linaro.org>
Date: Thu, 24 Dec 2026 10:35:49 +0000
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
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
To: =?UTF-8?Q?Arthur_Woimb=C3=A9e?= <arthur.woimbee@gmail.com>,
 Vladimir Zapolskiy <vz@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261104234533.3044265-4-vz@kernel.org>
 <20261224084045.1345-1-arthur.woimbee@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224084045.1345-1-arthur.woimbee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 08:40, Arthur Woimbée wrote:
> For the CSIPHY part, this is the SM8350 table I used with
> phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
> to post it, feel free to reuse it:
> https://github.com/awoimbee/haydn-pma/ 
> blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2- 
> phy-sm8350.patch
> 
> Arthur

Why aren't you posting it ?

---
bod
