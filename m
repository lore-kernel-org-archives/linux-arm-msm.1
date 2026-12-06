Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551811;
	b=2p6P8puUNN6kgkxMxF8pLV7o7c2PyQmPIaGz8PJrpCNFMvxqRH5Tk//9pah3OX3ymUQS
	 rPl76qYkhMtnqmVwbvAgqrTe5elzyFRJgplCtUv7iQOzss2CcJonWU906C0gbECEvAN6c
	 dL+GW6uPjbBM0qqcz3xCG1cPSeLucUbEj6OvLcDiCaWZV8QCEzBjD9jrQ/PkaFWoNqwCa
	 1/0Z3cu1fjG411q8EttDC16drh471mOxxGev2UpAD8+Swk2jWKSSH1vkZx6t6vIJ4PrRL
	 kY3FR1Pmft7nsif3mEBae2qJo77UL2sPIXf+2BNVsSF5hwPmlEoksdAT6bPMi64PCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
	b=kD9kqzV+lztOp3BpfK6872QTpwsu6UfADqo+bCWSSltUFMFrQwaR6w0qboIUrxtMUyq3
	 Jh6tWhDcJhPdM7aq1zUUPvLWZP8ttS76/VJBwWwiDiQCqkxpTngHiMTo/lQKmU0tr5StJ
	 eVnsh6tvYMJFZnHd7RA7ET6ujAZQmv0hB0oy8POkVaWAVr8Zgqm2LfPUB7PmP7hE38V2v
	 KRU/szI11+3efM1LSxIuLwO2TtbYHEin089moCmj1GCXSfB+qfkxfxmw1ithoHMiirEsR
	 YWNxZlOY/7feX2D/DY6IQsuezljienGzuYycjwGATQcXdF7Vx8ATwDwCFNxxQcNBspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLZcgbUh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7DE606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLZcgbUh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66Zxi2220573
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SJUWLfklI85YtJVx7BFKtEfc
	zSYqsQq+hn8cMYohO+Q=; b=oR8cVUcdSBSfmUdIj6q8spGl6B8r0MbF+z7mo8kx
	PszekVic+x4b7T94HkYz5/lmgAn4lZLKRSxo3SSnfs2lDUXae2ricxwwYv9sasIe
	bZpnmE8+wyPAiSR9+F7qNsnKEfUKUmocETsEtmItlIh6mgVGgaWF74/nTXsHoQdg
	Ko7CH29xDCrWF2l7YlXE9wouzjCVwIhN8ZADbH4Yr4b1C7/1QvCUeXwGHncjbhNs
	6juvdMgbgW2JlrcK4KJ3RbI0ELZ+w0z11bDCBpeaNXqqG8nAjrFRO9Xn71xq5V9e
	FhnTjMMQQGDTtHqnj+AKLXGIe+mOKGvaURYOb5safxnbhg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4ug0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:10:09 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so65983276d6.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551808; x=1797156608; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=OLZcgbUhL+3uSbeVNZg8G0QhZGuZn47qVxkOtAV20/r51zvxyapufL7pM7Sy6er/D7
         D7yKiGyjkuxQ8TJa3KFd/SdHWjJoi8qpctuQUWweHepBagx/DMGSg5Qn5nCkJLCFZIKf
         fUw5btr9xXs+6c2thqz6IBcvGc/R6eg65QlOhBQoFq2eK7aIVcivn9GsgEn3fGVEmt87
         7Mnm3qLOaBAKaFXM2Y+bQDyzRjwSfyJ1jC0Wh4nNJlxIMIfPdoc6YJtkR+EKhY8PUAZz
         9h/iSvdBt+SCIxbiwWRNsnscpFp82VEUlEhxbbkyNPuZ5c8o6RBDvyKeIEVG6xZ+yyZz
         uUwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551808; x=1797156608;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=rpx2IIGnITZUSbKRCiaAnivrY0bWBtSQu2w8Wgc4kylm87BqPJwDdQQetmm8IeKdNK
         d69cK1Akqk+B/EnORsRzLxA1S5xiyHWGkT6BwPllKH1pxs4ADPthF58LV2hIc7AgtcPX
         uYxf6zbSsMPg6zW5zj5qCBPElGo+j6gSmXLsRWfyQ6cH1pKz1gux7xA9mRPox6AVd8AG
         OdPDWWCN5Ka6E+Uriop1pSzTArRbxKbALdVcnKUC3glOnhwX3FTWKpl2yDw1+hYxUI/c
         qkRBrOHZpP50KTnAgqKKHElvrtwLe9yshqBvcgVgE5AscI4ov5E9ZgNtMt9oCUbyQQQI
         4gcw==
