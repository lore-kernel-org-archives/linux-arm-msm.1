Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323425;
	b=Tb4ZYmUYQPj0pHRIpK0wKw2yXzE0BfOxPdO/9mH67Jsh0E5fFgFPqqs4As3rIXEl8DZX
	 Hv+pBZUcXPFLdis/buKwk1tlUpWATD4P4hWvuQBkBz9Ewsr9EKZ3EQ4vmjxY4w21xJ0UV
	 nCyFllKEXE3+ybHuxTEwKZJexQKuKMiU2CRv3vjOSaViLfqNb4jyD+BkjfriJmsIG2Kwg
	 CH6ND7dMfDCm1B3ejCBcfqN8JvRuiMz7U0WLgY2VCTvZxz8elfQ0EavWLcbLDO/kbN5l8
	 Ycdw8BZbQnf2ARGWl4dRwLIhx/cSqu4+qSLG68Jo5qF3k/JWKUPQ0BF2eKEGrrrjspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
	b=1bLizXi7qPZPEjnKvmgebN0YQ3wD8Pq00ArcsO2i0Br/qgekMVRAnuglTu7RchVzzmaA
	 zLN398hRPv1cwd/s83toiu4QE2THISTTFXq0S7tUxWPXuTUdWHNmCDr9FyfMtglGmku6R
	 PHyNZk47kiYprahFjIvQNWVIO/JHmqzI/xddO74x4enrJT/8ao0I0wVqUULsnRpfVd5Z7
	 h5/jQ+h7Iq6nG62hVxxgAhzvG1USADBpi80Y/I6vcAQ8NLtb5pqN4IV7Ie0vUE5VFs3Fm
	 c+HDhvQkzdqzaZxFYV3hU/xTI4La2imvxDZXPYenWk6xS0MoeyDkskxPeoIE3s6tyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A22606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A22606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMcV+CjV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIX7FOxI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G6WG4125709
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=; b=JMcV+CjV0PpikAlA
	9K49+QaVEE7mF0hTeq8x6EIIWQIEN2aRXhj4nmO5cEuW34tiNzNBgc784k3jD5e/
	3kCg7mqAklXueCu77ZeqNkeuzaRO2vshcZUTHxg0tTPL6Km4lELQ/JBSySF57QM3
	tYhI9G8f2Ydv+gpiiAS48lschYIU9DIpy0TQRbcmFvepp9cSE09VJHnFl5iPFBPc
	AK22TBHatMSb1/lNqvYdp5ZDw8MeiUJgdMazPajbohbvXdEX2c54Er72q7A4U2Bs
	y2z0XotWmjWxHWPRz8frlgV8BTjz8bzbtWDaWYNHTpswsw8XSTo3M9vU6l3QpixO
	EW2PBQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1n5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so981991cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323423; x=1797928223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=hIX7FOxIJPQZQ4W2Fd5S1KbP4cZwjBTU82YHNE7VE+FNAvwJU+eFOPh8K6xXvrnSQs
         wQU2d80Dd301ye8KoHwGkz/RT6AjxJcwDYuXnaH0EDhzv0j/d+GCSX0/Lr2nWutll0My
         7b5MDYWNnrc0sLZcO9U9yXzoJZtj53+WXy2YV0zfBoWxegsrpLOlvQGlJY1SLKzRHBRD
         myZ44cvEFzR6NHm42dmqepym0X+Utf4OuTJwlL/IdiZVp8NXwZLs/5/rIQPM8h6f5HCk
         +LaIm9ZFUwx27EKN+w/dle9KGvt8bIKxhBBHWr5LFjm/Yt+7Kiu0wxeoqO7lZ6GwE589
         QZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323423; x=1797928223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lG3BlEPgZSmbWh+L3oM9ZzmIPeSYGFuyWMSdk5ZVoGw=;
        b=N2wyaSEidQor3wE/ZEGyxaVsQDrjru81XkAHAdAD1dqO+HktPli6gL3JFmdKPhF46g
         5eta3x4mft6FXDbkxw0/TVpqvEOXGb5HKCJVdcSQ0HuKslho3HDs5QiXqyXBJ/n/KyeP
         VkWU/LriMsSD2DoKW1q+WlYJBN7gFP25ir1+V7VauG3dOEipT6MFW/jVUqB7JouC8kBX
         N+VgxUTbLpWzso79IhG92nT9YvGu9bj3Y2wuIRs4e4nR3Qm7AVrVp96/mOXIrAs65j9Y
         NHlvsH112pCHqTe/szxB0TRNF3RjXdPuD/tCZK6CoLntGJB4aZ8vOqPLDsXq7K5/k3EM
         D5dA==
