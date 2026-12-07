Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647664;
	b=Q6zwyjINmtqxZlvdeJPCpNGTKUmuUpwlens7UxoEfXl2npqwmLqZevZg/zxXAY5ABeRz
	 FZpk0uEWJKeehuA3m+PSMOkc+ezWvjCu+FFVO9njBqL7j7ymbGyHcuscJRoKSdHF1TIFI
	 d6K+KK9FOAjg4axWANxM4sd8SN9bnflbouXXStdSUrxhVsmQnmIXeKWHYkrJTTLNA9Zzz
	 ju3eJWW4mwJQiM29qogkJLBsmg34Ao9DsYWO51i9k2nwGJxlNPfvgnGY8v3mZsLbx8WOr
	 7toQmb8vXNMWsxrtbtZOaMjzwjJb+rPOhNwWOHIO5FX2QXk5vc1tqReMQ2uGNyE/CZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
	b=eQLIUC7utr/ebKRl9n1K1nM9qaptHs0nno/YJG7PL1PS6UZiPUgQrwoVIb05lzB8dIAj
	 dWHYdRce0C2ZQqHuSybX92Fj+YZpKcpYCxNkXYspq495ng48S+LpwvfY7Q6SwZVaKzPDs
	 kOqKW5LOFU/uhcx84iN9gq8N4gtCCNVJ+OQtkC7unL/9An6kO2YY0jSh2KeWbngymsAy4
	 ts6VgrlEBJkz9IS6kRnez3/Z9PBRdTDCdl+mxdC6fY7phVqhWXaeKcDthyGCm/7zotpVX
	 ICVlhsm+jbBBLr6EqNUMJ+20mPY5qaD8yvT4kkThujebdTEWUHNfo8QQGLNf1Gl42wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80D5606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arifc3839706
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=; b=YOwklNQQiB+n0S2j
	wYGGpaxLASW0WD2yzleQS//QPKaztTFTQ6YERH4YOnL4YCKc6DpS7zeQRDcjsLMC
	+ReMZr+noI1c9Ht989QeS4Efx1r+S/aCJXP7hOt3ZFNFl76LbkRCNfnwZH6xwee9
	XvmNdN/OTsUUjQsFyTE0MQl4CSD/QT/9hUTJoS+NtmLMmYf+2P2QeaNNfkSiP3io
	X58Y/hrhemBL2SJk3FNFytgYckIoEfawDZ+yt+imfaS22G0tTH+WDpA9i7eZsKMu
	broWVC8oGrhDsIXArxH8+eMksOOIxNsCjtWDAPxO43yz0/vdUq9URZaTKED9uVIN
	H934nw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8d27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:47:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso5661601cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647661; x=1797252461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=Wgjv2Ti98AvO3rX03Gdz8Ekmr6rMStbOxskG3vEoqlXf4paw0PXfuIGG0SmJxGUuTR
         LouVJOzv3cPqEdQOKadJZjFU65DYiPclieWHrIMALANnFR+FK8ncpQp7OQdH3en+CCYX
         XdmyVljLE/Cdtiqi5LjprKfvpHrJPtlZ1KxCVgjlA6szGKhjlwe90pf7MIDtT3T6T+Zu
         yF2XZMr8dS0t/9RI2FjJVmf3YyInirktpgQxFSPsDiM4BMMjPyC2bWx6ctsdEnxQqta9
         e1np3wFwD9EGiD2v/RWKC0heqbwBCuayFs3xRimaVFzn7mBdWrNOoAKUxnhSQ0dmO0S3
         1r8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647661; x=1797252461;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=x/8xygHkd4fvyNeDzEGn5WBEmkpNr8PMBKFetnUfnIza79H5LxAfcsGcMCeMZ74YeX
         eiX1cX3BYBIK1JIghUmPbJb1MvWZM2YQZXDph5tBEDNvGQcjt3sksXK9prAUGrwBc8BM
         j2Glf3Yf3wra4+6JYC7R8hcYzMqcWNmqcJBFQFlckvlcF9JpNiRqAZ54y2L9ZCcfJYLz
         eioxd3mShvhJ8MuwNeYqLkb7AHG2K5g33/mBUSCJsWPlETrK1PFPuHhoQNDUignpMjw6
         curKTkyYqsLatqoPSNtclD8ntiNN10283HeKTgyCoCqs+LPMgjHTBcOEevjAAbj0flmZ
         qemQ==
