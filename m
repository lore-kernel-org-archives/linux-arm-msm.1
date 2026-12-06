Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555711;
	b=XfJOMU6ybDvmalCn8eaEJEezD+HxN72EwGRBjmaqb2OQQuriP1s2Bnmo/Of0jbvexKjq
	 ec77STgfFfCd8tit4TFVR5l+ojkdnZTaXjQUQ6k++WwoS1j3Xfmlt1/6ktSmPUDbf6y6b
	 c3YyCurE3MTCW30IeimaZVhLTUtxD/eVyRkJ741z7jMbioR1Q2R8Gd17jwGNYXiuQ5wRz
	 kBxM/vapQtDGFizsa/xT+xqFlcuoEbD8LHx8X4Tm4Me7+ynf1DWbJEYtN4JBBK78u0s2l
	 MLED7fGEOd9mhoTALG76rAFNU6+vRywCTyPkqS7Mjzp7Ry5/gdreR+m33gXpKvmX52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
	b=i6aSV3IR3Vh/zisSmmqWMiZDpKuELyh9CuDW277FnkfXEP5HulZa9C2x9TJWPAfI+KY5
	 im6sMVBY/HdtfWzA8SPPKYRSA4t+Y4r1t7oJJJOFYcbDmd5zYRSM/4dPwZiEXm7a0N0lW
	 1VMZX0aginzwFb+o1FgTGYeeiZL73nd4B7l+1TST0FAJsZ0YOkwvZq6N5I2pc05jJkbMO
	 LzL8K3o7qo7F4rDfH+qi1A9Ma+BrLfXfqZvvt1M4qShffk5uTEUnEypyX+AUG9yC9eFbs
	 IovIrKQ14k9x9uBCHB/+zfhIFGROUw6GpgaiQaQ6fuzdFn2GS4YNTjV2B83RcUQBYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C612606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C612606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALAH41063136
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tDgXQckK5CdA8xB34mlbaC++
	mEsKoiCxfMozDde7Wa0=; b=Bi0xgMv3C1qXY69R06yPdG+92oqrW64Z5ACOH3Nc
	f3Nq7bZ3UUgvzP4KYt/6/Qia30PnzYuU8Tk59RDY4+mAJfeKUlvz8nM613biNaOT
	tUPcDsR8Ipjgjf1w6GLhZqbf7mmYRimFOn9zwY+ncbzMM63Ry9YIoXyRgcZ3OZox
	VBxBRMaqP3ZYTYVETRKQPQ1PYSJy7t3Mw3s55r4o0CZOZ9rNdG5bKkfvhByxvYW1
	id+kN1vjwRwJi77RNpRmj3mc+4wtmDxipT8t4Yt9j+EJsreqN6j+wyqVjbZA8wDF
	X+BzGZ9RBiX+YMvBsJFIOQkNCnkovh490HhwtQzgzJb0UQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwuend-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:15:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so385341785a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555709; x=1797160509; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=Ie4qhaV5UWbgQHPWiCV/Oo6QzVUuvU7nCat0ssZyPzEv7AoIGtNMZEZzNG55FpLxeD
         ha3bv8BGhV25LLNou4qq/DPR01mCbMXuYdpJ9m57jyb2ANcgAIKy0VCK/aLSekJAgc5k
         zMYjXDVX3AWY3MlbcbfVLWNBpdIo0QcoS6Y1M+kguzOx9PE7kMsO8ZDS0ui6BjlHAlS5
         KiFtiebr7DL+5x4fGdfRsjKeHaJ41vW/447Q4aczSCam5XF3oj+JIn0NYMUHEnrJnigg
         sx0tP4za9JVxZI7kJgu50u1texpW5VMy+54l9qQXUeccXjxwk+f1Y3TNh0mde6hCwulm
         A99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555709; x=1797160509;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=FcWeZ3fza0SYdfQFjVZaG5oEHj6kuiLp4PO1WJMxL9U9hU9vm2WASGw2Zby5vLP33T
         5er0rCMSEd+UZX5Gz0UrzzLDCqhArHVEloQb/N3cO9jLVR9BXmVBa5vNpsJFWVM3khHB
         b02LyIPo7FVFIcHmgufA+yExb7bx7gEWrfcy8Gw63f8CSI/qmqZW0fAvFBwPZziyuIYx
         Ld3yN07igB4lrTKB6Rfo7fdfTu//tdzB/hLH0M7fJieA72ylzKfVb8ID+r/jD2PJAtmz
         giTgN614FeJiWHBAtyRSjUI3m4ZVvraL9RhG+eK75zRj1lrXphdRYvn0DpXWmuQx1BZo
         fVCQ==
