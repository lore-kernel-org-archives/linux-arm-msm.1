Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359828;
	b=CwvzrjP0h05Lt+ZfuBHv3sqCR1wI/3IWBq0Fr6E6qR8VUh3uOlHb7tOgfxS7WhvbHg4Q
	 CbEKudcFLAV4VrVpxb+BCLgQ5ukqKdXcuoYMWZa9J9MRGGqsgjUgsc2IIiUhnoFq8lGG8
	 wILrs5iFan0GzHudGRijfjRLor7vQUej3FGgqDaqP3cSA6wqoFOju1Y3C5I3caNVvAiS0
	 l3ZxTfacv6dZQJvsfGUcjGSq5/H6DmvSWoXk9ZYiUhPmTEwWuU70cghdQPgppdMc++2mM
	 h7LJJyR2FP5Wc47CRL7EurMH+xgw0ontmVOn8W1FfamCAnLLcvtB2vIfkqGP4H9yyIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
	b=bEahIcLS7/wpDPZvOQzey0YEsE80fJSI0wCuM8PYeOexH/fXpI3TcWh1bW6wKZmmtBBH
	 +R0VcJtVZS1U63DQBv6+H2O01pV8yJ+EcVsFaoVTBbDllbA9wGDkotIZFpghB1EKiNixf
	 WcJoyJgbTTVnr3DHRd/+CYO7JlDkzs8nZ01+jMtG6IRaJnV8Eqh5FmuT98cUXDLVHAU9F
	 tADTDuoXBwCE1DxoeT5SXFHmqi3FnmSPw1k2XI0AiYPCwiNL4xMTuL1W3/tk7VUTA1mGu
	 gimk5+VBPrJR1j91DQmoANpXUdTZFYXLlyD2OtauP/VJOf/OQ4qj/CieiSxk4ZpzUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21FA606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21FA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwOuH4031859
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Iyu9ws48A5uO7gkaE3gKxY+C
	EqzlucYW5kBXRxyRXdM=; b=kMP6y8fOYhZcPrCb/zz3uZR0naix9lO/kcVCH3P0
	61m124bnOJktxl5/BBFCIoPjDquNLO/GVPWbDwB8WaNP+sN6p7mdeuVSLLr2xrVQ
	CyPPZNFbw1FMvN5lO4fliajYG7MCWDv+dt9BmR0OT2VwJok3SGA3hPHLXOvjI4Mr
	uknGZhRgFP4N9XhZMXZksDIupOgKfyijKqh0KTd1nZeCCJPq12p8qoRvlW+YPGoK
	Iq4NYLjf25ZHgMEF8a7QzAMSm23yUkcYVxU2LMPD9JxKV/fj9Pg1qBRDXELKeWDL
	Yr3quC6/9+IMUwLrBfafc2n69cb1D0PgxO7P97aU4m7GvA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabxqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so762096137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359826; x=1797964626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=ZJ6RJuOnrYeNJ42vG/o2wLeHLlonRwoiHf3KNlKtQTVZFLrCEaYVDYrPJfyDkGOXTO
         8SGNGF8nm5Ashvkqrn7+5pyLpnylAUOhHQ971qeT+047e1Dh0pLbeihEK/nnUs0YGNb+
         Suz5uoyD+nMdJFSfCVc44+D39Lg2YCTPcqaoVvtS0tfRtTFA0RzwRstnreRz4jzM30nF
         6WsYsSaWCaDUioIaGDfFM0Gi/RwmTuorRhJfoHYlElg6uNYbvnFJC7dLZrv9j+IJtZ6x
         408wyBL398hVgphdC4ez1VhoAnTyqaPBydGGjoxzXSXJpeuTvuSiuryg4oMznpFeIL2I
         4xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359826; x=1797964626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=pB8agEtLclEb4ICFzNwET+MoqrY1J+Kjq5kHvI8gKAir8QtbNdcRUgPrSfg0pW46hR
         UQbnoCasc0G6cNEEJgG2VgW2sUeik6VFSe0vLUvlC5CWEilaRQR33H7C2i7Ywoc/WFIX
         B37nOQDDuuEx4Kp23pvJrwzzhcBeJ4sOKXFt10gq+EjD7JyS1m9eBHtmTXxeyYfA05eZ
         LKzZu8b409JcGO3Sl4tJuI6P2q7RmxTb+dHoB6aRiqA5AFGUn9UybjF8oj8m6O3hWuyn
         MqS4nMr6e2dnlExaJ/PMUL2Hyf93PoUd/5G/NdCQXOLYypNWjJ6rJUVY1iAgQYobYrru
         EKqA==
