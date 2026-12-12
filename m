Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117497;
	b=KMizQUgzsOivTbKt/O2GM0WQZEtxWZLjoS7exMASgO1RIktUG1iscj+mcModJMKg5LL+
	 E0aB87Fkc/eG1hNQ6i60Fz3yjmjBEzo+1sfudURWHAr7L4YodetbShFssyjDoYrtzvg+X
	 PPbnlB5vBGMkxMtRL7axzHYhkcw8zHGZi623AVyr4oO6UJ93d5HgArRw2ADiwWKFaJcBD
	 dKzzD3671qE8we/kMfahA20Zm8yLeRh4LnLdTOp3LLtUSMaJ29x4woJPlqWnE+FCyy2My
	 dhmUz6h6ljkE6L/oP0f8/B68fKWFxoYkYbZu3uooH5Wy1eFGEBM99F1liwVnUPP7NeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
	b=RSUQ2Ihf9Y49TR//mWrum5ImSeIpf/uaP8/fDiEy64gvre/nrtzUNJaAoVMIN/cumy6y
	 GfdVVW+H33X6c+Yvvu6yRnEhKI9TbZgloa0/qXqTME/7DvowVVbzBJidkIWK6+ggxLzpz
	 7rizmMJrV/m/2ZhlWS5Vs6/Prcm0YCyry5gYfy9zM3xSOWg4o5/iII3asqY6P61JgAZI+
	 9zlZAVaOzszKS7/pSx5kWE7i1txmwcZnlT0vMWtykW3T836/ROhcBSoXIhjAvuXUcTNoy
	 /xU2/T5LPzA50Yu/m4Om0R3LFdUOovgxsfS40Fw+GgZIyNIZ5wqtwtXxMSda/kmCG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05BC606A330
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0sCrgsy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCMtkIb2295697
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=; b=M68Tu8aDTZuFrOXj
	ffE6t6ushEJjhm+S9rJePe2xdkDovOqW2GGZWBjWjApc4mZDU7TbYb25LFmmdGk8
	Gpd+4nEi1wMEPR6HzuGtidkIgEeh//BlmLvNaaZfsTiGJRx8gRvgXLVuhbKsvbHw
	WCjYvCdb3ppPnG63qTTGdnSiRSDCl1mW6NqGkrJiPtutejZE3e7CIpRp+LULn7SX
	TdG+IgKRCSxTApZJhQdsOrn8+DvrDp9xUBZc1LpsvZR6cy4X+jf3GrdYipMpQjBb
	JEPHrq4PqHsZIb7hEmr9/NpszkWoHEyeRyH2plUGBsru5lGrDWkFgc2zoZRQrT+8
	kKYGYA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55effa881b1so1354641cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117495; x=1797722295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=h0sCrgsyBj1+a82US/XqjedV7UM0fLWIRdyWH+cjZlo+V3f4uFu4OUpCAIYZ0etlar
         nubv+oVxNQWpwEIQSZTCuzEn/Ogmactr4+XFUPHgMc3KFVkXULp1wCdOawVzFrNG5YUQ
         OQKoZDqUl8cb/4vTzvzemj8nLu71z+VvFV5crZbDSgVwAhaWtwd0QfpaNdH9dbW55++U
         dCC+Ql+33VINuwOpz76YxJONlyNrIQ7HOhKzMgk24jXxl3L3wmHd9ejVwM0B/Kl7pHKh
         66mSdpnUQiLGrEwDZvZZaXC6Ii7W0sEQLuefixNN0leWM0eQaq4iRyVx9UVXSC+ile1c
         EC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117495; x=1797722295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
        b=P4EeYa6mv8VNMh9HYTzp2klgVqZ7xzmZSAESH4j3rXJ30zz9U30SzqLxqG+5D3NdGj
         zuJ5JpB9EHu8NbMdPvj5a+ablvTduQ8NqTC/OnddqUQtB3x0eMWqTvXolgFH1NGu3+uf
         //0k7g3xmGERtVRRyYpYNpuMvI8r1h7USIxz3zq1abWIThbWXjcHVS8Qolgq2XXsq75l
         oVTBSMrcdXRxtwsdufjuIBatIOUz/JQagQFjQlFMvukjaAddJ4tMHmkkcgmz7bg7mL9b
         aTKZ3Y7X0sA1GWkjOkSJl5SeXZkGJOX2ekPAFPnKWSCjzIK7cKVBzxzEjogKh/KB8Ac1
         AIMg==
