Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121256;
	b=KmzEm8FNm4FaXvXsCBf+PNSW3qRKNwdxQuIRwn2xmguQw211qgAp6PV9nG9qyQD1F/gg
	 QL/5PZnEPklThQiZ8O7AmwI5y2Yluft+nJ8pVrxSUlcuyjUYMuQ2xczyCO10QRi3cmM6K
	 SOVsWMW9TOHVQhJ/QQqFRRDtPTAbVuz9cJgp2VS8EqL8SECdvSTPae6321WB0oBYCMeJa
	 Vc3JBm6Z635ch+a1OpBMYrKdd1Y9ib8eiGVIzLP7sPW4pEqVCH7E9bN0afhGjAyOTCapg
	 F8eWBUuH9O77gHR0BWOPsTvmPgHHsEz5iJyNCoZU87EO21BBrteQiij0UyevenWts2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
	b=w3jn9hk0PpAxFpCC5k6zGKqhhWwB6VRvRUvEdDpv8+u9Ehu8dkpGnYez1/zlWKQwJIcG
	 1CVSjSiwR2qM258+XxfQFXSKp4bQXgTfV8nN6GXxG8vPmKoVqM755yyjiFO/jRCOpBkC6
	 LmQWLniPy7x3V1xR3V0VNNCAk3tMHoP6eNAZD/dlNM1CqHLRVJWuFKymW7M9Ip5L6V/Mp
	 jBPUFxuZI21uxYzGL3qjOIcBwpf4W3RAbFK+91FAy6Fc4OVrKgH75S3FLsy1RcajLUx/K
	 WpK2xGcCO19AGiCC9/+QHNsNtS7ulSDUq3/M8pAISueFolSD7jINCWlEAqocPFvJhZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA08A606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA08A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMPVbILK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCLP45ma
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3XNl2701864
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5bz2OL3mpN0BdRWldo/6ewVO
	Nb1CkhidO4BlDQGhvEA=; b=BMPVbILKjpmuhxKsKCx4yaazcNMJ3fFwdd8tkCxo
	HJh+2QrqS/5MbryFtrkcw8VtYc5QRU94danbnTbKorvayYKa83NqIm50b1ixDvo9
	l0vQIEkErX/GiRBlJDm1fCFyA/LTfHG7+CHapkzY29y6dXQ5KREGHWhFSNt+CLt/
	AR5JKXNnytMwNjMfNJnUpvkteEUHQDqbHQxL3GFnc56lteffbX/qsRNor4QciaP4
	sEdby/AkeGC/5DzH2owXVhhmn0lshw/cRkq8Xqvt4bRFRBz7WWlX77uBK7tLa0Dk
	LCmQcYjlkHOqj3cTdu9OOoun0i0RDpdJKinNghsmGw2Mjg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndghw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:07:34 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so110942241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121254; x=1798726054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=cCLP45maSTzJZxiqXyyNXE5GxzonpA9nnPltaKJcIETpHVTdgeIKJ4ReZS+ZJUd7x9
         HBQ5tgcLZiCii+mPkvcEEWbUfxVboUOSiNN49DdwfEny8IlRDCuoRz/P2EXVSYy3vICu
         4JkB1G+MGwz6tAms/WmGZf2UahQxBPNwW3dIA87krweaRaYMxPnU7PupRaS6NzAGYVLy
         4iALdKicOVcHs7DQRZ3zzOCWt9GKB3mCE5agFRB3uehP8usQxrkkHTVIpETlHzIdyp8X
         KGr7xYYQusHXz6J7WHcOXRAyZ9YgIroyBPLHCS3TRI5YIgck/3Sy3guryQs5hxm8juuC
         owUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121254; x=1798726054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bz2OL3mpN0BdRWldo/6ewVONb1CkhidO4BlDQGhvEA=;
        b=yCO1gd1OS5OBHksbe6reHzh5F/s91nnI/6txvDLIiNU3PLgd8YRi9ddAePOwYWImVk
         RgNORHqoSxaTaRNE5JIVGkDBoBl7+/r9CMNtm82DHha8E8Kn9h4E575QeG+yyMJSu8aH
         1eQNyjaACRdXiy/Q2Bbb9x5kl4h3b1ckIutc5Wdt3U27HgzSysrIKXPYfEvWaSKE3TUG
         EJE8Dof7xKA0p+I4RUMRPfX1RoZC1Sn7MyRDI53T6RL0WivZ8PZYU8lVho8bFCVT1zcp
         aH3I4DKhyvulhiWll/peZitAuZKuv77lSsLVyfKpyvSoITzGgw2+zNyGWo8X5dxmlitG
         v2OQ==