X-Forwarded-Encrypted: i=1; AL+hErFcGUwtiujSuApQ5gG2R/jFKOSpfeXpcaFU1gSLavptTKGH4diZlTuGnAUJAVT86dCEF6kKWY4+2nzaGOC/@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wc6LcmQTBXy66TgQVnmF5hXk2EXcT8L5vcFtDNxG45VXfCVvq
	U3zklhIRrpHBKmrAsROUfSxEbWBHR5AxLMShOFHXusKe0pz3FndzYncixg5spS8c7lbK1X41SgW
	90sNYu3ooKiKqy7DsjFaGg+NfQmIhJzvVHQQFNbaa61oA6c2vEoG4PORS66cI0oRPOvNE
X-Gm-Gg: AZFdTZfdCnt5uQP9C1GarI35Ak0WKYX4/rvkKjxQGOYcEcCxPPw5WEHzVg3rUL8m/n2
	XL/yuH0FYOPiYbk1wpTjXoCxQMWK+ZzaG7Y65hz8aFai62rraT0FTQYxH1vop3W7IJXR7ss6p4a
	Uw8MFw+738FbLRQocBAjvHUCQ0PTdH9rChPuSKQff1vXmOTE8MsiKyO0Jj4pDtIrdjvDEGrBRnA
	wC2+TudWMR02LLOVey1zx5ZlyW4p8++pIdH8xw+Cpor/pgef5tpLV2BxCTNqEOG8YCri5vFRRTQ
	mPqIgVIMUZjXOyCGMuYaAMo3ZsRqYn/WIRNlqlldFfhUqqHNYv724+TocHeHPVHf023ZCrdXKhE
	3hQ/T+JGpIPQGF4upzQp7gziwVUzF0v+3no/58C3mfhV1n+xsCU8Cl7jRPX/KSCf4wm70XQvxV0
	pIXtAxfsH/Mcw5BCqgCn/yjIlbjdW5wLWjDuraQ0Ud2YTU3Fc/6iDS1k0R+w1h
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162931185a.63.1796551808378;
        Sun, 06 Dec 2026 02:10:08 -0800 (PST)
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162927885a.63.1796551807955;
        Sun, 06 Dec 2026 02:10:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8a255sm2196741e87.57.2026.12.06.02.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:05 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Message-ID: <nyo6dzsnbvllghaggdtvircfm4s4sf2c6m7mdflcacpkmluu3q@pj2u4ljm2kvs>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: dFzdl_Qq3UPMLnd-Jgrc5vLFRjbrZAHj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXx7aqKjwo/aov
 7wwMHRYR1kd4YpYjr4YoBMb8FL8V92y8+5wu8ApefOqT35jORpivI0Y/ACP1dKGHcinUT8Y3IhN
 RNZS2FwVttIy9gV1B4SMf0QnjxoAmqs=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b153481 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=cOZtzArcTNplVGBWLFYA:9 a=CjuIK1q_8ugA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: dFzdl_Qq3UPMLnd-Jgrc5vLFRjbrZAHj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX607yYcKffU62
 BPmtQA+emodQp7LBeFwJmBu+PlKuzOKo29zF/RzNDMARIkS7ogYcD9L4ap9eVwehoyjaA3XKAQc
 0E9aEUjC0nFgKTWUJbHhMv4j04VgufTAw14qw3zp7C9Vq3331vWafg8egdLq+ABFn28D5ARcbxs
 0y0law+LuihbsT5bug56rEVFPGSzS2xdJ9ejFEldkFosYYy4gj8uiVf9UuaPgnjzkkCLsjsL/Pm
 JzjixCLkySomADTC3pvg6hx2qeFMPBucBMotIlQL4yUMnYDqBChgRTrE1e23AUMtkmFDet8OpPW
 M6b2kfSTNuKWu9urIwCOEeCcjGGznrhntkJKqnXe36cWl0SsMGsIGDdiSiaPRkmdRMlpcWGd7RQ
 RbGH8gLvpj6SVuZ8uX1dUYHk62qFI33ZR5f2zsAK/Fjk+bYo9KyzpDNtb2+DuRmm3lhOE94/lf2
 H9qeVuFMu3CrFlUI6Ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:16PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 547 insertions(+)
> 

please respond to Sashiko comments.

-- 
With best wishes
Dmitry
