Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993991;
	b=0Hsgb67ZZ5UnlCDafBZK9MRJu0GFqrNAGsMo/xys2sEOVa/Y0TWZT6HIWg1yd0woqz08
	 ydpYgaficTEGv3N+Y9oSIMJAw3lSNKUScc4fQdamEFsgsZna1QCZYcs3cz49aaQKNB0Xk
	 7Y4iRiy80pVWqeHcCu23xTgMW4hUjx5OFFzV//hf6MPq7bVtWPSztMRFNTOFXj918WQRz
	 vQO2O7KosNFkfZqM3TppwE/kCExHed0c/7w0YBxIDSKosYkmH9Ybrueqqfpp2BsnMGV6g
	 vCTH2sQ+HgTsU5VF59UqqRYFW+vwLxA9jaKo90joeeB1Q1Wp0qo0uk8PguS9eKdLgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993991;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
	b=TdGXVyQ3sNIzBja+XqTb580s+7ctngLvN4GPb7wGuKuGZfzHd1kVDH2flhp/gxkemiwV
	 cm6wlqXRRVCyJmCTK+/02e1K6lB18UfL8INoYwk+L6PVXwJ6AE/BBSnUE2DtWIte2KhXZ
	 4Qloumu+mOiJ0iaeAq8lWVRFOoLyulhzZehRLGFi7KOBbDOf+gDkwaZtbKGEQ78qpNGAA
	 g3h8s8thVQzTYf1+Ax01z2+d3EAJ6pMc4s7Tnqtbx+vS8Xhf0GUB1wAX84snF47s9sttv
	 U8yxo+f7PN9FEoVaRtcjI2A9d0jIaP0C/UoiQ+aVNmr5zKUT56Ic+OZrQo0VDJmC0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BAD606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAVH074111
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=swxVH44UfYIr5I869WXU7zpN
	VdZ1GToKwBQazlq4Cts=; b=oXNyslaK7fhMxPnIlGF9Zm8cL37plxoF6kccEXcy
	x+rBXcPiuvCin6rQGH5Z5xFZOg5UI2QzhrKNgBChoXpch0qZd9ZqxjnXEel/yWiV
	7/PsS2uK/e8pR+QkPmO+S4KoEzGd4hWAkkxo3tpnl5m16UJEwZcgNuGeFNbP9yap
	uz83xkODkLsk7J4I1AxXcPKFAdePQV+NO8L4AAomBVWjoOhbjzGQiPWbbgfxXguX
	0jkvIdrYTS77C/sydd4zAMrISHCVfTnIY+bhfCsBgUfczCVL7hzYSSvqedVM3oMY
	pxJHtPYT3sf3thQ9WjFcJi2ar8o0RvF2W4qxslpASl0Pzw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91bwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e411381aeso12824731cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993989; x=1797598789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=AN2lhdiSpoWY4hoEwTvYqeqkkh7PsAMeY6XCIH7h6p5XKFdXFa7iN5WnEoJKDtBDnO
         Lk84YrTxUaFPZ/zWdSu8GUnB9TyQdYfomk0NRH/lINf7h1iuHQ0sKqvFmO8UR1+nyE+d
         WOXnLjJhwrSV1lYveYvRbhPUDHrpf9pF/o581ih0/PkpK0A67Rn+QeUQ+G60yCGe7zFB
         5cOKWFw5gg3ilcm7LLiS13NMmz8fDAbDnphqvVlse/hMwaXU7UgUdjnJh+CexwpFH7yh
         AkHbYSBW9WgvUtGc3m9gumMJ/OJ6bJ6QkjnPiVGedH63YIDLYOC8cNhCSKnlTlu674UF
         PDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993989; x=1797598789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=fQHynDCi4mAMhY5FAcFhiysETjvBfIWqVoTyxeQh7NRa3n7QdBCMnq0e/rfgsKQaHy
         GR5ck+Pjq7HXceZDJeuSDrTk4vZiqpsw0iU9d85cWT+gdWPmNfry1+SBF/9ASARrKfBj
         nqLoWMvM6cHRedJw0D3oewVPiN4c2OPJ9pkuC5XUlPo694dQemJj15sANs7vpENBMPmv
         H1xtW9eN0BaPh0smldvOIf3F/s2KDj1eyTvyutwFCPcDMbrx/OkDY4DJif2D0L1iK+Ui
         EDRzxuiea5o6T7xXSJbU0QQ4ArCfOewYPFKhVj+VCh0yo7UttQKh8RTajAFOrpVbARDW
         0gtw==
