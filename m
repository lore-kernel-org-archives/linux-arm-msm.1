Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504275;
	b=OCI6TPOL/hm78t4rfbf5J1K8hCiN85Sv6wVbS3LaDcU66J2agjXJgODRfBvUtMEcEq95
	 etJBH2mOC81lRtzfuX+aKny6wrwB3qabj+EQso7cbY+nKqu064jaX/uv2HN+BWzHgPil5
	 Z1kx2DFq88ah8yjIdX2iw/OKNzmjvrgTBJfaAp2c3dPbMC7/BDFW9xrXRxzVQnFJBhWvV
	 vowJCdZbkxhKgkWKq9HI40jYQH+ooBpDq78DnEuP+cHVt9GjTxyNMV4N41PTMDn4Pb/vd
	 KxyVO9Fg0RCMycsx7NDRy4adKaFMUT4xV9/BKIGfkxaaBPI6iOi/x3Pi6B6NnLO4HFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
	b=q/uHQ6Y4V43Nrqe/SJkdPUR7RrDbk/PLexa9FnKldW+UZ/DKGLkPpKCYsJgihG71OHHP
	 5kVD07b0BVQBwxDOxIOHtSDXrYcBbBwUuRIOnkvr+gaF7D/zX8uV+5UQg3rFLRZ8cFtMZ
	 I7vUTCoU+KE17YwIL0xxW3DZIIdXAQKcRTQ/eeegKlk1KV0zDWuFbfE1SVkvodZ07qvfs
	 wlipEK+4ehqKpMa5WkfCgr2uDiZlj3nYqJ3Lh5GAiTIntV+IfxbtRKNE9HT0VmgAFQKsR
	 S/llkWTDTNNUfrRH5FabQMdg1haNEm/mWJpTjsRUHn7Aer9jIzb8cYBLtej9n8RU87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E031D606A6B1
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E031D606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZU3fjiD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hd869Upv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cCOI2944074
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=; b=ZU3fjiD5xW+BrGWs
	vfeNwCBqiEvqXVfdaNsMESUQW+A0bGSCvJquEuCQVoAJkY4ovcFti0wYNmze+iji
	D6vVxN/BYLiVLuZ7WlVJeK7FBbyOLKEr8SjcBuK6wTHnafBUpgsGjhN8UI44olGp
	whNV+fijKCTJ6EUcZOoguWoepRtltlGPPfo5ZVmlef5KSr6WTTy5u/3oc1ijfBLk
	/MOC1A6Ku6dGeCoqGJCYu2I+cftJ0zzgwwRPNcqPRKrV7gT72Vd6/R2zgOWzp3zF
	X3MlKVFKNewRQB0sR/WNwtGtGkxwTUfqx8i8xq0lJsmOuI5v3bq9zu5dStwAxwUK
	Ro7iGw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghqck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:33 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so1241911cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504273; x=1798109073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=Hd869UpvmZAgpWT2TeTR0VNGP2VnASLYRYV9Vd/+GSu+c39u+MEqxK4crJByCEgkWN
         QzuMHDdlsnW2CTUApUTCDYMVzgXcvlkvKar0Ol4gZPj4c3g1jtnDknTjZxT9qK4r5swD
         R8umhMYX9l6K9tE1beE8Y3QIU5rN29sFV2oBbGiPYSxfs+JekBVe56iT3lJvR8lCPfqi
         Nd+55tEIX55rnCx9MWME9ZDSMaN2sm2wqzaVDNk08yJ7A0MrDrC9OXHo01KJlrWOlGPs
         bvdiRbYM6SQowZjk50jDQSOlTP12r0aSex3hK0gBvxByGFJ+bvaIeOIe7IJ07vf81J5Y
         Fz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504273; x=1798109073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd5DmV8dDQoHTH0HsoM9BlLo6NbPKHg0aj8L5JkqEpg=;
        b=Sapc3msaCoJD9WSPeL+2XjZbbzkfR4PeeNEHIr3Kp1AMk/11EVY2c2Dq0hWmcZNB3H
         IQA78LAY7qHGrTRwLnh28ucG/0SHtYIaI4y0cImuz+hF6G51OOZ3k0n2d6Oq0NetZNtk
         Bnjv+1R3UsYA/JPyRwZmLZ2VxvegsBtc0MRvQAmC50Umx+9pySui3QeajUg3Ulh48ybR
         NKa4aYTd57MQy6ctuoGF8QOljX6o4NpzlddkAvzeEtofw1MRvid+AP7bwwEEdFC9mZfe
         LhlR8TChdjK5AO44c6rbWuAaHdBUzpE6D6f/6G5erA5AxQ3Ft0B9uJSyLvBizFEzwYO7
         39QA==