X-Forwarded-Encrypted: i=1; AL+hErGsAfAdNnnW1FUOdD6P6f++yJWDei14TEzplgf4EzkRVrj7gEQsqH7e4Ds5KbS/BjdT77YppyZnesa6oFBy@vger.kernel.org
X-Gm-Message-State: APuU4Z+xrAeLqB0stRW9+pLjxt2DXtaCzd0kLsIki+L03QW9EDve47os
	9MoKKPJZPtY9E3QgXPI+rl0RpRzl8ddDI10U/Is+/pBPCuDaFzNXm43+0gsWlbBECwhJbjZX2m+
	9tMVMoZUpSDQjK4YSMqLJ9nc541i22V3/v9qWJNUEqfjJQAIh2ZTNKIodk1E/vvehtAV8
X-Gm-Gg: AZFdTZfie0Yu6XNBjaZyD1G5Q7s08NkIaT7bWNPL7ycrKCviY0aUOvPwr6WSBDurwhH
	m2Fr4KYx/jRo8biRYEV25OBOtKXdqeXKr9jtTDHQMqiZKmFD00q6vAesDTRL6MiLoTP8MbOCnUl
	vOU5f6lhDzfaS6l4OhMGsmkS4qeXVGRU10q77FDP+a+4bnPjUoT/VSqoar1oB2CLFH8NBa02TL0
	wApRczTr9wy9G/rjFD4hZnrfgZZgmtNyKlA97sU9KAgZSH9NQ086c9WHo8cvfehuEv0WKiOcrRU
	9H9LU6oBMOan1wIi1moaQi7RG7MkoDEDYtYmgxo2tP2AM3Aey1Kw/nvZvrDM1OpUjA0S7yZlX1H
	49melAdl4fYD6DkW8Ou88BJfxGAtZQBFaVm7hSOfUf98dnjX8Sk8qT+DK8Inzk/vt27VhK5c=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29958111cf.4.1797323422713;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr29957571cf.4.1797323422097;
        Tue, 15 Dec 2026 00:30:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm31249266b.33.2026.12.15.00.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:30:21 -0800 (PST)
Message-ID: <a5b84b4e-7d75-48a9-806e-b58a101f84f0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:30:18 +0100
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
Subject: Re: [PATCH v5 3/4] arm64: dts: qcom: shikra: add PCIe PHY and
 controller nodes
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-4-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20faa0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ZF63a5qkG-hTuJ-ig8cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: zkwjgp_rHdhw-saWNPFCBBFZtaPjRbEW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0LXDtE/eGbo0
 ruNFd1Pwed+nM6gPnCHNyTlA2CQhIDHbjzaG/m+67DcDQR8bqVTOW9wvSAh6VWXwrYBM5v1KWQm
 RCTgrZIlbsQc0/VO/UbWZe2PnyWixYle3OyyNXWKwvCwKjRJStgZ4o1TPzHJ2VezLBHYg7tv8Q6
 B/2K1BHfFIdQiDjpqqXISUASkwc+DmrVSpxPSKf2GSeJlqPE5qNRPT6uW3nVQw5OyQlDKRuOXLT
 NA8Vq+lCPDho3OD562tJ/i96OTCl3VAuMEgAASwAp/NyMegrX6aKWdUM835Gif74iZeLwKsvXW+
 wOO0VYbyem8v+0zN81gtMiUSy3/gUx1ybqFT/SDdkCOLFqy0xYN3dbcMh5JEso98MLjvE5i9vGL
 Pt/+FlGZcsjHuiShK2M4epSMlGyHKq8TzFpD0Z+v28a6IudcPIfn3Q94OpM8lT5nRHgjW3iZCwf
 wxJ41E/dv9B7X89ncVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX55S5XBZxTPs6
 obXJxDQX5091dodSNyxiNYcdSzzZ8ZM954PWm+LB3+cMU4iXudHrU3J1Jg3gKmoyHfEibvU7CPI
 y0hAwK3yz/nyIcKyOXqa6B+kiRMKUAo=
X-Proofpoint-ORIG-GUID: zkwjgp_rHdhw-saWNPFCBBFZtaPjRbEW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> From: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> 
> Shikra supports a single PCIe instance with a 5 GT/s x1 lane. Add the
> PCIe controller and PHY nodes for this instance.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---

[...]

> +			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
> +				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0x3d00000>;

There's another qword space in the high address space

[...]

> +		};
> +		pcie_phy: phy@45ee000 {

Please keep an \n between nodes, as the file currently does
everywhere else

Konrad
