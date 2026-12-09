Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=FS8afMh4EuW85UVvN6Q2MDAQ4DM6bMi9JRrGswFhuvhNM85T7XxFNQQ6L1HjRxJqrbHw
	 sOmjXGlS8/gmjZHiY1iSY4HNbLzVcaM8L8tVjBRs1HRHE8RKaVqBkVm6S7/xukJ0fLb+t
	 Sd8rW/VsDVyU1yJ+9KIvQ8ILI3sOUiuf5TaL4xzviWpksNFaEX4pvvIjMFV4HlPLaKVX0
	 kiEqHRiU0jXziblmFEDlP6pIRdUtT5ZJe9Yek1NBYBWo3GUB7I+w3kTst2XwPk2OSKutg
	 Wan5RdeBuQZqbV2Q+QDIjIN9uTzYSYKv8e0VtLhZOpBwqC/924yR/qF3tRJNpto7xJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=RnDoe8rjfdu6bFDOF3U2KHfefl47j0mB3vBsh6kpBalgiqRZpxQ7APz7wK3lJUWw2iuM
	 S+PE5Wf69xW3gGnMfFzAI7yzbFq2BK4MITBZBzrOaCsgpDD9gUC7zI+rxwxAe2vjfxLsc
	 NZSlkpOLS3TwAI4Mc3fWHZ+FJ1IvuXFtLIyw7fvaR7umHHDYVFwyX70RoeMSPBoiMCJbe
	 vr2jSuvJhwkp95zIgHWGHJbhLubh0SLXnssO2UJ6B6uTpRXa0pmfl3671mUPXVbiBW6nw
	 NBgIf8sd0RoyA8KndAKIO0hzZ37d5WPAJZ69r7S66rAcWHO/haItT3J4feyF2hs6LmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zmo76Q13;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757AF606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757AF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zmo76Q13
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdpIe1658505
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 15:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8c3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:45:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53661e036a2so19321811cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831144; x=1797435944; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=Zmo76Q13D8VdWSVpjldcvMgk0NlaQ+58miGkeqUCsahgZH8UtGE4K/yqpXeSUTUNhx
         WlwH/aCc59VBFGLEBpFWBoYUQ1mILdAYPtB0ZAJKGMHN/FRPvT8gkklnFfLAeheKy1RN
         B96+zzu3rmHg5f42aiuXPgX8tvzP9URWlrPrIjkoyGpblnUZ3MvAmq9yTDI802ciVNyU
         6D13+0PWiLhMzVGf+SOh69tMVZ/vXPntYprZjQAYvc+OfyyuM27uFeA/6DSWkf3j0jbC
         y5jxJFbj5yM+TrXFDvdo0NXFA8T/7Ry+tsW4olZdFhLE4qHpPBTTC2CovWup7Y2/dPpB
         SaOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831144; x=1797435944;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=jVl41hwckorI3LlDEGglMhvmKk5daQ5hDyWUKvbyyXpQCmJpJyKZ/HUvYO6jxF4zI4
         0n1cik+sazVyJA+4cyjG/nBLbfzxF+3gypJNLlRjD9/k/zhYN65yiL/Rio+sPWt3UV7e
         9mxQZgDN5N5l/ga736Y5butgSQelc3S+P2HD7WCNBxcPfX0DbqUrTUTt3Be12WQPcvJU
         S5MaSa4p6I0TWnkEhxHsbeM3VCebOhSJp+xfp30r9Rkr2+0SOJMs2HUDUHWv4hW1OJlm
         Ghi9xXd/aCJegNoMv8078+86YKSycSLFNi1DIeAPNHlDYLpQax6PYBWxVPOa/G6r6HPY
         ytmw==
X-Forwarded-Encrypted: i=1; AL+hErEL4NjZ3e2BvcGiQYTGPu7WMULcCYetHq+JnZ1tdapU4dsEu3VrsMtfuksxDvDM323Z9D6Fl1Pvr6A3ClfV@vger.kernel.org
X-Gm-Message-State: AB4q+uHRLhOwkjSawlblLm+IPx6Jh5oreIEwZSfh/u5sXJcV26vJhjdp
	yriywpv3Tt8CXE2jrzG7CPcGpFY59EUT9fOyz96PWTfrQUsHH7ML5Wd6NiS3QzBRKU+cj/7ypVc
	2RPSqbi2OzcNr/ZiXHTrOe3gNfgND/zwDGdqgPW92jYcrVuIEnyopNb/YHSim+KA3nRcU
X-Gm-Gg: AZFdTZd64b7YI2FZf56HL7TWFinWPm49VBTpUOQTq1+jSaYK+SaaeAZBZJsra6Yh+Iu
	lUi6WAbaHO1MqY8l/IbODa4r969Ce/hdnooMeWUwiRON74iZuStIPESxD164DWjUn783u1ZptvD
	rkoqOE3ub9sBV+GnRz01REEYyB7wiHjvZ9/xiBQrSyxokykgUEbBvgN/qWEhQV4FD7PH9qAcL2M
	gF9yblghTHvMCOQhZlqEcgk1cst9ufUNNLKhngX5kUASVOEtRb+HiDTgm9yYb3z74eVHtoFYQEO
	ItoHBSuaQEuI9sjFAKTn9sWoUq1P41qjGhTodIyDmR1SLcrQxeZcbcoQ5OI5YQ5dBE0RYkbsrsY
	mZMNGv70GqWBQ/QAHWYxfjwlNuXQ8Gc04tZk2PYE9wmE+ByvK2XfjKD2HrKtFDUv/3Rvn
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900061cf.46.1796831142460;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX7wQhTXnLaXZk
 iLLm16ssJkuxuAZ7fYnbjEPh854uZrd8COzpP4i0u3y0nqpRXOKRpxXRpTN5tnJlE6tJrono3We
 fA+wsdrCShgAS3ynyEPWWMU+olhCJfI=
X-Proofpoint-ORIG-GUID: 4pdZQX-epx57aKhucraHytgkJH_5C4GV
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1977a8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 4pdZQX-epx57aKhucraHytgkJH_5C4GV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX0E9Xq+cWMpnR
 U8XKNB7TRlQ13lBBC1/16edDluIt1sbKXGgv+EHfqZEUSTHWaEOEykvaUXpd5AkFF8m1GVgexdB
 dXLThMVAOzLfM54iYdkv7UbGAlyfw0SOGoOLcu8RfkONKaMuR9gEz3YJU/yyqoXVJpyiuYMtu2C
 1ipxa7IigjjnFUbPuUPsU6FxyteKeQnFwbRX7hKBe1lKssOgJg+KlJq/kJW6hQIsUWh18nlgOcI
 EK9VNssY31P0ql8hlJtzH6QVdOkf8l9Vn0SLjfmvmoIae6aEzrofeaLTA4FtM45eYQyAb5P5J59
 ksHlx54eln8fHGw0shWhZrDduJn+gF2txLggEj5RELhD+ZDYBp+E1WTu96Xj54iizMLEwy3OsOL
 D7eyF4oHMNJQQj6TQFtMnYiUF1R2+eSk72uTQpn2H/eV6IYq0OkJOein0BmALYGL6p7bxz7eyqY
 g6Z489NTWpVdpZVIF2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