X-Gm-Message-State: AB4q+uG0x0xOOQGA10QTOdwpqEPz+AiUytiKo1B8M57x5X0pDY9LIAb1
	pVEpK5eiTcDU2LkB5RLU1/tYaNVU2qS8jZd5+aUhmoa4kan1VO/a6YOK4zALV6sZdb/+RgKOTW3
	jFHkcxQ44IlWT4Gb3nWnvT8V3PSngSVnvIZZz7thsi+hCZEDrcCdSYl10CSzJnp/30yPu
X-Gm-Gg: AZFdTZfT31/G9f4panhU9k9pxEKAxJQRWK8u19qiHdQC4yhAwCIZ+VPsZ14wkG/Ncn9
	PB4cdXcD+PW+Gt7MepidzQ0YKRgr+lW4803kLrTX4HC3QouEIuu0Wd1yjIOlDwAEmnR13J8wnEJ
	UYjeYyxvgMxEdCPulW+VmnsHkqrJ3ig1jsjLTNxUl9qY/qod5bpwkgqcdKktgcTcy8nl9/3XS8Y
	Qf2Zf2J9/8v/i+vCh39Rxns3OmPHHB+03c86XGKERIydNlpIKm6Bw2jho/9stNH/EGPs3girIUy
	4PvLolJBy/jlTimEZuiBLCrbCSUvEJs/POtuVhV1j/ckoNxEPxDr7+xZJTnLpdzyRpgm1+c+PWt
	ikskAuKpv3ZGT1OP59ZBjSCHPIL0n9JE6iJAae4oJxOoXp3pFh4O0PlPlSGwV5JYk7FdyhBY5Qv
	PkM8gWkw==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139791cf.1.1797504272972;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr19139601cf.1.1797504272496;
        Thu, 17 Dec 2026 02:44:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm156603366b.38.2026.12.17.02.44.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:31 -0800 (PST)
Message-ID: <2f6bdc5d-1392-46b2-9652-90045edaa3f9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:29 +0100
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MiJoxGVAbTJbJ1GUHTT3l7tFando3got
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/hjCrbZS3fc0
 lTy+AP2Qu68j4GAw14rJaiYjMJodKMsvMr0ET6Bb6rT6TABbxIEB2sjpXO2++9YVYQTuu9NHMj0
 2/jkE7CM7H6DavlaWmOvA1OkVdxo28Fm8j37qdatIR4tj+/WfiqgAaOp8L92Au3JDKR8rgM4Ijd
 5ql9fRO6DEAd6WkKBWB5ns4rX9Twwguck+1TRmIGWM6pnfXsu9CPDwS+Vmh0cn8JygGoGNLTLnX
 /Fe4aXPFNZfaUyCfWwvD/PTyh0J92QmchSo7jjgpYIcf3JNqVCZRMMSJLabWFKF8NxlEF2XyWTR
 iselE8kb/oUfYefS5o4W43tpA7xfm92/NhbpfgGRCGXZr1nskeyQ4lzOWSisalmw9k9TDATee+0
 EEhCBD+yIHRu8uy+zGRWZNzcYoDoZtlJ515+N2CyFKIBi1h6nvaTEGyxmovEBXehSz+rCloC+TJ
 IxMtNv8IT4FkmLg7GHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4F5a1UfgZStk
 bq0nI5Pls9wZ4UfJueor8mtsgTwim97iBA6nyHEEFcv0e3uxaGXcIKzhLOzbYpaSvWfPMnEN0yL
 e7mI1xwFtYm9w8oVhmsKOtCowt0gRz0=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23bd11 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ZdMCpvQQgU_NcFpz1zUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: MiJoxGVAbTJbJ1GUHTT3l7tFando3got
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