X-Gm-Message-State: APuU4Z/BLnx14jOJu3Q9sUm5UMSblvdPqx783sWMbCTGpqyZxcXduI4X
	If0dp2Fqrljqp0GxDTOssVRbi1MyTwdmngC41hrwi/lvPCFRLXAI8Qwl1MjvtzYVgeW+eCe1nFA
	OtOSKJiPQHXYUT3NFgyDe3rMgoEGuMoYGdwVDOD0rETma5icAsLyIPThi4/dLpqjHBGjY
X-Gm-Gg: AZFdTZdq+KTkJbgiGXh+47PeRaZ0CVL1FRpBDZkZhBMry/Kr0GyVLLJgcJBfkgbraZy
	WQgiXC/hDjCHwbZ40Txe6bhbiFjzwaKsooMpxVaFytDwXA/AnCX0uRA2AD6urNm9XA2Due2x6gH
	jb7IcmTucI0BLdK550JzKnYZtSRVAlwJ/Vx9gtChX3XscLH/3HYTK4GFQELaXqVbL60BXoqyfWc
	oqw5Wdx203zq1nf8zFVx7V2KpI2KPGAnWLkCfQ46jYA5G37EQncq9lEC5MVp9vvL5qhb2CWGnhw
	Bg880tdUxc/aPR/J4E64B9oHTts597fDWTd2Q7v3Z/wDjIjDCHjY0onVwUtlGAeEe20PhWGJRKq
	rC234N+1ibuS2ONmryvCD8WBnKv6x/Wo/NRGihaJKwWLwJEBAMdht3ZO+R6CvTSUdhBAodg==
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124350231cf.5.1796647661084;
        Mon, 07 Dec 2026 04:47:41 -0800 (PST)
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124349831cf.5.1796647660617;
        Mon, 07 Dec 2026 04:47:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3349013a12.3.2026.12.07.04.47.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:47:39 -0800 (PST)
Message-ID: <ee0cf0f4-0bb8-4b8b-8098-2ef909b85e01@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:47:37 +0100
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
Subject: Re: [PATCH v5 04/11] soc: qcom: ubwc: Add config for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX2uh5bgXRrYvI
 pDQ/ANEAxwxD5vZD7/YxPX5lQOLGu5SFcS2M4ajy1zKrbcNcJAUoRHQVnxx8aPhtHHvBcdjAwOo
 IEOFDd2wpa9yN/u4H+C/jAqPsIvH63h1jUDLpTo3/4n6Izx/clHDERO2FQ5jL8IdZP0pEtS2Yoc
 gmGM8P++UawqcElgQoHePhFAdXok2tfdIbD5kujA6mmy96gMzLvPo3AtCYQ0LArM1htUkPskuPh
 LlNBwiH5MqHHsbaQ3rW2e6mZQ9C/eoD9daXoXuWaK88/JULInZXWhYFKL/l44OlhA1Zh3vVFWfY
 JUCfQph7VmECpCt2DJD4C6c63V6pH3EoQcMYceQQgE1VXrKNpRlwTy7FcqGvT+i4/4LuHrQwecp
 JlU8lchzeNFaxECH1KFIbYidSLvqDtkx/rvILK+Ib+odXgDbQzKzOSL6DbTgO09d80YRmdpgnyB
 UJTetANddRXO5fMvODg==
X-Proofpoint-ORIG-GUID: nDc4QNEhliYKrdx31fB2kVKswTdv7yQV
X-Proofpoint-GUID: nDc4QNEhliYKrdx31fB2kVKswTdv7yQV
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16aaee cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=LMVXKorAoj-YyckZlecA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX8MTxGDlmupSL
 +IyGNfdzIIeG+pJVQrDMEWVv43iEsSUC66hlsgKzya6cL455Wa+4GQD+7kMECsQgLuh5JzyuTwN
 dW0Lc2YA6Kh4Yvjgx1HjzzDjVfmo6bg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) uses UBWC 6.0 with a highest bank bit of 16, like
> Kaanapali. Without an entry, the display subsystem fails to probe on
> Molokai based devices.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
