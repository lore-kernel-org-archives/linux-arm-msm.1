Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994213;
	b=NrrCY37JMsG5/1yh7mbqpNcqFehs+QxIwAWvgKSFvFLAjzqflqqBPPhM97hrrL7pZMg5
	 /yC7VTeqT3Mod08aMK9WUl03kKJ1DIDebYRW6K+Fl5XJgeZ5TQsh4TLr8tVsMmDpPqgn9
	 V9pOtk76pbXHt7wPo1jq/KIswIm7BnO1A4ISIefZWIM9qBQiA1UJIYCsm5BzVla7POakD
	 Wlz9sCHRKf9qBiXhKNxEdzq3CJOb8054tN6HlHkLoN8tyi9mMgbI09Emh5asBCUihDUmK
	 5DvwNysEdytMdkrbgyK/MM7u9osBCX0zvPILMhKhl7t5KGhpPowBg6KY/E2BZCF/mmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
	b=zWeE8RzW0iKl3hZIcsIu8EscdNPaRvYim7o0mP8ISG1Sn0wzLz9cfS5KV6zz+kYPdUV9
	 H1N5U/4XnibGp76Vj6bs3wgl54/RE8QQ4SvNZ8kH9mHUOw5RKNuU1rCPTgt9QX3h30ci3
	 OxgrMXB0TBFdgzrcb2OnQFx8Tdx2pwFdntpIuPltcIrzgKmd4cpdhsGUQ7e8pWGeZpQWd
	 fzaNY+lHPtXPvKW8ihsmP/Ocej827d8no19S7wz8krYI9ztNVKybFD2TgrWEjpVclLwDA
	 hNAg8Zox/DRC0sfqqLOaZbX/v18ge/heHgbmNJxuieit/PdF9mEdrjOhSX03KU5SYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C869B606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C869B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVkT2019498
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=; b=AFaAo0oTFDaOgn1e
	dLe+tC1pGyMH1jAkLvHY9yrs0xfoMf1plfZKDpcfz7Ne8jnkarFx7t7q8yEd7be7
	IeTa86NtaIPNHEkujkQrNNQdRABOKN7/IroCezT9DHzxTEgHBv1DRJUSMy+0o9Tk
	KLPQqBTUS0xteCdycos9Yswq7GmubK30+bsVNUL0Dz+PxKBiSu7jimqlV8hMfZHY
	vdy2RYKlVwCh87oRr+Z3KG4+dMmEoUALZzyEqpGUhaUjRub5qEDCTy+JozGRollg
	T20kjODih7xiRqF9ERq7uBcVkcUbRuqCtxCvZm/WwQUedkUlCaudfK50gcsKeK5X
	xDq8QA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ucpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:03:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so19190137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994211; x=1797599011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=TwiHSZUa8wjJCQq1cVQtm3f01dUOn8EEg7g2i+8S/DA11EV1uPDiHHSIGu+yo0ofgo
         qAcT+hpbDcq9eB8TMXwsD6cms+QDpW538MfQ0opMzWfgBFmHZPBXqXAk+fHCQD3c/RCk
         yGCzuNLpjD6BveAk3p2nN/0ggsF8Z/HmiNd9mJ6jzp4kl56g2JmGH7d0bLvfuUJEG1YA
         b/e8fXs3JksX3tfL5Kli18Ko1Qj6pTgjewmQptvscSAE4g3Vz2WNPtZhS0KVaAPtAprw
         1TbtKyuGe1FnHFZtxxXRcHMG5cTlprdh3PxeF9enUO7ImsGWcWYu1ILbM5i25k21UG4t
         rZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994211; x=1797599011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=COnWZM1wC2B4L6qs5XuGTkTXMqq6PHQqDaYNixTp4rTLYvwBT7czNLYdPIgzJ9XA0+
         J8iiq+VKk8i4H01PASq6cgWwYkxzSM/oN/HaV9VQ+dulFtDJr2rIe0CJpbrXGbV4BBpI
         bkriZjaWUn6mFYbxWro1x/EDqXj+TFKM+GiyN0CfHOCw7IFiw67IHedt5JAWuaS6QjB+
         loV9xVvn+L9ofVd5zkabVo1oZ44SnCsQxMBERa7NWTlE+PaHIUp5hMuyQUrA7SixxnZE
         fm2Ed5S2+s9XQQMR9lfJhUzQuT5eLM/3LXfT2FtbhAWH7AB/ZTf7kBbRWVuMyA+Cm22S
         V8Ng==
