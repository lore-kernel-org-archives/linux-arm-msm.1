Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329422;
	b=r+NaofPvEefbiy1Jew/u4KariPFxs/L36p5BPnuDArkB/FoRLuKupvAvSKf5WkLqgI7u
	 HkINmk2sAGJCQ1wWx/SyDpnNw8jRed+zfiW6GG8vpRycSkQDBd4W5tsduLrnh8qABQlHN
	 JvLR3tRZt6wiT9hFeumzkUr9hNysasc9cLtCxAcC/wj6DXmH9wyioeRfnzTjgccm4G0UP
	 78vXE4wF4N6MGPs3+Yv1OYyUJugC5Gp5Pks2Zz8Av79a1WHYvXs+AzGEMKdnNt/VnKXOg
	 zXgaPl5zoAPYpwLDKd8YqV1albkG8PbaBymM+uJAorpOlkDH/e+PNq60hCfzW5krSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
	b=OoVMTiBaJ3M+jSU2RqVAc9/GwvD46WFtb0APf5G8/trrpOCoVwXPN1AoZfCk+Lml/V64
	 lVqfa0MO/WVy9ajAbycXmWHyfmRXFIt7gTgxpKr/WxvYGqP5D3kSDuEiTP6eRCRcIx3Ev
	 izbPQVHtNF6igDANKjySA96j55XWHDy8d3FvWUg7q67m5YrUepIA3Rfe1N0SggnUP86mb
	 xK+zCGKNsrvgxXpH2d+RJu3lA5Prfg0uLvTgYQTPyC+NovKBLFhbRkkoleU9OmeLXwNhN
	 TtsTBYihDbX0bVbRoo+2H8ts6uD5h/NDm6CzBOsANMrhVHkWjtgtnugWA/2ebdigQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hpx2g3BL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgEDklq9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D95606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D95606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hpx2g3BL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgEDklq9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF99E9G4125741
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=; b=hpx2g3BLEC28N2eN
	XQLLHnIfLihYy7iLTxSaHzj0gZAeQ9RXxfZhboMq6rt7ul5Q+SdsAJF6m5Qsrr5Z
	gqxLDqbnZYWk8hB+SS3APN29GB+qOI3f9I8a7yf/7q2wNteRw1qVxtwhTF2j+t0z
	3h8u789I4eJRIAfPEcrLln0RKhrlXdNCE0TM4Jdy6oJuFvPF12FndTzShrhNQYry
	H0+ArqGJdOc1oCSSUBUZaNPEnD+h8L03ng82Svoe5Zn92KkH3eOGtXyDR00dO9Db
	4tWMcvudX4EudWd6M3X0qBMfDobdc7Zs72OyfHGO7VbmJZvx8TwxAqy0EfjcBr5Z
	wqKLYg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf250k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1122331cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329420; x=1797934220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=SgEDklq9vPt40jyATr+CaA4cRRdb8nXRmgun8mhMsRFySJ1/M12W0G9D9vmBt8KKKj
         3XaXsywnQrwx6Qk4dHiqTJsR7rmP7UvWBbUaCfJI9T31EEG22jPq+ZwD0cz2Nx0V+GeJ
         +pPTXTgAovb64FCmqrl5DRPwu5SVqWyMIYZMx2vr/cQNlciB9STqu2ZHFpgELCG4D775
         K4knsjDxfczIyChK3UQWyJzwMGTzF8iis/jecyoI0GZmiqNaWmtCGCdIlTlV1RaH1pVp
         2fnrlMEIpm98aAbiku/dxRKuqMisQsFiIHTlAzP2Nq0Uw/HWjkUG92u5HfsYLnnGJg5C
         DUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329420; x=1797934220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eqX7XHGFzgE1mqw5K6gF7UbGYF34rr2n94MoiYFWrnM=;
        b=lyPlViuij35U9lIHZymcOelegnKPN5CZSNP5YF/0AMmfMffb3jmbs9cIR39vyQ25xi
         xzUr+qgfEHwz9Xc/jFJ4ParJUjztQ4u/cTUUzaWF+/tgQOoYbNy5oahonTonrD7frZ/Y
         f0ZPNLL1lVEhOGXFgzd/S4zfZLBjRkCJNypeq+GeH1Vlg7jCvwE4hCd48YvjO9oSM7eE
         6LbHwh9ke2a+YELquyznYnEXSg9T7nTRT1BN4520dZi99lkWe7JoZT3UJiBfImMqc9D/
         jdS5tNRm+pz2BzgPn1QNvvU6NHJnfDr5Q0k9hRsF50duNHRY0im4owYYSLQx9VcxlP13
         uHbQ==
