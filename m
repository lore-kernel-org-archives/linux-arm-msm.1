Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582569;
	b=p0xurTz00FvfOzhTDPi7pUKjziuVVklxkMiEG5tOXbiRC8bB0ly5aN1RhNLnioke6QNk
	 BmhAlESYoD5Yghu3h3SljwglytqEvilbHeY2zl63J96QdoQuOsG32L3mOr/Oz/pX9PqqS
	 X8OAMFOPxAZJ8vKTyOiZ1utqAPlJt4tzkalLDJ0wN9vYCTVgcwx0hy/zm496UXQCX3mHF
	 x6ETJp4aoxvJOXb8EE/FRF42/cV3k6po5/DZDxRxtHTo5jpa8kBchrHnH2zUk37d7TEca
	 0CoJ78LO47SNebTQ3xQyTJLzZCmKr0ET2isndpxPLD1HQUb9bVnMoeTSiYboUEnam8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
	b=lgh712aPwabGbRqrJiMSI4E/vyhZCg92Xt7LLxgBmbng0SKkzYF1zjILVKkLxtabWjkK
	 rFdaKKkQ0onaiecJiW7JqEbcYuayMny5gST0sPf3FZ5XPqSQMagvlB2OtuzpWFNJU+7BV
	 KftFv/a/5+z3dAOzawOaVKeEx/mfF7OKqS+Jd1vIvM1Kt0GN/flGKWEm3q7sFjIoOo86+
	 sx3OX7JDSwWlE++72NO1/DxN6MnCF892OEXhP8cQsklSICHJkYk6CPvRDhv1OWw1FLIt7
	 UKBi5kteqN3MGBRphmtB3hrEnhyZ2LNA3vYlOxgV/skdAfC+8ZBm+2go8pX4gN8dRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pk46/Cv3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B963606A683
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B963606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pk46/Cv3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBfw1837295
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sKC3o5YN0n7LokdpqX+Pmgk
	KHDlA/EVfMCDAySO32Y=; b=mjKC7cPLm+6jQy129Ewf+9beiRbzmN2qM4l4wQGC
	T4wVTVRi/2rdj51aNam096dy9O60IJ0YiYjyPnHtxRzmP87aW2qHkppvEmoO/Rb/
	68fQxiV/mVY8zYbfvxKr5kbiJDQ6G1ZYp+eLZQ9BDch7iberpbzUny8WlqV6QaUz
	Y7NXG1ZUkPBRw4kQA0ZKHjFiVoI1k1WzSxnXo2iI6V5M9Ade+KWT2sRryYZ4FWOt
	KpLGvLyFUpfEamW0+y+vY3+zm18WijE1hEPiVIu0Zly+r4t/w2cj8whOdd27Fhcp
	GC/eNVNpPBqoZ2AfoJ36evnPATy1PfCJgwxf7t537WhWpA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1n8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:29:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so494021385a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582566; x=1798187366; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=Pk46/Cv3DtVxKYDBWMqVnGmRW3+MsAaJ7crZrXXCiC9n4bf9GdCKzkxio70iOdftrR
         8LLlekiQXseoBET4L62AmDg8FppD4npYoXBmWaN6ddUv58NEanPE0DKSkcJndP/slo1a
         bXDyl+3/kmVRhOTxmRKBbhwI/+TH9AbFIJ7nMg2nTh6rhw1nh9dZ1rkIX1qf8h/aCKHz
         +nHJc9brEOhRB6zUaCw1pt3YwsadfNE58FRkurq+BugBmunIHG0FkVF3uqBfn0E4tUBb
         Vqk0Q8qyOSnX8djFpEKuvLVvR0HC9oDUQdSO5diPd/hZJB6L83qFghuTWvbq+u0+t8fa
         LYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582566; x=1798187366;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=IOqMw2UNcFxt1JUrPmhebLqMCx0HPHbhuNiFPy4fsEnrUcC6uxeqqB4m1Us5uiawww
         L3NTC6UFpw0fm0ykO1/WlYNnPAjDb0RHTHe2NYwXimZcFfB+SLaOkViUAHFbm8X9m1xE
         OXZmaFygaATZ6v4m+p0xFNiUrE99CUbbijQA5e6mQfR99oYWUU4+IpRs2GsyuGfvRuDb
         EwQafEx7WpPEyf1fpPiEJ1cIfUGx/9//H7lsrmrI9Xqu3s2mMcYTXKpgbMYvYHk4c2jc
         XlrCrOQPeP7qRBxEOcRpw1cbPftmI7JAtijp30CgP5xnNYTUSrsl2rTGKbLTWS33zIkN
         GPIg==
