Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555683;
	b=TTvksAJiEEz71MgZZF1i/RDN+MxRm9iI/bpJ2Ai9dG7RFkR7yulX7HDCm/xws+tez+O8
	 iVhF2awIyvNKRIV3bCRpidY/mhZ6C8yv/oYQnQ2WGAA4lBbg2tiMBkAmKfiwHrVpy+0qv
	 UZM7/tbLXHIpf7jzAu2k0i83fXHMl/QFku2w/R2JVJ3oaySZaemby6jpzfd0gWp6OeIsq
	 9RrsqeY5tD4RtYUiVkZ4m76Go5hQNJZwXsnPmAT8gCzu8SHBT9T0sMRRcmvXNcnu/Nz62
	 OSm9ZK37Xe4rI8NToM4KVKMjBwF8PKPURq7RywXBRfOERCA+8J9Z0TA06AHC3LVUHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
	b=swnHu5lErAkVem0RBKynchC4HqX7v7wkk25BKOEfJi5tJZ++fSRjir+SeV5WVY2tS4yp
	 lm2L1ZJcOHwinNntnA7DIUJvRSN1SKl3xdyZaiGkXX+0hW5w/rDxa30LfEEcCpcg1CpSw
	 tPKb+GbhR85osaxsWO3voX9Nl7kssSWkIQK7Np1Fc0hDicWBPpMExnFTO95p50ZMwN7ZR
	 aQEp6vLuN6Xkf3KCR481njYdZ2VXzi9Wgw2kppoqW6su1VWF89+uCjyBxci4MhACVEifw
	 b24uLjLUUZF1wEa88s+A+vNpD+Ybbagyfd9qrIDBfzGNriyMY8qNw2QkRMvhpm5pZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57103606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57103606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALQXb1937490
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XcK61PRmVs7cp0k2nqDaL8A8
	gKDnFL8/wyKAOutJYEY=; b=Ia94itdBYJYn4N4imcpufM7fzR41YFfZULRBRcNT
	tFjzXYfiAxcnf2jDyzxLPWVzCVDMLik62aet9Iknma6VI2LvNJeDL/k0PWiEUaF8
	vOpozJqvQHDkl6m9WOqOAjc9M3Bs4iz56BaA1yq4h+AQF8zWSJkM1v0SHjVfdp0/
	zYksbJLab1xc6kTMYodN19WpT8AZmtmz83PthnDuP/LMtpJIvrFejv6AZiodmazD
	ZXVDd1bDliiNdFjog/rWQas6QhE0V+v/4vGVhfml+IRO113quXcDw4NbOKhwRO+E
	jmheHRr7xTuQKoTXrX7MBH2sRmz99IYgM14PD+nfasxV5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3axs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:14:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so268819485a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555680; x=1797160480; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=avYjlFAMesORzLv20HOWoLU/U93eCWQB+LtO/HWKWmyJYK/LPcJPxeghkwa/USXJga
         5knPqe84hrRsCB6o6AxKK4NvlXweiI/1i9F3yo9CQemom4UyvhWXncXZ5SPGpd7H3OxG
         SCmMyMqh18taAXU+Py367OCilcm0nDOxdSBTk4nzxs4gkCw2j75p3smv5A4qIt7NSmq1
         fpEk+Cn3sKHF1CR9C6t+gNwZsBEkKbJE+ex2HbHik2vFpP0zoYlrgahcVPkKa78o40QM
         VrJlUkCcVm7iGjWHmxzjBCuBo6fYxzYgiilOHTTDNoLTQK8KledcHdkschrIXRTmBTQh
         QRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555680; x=1797160480;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=pNYOQoxPsBYx59qvkXQbG1zsFxNP9aLx/QG+7djk14C+thTcoWfvPRUYxZV6+EjRhL
         1wocIc42ZteiOu3xc1Ndi1d9JgMve6q9a++SOfutiGMSG3Ym314G3Kw1zBgK7EWF5arz
         uIgDnJPqZuG1i7+kf/hxb3SzT2T7fLBqW/06jTEFiioAnhvUDvLawrNqC9EHde5gAjKu
         5My2KaIqNliqdu9usgLMku0xKf9W9iIbVPq5NQzULwYY7QCFp4nOb5Diy5X/Igk2pg1C
         By8GulKTQmjlryEEdyXVeOZutCuZAWSjpnOfnqmloUV0S32GG85BD575DGEKKSr1NQXF
         qqHw==
