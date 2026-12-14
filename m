Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265452;
	b=S+fTw3ondyNEJVsLGFLT6HAnxSxdXWR45huxYfwjjxZyh7sDEna4HNYrbuwzsxtZPVs9
	 cBV1pK9L/bVWBuqYZiLZEvs+3dcdXDJSvGn6JKDohya/1C38/XB/OWA+knktv/VZjARky
	 qrDSUzpyq2phQCuaIYJDE0KKx5bAwEsj3zk0u/y7sxbyz5SIqlTFnEG0HRVbwyQ8mqt+1
	 sRFUj+TvVIKOpE2xT21Rm0Hw8/zm+Rpu+VbPMoqGhsr2/RB5pic5OYor4xyJ9LXxbGkig
	 e+kqoMVhmK1LtlzMxFBLRttUSDu5io5XiWR1wJ4QsHeK0DfOEPCdzpBNjSc/1gIXHfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
	b=ES8eKF0GsqUq/3F1gJWVWjqsPsEN6/DD90M5sWZ9f0ENe4HFuRQhgxLHJVT6g2Z7YFiv
	 XQ9wfQ7PtiulY04o1d4BjzR9o/f/mEjhBi2eOlT/Kpo9BXvf8MrcldL26OEZqHGx2INHy
	 2XuI4zCq88h2NRk5fHAIW/MaTzjqQILIfZZndkh9tEs/NhiwGxoNrSm6bgd/x9ibEx2Mn
	 iGJ4mBP4wMTR++G3LV7jImRtgyK3lXA1Q8NHji89Z5fZsFjrPJHNGapwssXr6kVLJqm5Z
	 JCbgjnKoqo2ETxt/BdYcm5juEiIp0fPnPaa+KiWhexU4D0JDPtN52omdd3PdKSES8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jYc5I/1k";
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2AB606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYc5I/1k
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2884715e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265450; x=1797870250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=jYc5I/1kfM+EjtnSUynLv4J9by7UsgkT0v1xkKFxXVFZRoMHq7vUprDk/WjoyZq0wK
         1GukB+smjyIoAz5U90qp9NxvRsDOJLTpCzt90mtvI2ELmWKmAZ5Zft+jvPilwZAI+kh7
         RlKDpJ7B8uIvePtC1AuihrcZx9LyKAqRkKBWC+8b8KgB4/knEHGfLTZALOXanLkXjh6G
         ggUqgUXoZ1oeRuuRUJiRqsb9oh6RXaNWdg1dT14ZHDzNkt6SpKtk9r1Wpcd9qp06deEU
         iPn29eTl6jhG7iZjeNohpwM5yha276W4Zd+kvejcEnT4Sdp+ZH+EJqNonwmJMxVpjbH8
         HyEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265450; x=1797870250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=ld8XvQeHQ6IAMidlkIpTp8aYJuQ9YUWtIIuoRAzmI45rhBSGP3R8C46nk1nZIasH6X
         sVeGHVxaypmd2FU4C1TANBuUwyZ3jcNyH8kMMp/WHzuXiOtBe5Io91I8f1wqaUB+BPBs
         UpS9ufmSAnbP0YjETNpN3Fot3NC9Oo86WCHLRYslYxvOY0jU1ThBc6wOtAqxEo/j8/54
         Pbgq0zrWSAtIisN517YXAR4cr7V8fQdgMytkrLkQR++jTdxbWCHnN0QlMmU52nRFzGBU
         wbexSqiSLB0KVQrZZcctBI/JroVGlqhC9B3J7c6IR4/wsBikTpcoemeYYtZrl6jqWlYp
         ErjA==
X-Gm-Message-State: AB4q+uE4tCfEBMEHAuvPs8MAK9mXYq1y80N3o0qqjm5C7CKzHf+5rnkt
	6gpiaDSy2SilRtlAy8uY3YvO7CLGa6sGh3Lws157Hg9ofFeD2itB/+u0
X-Gm-Gg: AZFdTZdfgdwKh6vfMSrrqB1MytiejHO6vFzpqNef3Y2zUoEgcBsFc91ZICrBvbEFTeY
	529diYIsrr6zvTdzvwa2ecuz2cKmtQJmeRL6my+HTlxY+5v9N+okT9OclKw+UDVSG7hInAel3sk
	oE1jtyPMAGLBTkhfEVzeaSXD3thBN/a7reOIZego4pVLQQV0uXZvxwe9WiFR6ushQ9Fo7Wn/Q5u
	48uop2l9eIlzpoAzh8E7iD4GouFyZwzzhAEXJ2LlVOnemFMqryz1+JdDNRvbKhgauQ4g+1qrVHr
	MDp6rHY3fKNf4OEUWc2wAUxrniatWK2jgHq08q/QtekdROih0+v9fyz8SRaDn/IQ00JcNPatpPs
	1MJb/jYqqroRMuF/Gg+S9L5JuHP3QtJfp4JHiyOeeCl4UOMFNh6JBnfKXxYr3etd/fN5jREC4rm
	3P2qynjtt4Pw6tPR2sBNdVym5RviUDOWxNVskvm+fkM32bMDPLpBOwRgiLGHZ8mPwa7UTaOlY43
	irPjonKx/uCrqjgqdHK2aeSFYmhxXPopIEuWDy76eX2g4OYJ1dckd39DcpAA/pG/1HbvUqau8Eg
	61BsLGV0xT6SiXuX8sJZhChN1CMO1YE+G3xMSlOOHYs=
X-Received: by 2002:a05:6512:b1d:b0:5c3:a100:52ff with SMTP id 2adb3069b0e04-5c51892096bmr1949046e87.26.1797265449590;
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Received: from [192.168.69.3] ([91.189.216.255])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd1277sm1457584e87.54.2026.12.14.08.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Message-ID: <e995f56b-cd5b-42f2-9b4c-55be538758c8@gmail.com>
Date: Mon, 14 Dec 2026 17:24:07 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Language: pl-PL, en-US
From: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 14/12/2026 17:16, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to drain ringbuffer 0 rptr/wptr = 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=256m console=tty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(
>
> Regards
> Luca
>
>> Hope that helps!
>>
>> Thanks,
>> Michał

Please bear in mind that my changes are entirely vibe coded because I'm 
way too stupid for this :) But hope it helps 
https://github.com/VerdandiTeam/victara-mainline-linux/tree/victara-7.3.3

Best regards
Michał


