Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265000;
	b=09RTjvzhQe8TQkG7ihnm5ZJ5kRfhNFe/rCdrTEXH7yFGEdOoWdicH61r+Uk2WGbwljWM
	 2kK+n1v0+1ZHkR5CjNa1kaW8jQd8FTzdysNdcArl/d2n0B0I9sUvNJ2tTBv83Q34hmMg6
	 seuqTe7VxyGs1XEsOq1Z8OUdQX+x0EDP6Mk6kPI80DFvrpjBboMeNEAX5WAWGf+98f2hg
	 wDavwCl7s5NO3PpmhUVzp8/i/LX5vNrQh/AGMmAnMQbISilGRDbTX5kYRKZPF536mOwej
	 0oLpAo5ZFac8KNsnXimogqh/nnSRbnMB9qGF9GPsd/ay9KpD0aKcXha5OJKSmGKXpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
	b=F0Ag19SxvgmHQwlTLiIJceNYE3GCb3SYM+VimLkb03o5LjlH2v+GIg7ITtQKPIAK/QBD
	 UKQId9n4BRqYyq2sK3tUodpkwZAOYk0MbE36nwSNgdDzBwwPOgklc9+6wIDxHOF3RRbbQ
	 W92BIL3dsnEnPWdViTw5pUySmEqychWfoka90wqo76F8SaTW0bYGk8GHpYsQL6BS6nTx/
	 WKcBY5f0Ptb8qfC0Ks6jzbi/VpdP/gxp8qCWLn/wWlqcn1JcRxjuZ/B0W1uAqFxq523Q0
	 6EGzPYr92oGw/iXktQ+X9VwHioK9QXPLCC7NDnw4LmLyhlF1l/4g+junYs3rCjzgCaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090D1606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559e9bf774so528577266b.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797264993; x=1797869793; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=Ir5BgR9AWqbwa7zroxrcSkLnq3P2Wf1PBMFqBJGqFQqvf9VjqFXziNHG5alP7vBy9X
         88q5vm8DfYnEt9QbQLdhBLuWWN9MqjWBrsu19ver1PNpJz9qP9vkcPyMcV7VDFCh+EkM
         bRNk+gTIY8yc1y0a0SlRQZq/NycXZ/HAqgWgHwHN/L87yDBK8NhdckVcAircYtL7XfzN
         bKL7vqV377uhljCfQ4kuKAf51dCeGJUz808VZEWJ7b5drLUi5A6QSdsGeVVb5ayknB3B
         XnuhYNBWXJiBfNovvPyESTQ9NJ5o3mBIdiqsyLj/lCFDEWwSlIRmkyzVuFzA9PNjXYJv
         0oBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264993; x=1797869793;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=JB8HY32oZADDsdDKBuaMFK2jeQne2bTo7inT1tIE1t9aQ+0amQmxVlXFwMlb7xPnF6
         eUIcfmUj5PhUrdQOdnSKiPlhMlJ2wCpSmTAJYCB0vGtq5hXQYvVxx1//l2ujEC1RMy6X
         2kuqQCVNIH+NOl1cqYYdeCKAsqW0kGkWPQy48rKug5kW50TPHXQV6Dzn4QCkvTJVa2D7
         2nJys15K8VEETs4BBpeN1R95ewM8GWPRjpsqQjBoOfgOnAAx6pEua5EAj0qGEmruo5rY
         8cVCayd2O+kkYU4ZUXB1jJd99XydSJjmEA3pE/uEncBhbC0NRNsZQIDw6H2D77A8mDPO
         uIXg==
X-Gm-Message-State: APuU4Z/nO/qXkk8JBhA2dNT/K2BB7B04bFnrpfBGG2cbY3YwX0sKnGg1
	F1AMoyg7728Bc3Eb0CUxcgBfzLXJKKCM5TUjlvMK+1dIzJh4Md8HbsEy5EV2a85apCk=
X-Gm-Gg: AZFdTZeGoX2AmSVWW0F3PIzmMWnhSv3jyp11ZXqnCcZz2hPk/J7mm6RDlVr3DSobsz4
	iYuyPZmePEslRDmY+XYT4vS5N1C92EGLFFr3qrLWoRduNzQNswGgtV3WWcLo2ADvZfxD6ZoAwXh
	DuONZpERqzUpMPcIj14ujO6MAD+rmn0HphDkXllh7yj0vJfgE0uFWBw1+5+Nitn54yEdF6Sbj/n
	P/lZRILkIzePq0DxZhYFPK9WBwbK+dj7YGq+Gm06i9KSzbKKtoqPitLf9TxfFDJ80OW/NzTAwmA
	C5skol2b1utTvgrue7wzFfZv7mlv66g55yRlFtnDP5yhWZiM1IzS8X+hVmAANhMr8PFA5LACUbN
	6icLwHAr6kFi9h1sdOQBEpwDeZ1aIov0UJNTC/Ut4cOLl8eNdLnlpXyVFfNNIlBioX43Y/VYyKS
	5gTLz/5I4FsbD/EU2GUki35+WScL64hN7jOXZUT+HqjeO1Koadj0Z+PZ29T4tNwkItTP2U9/FKx
	KD2+dfkSiyxg7yMsQpMGHNiWrWrZ70/QPgal+67zjD7qiPyqIiLW6wxRcOQ1ujw2EdMoAErM9zO
	WoK+OBQfYkMfkqpnJvdmb6vWMwjmITZwkGXWouqW5oXebpLx0uhYlOg+m+HZUx9R7ANmP5Mps7D
	AmEp8EmiUAlEi8/4QZ/4=
X-Received: by 2002:a17:907:1c84:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55f38642cfmr433787166b.13.1797264993302;
        Mon, 14 Dec 2026 08:16:33 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm198621166b.72.2026.12.14.08.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:16:32 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:16:32 +0100
Message-Id: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel
 (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
In-Reply-To: <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>

On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>
>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>
> Hi Dmitry,
>
> sorry to barge in but I just wanted to let you know that I=C2=A0
> gave this series a try on the Motorola Moto X 2014 (victara,
> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
> GENPD_FLAG_NO_STAY_ON".
>
> Display (command mode panel) works through the MDP IOMMU. The GPU
> works too: the Sailfish OS compositor renders on freedreno (Mesa
> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
> on FP2. I tried 3D acceleration, and it works without issues.

Could you please share your kernel branch, .config and kernel cmdline?

Even trying on exactly v7.3-rc7 with the changes I hit the same issue

[   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 20/12
(and then many many kernel errors on screen, but USB is already dead
apparently)

I'm essentially on a branch with these commits:


* ARM: dts: qcom: msm8974: add MDSS reset
* clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON

* dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
* iommu: arm-smmu: add global register definitions used by the QSMMU
* iommu: qcom_iommu: extract context bank programming into a helper
* iommu: qcom_iommu: support the short-descriptor pagetable format
* iommu: qcom_iommu: handle the SMMU global register space
* iommu: qcom_iommu: support non-TZ-managed instances
* iommu: qcom_iommu: restore context bank state after power collapse
* iommu: qcom_iommu: halt the micro-MMU while programming context banks
* iommu: qcom_iommu: allow faulting transactions to terminate
* iommu: qcom_iommu: program BFP (prefetch) settings
* iommu: qcom_iommu: add the MSM8974 instances
* ARM: dts: qcom: msm8974: add the IOMMUs

Kernel cmdline being "cma=3D256m console=3Dtty0"

@Dmitry: I still need to try your suggestion... didn't have much time
for this platform lately :(

Regards
Luca

>
> Hope that helps!
>
> Thanks,
> Micha=C5=82


