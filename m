Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679393;
	b=AKa+fG6/o+EjXywC+Nj9OU+3HtVp0GaWw55zxRoOgkuG5Qrdx1tUwn059umCDli1AuEe
	 8gfzlluZQrrTB6A4ZPjRrZXmI6HIKxz1obIEYrKL/QJ92nln4S4haxoA+9HzjFpCXVkpS
	 bcakBtcAUSFAa0hrrBBJ3ZxWJvKx4aVnrfgjxSjOH0n6x2aT6WxMmpFX2H6lpvfATvt4B
	 iAPp5AduuULO4EtL1Vij+cKO55M0vWxtsxRHXokQC8/CLWL5isdgNB6FcPmOXTKbinlA+
	 QHfuGTB2PfljlGFS0KyTk945M+Y4kMdz4q9ds12blhZJHruHhQ7VgENVSnYq5L8Fx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
	b=rEoL/wfOtGYaD3dUAAv8huhLByn8XXUBhAqW+upUYUzL0twh4M273Ev2R62w7g5E4aRb
	 vmeXbpGj9Pzs9ouoD2I3DuJx9L+6OkjWa1uZK+dXey/WFV+oTbMRDQPYZM7YVl9zniNpn
	 bNbxwyb3CAIXViW2KlTXXDNxrh1laJjNAMFYju8z7k7eUW4O6hPhuaaHxhH+sXuD8v8YQ
	 aoeIhDgRgv3g4+72PPgz+JjVwEBfExlRPS5KS/AmM3+KpsVRr2wI+rLuCbrpd0OKd2s8L
	 mdTDDDmc/pPXgqgJRihxyug2SFLFUlMiW76RRHf6LMZFA2V5moC+tj4tl5QKbgW8kww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gon4j7p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC81606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC81606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gon4j7p/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uLmK2074229
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=; b=mG3AbWlnATLQ/UPR
	XilXaEg8S8n74HCrlUH4sEjchR821wvzAz5p9CuISc0UEJSdPC+hDSM9TLPRW4o6
	C/HODKf+MGys3lpT8mChHm6ARSN5VwvQ2iadbsT4PtsIk9mazI/u4+6IVQKEt127
	AusFKRSXHPZOYYiKMKwhxz6mv1m6YY5Cn/r5bTfuEvTolGgKL1FnzwoCIg0MevkJ
	1OwbcCzYLVtH6X6arnb80ai0bZ5dENNnj3MR055RdzVZx6ucHjpOIrMRg8PB2aPl
	wlj0n+4dSgNLlgpu9gAzVg0FPIJatsvntSSXYUO/uceep7aybBEz4coNJbtLT3de
	4FfOOg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0n0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:23:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so5729501cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679391; x=1798284191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=Gon4j7p/pyG4GUGfgIksM5+eIpNfYguzOxXeaBEyJBs0GHSd7zwah2Ve8iCBgDr3t0
         N0DywiPMJWsoGxgx086RWcTzYtpGvZsNh3wHxkwpoF3VCUwXFBi3k5HVebwD/fWA51fo
         VQq33P4IhsKZc1WmG1pz01aOid1JahCM1lnNXPGFMbrv4H2JstYnMP2xz8UqsFUtd3lt
         IW3YkQrsud2lUnqGP25C+ro/+7bTcJ3YltRULKqmn9sDh64EXnR1MY4cWby9sIKn+Hef
         /ZmXRxDYz1rZ2my5xX4+DJLUQ6MKv+XiTc0ye3Vp3fWTuSK1fqf5/O/dR1mfTjG/LB/3
         2Bvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679391; x=1798284191;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=NfvE3fgrGRaXmyhxreKH2o8JaD4Cu46EolUA4qqdB6Di/7n8QVGKr3CIKifRzfZKuW
         48rpVX6GQcgREwSAoMHSsZm/LIieWTmREwOVPO4Xc216BuVwLW5Zoa7U6T/fL2pF+YmF
         hBRkId8cfFwlxGSW6Kq4GqGHZP4g9P1M5sxbDnArMMJrvGBChiUYJH84VNwKYLHXGWpM
         khM1j7bLZWnB+g/R0M7BJCpazkp0MGhjhRUey6g9dEwRs/ZbsBSbObXBlVk1jfKoQjxy
         sasDjkAz//KL3APDaVNuAVeolECvvOdFBDqBW/dSkIct1nNrcPPRhELTpS+RRgozs6uL
         hiCA==
