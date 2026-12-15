Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323504;
	b=hWTQMbG9q4D+wXuDKf/CjQeEFx9BtKRc0dTaubXOzp7AxluNcsHjfo+UncPjS9SjHESi
	 D5ZABZNCguQk0SDDaaLLf3qPgWVuJiZ65GOKhJ6KAaa+nLw8dwNm7rgZ1b/lbE2U9QAC3
	 EghCqU5qvTPdJGdBny0hmpKRM2CJE+RUKQt+QbZQieE/HM++4jy+A4cC0sqSW2bs19jDh
	 ONuJ39UMWcGKIWELoB6uwzwpQY19MRAkn0CSYmcAqwiaKKAK06BxEV+w5o4vwx2nsONll
	 ErhmQyCfNQEjHAffFrSGnmZiuNQiC7nQUbnGc7QT8ZCg61ZEhShmdsgXhr4s4sbMrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
	b=ryYb9fUiSxqixBYQD1A1sxkgKs3mlN3FHo4qck29ibsnuYp+NfbwAYkoz0HsrkQ4C6kg
	 9/npAnWE8BAHiaObg57zBVfb4aN+SCRiv+qSPHwbXtVGZZVU6zVAB5pf/z5/eOQoAw+ep
	 xIDHqDNOwn/Hcr9ULDiRP2qwgduYrHQfWnSJTY9ro/ZB269QtvTY89M13sTD4qVlYBWzR
	 nwS92YsFSyoaGvBhFooJ7ZzIsEwVeJrPf96WGIyndhD+ZDNFgmc+RbSnW3h3tYj3YoI0V
	 uaj73fWJZA9xSaZLPwWh9LPDP/YLnnE8+c4/u+7skvYggS9eAsA9hxcU71yqPfB3P5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790C3606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790C3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTY8yDEs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G9LU4125761
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=; b=Jo6qhziu79O50YqS
	ZE9vfqt5Gaf5zvcrZIez31cnXoeA3mCwOWEwjSsBNcNMQ4NdbmethzcySyHkW1EG
	P6U3qDnCatTNQuKhFUzVD0DJFHHv2OoMmsjRAEpko/mfvW3XF95UQGK1WD0zLnXB
	uLL4i9A+U0ao0vpYfDsewKSsTY+xlhjF3UR9mmjAiLq7SY/OZtQ4h0Y9K55boBkn
	dUBF6nFCcbYa4qUkGHwNgMrZB9Rl8LcC8bLsxlYlOXFnzhDQtRihlxF7MS9v0Ill
	n8K4cSvTbr13fiuQa/eE9fAASWjOZ3fQm//AmTK8RkqJ2NLVqxMHWwl34j9gKZlF
	er7vnQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1nbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-73a1cf1638fso9996137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323503; x=1797928303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=dTY8yDEsgdC6J6l3mlB8PKGNNhPXNE1LHDeiIDB4nm9Q4FzitFl8q3to2Fe36rIkQ7
         6GrC6WuVi2XYRuGp0cpLMNMTRzfHwf2DfWD1rs86ziR28Xku1kwfxyC2cMPlW93vVAff
         1kGdSZNm98jSKkl8jxjVwc4d2TJMp00dQnaEoYjVOalTSAxm96qiuC+KVydO4f2lRsHD
         98xdAyQxO4HhZPKHGSBFSyVJFvEvrlOftLVhKBxU1BFiclFrAhaSSm7Tc961G8yDg8g7
         5OBwKdxSvuNctBxDUpBR3wQNbLfVbI+6Zxq6pXEehRchAY8wPj446CTxBoqfz0Eg/OJG
         FIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323503; x=1797928303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=Vc3OPSR+n83uPYfdhmQsF2tVS1sBze9Gjuwarob21w8ZNz87boIDoN2NkedvhK75q4
         qBQE052A2EIfNULBy9VAratlvcCgM7uXvJ6RX7bFyfgw6b1IYxriAYJIy9zVits+HZW8
         tu4PFtwGF9B6LNVn7CSLmG7PdbY6FF0NvQXdSC/953elGeVs1Ca537Wu9PadlX49fC7l
         s6zhNGcwV+uxRuWvDcC+coM3c2fWXO4bE1nywyEyVA45sL3wzkfx6d6tVrjyxPXlzlvK
         DxXFVbqHTFT7e94SHVB8DOXVFvfqTwU5BIM7XeU2Sec840wZtitO4QCzq6FBJVKF9z4a
         lPOA==
