Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848412;
	b=RXobLpRndI7onGIH0BUwoe1g3M1LOXFZ6/R4fj4mFcQkUv3ZKaGZ9UBsuRQiJWaVNS5T
	 UOTCu0wkig6SxDBAVR3YVRRjQZS8DwOlTbGpmJyhfxM9NXGZaEtltPdpd5f8+yT4BJd2J
	 dTg3KfqFYHhXARcnkreeibxeZ5PdI2MxblNC/+YQssC7GyE3dz2l3jD5qFryvl50q3lwk
	 BMmlrjJW20qNPPUIBmXLa91innL0Kspm1zDWrNIJqt8sydiS+xSvgUxZAoE5RLpqJsbK6
	 fxEJQc4CbMzU+QnFfiMLBeQHGl6YHtjQDps1VQQLaOt/RHvmzyxxh7X1r0G2z9tRaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
	b=IAxLQuOmGqi8uHxE0U044ZVeSyP/AD39om+UvQNnksVdgBrbz192qPMJ7lJqifjBsKVP
	 aD8E6ljBwZfmRA7luIDIZevK4576H31Aok5wjoTZlOwJUKd4sLC2R23GGaH0CDv3CV9tW
	 Fs1c3hH3ZIjRe7TN1T3aFuLs0S/2febiIImm3DfskH4dEt74vcMUqI2QRdRlUs6mmC+Vl
	 m3tIAn5e827b8mqx0PkIkkkVcIU6wgqtyIMebB9u88jFaqyM9vg1TDS4e2zqAVeeMgHcc
	 ZuSQUc5/QomXcAIblbRTxxZphiQ89CjRPUca+dbpQnB9UgVk0p5++StAkatYf1SH3kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6FE606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nclw2119844
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:20:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=; b=KzBTRvHdAPLbIual
	mINHZ2yXGAd3W+kegGD+M2V+1QrLH3nVFs8Lv81pVtQeUZvHnJKuO/pVRxM3Ar8A
	0l7XNxbgUCigpts+oOWIk/a1UjHfq/5dffUILjSasmsrSMvCmM2JQY6TQ6HarR7E
	CkekTYCvzp6GcjoUTnLWP8ul6kPhiFn+K+dRu9VCoTuzwI3h2VOr6yvLARNNVSIi
	wUcWdn5OxnciOYu0JxSlauoIcI8aSnL/fAVcSFlHVtCpruoeKz+PrormtOiHDjOC
	34gznD2cvYfcb0Az93VNHUR2HvKaBpUC2vcGTk6U5o0KmAn9wn8Myv99AOOVLPHd
	VhoJ7Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8s2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:20:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9537116a6dfso39438485a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848410; x=1798453210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=TD7aFqxQvCtvX2cvNdwBOjqmmmQxsmGY0MBvtcukS7CQ+PN37ffSzJaRFvvpvsSVjo
         iOxTTmIIGLMzjI/qQl2s/QApjSJJOmgFZMmaXI4zT720tYTPG0smr2PU3NbnJbbOt86K
         oZVHjzLK3HdSnZx/omEoRFx6OjTUkSH8kqoFj/8MU2loJ2ZWhGC7LsN0mhpj3jT0YXtU
         NCRXHID0EmPnGCZ9uNCG3egL1S0nSPvNHLQvuAvJ8PJYMtpB97owIz8LQVunUh41Lyit
         Vc7DBQeu2/ubXiK043LtNMXKQKMUUi3VKTgyt4UMfsRjrLIRLwsbAmOZQzVFXHhLKyd/
         0DcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848410; x=1798453210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=tUMumitH7CE53MXCb5jS4L5It6uLaksv0BkoJ7IVkhmxJdig5oiytwI4gaH8CCE9AW
         RBEDYaQfrBFPujxpbNrrTWdoyLiFvXQnMc/DTdmjFFVX8xGiN3CSQPNKYcdFDvRxO8AS
         QhAr1myUzbuiOUvrGJeBQJHqyhDmqn44OtnQPkmc+g8auX3N3JkdxvkUMyvQWpFO3Qjs
         C7907R2t2FvrAIjpw9/mWYpwLQeEerZorjUDdffgJeEAGUrx5R/CR/LuvFRsJ4PcPKgP
         t2B+P0uanvXWH1UYlgkbLaiED592bgAM9NYetob0I0euLTu4rFbwlSrknjwWdYRvq4rH
         VczQ==