X-Gm-Message-State: AB4q+uGoYxnqMjtWcLkvq9wndsExhxYgc0D5p7gN0fmeQVQ+3upKh4he
	loydoDwExFc7t0zV/LLtQAzy3lnDomMvD31Q6r8N+FiUbjsfF34I3PKJLXIU2INmCRCXtRlcQQa
	VrOU97mYlEKZ1bFEppBnCnXDUgxOSGp91/tln/pdr2ESqiDvblGgXgCrIfG62PJ+Quqjm
X-Gm-Gg: AZFdTZeVQqj2g8cuLVOd9fgoFBmoVkgGiFswnYgs5wG1pUBK6UtmI9g65U7xLfglTiE
	+lWDj3j/KRSoRysCZ4GLBA4i20BZGaBXLEu8GnnU1hQEXZJDiV00VVltYBMUmxXE4l2RUNH2tqt
	hpyz96K5irFhVSxM5v1UhKaavom1RH73gXhhinTZwQMX/7awTACjpP5iJ580uXmE1S7hXJae9jT
	JAwF7VJDM4l/6Oau1xhS3upIyw73aJ8FxTE/wVJ3drJZ4M25hRYlQ84QthwWgr3zJcJxhLE3HQP
	eeTcdSVjciaZk4EMQBcWCQMpolU/NVzLKyT7g/KcjawUc9T0xRKW2UzO2AqcCdF+g8DiAG8HBrW
	nZ0sDDFZb/SKfkqyIC7l6fHMCK9SD5BahvyAHtryWZ6befvbZ3PlvNMF6k/HklHntKg3gaBeZrO
	eFZ3E9IA==
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305671cf.1.1797679390793;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305381cf.1.1797679390413;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34316866b.5.2026.12.19.03.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:23:09 -0800 (PST)
Message-ID: <339a6270-40da-42da-ad65-3b93598e28f1@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:23:04 +0100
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
Subject: Re: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
 <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/VryVZ/i0ddg
 HzsHTpdDZhEohayfznCEMh4rYkbqF/ykvRMPPTvHQFcTYZNxyrKo/rMDqQvfUjmC2O7TcTlDaFp
 kMhGaJ10hBm0eSZx6HyNMWyE9Kg8kLw=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b26691f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=kdJQrhbK8EyJ1XKeX2MA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: ldzExXUDUdJqQwVr3Y_GQw3SE0zdLz5u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX94rGG8SMXYox
 ph3g/dgz3GipjL7lPGAZdRAdWolBnNuRvSlG2og0qGhETHXH6afBCUeTlDzjTn48W+HI4MZf/F+
 kKTPyxM+CStOO5deSvDigDuwps7ez3pWe+ljxejepKYzE+1In4YVTVFUFZ/1HQxiCBXUm9me6uN
 HeLYKfKsunW5r/e2zBfgnX7Ja4+oYl5h3ES6fk+tY9+H1VxUW2cYvYM8SzBgc4S6kms0pvj+SUE
 CuLnub3OOjyaPsCGU1Pe8kYVucjzyc/HRaxEne7hDXPTJfFpA7ShyN6ujZ6L9DpVMTNO0eLO1Ca
 Zmuki/hT6h6SsgXGR1VthpD2mUcoaJOedyXM4EeCM8I1frB2ukeG0kpCuWH+vnUtKbndFNJtvtm
 z/6BmDIi0lUiVrbimZ6NtlfAJ1Zfaf/35UBCdRxDgNCr5nKNwlTmgxl/DEEcoRa8vYdlbfFfdXT
 H4IQ0rd8RcHRFtPUuyQ==
X-Proofpoint-GUID: ldzExXUDUdJqQwVr3Y_GQw3SE0zdLz5u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> The venus core clock rate on MSM8996 needs a matching voltage corner on
> the CX rail. Allow an operating-points-v2 table, as the bindings of the
> later venus generations already do, so that the core clock rates can be
> mapped to CX corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