X-Forwarded-Encrypted: i=1; AL+hErFxvUAxxoeM+VYgSgSZSkBnRkCwut9GDR2i5x60kM5ohtqxSpkGR/6O+gaihM2gMCtEN1W2Jxlx70KQ2TvC@vger.kernel.org
X-Gm-Message-State: AB4q+uHOk6+GsHUU+quAgBl5ibMw2oJ4eJbvHYeyeGfghLRp1h++4k5L
	zUij+U0D1JhaHDO6/DTRbXUcP8rZMnYmi/bEXxf7ANp+cJGPr8RD6pLeOKzD701m3jEcYPwBPdV
	s1TPiA/QM5kraEA6nMQ8b8EjUjDsHrdfRxbwPBLbjzl7DdHQGRIfTqSSdgrL442al5u+l
X-Gm-Gg: AZFdTZcobGXIh+ITUSbc1AO5A1c/YS3+4U69VFS5lIbkSRnQk62j1khGQ7a9Kcz9Hbi
	CWl3g0CpSSfc6o7LLtBRMBPSPjNcYwuDbYlnQtjhy7Et5yRfHhoioqAh72Ks1AuV6GrJpDj5JP4
	iMrmKQM5Vg8HTGnyK4VUDUeFpLSUT85sEIr2Ix+HfU145GCslVEb3zxhvZluvKn2Na7rJNoV3Eh
	4FlL+Va8jXKL1u4SqFwZOTGDM/XFFeyYiABj8lAxgZatR5JS1Ahcg1xE/Xn3abp1B2VsZXEMJrA
	XQxok09N/5UFP1XPcLUUN4VTpv5hILP6YoJVeviXaPIMqgE6G1hOPi+YybSKflBh+wxiUWgkYn4
	NhOMqCczjpxXjf2uTFgHubpwU4X5ts81/h9v3EvlLaTMp4+jkaolQdgPqHRQgfXlsnmCaRbJm
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253356137.3.1797359826109;
        Tue, 15 Dec 2026 10:37:06 -0800 (PST)
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253320137.3.1797359825522;
        Tue, 15 Dec 2026 10:37:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm163347f8f.10.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4LolBUWa3b/y
 qnGa2H3UrF6v91yCVQoZ/nD/spdLfsZ+KsLlX43DCY4bx39+0deWOUOzxom1XB9r/GxO1PgK1aG
 vQDLjELZBuJL5Yp1iR3vKpGvkG9tmoc=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2188d3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tzBPL-TomHu0MZ3JZtIA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: GBQQtXSmh_q0eWL6UBj1se_c2HJhOVkx
X-Proofpoint-GUID: GBQQtXSmh_q0eWL6UBj1se_c2HJhOVkx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX6dh1AZ1GYNQ1
 ktM4bYE0cneZl57gHJwyLTEdATI4UQ/gyzzxAiGG36Yp1aDuutDSsnkMHjRz+IpNPObqNkCK8Uu
 G6N8zTfry0wFoUoodU9ytRKz6mvhu2azS26slgqB68TpStEvqVExQ40/g0h6jvnpOPNruELhSPv
 mJbMXtJhjf4aTiXu2qKXK3S8JzD8aFH5p6bASi0/5dzDt7f9tif/wBtv+x2xdBANJKteKW8smVR
 pe9Zy61h7bYQ3R77ehns2v+4Nwzp9IhMEF2Wi/NWtJ8PqDonF4Y00kS8OiWjPB9uS+cdjxtjPwV
 Nb7IPT2GhPWo6Xst4Q4ordvqSM2mpGheRy4Z6vm2f8Z1Kr9bJDMB+iJOVy7Alqdre48sYoMJSID
 2f79satDhUQot5zDALjZZtP2/GTcVIkUCJg2UwO+W84vHxFWWTEN2F+foBj4Go0SedS4NlPQO8M
 rpJGMdxu5w+t/H9hJxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On 26-12-15 19:00:36, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> Kaanapali fallback compatible so the node is bound only by the
> Hawi-specific driver descriptor.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
