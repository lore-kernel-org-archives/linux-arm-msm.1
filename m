Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=VeBZPt/i0enqZpXmWvU7gFUK0exOwUtL71BE6uNY9VhxJMPLOwBdlwzGd4xS++Q2cPWo
	 U7Bsqwab7AUbeOnU7h5fPAW/UIGZDceScygNsbdp2axWVSE6h2NQIT2J1pHJghO7KrL5R
	 /U3CwYdEXBhrnnaGQkgHegzXMYuH5ow8Is6OIjakZljwfKBXPyAn5aKmFxkSj/14TXMnk
	 g6rGtuVebZHH3bZKI+pYDLFHdjr5Onr1LFaRvhuxXoUpscEYlD1qaYBMX2cgVd7hM6vhN
	 CXi3rHo3GYQvXT+OU06FRm5CTzqj2sLjZnji3zySwrNB7V954x268g+apmAK7yZTm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=G4WLPCvUt9Nn89EpddjEyCjOCMrY+yNWcYTxD1sBCHboCePFOr3efjqnrekjWO6FhGjh
	 9+TFeQ9j1MmKCMpmX4mM3CmebNXNY+l0cH6mHxaJlW4KNep72MaqOp8d04nmAgGqloB3J
	 1firTHA/LViuETWHFe+YYUS4oSP8BVkm5qbDwmFcTelP1P9qRmvr+BXyrYpZtnZ21AdEy
	 8KM/Y6B+3IMI2UZNdTE1sufrn2q+BEhhKZROFUqkYn12mjdFIUNZ4byF8TlY7s3nCOFPS
	 Hc+ckJaxSizG8d+/flG0AI7lRqYEUxp95Xt0Zs4sTC33etTDBIGfTzzIOl07/zTDWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B4B606A339
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B4B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Gvqs726525
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtkwd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e8d663d7aso12551051cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=q3lKe+vi3Gb4YuXYI9pYr1EGl39U9YQChH9vOcI5CmM6Dd/Fcw+ewfeQPUuW/3YMzC
         fA/1kjYMSFaW+lKSjqalUP+RQC6bebuZF+/GKaBa/y7dz0QRETXuIL1TPv5O3w76Tk46
         qzqcK+EIj0RPTFbaaernHj9A1xYxAuvBa1T6t4ajNTs0jk9c7oFmoluaZOxCRo16Li4A
         ECW+fP4+93G+YBMqtx4qbLp5eqqUU1lVJwMZSFvmlMv4SVY0D1ry07k/+W+n0sLgLMUo
         x/4qK8bBTOi2fJHFL+UWat68TlZ71CoqSlwSE3Nscqfir8bARWIKyXE8Z9y1Udd/vP0e
         +f7Q==
X-Forwarded-Encrypted: i=1; AL+hErHcKBeK5Hb6MHYROgZ6R/yYaapVEwXLQTSvoO9eInI4i5qaGjOyMplpUw+Pxf16mGpqB2TL6QuoXHUURLgg@vger.kernel.org
X-Gm-Message-State: AB4q+uGxqGxdxc/tpmgEeJYqs7UrP+86qyMrkhBooCtizQsh9C61Yf2b
	fUiCkI3ppu35E0RRQas3xdtKwYPuAhe3ub6PM/afLyAXK5zcvRvpr8HFfRoK9Nbn9OqxwB0KcAg
	wf+4AKm2N4TXrnhMayI9lzTO33Y7jPR/+ZELvbg0V6vJcxAnZXHTWZfWEbCs6R0zgJlwv
X-Gm-Gg: AZFdTZd77jpYKKKNfFr08+enfBhnXIjtiTvBw+nhwyxMH0FY7w4GdHj2f9fGnXjPJLw
	qyvoovXKcfsEoel44P+jnYxkAF6LJJrmiFbleH4SV/qz5/76HEkAT2WVqwuDuBcJwGas59ljByJ
	CWeIOoYvUPytjmeOX93qz9dv2T2ZVtClBCb39Tz/NxCSX9HY3dRqhebo6TI0qU9IPGqYrrje90U
	MDDhFpRJ2GhFdTRUunSxc9uNREWy7PORPuLTjJxXeumRApJoj/IakBXCzu4Jdb4P8woLNMkXIgZ
	jRR+CtD9HQES79oCvsob6PMVXOGEuoN6r4BvRF7Op8D8GqaXGubPBsrRT6ofqL1tp3iEdA2beDG
	n8wlwNdWYVOyh4cWbfKhMW2dmFizKTaNU0QibxRL6dLhq0GNg7WFo97lHQpD5wlvWDlGpmkFrsg
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503851cf.3.1797335887723;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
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
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXyMDm1YYh5oIp
 XwE69sSnv9QcNmAEOgEZywxHQbNpK8v9qLaym0Ke85oM8OGbwzGACg4LSEQAnmL/EJOLFBnS+sQ
 9Ehh6e0zNdB/lzzxVB1rGacdWOXqlKrjGRu5IVsmhbXgaWa/PIM1id6UUIl1Qcp+z1sy09xLYuF
 7gAuxWiFL0/Nz+HSoezUU0YMa0E2jxHJdD15HUE5QrmS989dqNpvEQUOJB0VfoUAKYuyjzuOv+f
 Y9LMM7lHlkprXFRUuWzwwu3NdN+w/guRzaP2vURYEweq/aNUQkL+FpxWpiFdhTumAHz8rtsGFZ1
 hK32yZXB2RY/eYy0YlhKY5QtpLQj78GH9ih7Nc5ISoXu3NdbkreTPi1TU0MTGSMr0F76xH4VYUZ
 HwGDOYEqnlnp57McS3DdICPcIhLJ4WZG4ruQ2uKpMMI3zG5NM3wqN2RlFW7XakEmoFPsRvhab76
 zhe3Do3cOgFQdAD+49g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: Jb0y9J2Mk_QVOkwX8Fs-XvYH4RljyVmm
X-Proofpoint-GUID: Jb0y9J2Mk_QVOkwX8Fs-XvYH4RljyVmm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX1hct8BpN5rCn
 VKuRZEDwWlEsd3fayCYApW9B2zvCql9LkB3tiIX4plGWONuoi5wdZQ3qQtBgYCa3fsrJkKOm8AN
 dIIpCVEhYuV2HT1toV44f8r6oD9kfRw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
