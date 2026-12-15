Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332803;
	b=kskhCTblVBEqf8uFr7tlKiERb3n3k2LarXVvxgjB/+9wQ3NvGKFiNYgoaGOrUi8v0vzf
	 g0uUn+7ooiD7x1S9GDiUvPwkQs8Of20NdSkpKQIsL5yajzsnlybuTVd0W1PsD11tx+jIS
	 VrrVAWPjkXjt4Cd5bPlbprMee++DOaEhfrXNo8cRiKG8sS55TFAMX/wraCH4i0//8iWK7
	 q1MkIUbi7YKiJr7y4eCjtWQAId+9mRnrva+bHcqAuYz6sO6Pr/NZ6AANmpArLWwWL2gNi
	 4iBzM74lNuVz68ijDE9XhHtbhT2Vv8HvtbHw5qGvgtOrrzvpFR5oV50S6uVJk7mcUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
	b=N1MO6Zy/MpGyTggm9VXiaXDyKCoVktLxI51FoeQs2pF3cUkfN649Q+CHNuI7+fCb6yI3
	 lYUnAV1VU5z2bPcX/xKEgtROfiXr9Ra8jIO8gd3/fryBIyeF0vEJVnj7j7R+LMhZHGLn3
	 vsXVs5acTR4i2vDKDzw6jCo03iHQeIHuIwChWzTo15Yewo5Ii5qDpjgqWZzZb6j+Is+oA
	 qduVPchZ3wXwZD7hXy4jldxDq8oGfJzyXbnqFpgcwFwumLRgkb6avm++f3d4uwWcCGC2h
	 K9s6iIGnXfnt4IT3/hfuAYbhH3fmtsxwJob8U9QYbGBDRb+bGOuOsCbImhO99GXtl+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn7Yyzsb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D803606A339
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D803606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn7Yyzsb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAKogN1465320
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=; b=cR7ZzYnYTKDbC4ZP
	sfCk8S8t39kthjYqGNzr4fl3uOjtj7+S22sVDCLeBLfJKPSlvqMPu4pV6wkjkeNm
	tiajTav5tuie9+5y/s7P3e9X+Oz5LjNbPFkI/Ze1hKchBDLb9mSC+04fApHqFgy/
	d0TnbtUu87wAZuQhD/Pucl0EmQGqeIVJBahPYgwMcpF3G4L67cgEOQTnNvHhK+jg
	HGrD//n4WwqlUskEughrDZdqncT7CfalN9HM7GN1/Lyn/U5LYf7PnYBGzi45WTU1
	mIbDpa+odF8gtKxx+m9f3oPR3c/XEl4hd9Qvt81PKe+5ClOaeqkIykYtS8+5/W24
	NognNw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41hrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so10610241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332802; x=1797937602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=Yn7Yyzsbd647TwVdtmjegrHKWhuCz1JYwDSSkq6K3XrEB6DReYM959/eEF9EQGQeQk
         qnzyx5Cq8bhSOMrxnsKQqo4gC+9I8lQA0SuSEfyoyHVvkeJ3rps0wUDK3XKCV3wxBQwB
         I7i9WvCjimkju6KxetxPI37ZhhnoVPZR6rLV1g5W9DyxdDda4YYpxypEleN5GuxxsDuN
         yIuDLtO1kn17mwzEpkWYOHZoCKqZwtMJhSAVY2dkXOdVxLxojQ9t2TPWg2FVwza85uEK
         UcL88vehsKWxePisUUett9c31OTcpnv/0iqL5c9Hih04L1fzO6NOg6xZA3zbnV8/O2y3
         Y8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332802; x=1797937602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=YlwRj9mBHXVHj4MHS+QdISjnXaIH66Qe6eNGq5TR0JGm1xEiECPElVX7yPInHNpR/5
         tQATk8YRumIIlavDdXZaAqMXd16NkD7QZHdH9h3kT9lHls4Q/adbj+2al9fkKXFQoz4w
         RblzgJrrGIUZBAHuCQdI2pEJLzjMHZnZZdvGqVfHXceeTet9MI3TTD+kSvbBLiTDdmdo
         3JKmg2p6cTrHvTXvDm+SFLFYz4IdzX5z0W2BkGRwuNKjDX56rX/fJFs2hVW9tZeSsA1a
         QqPEqTs+sYoaBuvdJ5K96NxWXAYSw8z0L1XriMaC2roWVQSUuK3qBSeNhvOBla5Lru/d
         7AJg==