X-Forwarded-Encrypted: i=1; AL+hErGqVB1+F2+FZivMoK/42PIUQsem9t6MevBzOMDolUK3fW3iW5nc+o++q2lfIlMzKjlO6bHKiXSUiBiYDp0q@vger.kernel.org
X-Gm-Message-State: APuU4Z+v7DOsKRA6DmrmLgkvfaJ7xwiRIdAIjhxkbMMwlPlQ9A2U0NMG
	6Wu4QzuHjPwnyIPdEaI1X6Cr++UFC9zrq8yLyXG3aSijeVXxLMcEj+GA8l+/IP0pyngkF9oJC7k
	e7OF4wiMrFMTltMFiFrLrq6rb9PbPsWidsy1Ja7vLtAZEr5evzJpD317o74V8kWdJF/av
X-Gm-Gg: AZFdTZcBF9G7hMo0wQcDMyI6bWLAt5H1Hz898UKGdFiN8KgkwB3FDf4sI1hnY1FhfXt
	AnTIocGEGPob214LAyE6pA5C9HmdRJtwG0pd1nrmoDZMT862vOZN2OC4xB/knEbUpPAXP2ISay8
	UdgRpt4G74AIsAdFLHgtt+/zTo+tTmwEgVzifACWEaHyeZ1eWrRnyTNCQSp7DkIiKp4qCyvDmV+
	/7UQl4qYQeaIgJu915g5CD/ckKrpnKa1IYRtjFmqvxjDsRP+ZTcCmjEAXBi2E/Mwwbso1dgJmeq
	BYHpiPR0ECIrB/fJnc/Wa5jywhLVi9D8Hco3aASi+m9LlyMWYwU+do0jR3uIP8VJ+8Sgi5EE68o
	9DQM96UzXmg6OAmlol70htYi86MS5lBR02JTQN5r/olzEwMK8XLh2Kt/Nt+AeuQLltJcdnUw17b
	tcB38hnb8gJqEO61TrXtFKNVItNIxdenb9ngANgj/MnDYojrLGZYS7PcRj7anq
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152334885a.59.1796555708695;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152332185a.59.1796555708285;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ffb49sm26664891fa.40.2026.12.06.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:15:06 -0800 (PST)
Date: Sun, 6 Dec 2026 13:15:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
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
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/6] drm/msm/dpu: Add SM7250 support
Message-ID: <qjrzuqxusohakyeadebrwhwnx5ioucfrjollebutwpeqzbdgwu@fckmrcog4gfk>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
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
In-Reply-To: <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
X-Proofpoint-GUID: GI6xf_o6xOAXPLvF_a5bx8442D1n4IHn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXzBANu4IFfF8U
 M2GMHQawPF6KYZDqfUshwIWgPWMFx+zVsRKCP/WW5XHiV4oziFGPPy6ghbYgqUBWC+3leuX7Yzn
 Mv+px/QydrpQLSSb3lHst+RkTWcN570=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1543bd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Jal6vLO4qNuLzgKlUnIA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX9OsPauL1MlUn
 D4pl23RAN/wKf1GrWZ+jSpB302ILQ+R03gvAtPiJezPLV8MxCogtHakpYkSPet0wjF+M6wWtzjy
 nuas5vC5V5Gq6s2XVN0RbbZ1B2kLAfXuKDAkxYv/YkdvTkNwgo7UbPWyadUXImsia+7BiYK2z9n
 2PZkWmxuRYtHM4bsvPFZvVVrSVq+vrKv6PefmpDGq3ANCn1FsCRrjKOuXGM23N/m3S5vHcoYRT0
 vPNkAMQazvh6UQuYpasLKz/gC6B83tLlhddKNkDFA1+DE7LIaMXIz71xtL2xS0PsQSRcyLsNOEu
 mjzTHa89+9IFASOP4QFYwvL1/EvrAo0LBsVpZSOjH3R1d4ISUuiWZTJv19Ab4/CWQAqvEKyOJmi
 GP5RiVzoLMPknEMgcY9NrZ39f119QvdnvlHnIT6e2A6IXsQr79Xg2E1Y3Uf15oHpsKUnBWBaIc1
 0qY7Rnq6/Zx9N9k1pTQ==
X-Proofpoint-ORIG-GUID: GI6xf_o6xOAXPLvF_a5bx8442D1n4IHn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Fri, Nov 13, 2026 at 11:26:38AM +0530, Ishu Brar wrote:
> Add definitions for the display hardware (DPU 6.1) used on the Qualcomm
> SM7250 platform. The values come from the downstream lito devicetree.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h | 309 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 312 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
