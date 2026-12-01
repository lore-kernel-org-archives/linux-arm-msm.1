Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107847;
	b=sTdVc1TnGPJevJ2B5kQEyGsmaMOo3MORAHs5hlxjC4akwbdW908s6qco3gkgShbYxW21
	 X0lGqEVx8ng9kyvsd3+RbXKX5t67O4GOpnou7FgbFJMZ76fEFklPlqL4BUOqAT68HcyrE
	 ATS/M1uh+ZTFineSarLpSVZRAEVDvK1usfFNmLhMyuN8vWVDuN8O6RtcGj9KqqGhulBUs
	 5CdWYf75jnuLsolOYE2UIAMchEIyninx4L63JtKK3ayT9Vyfd/oS39PuQpioTdXGmqFar
	 d5QeVbsSTa8VXKgGDz5uZVl0mLQjQUetiJL69LoHk1Z0o0pYVpAJS6KHXRUwdJVuFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
	b=cROTv4+goPYtMhTHZ/39cIKuXucqi2jjhlJBbCcsk027kBzm3lXckPo/Zs/+oWMe7ECz
	 FxWT6beXPU2wAXmIZ9cK5d86g3m/OHOfcXFFvdAJ48VThNn5/l3aggbdxr+xMmR0/Cvkx
	 Zep73349oFB0R0GBMvKf5ZLXXCcbggZruypJT3mtw5FPlvVU31Q69IdCAcFpDmeBVX9VS
	 GU95mTRQjXum2labu8FqrysWhmfTA1HcAOFHg8Lsp5HfihRCsLPs+DkIgrXYMqW+pTaWH
	 HjmvSI9s5ENvZwfuAc6S29yGsrCVOh7gH1CcQi0xIav8HZiXIvTTYj2su/R1M5w87FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA93606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA93606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14ttIS742412
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=; b=dYyWi3OLaIiQLSnG
	see8JdFHM4SxgJM583FwVwUYeNUizTLc0iy1YSI5pEzv3cs+23o5Hq/4NuoFfe0v
	Axk4Kt3RRF+9I7aXyphlGZtJjY0guaOHwTjn9PGeEVcBPOLe0rz83O4Ua1592/ud
	TZtcmP+pKImfSplls03CtUSMnJXFAz3qYodIj2XkGBbqL5oUk/go5Lx6HhTJwx/5
	SI6fDjAY0jNHWuGngX7r0fmLJXdQi1pNzzb0z9EUM/ckzoMcuZctZYZ+XVFMvrvU
	u7/4BDoRSvDBzvxaIJ13F9HKpWVf75aCuxS+Kx2KMXN1x5dwCVXChGWQsfua3U9D
	g1VMkw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rdc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:50:45 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so6908136a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107845; x=1796712645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=DPwWf2tSRfTFDw5ZUEPNsq3OI5sId4wWO643L0aRN/VdZ1+idHw/nqpFybTGAX61ns
         cbG5nrgJ1TkUuCs2rYKD6MLSRzcWCTdUQ8O1g2xWba2UTKahZ41uA6lmjYkots+t9BXQ
         u6RcZzT4rvqbw4Tz9PSXhBddPPJWQyQ95Nw81Nnh3cXIxE6eo88yVj7W6QgVG4rT51j+
         ZFkauyTs5lKrrWLCoXQAnNYXjQyN0cg+STdYesIm6qLlXtXt1hQXpXP8HkiJh1YP3Gxx
         O/qpOqvPoow4DnJtOdnYry0ymdUMG1fJX3CfpojF/rBESNTJ1xerNKWPjCzf1Fkdw824
         L+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107845; x=1796712645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=yy05pVoBWu4i2Natb8PSu3PqXeYqsRBaFt0hCWSLpvgDk0nq3diPkOh4ev3HZtDfwg
         ke8933DbhAZbHnsVPFq55zsNIp5Nz5BEq3UCF2rjxtXZy4mM8Samt8JYce4TSHi9+E3I
         c+W7lwZlRoCub+WbJIfkLBIvVYCjArFeMu1c5ZViXdJdIY33YcMqLAmNOMDXnAOqKQF5
         iaGjhJwDCdL6PF1CM3UIh9NnVYlK43NdBpBe8xpI1LmQoXgw2LQc5OX+SPATv9FqvveD
         T+ACB+dvzZ0A7yZb9/dIgPCgN73+loR9/V5QiIOh+0Bn/uwB9eeiSCRH/hvcI9FwpD3A
         6tvw==
X-Forwarded-Encrypted: i=1; AL+hErEjxxUaPffDm1CeYZoJa/ELovIBiJn2m9BFLAr7npB4u1vXi2GsbsWyhQkibSz+TECzjwm79k9KaL8qrmZ5@vger.kernel.org
X-Gm-Message-State: APuU4Z/3GkoO4chcilQmWPHpSY9W9cAfrIZ/AKEpeptJdYKpuuZNaZNd
	+c+rOd6XXg/OrRANzOA72ZwZNsSpSI9e7z1gDOLy6RnAlWtDgyjRn/ikagMDFE8XUpqJiZdG7+c
	mHwcf+rrERlsdb4tM8J3caIwbCpiuj1iDskV/SSKOCyIFtbD9kc8tlc3/4yUvzfMB07V6
