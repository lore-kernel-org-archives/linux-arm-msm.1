Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590214;
	b=cAseh2Y2HtvlCiOpudqAxrNRUAUGGyBPkoHddhMsFZnZhAbMS9JrGfk6KYeDKwXTRIWi
	 fxuovZbxnaxZo0SlIZ3845iRseh+WyoRHvbvI357z7dbiRKLQSXfReUOxjsjietfRDXaf
	 VnFeW4X8vljWizIYKCtXyrgRcXomjkEAVtyv3FsOiAi3rjuys14PiBwA/NUrVexIUE/dG
	 HN0uo4ElBpU0u/arC65tEniBpZPosCgtqloprliwbL/Igs5uZ/TIXAegqvTP05nrmmeMn
	 28fb95AhCiNgUgqgk0i3pbhdBF7S8ncNAG8bWSVDvoZYKfna6iBBSn2u2TGARQVs4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
	b=IhydP1vlqZqzGYOap9Zftwl8vb1nQd0qJu+uCscbZZECUJdBH6Lb+GJuMg4ZEPVPW0La
	 wIzbO1LMqE/SjcnSBGjIAhDJCKcNegWbtl8MuZaGJyYVBhDSiMjnGHgdJipX0tlbHkcGn
	 C6pQpuz7EPbHBw4Y+Xpi02xvLLyVR1UjDjpjXOhcfZ4KxAcgNAurVfhANHok5feVjDH1Z
	 kS6Tnc/YaY2By/7ej5H2t2/L3JXUtKOadKMfj5F+ySIFK+Cmt/zwYsHeqq5v3t2kf0OFq
	 4PfChQqppR4eWb6DWpeBOdKgpHmJsseCaseFDOfCZ44Uiy0LxBRtHCU6IZCHutnee6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E5E606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gL6ii1Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxBPNeGf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwp12852107
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=; b=gL6ii1Wrjvpa1uJ1
	42ZufLphdJ6YUoik71NUMHTOcCyNaAYdbNFhhktL/uaougB5I+IyiQnaAAOlHEGd
	J83fzLGNutPwoz4F+K2DKAGkfZdl/aQZgIkXZOffnJ9vts6JdOmtJyxEW5zby4wE
	KZFTq+EXqygg7zXjiZq07DB8hEyytEFtg480Aon3ZfyM/vr758tsY4VuUmbaiGat
	pFUNVn0Go9SsmjIqwabiWQc7zieN6MfWYNnWsG2eqhYW+4aL2zSXQkVt9G8+60+q
	Y3xgrEN2dPqLIIXInPw+PUAJrdyskfnpd7kZBImzs5lK3Bf6rLr4Qh9JJMnvIVOP
	AP1sGA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb90n0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4186851cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590211; x=1798195011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=SxBPNeGfy866pM3DQGv0RXquNieO4cGHTvQFcTlaakvA4ETglfxj/9rxkbqPHme6yd
         p1omY0GhzDpq7FfJw3UMQNAvMAnfZE+yb0vGAt4ZBsPWEs4TfWgnfCDxV1geCZFWuJaU
         kDlKC6blTp7zIFo+jMVsji5naWrfL82kHYERQOyDnT8wVVqjoohPY5VDxjFfSleYxokX
         aCdHkOazG+4UkfIo8mivFJEaeXq0ZGyYx8+ykkio9XIuPDe+UaEt98cRtRtw7zs9Zq2B
         NTV8hs9DNyGlRbo2VPnmZHeNjWS3BkwWB73sPObY1eR6Gvp4nPKwfYmgQlFOxpy1FgxS
         9MYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590211; x=1798195011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLC30OcE8VVkpKmTkXdhixRS3M/KM132+iP1nsGK4Vw=;
        b=cnNKpmGJpZt8GoN4FYbVnqAUZfemOAQQFD3DMA+I8EFhKgOoFu646jlEK7AeLoGfIq
         FXoKnTpu1Sjq0DaFukyQWDIP1FGsNJeO8+JZ7ouO1ofW+Hb9SyZACVx7wEmbGqqENCpN
         OdEgor6EAAtBzMu+a9FO/LnYx0hmC6kPBFk6fzQwPNaV/4MEIE2EoXmbaMkwzbkeHB7u
         v7lNYb/SNogc1D1HZumZiWHwpAkO7I56EXDb+BFTGm60ZIjdxOeriaTUnSmPjhyGoymR
         71AyHhu2d6+8kJrbnlelJgeuCrh/208DpcI1HjhEl2etaBTg4DDFRHtbZKCVvXIeMDrk
         NyVQ==