X-Gm-Message-State: APuU4Z8kwECs5/asmnYg/YL2WWPWw2TphhKgAfbXTo1n4KDjkEm8NDpH
	0ZuRFJnUD0m1ilmOIG6WYnWMA4q85Get1gzWc+94oOiqqUvhlgYq3sB/zzKQOQeBeVDGEmC9Bgk
	11c5N/QdH8Z2CVkblph4I5q5FAgGpZoPQwvHqxVHbk2OiuFgXwS6ODstIoNhw7sxb45V2
X-Gm-Gg: AZFdTZebFLjPJRoVPtNF8MjBeW6wPo5EFMkzoL6pvD6zF4HUoHKfXYX3jzAXXNRpVkN
	l58joRy2WhPr244VPNERN/WN241yrGNjT3dBDjFlnSS/HWW6i5Uop0cEfPhShTBwNWRICmjrwJl
	WlgkCIqTejIfya/etVFLfvJO+e7FonunD+CeWDGeIgyktFOPc9zZ+TKiKwuctHpsX39Mp+yhoAP
	ARc3tVSSSKZXPalXQyKxIiTuqhpISCT42OKECXeuZq4Jcqbk/BdF7tqOn0kyqbKD3sYgKbUr+aW
	Aw6N73Jw9qzq6nka1SOqu1RUAIdMVmuhJzg00sPKeb6z/QZb1vqldZCzX4wEXLgcsqu+s/2ApTj
	6nUCLiCEgXIZ7ShLiwtsmfbbRGm5aevvILizbMXodmN3Ies84xwzIq4Mt44LKq2Lu6b9gXPY=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40098161cf.3.1797329420014;
        Tue, 15 Dec 2026 02:10:20 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr40097561cf.3.1797329419314;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm40330866b.33.2026.12.15.02.10.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:10:18 -0800 (PST)
Message-ID: <0e63b370-6304-4230-8350-d03ef52ba092@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:10:15 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21120d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=7cvvzXCx3_DyWFRn0rYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: f5VblskDwk08Skfuk-Vm74S6MFtiEB_o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7a9nXLcOhmao
 FYtT1LB9Sjk2WfXTnNDUZEwIDjvvWFzOdd4JZj5QtcGaCo2DGrvlatxr6zPQ9cAivfyNdVUKqSj
 SU6rEXBHXPBaRJXXbYwdDuTdDMmyNcY6KLLyKTzrm7i10hSF6/eDfGxBzcmCXXi/HUOAYQacApo
 qwRghQrroRdBkzR+ZcGX+sNF3M0qHI9vyeB8yFk6kjGenxLgWqH5HcwTPeZz0TxU/lspPFNi6Cq
 Kne8rJynBR4ngg82l/zd2WuyzNAkqV9TWymZnnZ6kkvPrEZUJbVGdwhf8vn21VeGs8G44CHsVxj
 nUu9Nz9e2Nc/jyzrIvGyG+wmH+AMoXgW1essebyw7JAG3bJQJrM+tyS+7gQPsq911pn4BUP48UT
 t9X1zVraxAyFcrnHmNifBYR+Fe1vnsa3c9n1vofIWtZ6sIu0qfeHyKoYFm7+di75jU8tv74rXk3
 E9YOIKM5GpMpJhcN86A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX1R2dBkqmNmg5
 vA4xzfYd3BR+6Vp9oPANReuxnK+6NHXpjEGQKOHn2uO/veXtNNxHJgRUUP2BXFxpkFcxQ3CmSeL
 y0jkRzCyV6oGAkZGuFgXH652Vd79uuM=
X-Proofpoint-ORIG-GUID: f5VblskDwk08Skfuk-Vm74S6MFtiEB_o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
> and power domain. Connect its PIPE clock output to GCC and provide graph
> endpoints for the connector, USB and DisplayPort controllers.

[...]


> +			clocks = <&gcc GCC_USB3_PRIM_PHY_AUX_CLK>,
> +				 <&rpmhcc RPMH_CXO_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_COM_AUX_CLK>,
> +				 <&gcc GCC_USB3_PRIM_PHY_PIPE_CLK>;
> +			clock-names = "aux", "ref", "com_aux", "usb3_pipe";

Please keep all list entries one-a-line

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