X-Forwarded-Encrypted: i=1; AL+hErF4Sb621NBoIhufceuOMuBhjWwfxAwQz1MOwmJfAkhTcA5NZgZO8HMDAInmLrZeEUA1LMIGqO0qYSuUlNMC@vger.kernel.org
X-Gm-Message-State: AB4q+uHypK7yHtn0zqwEFrG91xB0L5Y2V0/+aAjtJlSJIrfEkf2Vfmmd
	3IQ41WfsgcPBvjHZu8TxUfRy9HWYrI483g9CpJRSR2oP1yGOyBD8ibLKYrz9u9XkcZOaGThYX+A
	pawzsd+t4yhFzfADAgCB3n9G0joT0mrSod3OOgjDFKAv1Mr9Gkeyob4C3i2zwQigpuRPNRzDSEj
	4n
X-Gm-Gg: AZFdTZdkXe/Ur0+DFaFwgR2bOIERdMX83kapl4IY66AxL+/iLNnvQ/nBszg42Tbhlkm
	YhhFshQy8nBvLgAtptRM3KFgeOO+WcdAK/U9ZmJKN4eaaBvPVuSh/+fwjRrkRDPg8Hjs7Q6wWbW
	ljaJyCDg/oJAMn8udubcgnAbqSOvyj2UgxkNpMPsPwqbRFdItwk+orM+k9T9sAKgRLKbTKdcfaX
	4YmgfjJiuBzzotaD/KsomZ2kKjyMzbj7c5g3x53394loTMHCVC+AWUxGKtpF7uGW/BJgE02jU9a
	r1j9YR2gApevQRSwUfc+z2qlOECK3xqls4t1cy4Uodq3q82QhiTW+9XiiOZmZJaSZZEi0hXZkdh
	5FDFFQfYIomyeI6AF/Wp/ywz8Y8pRusJgT+4EnDLGdO/8KjjuT45QQO07iNk19dLQjeQheY0=
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355792137.1.1797323502632;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355777137.1.1797323502220;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm457590a12.23.2026.12.15.00.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:31:40 -0800 (PST)
Message-ID: <35060222-90ce-4c7b-bf48-5b939bd61ad7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v5 4/4] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and
 Bluetooth overlay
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
 <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20faef cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=m0GooqhY6AUxzO5ot4wA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: -LmjCnm5Tb3M1d4B6rWw87ta7bGlqMkF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4cTU1GrCTfI3
 UzEzndNGrqUPsywBhjoGXxdocvturFJ7cyqHdEt+EFcyvabX+a80imLo5WOf4ekgeCUSEK7cd1K
 K4h2Mg4IAq6t/CjpYYnLN9HiH5kva5zoIaE/31lLW73YTkbQFuh3A8CXfOl4vyq2UacPUHqs2dH
 oWCyxgHF+whNOIon8yZ+pE0h6jg37JPOoP7OLnG+TYgnLI/x4j5jHpDU1J3JI98Hc68Wx1iEEVI
 jjJntT8lvTeiYhAjqpqRcHA0OCRnoaTUjwY9bT1Jv4ftfLQYHn+yZ2ts9/XPUZ4LIa0Tqiu/6A1
 G1Z4aRQ9lnD33bgYS805FgLCBFdGLauF2w7a+pSq7uLa9HpbQ5bGqMIfR71xFbgEkIkpXBBSPEG
 sr9GzIxWkAk3us+64oEG+TGQVl7hVUO+Df4TW78yyK44pABTvenKJWysRoiPMZHMhcyE2IvaW+3
 6VQP54gV6hh/ES6NS0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+xrJ1CiO3ImX
 W9PGLm1nzpw8x5mT84saOOntQLv/QQvmxE6dWymVUPwas9EpYszi3l1tfQF2CH962pjsjvEQPUn
 doMYIsJWGJiLufeQLoksFnscre48Qe4=
X-Proofpoint-ORIG-GUID: -LmjCnm5Tb3M1d4B6rWw87ta7bGlqMkF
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
> Add an overlay for M.2 Key-E Wi-Fi and Bluetooth modules on the
> Qualcomm Shikra IQS EVK.
> 
> The Shikra product design supports either the onboard Apache WCN3988
> path or the M.2 HSP Cologne path at a time. The overlay describes the
> board after hardware rework selects the M.2 path. Disable the inherited
> onboard Wi-Fi and Bluetooth nodes when this overlay is selected.

You can keep resending patches all you want, but if you keep
ignoring comments, they simply won't be merged.

https://lore.kernel.org/linux-arm-msm/3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6/

Konrad