X-Gm-Message-State: AB4q+uHP5ZEdWD9iFX2wDJCfWK/VTfb8x8Kxpf402Xt20YpA3rhkC23y
	59BqPbsCnedRpmuTxZJdQRVmT9KWt+sgLH1IRnGE/A7so1NqFUu38+LOLFT+NK/9E4tbpk7D9EX
	y2V/Xki8cSDidqsgkVchy3mW2uiuMp6rlbXGDteTXLcycY/USICZeCgyLIV88UjXDPNYg
X-Gm-Gg: AZFdTZcb5zcTco4qWBMquFyNzITjEYYpNFD2I8ETysFJtylHWzjEVsDweEnM6Esnlx4
	O6HqjUTonGcz5WrJ5y0AfLbsTHbWOudvozhc072BrXNNvfWM4JFIeo7ZVcaN1Nv4sQYrVi6kTSy
	Xi3uzKSnGmKjoQ9VjdTB2ye+YyBkizjAjKx+GiK6K2UQeax08yjkQtQd5poQ3Oj+xemescXOSH1
	a/it6AIO7fr8dYlVfj+MXOFcqM/vohgCBCFawOl4L5gZ08UH3KriyBowoOOOADmwBdZc2KRlDR1
	o88z4wwHxwpnFMPZ7WZe9Sm1YeIcLHmZ4DuIC6sfD6gtkKQq4MOpwaaBSBPNehE0TbZvMqAp+5C
	NAg79GbhrkVZdIo0hnn+neX0TCM+D7o0XFjElqwuZ44uIvlzKYdbz93oOM3LNUZbsnJhSRpUqg+
	8aS1bzMA==
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160476186d6.4.1797848409766;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160475376d6.4.1797848409206;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm161280966b.22.2026.12.21.02.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:20:08 -0800 (PST)
Message-ID: <34f33e82-4700-43b7-98d6-a4b99bfeb9e2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:04 +0100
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
Subject: Re: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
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
 <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzf3gpdouxQs4
 yPP2Bp7h1EKbOxaYjjGiqfOn7pnfMBhDNjkF/HphPVST2p1fPusU/uPhCgt6Jgqq+2/ZOZTLEp6
 OByM2r+deOfrkUOnZ/+62QNNvkl1Cz4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8DNlHDigzTGh
 P+bbrq8/krauRZOfa/tD3rQE449V/B25jDZiozCQTFtKj0ec1VTDxeHMzHEQATANrbOg3Lljh21
 Q25iNXyWqZ9zlACJSXiSpcnhBuxIPFXG6EJ3ark0BjWHs22Wj6S04sSDvYm1p/QOTkXp+hPWBG7
 Ww2j4ZOOEqczccsoZuErtS+yoby9vujBDi1/EQvtW8MXJpGOcPTklM04d1UKTYpxrxgYKwY8EEn
 9YevHE5F9FP+vaOW2iBj3GsIJYrUyyFpvY9p8GPOmWvZJnwSYQ8uMxu0QHjigDyO6UarY21Kezj
 dhDIrEzhpdTmKd2CIsawbM7UAa16PVlNwQMvvMVngo1X+wcGdHibZgcJ7Q5JT2f4SI+CG1CVShR
 t5et0Jc3HNpnQv1267TyExUdRREt9ogS45ydzOvR6oYsbA4QljU6m17cLjzxPgo+WbB/WVZ15uF
 kyNJUgj7sLVRgkqEx1A==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28fd5a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-i4dUb4qX26E9a3rkJQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: kvmcXRnFLOHoBfafW_Qwm-x6OzxNINtw
X-Proofpoint-GUID: kvmcXRnFLOHoBfafW_Qwm-x6OzxNINtw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
> load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
> That floor is not merely low, it is a regression against the vote the
> driver has already made: venus_runtime_resume() requests
> kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
> called from vdec_start_capture() just before decoding starts - drops the
> "video-mem" path back to a twentieth of that, where it stays for the
> whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.
> 
> Add a decoder bandwidth table.  The values were computed by running the
> downstream msm-vidc-ddr dynamic bus governor
> (drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
> msm-3.18 vendor tree, which is the tree matching this SoC) over the
> operating points below.  Two adjustments were made for upstream: the
> model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
> VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
> and the DPB/OPB split was described as the driver actually configures it
> - a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
> below.  As a cross-check the same harness reproduces the 1920x1088 rows
> of the existing sdm845 table to within 2%.  Like downstream, which clamps
> every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
> above 3388000 are capped at that maximum.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