X-Forwarded-Encrypted: i=1; AL+hErHwr5Sf/oVDcMOlRY1hiuXDoPyQBB+9s0SKRRmsNqweviijovqVREKtFtFT4PNUmN/rCN/MPsoWW+9Mb0sP@vger.kernel.org
X-Gm-Message-State: AB4q+uF+HYrZumvV3fR9HeEMqceLUScB/WTRur8ZnPfB/bORatKbyj1A
	b3v8EKep4uaw12xw9rju88WIGqbkziyNSQQDY48+vK5tEhDhklVsrXMENYAeuMTI8GD5yMnzVKm
	gaDMFtVdvvPJ8IySsHdvap44L6Kksm4ikfs7YObpfNTINuZJ0YahMIGksoyseK0pMm2jb
X-Gm-Gg: AZFdTZeOS94OmK5yAHC8PXvrwEGFCO7pqdVRtfdT+F3/2o01iXoroJJ151jupv7j8PK
	DEbohYfJA2Rpg2El7ueN5ggGpZypaeq/4ZM5ftbGFpM9PCK0nw2sKINhAsWUCW/o4hyDcr4d/i2
	r2hthNboLSoZkR50K1+xZNCS3XBGQ1/jVL4/fBx3GjTFnrZV/LxT7QQpIVq7Y+pJPPGhQNd1vNd
	umw7GJ8y+zuKF7ATdRwqQFPY6fl5RAHr6yM7isvQySSSfkVFGSPjlYRMgXzw3EBb0HyURnF58tJ
	zkfuaQ3PpISl/hMNqhKCIYxDoXpajckDJeB2aPx3HVrNHphz53JX7d1Mk9ehtrh6xQnwLdjYm5t
	zQwtHPdZU+6HkyubggSKcPE3FFCB3LneaBSgJ3NSc6TznD80m6qkEHg8P4fvIncxSB25YSZ0=
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229704137.3.1796994210702;
        Fri, 11 Dec 2026 05:03:30 -0800 (PST)
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229600137.3.1796994209890;
        Fri, 11 Dec 2026 05:03:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm677849a12.24.2026.12.11.05.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:03:28 -0800 (PST)
Message-ID: <30ade22d-d642-4235-921e-5a83c221f765@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:03:24 +0100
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
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9aFMQQ18iO9K
 KxiB7vSEELVZcQ15tzCYnW5SCqY0bquzrs77xhZY3b0t2Om8nE6a1/FGU/lkkf0qBXu89asIGkg
 2sQtyceGqlh/waGY3sIlgYXWXZafceO6LalI2hrZvhrOFaMRrsGUVidM/mE1rmJaIDZ4bPC32eH
 ADepwC77IhyjQJiAptXrhgoTAbIm2VI9jICqwn8XS5/0+z/oz4wf9t/4ktYm5Ysbu6LfSg7NrBk
 j524aato4IDj2P3Hp9ClBW18p/Sca634fE6iyB3C9P75LSnV5hvcLI7UEO35vo9UzyRmPc2D34H
 kclNdm7Vqq9IvG6sazImFohVfF3djXT+QdT+/fODAk7TaaW/2YlvAHW7UgLRgTohMD3+r69ji1m
 A3I+ESFaPhikCuczT89S6zaNXIiahwx6cy5fguvvLywpNBf1q+t0vQOFVt8hMaR3fQ7DxHdNZSM
 rRI189kmKM+7uiHXDCw==
X-Proofpoint-GUID: mMQJ3p4EqjyoPtjnxtlBQM_CV8OpObPG
X-Proofpoint-ORIG-GUID: mMQJ3p4EqjyoPtjnxtlBQM_CV8OpObPG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9Tl9/k8YWpI0
 WAwwSwlOWfhmnzjE8EepjoaJ/bZeEVyz7m/C2HBt6zzdYbEgQmCrm7S4tgnNmXDkOc+28KoAdvq
 ISKVTTAvO3b3YiFGEo+yQk1x0x/4YEY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bf4a3 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9W9U_xOxHLDOchfZAFIA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Prashanth K <prashanth.k@oss.qualcomm.com>
> 
> Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
> so that PHY can resume without losing PHY state.  Allow it to turn off
> when init_count is zero, or when set_hwmode_dev() isn't supported.
> This allows PHY to consume lesser power when nothing is connected.
> 
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -16,6 +16,7 @@
>  #include <linux/of_graph.h>
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
> @@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
>  	unsigned int pcs_usb_offset;
>  
>  	bool invert_cc_polarity;
> +
> +	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
> +	bool toggle_gdsc;
>  };
>  
>  struct qmp_combo {
> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>  	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		= qmp_phy_vreg_refgen,
>  	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		= true,
>  };

I believe this probably covers all PHYs supported by this driver?

Konrad