X-Forwarded-Encrypted: i=1; AL+hErGse4TleJ6P/y/945TLWXnIq+xs2eTVL4ZP0Hy4I2SXCxP9IbvfO/kHJswKmIHs0tyOfZxzxSnlEyj5iy1x@vger.kernel.org
X-Gm-Message-State: APuU4Z+ivvdpB96Z8FOu5Ck4GfBJZzVemGF+P1xfqwReC2w5D7gPZcpk
	Lks2sAel7giU/j0QSQ/jmaO0CxriFkCyCR/zsMaCzt53TMMRXXfbaJJOu8THULNvF3Ee22asAjT
	mI7iNsU48X8YHHdftdc5CmsoQezcxjkv/YXRB7J7bhs5V4Ut9MkOaj35849YVMW5ZR+Ru
X-Gm-Gg: AZFdTZdWkRNxFR7W/3Fy8VJU7cXnlN6r79tnsMj60F9JgvjydT6iZ/4uqlBp5swHnWU
	spUCNxVsdx2uSleUQZvz4d+u3AxAlJqpX6CTqVANBMLG8KTAcohcFPHOEwM95io6iwzloErICLx
	WYOvK/qzoQGRWqbUVEoRliurkWWXZdhUoXty1vAUQSBoZpK876rCl5jr4mNCqTPrtNAMJwtjP1L
	O8qh1iMxWzmi9u7eKftGOncVGXREkS5T9tlo9Da8ZWoiMYNmjHCiipK3TB15FkoR1nTCvasG+fv
	z9f8melUnPuxFUWbclG3w8PhBnx+nHZ/c8oCKhVXIEZEwaW/lsAYGUbfTd43nVur1MaufqxfvWD
	UrxJTK6AQqOZjbMKJ+dHpJgCd9ZQYOt62TkDBUhz4RU+QBis5J9KWJXU0IXbcaFQW3OKIuE4wi2
	3Z9ksxy8j2t7Rdc97DYK4Vysa6Sa1FIQRxImjTgNqfMQFwnII5Z1jOeojYbi2I
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103674985a.58.1796555680495;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103672585a.58.1796555680016;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa637dsm2168831e87.75.2026.12.06.03.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:14:37 -0800 (PST)
Date: Sun, 6 Dec 2026 13:14:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: krzk@kernel.org, robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/6] dt-bindings: display/msm: Add SM7250 MDSS
Message-ID: <2nkajkwoccmbisjgpxzivsa3wmnhvuzec2ugjjcopx6cu3ngnh@l4ueysk74azj>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-4-30bdec59d204@brar.si>
 <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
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
In-Reply-To: <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
X-Proofpoint-ORIG-GUID: i3kFzdc1iOS7YP-5ZbwGBILB5hPMHnnH
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1543a1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VWk5luo3V2JT8K_T6cIA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4RK0qcS+rKZU
 lmxKoPz/QH6pI9U3tAe9KqDn8uw7555Sk0+KWvGrj95tazPC8PXkmIIWq1XXgJpdAVElDjBqnxH
 DsGpB8gqXkR8CbDpGausCL/CnYrkx+Ip1R9JEYYO85HnFvTwhbJmtxoPff+zJOYfWHbq+oU6nXu
 3TTVZzhUqjsE0i1xwthldf+zaqlxdlHSGQL/R3zNygIrkX+WVExJeFQ9I0E1uyldhWEGcRh11fD
 v4ldatTHn+1rQFk7wDdOD67wnV/yxvf/KgqVM5Kl+o9WgfgD/uw9UltpQB7ZSkpHC4ngLO4WY2B
 Cb/O5KhgHx+qwnEo7FODv96967NAJfzyAjz3lOqlLqeir9MurXOqLo67vHUZyTpcU+JtpQMaL0C
 T4af1okugB7FFX8gfGPKp0ScxQdc3PBso7hGWnj2mo4b2RRGkJKIRo7XX38HNz95SXbelsMY6sU
 nebP9GdD56lplaEKa9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX++POgp9M8FpF
 xHmYim51RFcs7Iun/rLmMB44YjxU4SkzUds4m2SyYNpqg18OqBaqLze+h1E0IMiWRdQZS2wA3Gb
 6DNDwm8sEWmrcKhCvCLxBQJ4B/toTMY=
X-Proofpoint-GUID: i3kFzdc1iOS7YP-5ZbwGBILB5hPMHnnH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sat, Nov 14, 2026 at 11:17:11AM +0000, Ishu Brar wrote:
> Hi Krzysztof,
> 
> I forgot to carry your Reviewed-by from v2 [1]. Both dsi0_out and
> dsi1_out endpoints are fixed in v3 as you asked, and the tag is in my
> tree for the next revision. Sorry for the noise.
> 
> [1] https://lore.kernel.org/all/20261112-gifted-feathered-ermine-443bae@quoll/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> #from v2

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
