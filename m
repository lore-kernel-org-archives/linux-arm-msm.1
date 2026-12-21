Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843549;
	b=2Fxiu/nILihtHwohdmvvuu7cnJoAfZfCS1CcLgb9iqHFKIxMEbDPvvp7IYjBMF7lDciV
	 VsFKIuhe29SXmM/K4myOsLk3W04+rKPMUDY49zWTTeZYOBYSn4mWXbcnPhwQc/n/EB2mE
	 DeoZBMhrwg4NE579OM8u8O/aJkBlk0EudZj21S5F4M1qyTAYwUZ/f3fviz/nSgVXpmtuC
	 zLKAx51tDQNJrzc8lpi0ykFS0k2auGN6r//A9oJsn0WbzsbKWBYAwPzcF0Z6k+dUxkrYa
	 fSf0ucpPn3X4G9s/GlSN6l4jzbRFSzXT8EClTeVEy8TJyoXuKCsPrmsE3h+8nPTUPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
	b=V9BQAx3XtkSBUsS7wy2xAndKoXlZchzv/ahPMjMNulODXl1l0JbFYqT2u7g14Vz8Sf70
	 wvlrZ90D7cF3SVAA4ZXASvjH0x5p8MX0/q8Jj5qEdV2wkoTD6FgHzZGEslviALzYx0U5J
	 3VeoW443m1lNueDFkdbHZ8UZ9VCSzP0GJbRXvPwpCv8Q5eXDR/nn5TqXOCz0aPB/d8ebC
	 BRZtG28CZjYciRyFrsAQ67mib70uhqpwdJls+n1jr+h8T8PTVGN6aI1z8zfeJhBHSSQ3D
	 USD2CI9cO6hChsVpToDgNSG37OV8tNC1PqCVJzeoqM65IrTmj1vEzQgLVIFbNeioIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EFD606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EFD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDhJ1846847
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
	B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
	/RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
	Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
	hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
	85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
	9mxFnQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8fp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9248fd176c4so2345266d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=GTdxPWOZwMQ7d68eSZnKteShmEIQp/ljtQYCGejkC8D1NOhC9fwKNkMUQ2taLhYLFH
         x02PN5ntgq4XIRuL1YUMYsRrtUyz0aKAV9BMhxyV/z/IRRqLfhqQGFjrNxihfsk4hL0/
         l5V4kzQvzfKJOqysCQRMtWFkj209Q30WuD6C+nGmkQYfy4sjEFubeh1VRZf7jM8P4g7m
         C7mNJDLlQD9k0DdsSexAkuFMmoWmlvsW5mPJkADiHWot/flNHB2oMUOFYQQ71QcqfPZs
         qIwOc0o3+Vq0z14jsLU3VwXFzsePKkGPSc8bATp5epZ5ONkbrWXkOvAol7RbFALggShI
         751Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843547; x=1798448347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=x/Au9p0KPG3BlywEwjsayq0vCd/Grs3JXEAFH6NuqaQShZtsuh+KkAtOFUPiaRJTUz
         7iIPhpajHxxRBybAI4eQsFmQo4rnpDQDz6L+KBOqyjd9LElVsw+RZYWanVDAUGbOfohJ
         JDwSu7MUe3LbPdO5i/X7oATHP1OIzlybuni2PdeYFj6NDhv09PNRMqE4Nl0sxyi1tbUV
         wIfFLRUUs8agqUZEb13FeMorfRnFzeiCvtRgOxod+sOQ2P7cXLhzCkbKFn8gV/hLLH0c
         IiQRliEcULoCvQn4di/OnahelM74EAGQ5TkedH0nrlnsmeJ/40c9DlJkgZovKGC0f46z
         ovrw==
X-Gm-Message-State: AB4q+uEHEs6KhkwpnaP7IiL5gJ7mF9rxtLVkt4QAG8uvBQo4TSY9Zuqv
	c5PFrbsGABXWHhW6MMflOYwEm139G4BteniYWyArQxjp6Wd45jayVfQRupkd9LH+TtVq/hL9wJ4
	fhsaKKQA4DxEEu5L0XzhcN9tTlU6jk7vxooIHIZZeoHkoM+o5Kqk2NioDLmkyfholv+BW
X-Gm-Gg: AZFdTZeIvUQoFXGgvu5pXmc9rD1kBnvC8JjxIllM1DSsyVH9EiWoiREz+OudGsfceUF
	X5syPvqR1G75sIiAYqBdPXESyzVaAqd9op9VnxnGtANKzv+gAssC5t9tVcLQe7bJ0vqiPRtkYCs
	GfQUjX6IJ4aLUprqxs7tJHvOjazIFQRvo0SwSv7OJNwqBJhrec5pcOgD8o1vwhn5+rhYJvnyrF1
	Y1kTdND2mXXepXaofj0q5qfGS2/dGJfRZRhOLildc1JjtOw8GQVubXkmIgmrEVsMVcmqEpPEIHY
	b/qaUuOGFPEhY6pnYLMm9tA4h0tDy2XfCoORiPbr/qWs9R22JpCgDckfjEYTSbzbEfxTCDC6bWm
	rCSkOkW8e3JucNhbW0Kj+G6CA1EWyUtVt+PtsX6e/OJNSiWvAmQTxRtE53l/ZARdcFlT5jDy1/l
	HcFiLj/w==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171981cf.3.1797843547486;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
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
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX1FCzlNjh1iP1
 MJcjJ/j9KvMsH42Wo4xLZfU5rmGzLw9egmGOMDPYzaBOq1XzAeVym0FgjsMFtA2+DraAsnL7Bcy
 ddB7Jtcw2Stj3Ea+YJPghirmWT1htTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXytpGams2+/jD
 qmD7v1CSJUY9LL909La+agZ9qHQkYwbC7ZS3l9eZFypc1zhafehK3yovEZZi6i2nFQXkLKg5Ryb
 WB9oULudiIuzNer10KZ9z5Cvznp59iRZnDatYHjw9OVQcUqx3B+VZSCxC8WYCXNkp4nbf1NfNON
 U02z2qWWR35IY1PLlfLU/gQgzJV4EqwRUR0ffn/Wuxrvnw0MaIkvYywav/xf93zn3jAQM++NziL
 ElIwfG5uXSXvtsSlFoZ3d3vMDPr4YymJkwAG8KUFkQz4OP+gk0Zs2icZDhpM7V5OeLbF20ScS9F
 Ae8hsayVTu5nAnxGCTd9/o07nwHOIkbtBirTVggJAUdyY2UAtX5JS/BEp6dEawhPHbm30QFV9c8
 owi5h1izLsg4Z+0yELJtGDodQ46csX9lJ+5mQJDezTHIQtM2fv0coiVVFyHFsxcRThy5YLKrWMj
 /qCmZXOQqttxEpRR1og==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 6Vzb92h3nVJTSxBCvp8jwEWMCXL2v1MM
X-Proofpoint-GUID: 6Vzb92h3nVJTSxBCvp8jwEWMCXL2v1MM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