X-Forwarded-Encrypted: i=1; AL+hErENEkIjnpN9t/jrOpQM7qn/f5Ck1S7JqHsa0vGHOTUoy9TRvcnaRHt17NaGvS434t4rI/1wnW23n51uxgZD@vger.kernel.org
X-Gm-Message-State: AB4q+uEkV8wM07N18YSrNzwnpH8dF93FLXikLznRJRvsz/r5+xIEql+T
	q/ghUTUWssIAoYgrDJVevu6qQWYK7eq9svd1+fGPiN/pS8S/YLbIHJFnrB/kvP5q4yS9LI1jlaV
	0o4P+uFm+qRjhAZnn3KqDSPy3AyXF8PrPuigp8gOSqnJDGuk9z+KPqXBiO66uTRArQTEP
X-Gm-Gg: AZFdTZdzVbHCNXCJdNpjGp6/Oz+9Z3gsKHhci/EQl3vQ1RzOgW7zf75vrpQzNTOOJFj
	mpWV7mnnVCiPBNhEafiOBhunq7OdlYYIV3xO6q9P+5vz9qQmR6NqJoo6YJEIapatxrK1/vFm+4w
	DfrVNTFTFr+S7IKZfICf96T60bU2btfubrKYnAvj6/Cki0fAJmf5kl0kje2UYb7gbsKNlQukasE
	8YsG1g5OJy5vIjhhuu7AeVFgVaaVTWa1NlT34RPqifxafUGLai26r39GVW3+MCB50iR1GleKE4k
	3fdc9ARdz05odSBqrcrQpHVuGy7FtxDIvTeoqv8vN4J3Ot+FnwHXhtfgkBnSnbgsj83f8aJADte
	4DqlLl1EuOXrVFO3AlWvZegRzpnJBsfuABk8V6TCs0pyH2b1u+f6wxQM60zDESHZNCNZ18yjKzS
	Q=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929324185a.31.1797582565483;
        Fri, 18 Dec 2026 00:29:25 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929320285a.31.1797582564896;
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18322050f8f.33.2026.12.18.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Date: Fri, 18 Dec 2026 10:29:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
Message-ID: <5bdvvpzuydclpre7uc3tz7cxygsbpwqpdrxlhtgusdlodvuaxd@u5fwp3pzxevu>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24eee7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2FlszJW/uDQ4
 EdaiZUv9L4owgFi7WRhd60ax5dEyAg2/ThfS+pVg9YpxmTJS9Jg/c7IIlOnJwMfl12X05b9TCN4
 809wml3cQd83dnpc2e5WS+8fRjNRNmFp0uiPXTJB1G4FZhDc1LzIibqDS3A8fz39Lkcp9QNLvXj
 33F0VNvGQXP8z1QJfFTGa87lQ+9unbckBIeTlRRqwNuTWXmV//UX+vuX+BoMUsDqpLifsYieA79
 FkTa+/OO/uaaRpk9ZqT/utcUwm88uOgdYIm4dZLAtot+9ECx90szYzkfi6Jon+Lpt7+WxzHcjPm
 0jMkMaIlbQhBQ890RxHZ0U52t2vokZ/XtuwWFwiyUsIE1XYCTdVS3LAnIksB/lrHJLzgkMdYzST
 V0yPLoxhwD92oRdgUV5XsJORmiUHYa2DMoA1/o9vTfkuGildX0YMCo5w2/WmrJKO3XVoFwkR5Po
 xIusKjDWNAKiKfO2F6A==
X-Proofpoint-ORIG-GUID: Vs4J1-sRrdELTBv-UDQLuLD3VsFApagy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX5FcCsggjWY9C
 OGlzXrRc3aGuPWJ8c/gbXCYwBbbFVJyzVbogrIAc6vQwWo5svVKhvaIACbZ3MwaomPy9Tc1CUIL
 3s5V7nqJt1rWvW+xrDzAmoe67S+z35w=
X-Proofpoint-GUID: Vs4J1-sRrdELTBv-UDQLuLD3VsFApagy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:30, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
