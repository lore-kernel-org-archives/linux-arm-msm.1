Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848505;
	b=0iKfbd9JBL7KjzP//WaaNI4EiMwUB0Meg/ub4MyrYsnZ68DQrzvdNIi10GIpuviLdgX3
	 0uqrn8lLDee4Wb20EcOHpWcvGizlQW5l67KHZR92v2wSJywzwMIEKIAC/eD9hSpQYZvsR
	 Ylh6RwU1/tNf7W/io2ocefIbaq0MB7gyze6YLCZAbVzj5fEIEs6zIMs6yWVxC1a6c+2Mp
	 cBz3zKC2zLE03sGvveqa+LMxLt8aL/4gntkVpwXAvuZsEprpqDjlwxwq52cZ4aCyB3ZQL
	 YddOg7NgYXpGFYS145g/s5KuqjHNTSmAjyglQVBuMbn6N5ZgaFvy87sdWlWzDig4ZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
	b=ggjZfsmRKc4viGB+Dx6LtK96HJXfhebihEx71iOYVs3crio95jYOFTb3T/Oxgzo4kZgm
	 St9QeymdCnwqDaTnTJfUeCCf1PSlDL2wfphqwbhaRiMnEk6LovGkeQQcF+QphjfZ5BFi8
	 dh7OakeVcQ01muofL4RVV+9bTS1qXJWp14G48xIda4W4RDnvKUtfRMkrAKiliCESt0G2Q
	 sP3/5VHM4QpoI64qXWqbQDPTggDdv1sL8e0ojumcGxgE6wglOAUxsw+ZZoDibmhXKLJsD
	 lMLq9Wte+y0EfLF1Ed+C9ewHU6jCvsTqj9iI1cqeS7lqcw6fdW+SW4o+4zbXwLXxlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2150F606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2150F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nYFw2119722
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=; b=NaT4ZKP0nM6hb/ab
	KkcRrDX3qHtUMkPWOQ3fsCF4FEJ8Ktmb+Co3hFLSY/Q4c35cxJdr0XV/HTshG4Tj
	aHBM/LVgT/rTk9pnNq0Oo7SmxBNcfbn2sBbnOSwZ9huiF7jNlFo+PW+iHc1kI8zm
	NLze0f7LbzKyevkzjWlxq0ceGpYZFv3QKumy1V6MhrbD9poq5QK6CD6eXtAgAI8v
	apYZW5Km3w9p7e+BTRsr3wQMhvNjpZxuzJJOH3HWSK9rTQXpKRTNF3SGxL4JSNPW
	BK1LIdxcNiny59X+W0hedCURukoOxOtxaGnCa0Ov7PJsVBKEGQfM3YjBrPHZqG7j
	/4u85w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8s8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so45644085a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848503; x=1798453303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=KAN1xHP1Ny+8x1L3Rr0lsWCjcNxehT5d5zVG9vaO7qMviswWzXdqnwC6qtYma8yATD
         4olY5okK0JAjNMGg3McySD+ZY8/1PcCwbrKlPQUSYIo4wFhDyS7WcrnGyDeh2bDCvtNc
         GPHkpC8/eMelMwd2Uv0NgVKB4Iyy5YDYcoJ2+1hbAXhVsZYOrQQz8OqpvxEJwH2wmpar
         BeF4gg4Mz3XJ/XQlvG7RwfwmRSdRDh/cw+I6WJH/EtHNkMSljvabPyaOp/StCELrRCfX
         CfoBcDMNCQNw5NTqlq2aF7V+QMgVFuFFG/e8WQAAcP2o8gCsVeqjhqxZigLxe/bvToWD
         DrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848503; x=1798453303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=b+E0+C+hD+OGjzcz6rlkhKu/116nnb84bVb2F2PS7x1S9JUgpEZHXtXcHn5AK0NqsL
         HckX2AhaXgFL6ZYkGgZ44I3TUoYfgtt9FhlYkDx3lhIfHb5kwC3g5/z474CbOGLYi7fO
         BOXqvFYu6AkHaJ2D10TwtD1sYzYx3E+V6D3r+bypwzOb5eTOWBim7z+Uo21H2WDTuwT3
         XUd9R2cAncbF5Mk55MB/4SVlShD5nG0aTr/d1EgpRRg2qFaz+uR6zBam5vlwFYKaM8Jz
         JzLLP5zWn7g9gDtjQ/J73PHALz76xuILmO/wH6EpEIfw0FZ/sU7X4GQdjZa0WsqxwPiW
         fTAw==