X-Gm-Gg: AZFdTZcmOhtCmSxze8gbkf7sLPcA/Gr8cKjS066vxgOPOjw4abBCj7vlvGuy36oJsIK
	Iq93uPbEpw/DxSRb7uGjrbSp3thaQ52BAWCPnpgOfOmmPL8DPYmcl6srAi59Aj+D4U6W7aFGvTL
	+hBDeUDAaSBL2PHvAIjMg/L5TSAPLssGirPJKEeMYrbfF4JnjTnFh1Xpw+U7N8bzzSQ0o7Wu8eD
	Qo+KQ+NJFwBT3kYfToZiv5hwO63/CVxFE70J+M7+DRYCkydjyYBjfN6w9sjYANgNh236nAKLTVi
	OBliqO6nr5Lih7mkqalxtu3uk0NCgQkTCq8zjYJiFhQqzPrNHR3jWtRFHqTx6k8tUQ8Edb9L3ps
	uXItMsarFspg2BD4FuZqmegK1AZbD9m6qN7e9TK0fwcusoOyrXnsnOzXxw3bykOnFkpWWcMKNcu
	6ksVI=
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021687a91.37.1796107844744;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021652a91.37.1796107844239;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm13700920a91.2.2026.11.30.22.50.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:50:43 -0800 (PST)
Message-ID: <51a4304d-2280-4fa3-a811-91ec46001148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:20:35 +0530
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
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX452PCVkE8meU
 mxJE803rDib0nal/lUf/oZ0853Lv1vRnwCeF6FfSSxZqXrnQXaumbz72JtHHAB7UgyxuEFMU4yr
 VW1YltXG4GJt8FE4a4Ias07HAvT8/Ab/L0WFEM9LhXx02eSSThztXBQrdhCKt1oAic0VCr3osrM
 O0pQD3gOqkaqGle8/nPEX7aKNxAO1vmXoL5WhY1nlIj3ZZd4JRUhFDvkvrj7Xp2UL2DY5YmaG2h
 ByrE6lEE7guJr+LMNkGIln/iOS6WxHH0rZItpB6R5zSTaBVDfCHka9uyRlV0Sco1ERDF+jkpHfO
 3ad54ssVh8KYXeB3VU/D1DaZpNtdkKkGlNX0HZDhQongjB67uMKxOFUydjN0wIV60Ymy9XdJjEM
 nYerwaYLMa34+3h5GylDVqec87W/xzxvHKV1dYJu/43RUXILuP5vNjr/XFZYCIYWx14D9x15xvS
 8W2Rh49qro6MP7lxJkw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e6e45 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q2NR5oYpVGZ9Ku3_tyoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXxQ7168ustnXd
 FAH5KytAYo18zupcLJ9FyRDYGz2T6s7EtvUa36TDI6mVJpjk+uiNTMR9OzRs7BYuZB6bHi8YHbv
 oz6T0a/3/eTJx5RHeKnS1MRkj9e/hwg=
X-Proofpoint-GUID: i7LypUAWz44L1zbZfs7vb1iAFIxrOtW4
X-Proofpoint-ORIG-GUID: i7LypUAWz44L1zbZfs7vb1iAFIxrOtW4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

On 30-11-2026 18:57, Ulf Hansson wrote:
> On Thu, Nov 12, 2026 at 11:39 PM Abhinaba Rakshit
> <abhinaba.rakshit@oss.qualcomm.com> wrote:
>>
>> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Engine)
>> using the OPP framework. During ICE device probe, the driver now attempts to
>> parse an optional OPP table from the ICE-specific device tree node for
>> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
>> and is invoked by UFS host controller driver in response to clock scaling
>> requests, ensuring coordination between ICE and host controller.
> 
> Okay, so I had a closer look at this and I think a better way forward
> is to start by adding support for runtime PM for ICE. Then we can add
> OPP support for ICE on top.
> 
> To implement runtime PM support for ICE, I suggest during the probe of
> the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
> hook up a device link from the consumer (sdhci-msm) to the supplier
> (ice). In this way, there is no need for the explicit calls to
> qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
> will be handled through the runtime PM core.

I am working on enabling runtime PM in ice[1] and we can review/discuss
the implementation there. Btw, without opp table too the ice clocks are
left default on after ice probe.

I think adding link should avoid making explicit qcom_ice_resume/suspend
calls from sdhci-msm/ufs-qcom driver which seems valuable suggestion but
there's an issue identified where program_key calls arrive before
qcom_ice_enable happens in ufs-qcom/sdhci-msm. Let me check if using
devlink help in fixing that too. I am going to post v3 for storage
drivers fixes and will incorporate this suggestion too.

[1]
https://lore.kernel.org/all/20261022-qcom_ice_pm_enable-v1-3-f7a84086c651@oss.qualcomm.com/

-- 
Regards
Kuldeep