X-Forwarded-Encrypted: i=1; AL+hErGSjI4xd2O2R7/19W7/PeCV1pIMP0xdm6V1QQ4hAA5DNZs87V+5JV5DHvAXrzySzE+sZoN9Fdhv8YM/39Wm@vger.kernel.org
X-Gm-Message-State: APuU4Z8PkkQx+EEeHvYZnyqmjRB7a5yudwWzWOtcbUmRVtT4cL/hKRdw
	97LQW0PFi76oC8WB087nEuVOF4L215L+F9d4la6IUdCFzVUwaP7fNzRLQ/Bk485g/9RFwq4Op8r
	uSpuQv9VDoqMbSiKSnsKFlysoYbkQdiFQsh/XghMdn3PEh+4s/mhCebclpEq5sye5VSYi
X-Gm-Gg: AZFdTZetUeXcPAUKzibSy5Vte6NEnWtl4euL8AycpiER9K3Ck8MbWS27qDQCaC4+aOb
	r65t15eUYq3VeRB32plJTU9m2uaeOVieAEYQFZt8R0iK7welDh6JSYphYSZ4ohcmmNKQHs92Bbo
	2ZQoU2H3zpT1qWFSLx7KKF50cHuwRDHpwjXxEIroullzeZsYcXOnX0Yi8wsv02vHzW9cAfdVism
	FWvKmhtDp2ishsUxyr4ap+o4trIrgU//UVM09HCe7wYYuozwtvqbvOXQJ4MJgUNOzopRA5hIhtg
	wjhuYLbnm+B/U7xvXGlqtpRPv1wGaUuFnq7xRnxqwvM1olmDpWxT/9hCZbrEMibDCx0FD3myQ/W
	dXrobZNSIBnI/GRAKjYfcNvoCaG29SzkB5t6f2RL2UQKh4SkRM6YAWjgM2QAZwQHxvNfIrx2EyL
	P3lRihUJJk/UToYDHbOAReES2a9h7fSkdidXilp2dqh+N84Q7ZbPTSZemOBM5Ubg==
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183481cf.48.1797117494877;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id d75a77b69052e-55eaf3b0393mr37183061cf.48.1797117494373;
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Adam Skladowski <a39.skl@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime resume
Date: Sun, 13 Dec 2026 01:17:39 +0200
Message-ID: <179711279330.3092400.11797639017104903812.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXznJ7DxF3ClQG
 QpKpKGavjb+8/NBb8h5xZgCjSYWFzqQ6BKHTwHkhTIXWB4ZumIl/rvkl0c7cfqxAXD7TONb+S/H
 4CyRAOt5uZwAeDqZNSG/svEoULkQv6vVrfVzjt/vf/0cf5/+dwWSZu0qi5yhaW7LlhyVr4UgYj4
 gra3dmC5EAXd+UNeQxnGf4+G41e/wKSzAJVSz9ngNcaRLyjHXYPassfYKgXN7tuCr/auWiW8+6X
 84s5qT0MWKA0gNh0nqgtB4BDN2WhVxb0MDulOKK2CR8jq/d5Gom9/sAJ05w/xX7ib7of/Nqje9n
 uU1CvDomJO4eBCav/Wv/03O1cE1MyXQT23vCcfOcWLvVROf+cRwJddAFeT8dC8wYu8S2jy/Lbjj
 AIvSYhRY1O14eOmseZ8V6oBdut0vG4bARoQOUodLX32X6TXIGTuik2BwdsOb5lufe3PqJ5d4nC/
 Ed64ThCpW6nNrNsQ8mA==
X-Proofpoint-GUID: VRj15skUmYtwD71xqUbPii6IEoW3O-8Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3FCO/dgAQa+a
 JXJgoAiaSvXdNnAW4pTzt10X1cXgWNAbl0Fg6+x+3IYRSXBN3PImvHvbCflHo2QL9qsnHnZ2JeM
 xAVarf1OHqzMHmO8noZ82UiiOvLD5P8=
X-Proofpoint-ORIG-GUID: VRj15skUmYtwD71xqUbPii6IEoW3O-8Z
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd637 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=JL3phV6UH6-srSLrAPYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied to msm-next, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      https://gitlab.freedesktop.org/lumag/msm/-/commit/10b1f0f5d121

Best regards,
-- 
With best wishes
Dmitry