X-Forwarded-Encrypted: i=1; AL+hErFaEq+wKGJrnue8MY/i+ln890EiC7V9hFTB3/NCnrbllwxePOWtvFYZkRIwaBM7Psnn8JCQrQ56EhbOwMDY@vger.kernel.org
X-Gm-Message-State: AB4q+uGmLeeqJa5kbf/9AXTCV2N9bIwcchFg6MGQoZ4URDzLD94nj33G
	vfZSqOTbXfZruZ5QkMSvComgSSP+wLeyr+FG7BjaVuIVR/04EVnDOVK8keNsgGeDUW9UpdBy6Pm
	fpyDuzpRwIoHszCfIsyJ+ZWXGhfdlqY4OKuAI9VCHzAMDIg3MbYyTHuOktWbINshNtYUv
X-Gm-Gg: AZFdTZd4DcfUzXJjYwDYn7YIQNE6YEtEC+dQaDkKcxZc2d3CAk0AfYmT5sBsLD1lWlJ
	ncCnKG0cjbYHD4VVcGdRk2uuuOrF10P3iEo6EaAFlLuORTjtn7iZJKpviElZBXZVYyLjITiI4d/
	IgtM6Gz9EfdwXjm2xRkqegg1S16qw5yJJdxvgJFd0EoGzuGSTSJSM/Utg/02Rf0ysEdEepFUzCR
	G2kZAUI1cGntmY081RXT8olbqRLVK7cUBkpJMj5P/oCyHzKpzI8KAdRdkIq19p6QrcaXWRzv+OS
	ps37mdFDnnEUoRdNHgla24mI28/2jqLwta0vmMNOdXmWyQi6vNlNkBoWMCGNYpYLvaeCPqiu7bM
	fTeE9hqk/Z0wmvGclSmELRXMqJJ+e6BaRCbcvp06lwj+aIyyk1HhULlpMgWdg2fvdJ/MvfZiQq6
	PF
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104444137.6.1798121253825;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr3104415137.6.1798121253251;
        Thu, 24 Dec 2026 06:07:33 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm124583465e9.4.2026.12.24.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:07:32 -0800 (PST)
Date: Thu, 24 Dec 2026 16:07:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
Message-ID: <nggnv2ik3rxrcyengmrlltjhhkmfhqs6n2orgr2xz2buv3uo5r@jrbxzrjndzwu>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX0NT5YVMTWM+5
 5x2efDYPJIdXoS2UOY8T4EIylFaLQ07DpNjz9b7y0BCbkC0/kSH8LlqHL92uB/RZAVfHeXDNJjD
 9bCpKJtuOep7tUaej+TJzZTPc6euXDE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXwaC5zxCFQJ1w
 nviIKQcRKY+Mget2jhEDHmwMfmGHnealsnt/ZAPTPasfRncq2BTNmdofYwccUx9jAzCxNGCxqrf
 DXANufKDQJzmmx/bcDJiBY+sHyLg3j1Vt4nyJ9nR4BCGAnIVlNFNXYml7y3Pm8YlkewbnZoe7Lt
 FmdWWBoH+OU6Dhapb68OQrLvoyHLSlbgJGTMUHRnjdKKxF1E2aQubNmOvi7qGYW2x3Da6ScvVsl
 3ger39QeF3UUIe2dJEBEnPj/MypUIceKxgH/WC3UuLCP3KTDW5HFmhBCOe554DMPxHMYLyPWBXU
 yB1lBy5Q1ivHIo31Mo5U3bnRlyBBb4/pGRy320YSvCz7JVZEmcgrdAlyrOX6G9SZCCPzU/MsJ05
 TxAIjouf9pgFNYs2LVquo4iXffzKTW1DVKcFOMiDQoKcvFUwC1JJ/1Dum/F3Qhdsvn6ZpqpHOCG
 t/ki6cvgBvj/OOEOW0Q==
X-Proofpoint-GUID: gXyskFRq3zYteLD6zTkXvTsjLZkK4oT8
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d2726 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dRVOcV5t_X_5DyVn8ScA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: gXyskFRq3zYteLD6zTkXvTsjLZkK4oT8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-21 15:03:34, Krzysztof Kozlowski wrote:
> Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
> DSI2HDMI converter.  Add the first one, with the 5V power supply.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