X-Gm-Message-State: AB4q+uHopN4odBiMhyvWzCsmXKqvgP0HlT7ekBmU9gAF6qyBzFn8HWyZ
	frc2mOBjggTByd/M7jGf7DKjZXaXiL6sDO2sTNO+1kSRgXchrpwCdvCthh5m+wFbA8ghbEDbDVj
	yLxM/GxOLai24ybhB0SyKddMIqUXZ6NwVy142UI+daXEkDpsNyapwKDFlQFVA8/IggSpS
X-Gm-Gg: AZFdTZeH8WUTN+Pq80MoILNN6PR+HFySvwY0wiWKQdOtVuqJFpL3ZZ8FjPD1UwLbOR3
	9r7QZDK6gWS1iRT2R589q9cH0HtYWpFPJILWeghM8vqfzL+HBJfxjo4Svy5QNqULhTIDKM43HoX
	+Tluyp8+L+MJaDpuV3T7WQVFih8NvNTnOxSN7S6p/Luzclb/do9+c7NJPRQuek4Ep+qQmLqh/97
	JPhUnSNaqgJTfa6oE13knNnjj4OS5wraUA/NPw64jz+4280ZSYUfv6+ZkS8XhGfcTpilUi5nqJN
	F8f1DCqW/pvODQmwBGw5Fl4hJyX1z1TKyMfa4VDrKUHn/qnPeQ5zT4R3bwzCiiP2qc7Xl81Mxf7
	pdMr8QDWEDr2XIFB0rcq2Zi+/bMXwAbdS4SalZzwx+INf/jCopRceczWO9UB6ShF1o3fLzJ6NYg
	jYjdVQPtfJR0K8RUX+Dg==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76403011cf.2.1797590210596;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr76402741cf.2.1797590210163;
        Fri, 18 Dec 2026 02:36:50 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm259616766b.18.2026.12.18.02.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:36:49 -0800 (PST)
Message-ID: <2d891a52-5092-464f-8edc-d32e3ccd2228@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:36:47 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-netrani-tlmm-v1-0-17d3fa056367@krgm.moe>
 <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-netrani-tlmm-v1-2-17d3fa056367@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: x5Nd_b-L7P4HDeuDPwu8rDjooCIfyYtv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX9x+OfyPp1Rqq
 ZGnkEiDraVF4jdvoRE0mU3aPxVuSfYFAiSCAF88fALwct3Ayl77BSJOOwyu8Y4ECzY1qWGT1fVp
 zQu8jDOO39t9fhRGRKt4qpjwmdSwADY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX+jtKK5De2F6j
 jF5jhWqAVnW/WTQkbTZQDwg/k/HuxJ9f+Sz2D7Ey4cTXssLjFfSZV8FubU4DsEDot6Ggh54dwyd
 UpudlbnJfE8cJiNkzk0uK8aW8BleyZV08DC75SY+ykf5wuHFur+X2fq3di56vwhtK1eyhtmnm8F
 rL6IBViXSxNlXz7JNIWPEEZrT5l/0PTyNlFStzExdeAz7x+C/AoCcOfEOMbJVkqTme+tLr+v5KO
 DPjq9jaANYyxe7XckiB/+SmaI/BCqAZnTPurIVnPekEEEFBeu+71mkr54JY6S1reGqrkpfXGbp6
 Joqk+NfZuT2cNR9ZLR/q3aDrkzjvLnYwPuAXsrotPlZPtqRNC078nTPbuTf3uqL4uE8Ooxerxp5
 hZHUH2MJeoI8qJ5DtIjIYV+nlsgs6S3KH88qjDut4kxwOuV8cULyMuuTxar34xGP5MsS36od2C2
 fXz894qA6TFMn5n19Ug==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250cc4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=1w543XZNT9zSpPk5rH8A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: x5Nd_b-L7P4HDeuDPwu8rDjooCIfyYtv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042



On 18-Dec-26 10:23, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

[...]


> +	[44] = PINGROUP(44, cci, cci_async_in0, _, phase_flag, cri_trng,
> +			qdss_gpio, _, _, _, _, _),
> +	[45] = PINGROUP(45, cci, _, gcc_gp1_clk, cri_trng, qdss_gpio, _,
> +			_, _, _, _, _),
> +	[46] = PINGROUP(46, cci, dbg_out_clk, cri_trng, qdss_gpio, _, _, _,
> +			_, _, _, _),
> +	[47] = PINGROUP(47, cci, _, phase_flag, atest_char, _, _, _, _, _,
> +			_, _),

These should be "cci_timer"

Konrad