X-Gm-Message-State: AB4q+uESOU7XR3lS6OXsDJUUajaepjldIWk5xxzj4ByqEL7nrS2P+PD5
	9gCD1Sl+MoxFVY98ty/KoMQvECFPufR1cUC4rVvY2fFhJT7xG8lJarSXajyVjRxI+DSX7Na7aXG
	bH7NuDjwm9tFHHNTcnfziOh/0bRA2taoJdJ4sgKTIJQriw79ClVyzdVNUTPOfy+MY2NSf
X-Gm-Gg: AZFdTZegKN3oiIa2fDhDn4GFmE2opQa0/3xBEIWUcHfKKn8ZAj2jIt1FHBnE2c7cK/l
	5KHeDR4WX2ylgJaLCONt7jA6MuEeGnnhxZeJA/Z0o4/vV8z8tsGpzkFZ81tgIQR/rxhoRk20J1g
	o2aVnIFLvZbGhOVVvHkGK78VBmurcanTx8FU9g4sEnpIpNDnLnTrew/9utmMPZBL6aNBznH3MpA
	D/ZlzreU7kQZw4PESAcdvZnjPhMgm+JZ/HoJpQ7JNLyuYTmld8WoCUNFHMCR/99YTqnijFHusjr
	N9bhsNLF5RHsiik5jrD2mZVNJ2MQh2ngfe6yWjMf1aEyw4/XTRdFfkKKMrSKYiGkiazLOgNRcWD
	iVICQgPU+dWnGuYWPf16t2C/QjXpv/oHal+jCGBQzqlGFIbxO33Xtjkbx3KKCDphjnsBRTSktTV
	/QSWhVvw==
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238611cf.4.1797848503315;
        Mon, 21 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238341cf.4.1797848502814;
        Mon, 21 Dec 2026 02:21:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm166692866b.31.2026.12.21.02.21.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:21:41 -0800 (PST)
Message-ID: <11911f3c-15e3-4e1b-b643-aaaad522da86@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:21:39 +0100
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
Subject: Re: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX2eeBXhek1oqG
 JBIRwUvNBBXyC1XAxip9gnucOxzhKjif2PCjH8noC/IV1Vrmtw79cSrXlHMgiov/6S3/jVrYZdv
 GW+arFLRdp8+PD5R2+2RHPi7SnTOG/U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX9Ejh+6cM/f0L
 XYimJ8o2dv/yizpnqdrO9wF/0ioXKbd5gyHfbLG8HeV+d+KBWYvtX/QVXhF5yNlPJkjAGGAadBo
 xJCqAtjKpgu/PW80BCi3VwpgRvDjME2KvYfVkegIygKy8RnRU86juQnMx3JbsG4NSNKd6M8Tzyo
 nIv1SlVbNHoTgzh4KRpBZWuYhD86CGZKjd9XOYejjWOkV51Pf+tTuvQXNeqMw8KT2Uv6m9mdBrg
 qZ/VHQ/90twl6CUJ5hXwfFaS6Wmcvf2e6937VCF+ykUfTOIBTy2pJ1MF43NON8/wnFfvFZigLYy
 Ap0zsh59bJZ3+CrvPMFEGHiT2wd0FlzJBzcNA5GCVJXXK09Jy3A/eGoxhe3rx9t5vzd7z7MdM0v
 bF09KlvwglR7yEx6nrLoe1z9T/O7vjtZ8bSY+4EYKOfPIrfQYpy2NZt0Byl6LaY6vDxeYNp8g2j
 a8s5Y+Mjt4wffGXQXOw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28fdb8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VyDapPC-cjC9BGaOTyUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 12b8NJnr_bGp8TW9EULnbadLx0CVntjh
X-Proofpoint-GUID: 12b8NJnr_bGp8TW9EULnbadLx0CVntjh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> On MSM8996 the two video subcore clocks are generated by RCGs of their
> own and run at the same rate as the venus core clock. core_clks_set_rate()
> sets the core clock through dev_pm_opp_set_rate() first and the subcore
> clocks afterwards. Once the core clock rate also selects a CX corner
> through the OPP table, scaling down drops the corner before the subcores
> are slowed down, leaving them at the old rate on a voltage meant for the
> new one until their clk_set_rate() calls complete.
> 
> When lowering the rate, set the subcore clocks first and the core clock,
> together with its corner, last. When raising it, keep the current order,
> so that the corner goes up before any clock speeds up.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