X-Forwarded-Encrypted: i=1; AL+hErFS/jGKXpejocAOsX9JeW1Y4PxV4Qe1ZQmdLVXGlTtbYT/7lGTsnOFtCw41nHe5hy5ndo1HJGqbwL/q1mV5@vger.kernel.org
X-Gm-Message-State: APuU4Z9rcYXrheVJwpBIX3VbGxO2Vv9Wnegv5wCNfjAv6Bk5QlWNBqC7
	fy2FCZjkGykvyzbmFodm4IIQ2kkL5d+V7hdpO6RwMdQESpiNGSGylCuDBgyJc0+Oz8HBwrBc4CI
	8miIhkEbqlySpxX8HZ/DunQ4g33NudD178/kb6wBiVBsEgHAwIJu7tKsxXy/voLdjr0xo
X-Gm-Gg: AZFdTZePnCUi02iWudIOGzbOaxjJ7WMvfSdolQiOeNWj5cfBeiCJseovNdpFejNKXGE
	KePAtiFbBt7ZJsMiB+NBDHY9FFJJj7HSWQzme5C/EbhEU9qKb2tqkIfdmdwQkzz2GmzXyFcYeOg
	ZzTh3F/aJpN/ta+46WuwEJo8kQbMSxkLPU+noXM+gzPX2Y7v8Q663/8/nklKfpYJchHPkZZ4cdx
	qxTW8bzDQq4yR5OFU7B76tk43tadS1ITvnTQch+BzVznKkbjL5rTwp93Qc59uyYAKuXp32Ncv+y
	w+xIJ9r9/8gs60R2+ptsXCSxUNH5M7Oj0bakkg/a8j8TSKrCz9/TrKQOdOi+ih7CEaTMaze0VKy
	31Ba5b6vdnlFstFei1kJhpWR9nbKOofpsLN3YoTP9Zvvz+NquKFr9ejLCOHKGt25Ig1QPQ/CoeQ
	==
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827931cf.22.1796993989124;
        Fri, 11 Dec 2026 04:59:49 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827511cf.22.1796993988483;
        Fri, 11 Dec 2026 04:59:48 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm44327525e9.9.2026.12.11.04.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:47 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Message-ID: <2cglcopo72dbih7dagkowkdzkoanwoqtt5xe3tsr5iqbaqdhbj@uvy7qtqxwgw5>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX0GFRJ9tDU1Rv
 bD3tW5OnH2qLbMb6OjwWPLA1VYHw8i7ZSotSfOy93AaKogt1Bv1Yn1t41WnyAEzHI4Ikh21BvEf
 E5ySmbmLhYMSLCTAp6ktL/3ttjkT42Q=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf3c5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: w56vN228vtbaPbBtU7UiMA2m8VCxXukI
X-Proofpoint-ORIG-GUID: w56vN228vtbaPbBtU7UiMA2m8VCxXukI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX1FteOBTBShLg
 mn1yyTlKJ5P5mX6VoEunPx202MesfrI3Hos6kd7ulFDHn0+k0dJnaUqmhQdT8PfQ3owEhbTK+Zt
 3gkyhsuEyLRSxJxZMile0TOlbMuhrcnxJRpnDjq74eAOJg+3macRnK2TMaWmoNR3F2YKV0FUo62
 WNLsYySamqtIVUWrpZ2U8pchzY7Yon37aRGEXaMwmyUdMLh0J7sPDK331qXtP+CmN/tDlhINaTC
 V2WsyvVf79tlsILzWmYvpW4Wss4wQxrYBlQXTpQimWqtspNbY8Swj4D596GhM+KWF/UlgWdKBNx
 dOpkKSTCdXBD8E1VRd0gFMlJb/u8T9IhnyL5/4Um7K1i9h8mkQqoZFtFM+CMRUfqRu9DhVSBasm
 xf+bPhFPKrjZ5jd6Xw6kCvLlZOvfW4KQIRd5IAfQ8RuD87Mvn4bDW0kUwWn2stISqk5N2Z7fATQ
 5eU1vAPV5WJyCNnmVyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:52, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
