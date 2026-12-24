Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106140;
	b=XMg2HrLeYWpTxTgLiSX+Dn4BEovJSL9YKG/wqgRLT8ipWZD2BlbrrqWrwHdGnvURJPOI
	 DgMl/HQp0ELaS5P9sJpZC+asIUSbwxhl6cPVlEnjwhU5LKEe0XiGdGG+Dgo46hNlfsI5V
	 N3b1fkDvYw/M+qmxOOt1ua6l5ogmkzygDQ8W9ZCOIr78A2uW4bIsRHA9WgvkuNmyZsQip
	 pj+JdSE64R0BwhERhZ0Rj2iJ5f+kKvE4f8VM1azbJXgcjEya+Ov5/p7hk2yCWAg7BqZsn
	 rDQ4TPhlfgaagwnuiNOemHr66xJ6uqWOtzcd6nYI2YPSWvwq8snPA8ixWeBZdC/4kHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=P8KTCMNJOfLA2ElTvYKgTnfFwXcj+jsB8H3045LHHhhB6mndokVxlMLSSJi58CoDzeZA
	 SUZK1cIHl1kdyvK9GXqAF67y0GrWHP92jCWUEw+jE26xElaiXsP1LEv72/26RKkfD4a0p
	 8dgy6KB4ACSUBvsc9h6AtaxKShcQCjD/Dho1tGCFM3ibEWNLuQ72NX6ebMvOCuLm7IllC
	 20W/YkeCaR1HTW5DHOwp79afkqeiYuTrmoLFNrkbrNOhe5BhHRkt4aWoNnRF133gmvRB1
	 2SuFNn5OKMqv6nnN98QIjc91tQbmovpjDKlKmzdzb6mikHS95OMRhtL1EqiOk98F2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E19606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Hbn4139613
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:55:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcem7ng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7607efe98so29145005ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=KzPBQGcSALRH7PBBXTNDxq7W3tP3qNp9IxDvTDjobgS8bAkG9WZ6dzs2pEA1ksuOlm
         8CBBB8MUcVTgdDS92BjRBd2teDW2PUmyhtR29HXxI2Fq6Kd16jPH36sj+gFb+KLTYxbU
         AUTH/nmNYsglNEFrvvNqkRGhPOA1uUM2mh8S20UZ8eQjdaVI/0wDKUbASFF21Jkm1Bhw
         Sr3P8djQ4T6TVRXxA/VEqkAYhtAAao3tAWCdzAiV9lKvduYqf43BiPmUIPieW1QRYONk
         I0fvJQcfmTehli874KQMymeGQj+8s94MAtel30KYpNoURh8RJbS2Irx7X1m8FEq+Iuqk
         pEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=C3UJiYlZBfDTBOGQIsC+GrcgZfBm9hbv6PmWn9378uxvI3eF9+cg9afb2OvXP384RO
         VTzh4yp+e5q4aV+cp+b14/fCVb9S1iNw9+J8saw2ctul7HVxKgDlgBf/IVcU/IwhG1hz
         HD4um88j0pCiTQjWhhO91SxIjrGqgtVjlRN/MbS9g+CocPgWSKYW1+EJrObk5N+wMswj
         gCzGSWFSqNCdqPEEVK17AoZHNwao8THDWJ6ApBGYJmsIrk5Hzek5rmi9DwxMe/MGUF50
         ixE3RCO7kf0QN00gyGS5pB2Lv8LMFEPaTbTeakPUXI1Z8c3AucXV1xcBibfKFeZEZi80
         uc1w==
X-Forwarded-Encrypted: i=1; AL+hErHKF4X6YQ5eQONJ04Qizj3PdBQeBVChaV1YBcXdfLkwP0E7RJUNEe6MysXbwbnA/J5nLLAbCsKb9HdRAGGS@vger.kernel.org
X-Gm-Message-State: AB4q+uHPl+RD0o6NRqDE2a2PtSrsW2TV3jUFwGLFzpizxk94wNyqbd2Z
	swNDBfBUcsyOfGPsbrbotQHy7FsR5l8CENIWG0Bju1zoRAqEILplZNHgF9dQE5IQX5FZq3PpQ+m
	51hl8UEdZnZttuiHiztzfLuqSda7UIu94IRRxFfeyOIwC/fd1k2jPPvspWKLfI12wUpEh
X-Gm-Gg: AZFdTZdGy1XJ2fR+9SUTraBo14InuTsorESWQOEA4KMzB/LK+abFZq+x+jk2B/9zIUI
	SQRArntk9J+OZemp8HBla6p0Rvb9j7NxOfwfhP5H1ijY2yiQkuGrWLCM7GD0CzqHtdvcspdhQjt
	hz1exSpnkAlkR2O9w8XLsHKdilMk79VkNcPRgfHphhOXUFiP+VFwViI7weJet8+HqerkadLTVgu
	MIPxF+bNgNDuL8B5NCPRxJK0GXQGQzxjKCUU5sLlsGJ5VWsh0IxUPKN2ZnrCqW/o3ohRqt6XKX0
	sIgReDNh8/9I2XtxHmJtty+eMlX+Y13EDFLentTg/xK7iBq1NxWcz3+nXFBP+FX6ndSPBObXeWV
	kLPWSjXcvCABhOEgdwzwaKu3bE863fZas6DWrHAjlSZYhYlrD6PrJaG68vabgs5BKLOwET771ok
	d01Kf+GhIwH/hp3bryFLw=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283403a91.49.1798106138706;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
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
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: WH4L1cbTwzfsJLIHb8EuhZESjM_VaMMe
X-Proofpoint-GUID: WH4L1cbTwzfsJLIHb8EuhZESjM_VaMMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX3XOA6pEHoo89
 Y24g/BzxHiwykAtvvrt6E5deIub6svNeWxlLPEyPWkEwQpsLV5Nr5efZ1z/arPC1XpzTb3aiRr0
 mBi9xHE6tWHFP+3RBwklE+5xzNlC98M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/GJNTVnesSBa
 p1fZXe55qEIQl2h3wnG3sZVRM8XmoZxeJ9Ku3SUUhHmPU1+32WpTtVckqH4ikbU8Szvpm2hp8PM
 PAssglhZ541pb5Pdzd4/2Dg5DOHH5qukHU2rijtMwYzHOhKTkvWT08wlNwzrzL6mWsKZ4coFQYp
 9E81uhcKYPJ7ApkHxU5jngpqgsWBDm6kJiSEUvAGxfx0b1mH0Dyd32K8TD+nfCVcndmNwAEEYPg
 +6EsHNHb+ksl16pcyI4KoaTv48fIh+O1jZtSlZiLMTrdfTyMEtR2LT+DKru4zKtC5yibcRaPoJo
 pFcCl3UxRgHAoNVFU6ormRozatG/K0MdH0EzpSS7jq5v6K4tERhkuiG6130NH3XYyJchHbe92Ks
 ipal3SKCeZJ891w1W5UGSr92X8kl/IN92oJYAbvRHOA1V/KLqJck/ueueM8uy75cE5vD+92RmDf
 YcmJ8QJPWhhpYwdiYYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