X-Forwarded-Encrypted: i=1; AL+hErGB3mdMjyIIFllnsiD0v1gWETHv6xeKG8fp5fL2HPnWvT4+F3UsRZ2MB4By8zy6lpvSjXAsFBKx/UDTzvSx@vger.kernel.org
X-Gm-Message-State: AB4q+uFknhYtRTchG7kIqGb5b1V85wGgKCkEI1qQ1j9f6NBO909Dz3ue
	F1yeAh5NyLEaZX7+vehbnuR6Bw1HBHtIFES7C/Kdac2j7CfL1HeD4pt3FdaMlqBA+5f0wdV/PrN
	7U9DvRL1sdLp0lLC4Noqm4sBoyi15ANJCuL4Gs8GI9iHfmGRQ8QzJaxLnBp0BE8hi1PkB
X-Gm-Gg: AZFdTZdJfP060RfisxFLhqlU03LE/Cp0cioU0/WYdTNhdeyntNLxjUDyrxPJX28j/b/
	DTuZb470AmP+HatgJGFEKyQ1y07xubkGQw/7i5ffU4LryA4T06TPzmV0DSkZZ4wyDa00bjHErGk
	w4jpcDQ7IuRsEIdUtSUel2kBfByNm47bZURjZDV7bKNxMM5CbkaQ/6K0+S1/Slvz3ApAr6j21Av
	oJy7eHi9QFHVNCAnV7Y2OOw+wWcu+nxgqaRD11BXc/ABaEXb5uVjIqCPAyKFPXZyrtiEaXflIS3
	khIdRWFLvwFg3IpMt3bZqxjO9thXbPyrrRb/veYCr7sPpig9WyHDZxODDB7QUaR4Syg2sFY99iV
	2iHQwKgDkCeVTN1PsTstodC50zbVOsm9W1rS2qaW58Yh0fl3gHvrTf/U8yFezN6gS+8Z/XI4=
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712279e0c.5.1797332801520;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712258e0c.5.1797332801014;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm46768066b.49.2026.12.15.03.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:06:40 -0800 (PST)
Message-ID: <0efd9e47-2573-4d3b-a8a6-d111eeddab53@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:06:36 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org,
        robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
        mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
        simona@ffwll.ch
References: <20261213102549.870390-1-admin@mswin.me>
 <20261213102549.870390-3-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213102549.870390-3-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211f42 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ib7fw8dQ3y1x-VwMORYA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: oQHygdPNzk0pGNvcS13g5yZSsflgq-JS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX2LJHJE/tdL4n
 QIGo2DMbrH1Q4/7cX2mxxVavrai60T/mYVh8Ol8sslATF0ODzMWvrlmrYTXmwX+suq5MNswHTsK
 q8+QU1/PLg26q1j8cSSS4c/s244DNux6yz4OPtKej9i5PPDonjzEp0qIvv3u632cWzWOOscODPB
 XOw1f1UjBA9Qki5CHgcSeLWJFOe9DBmFE02a3e7ZQIiqnx+uTVhLeA3qxnfdDzzWa3MXXDun4up
 VGswIIjM2vr7l3MFXRuniyCL/xE7Wb0GYvg/k5bV7DC/JV69u3DuOAMuvoGJI2sqOjfocVbMnDY
 UcLiOdMiB31idkELEVXDnkcZ1T0IFOmifXisLroi+HstATuSvEUBXdaCK+zVJpEDkFkA4cLnni6
 3OKXigtY3Eja2dcZhjGfg7StoRioeBO2DkxVLyo/QQe+dHAW91ULpMftoChHY25tRWuaRiooc9y
 fsYi42H7RlnGocYjeKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX+boFT65+M4X1
 9FvE6r40kI0IAkfA43mfvqb8nAPbnkzbhz8RO7PX4wo/KBSNYwm7Q/hF73Sdsne6SQ/yqIGJHpZ
 tSa9UE9VC7aOYP3vVaOyZtuyo2n2jaA=
X-Proofpoint-GUID: oQHygdPNzk0pGNvcS13g5yZSsflgq-JS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/13/26 11:25 AM, Roman Linev wrote:
> The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
> qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
> PHY driver. The downstream SDMshrike description identifies both
> blocks at these addresses as v4.0.
> 
> On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
> the CRTC was active, but the panel displayed noise. Selecting the
> existing SM8150 v4.0 configuration for both PHYs restored readable
> 1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.
> 
> Use the v4.0 compatible on both instances. Leave enablement, supplies
> and the panel description to the board.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.

Please rewrite the commit message, starting with imperatively
stating that the DSI PHY version on SC8180X is v4.0 and then
follow from there.

Move the AI notice under the --- line so it doesn't get pulled
into the git log

Konrad
