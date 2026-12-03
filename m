Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299099;
	b=oixKL5GQJRVJTLu8O9eAfOwuYrbPLec7HZ/rbH0VJXIShtFlBGlFJeDY0aoimvsAuJY1
	 hzelEaW59l3ZA/e5KHNNrK+ud57Fe5TrY5+zoQ7WCItm0fiehH6+iz+JO2lMRFWq+YIIe
	 hB0z4H0rV85v6kpCA6W0e1Ipnl+W0P5K0Y+U89huQ+Y3wUv6CrUmGdQZ4qea73E5U+CfM
	 WpBLi72Nb1DS932KsKditqS8+YexXtX7F/6AP/BE+bhVC7E9KKHM1CwIz/jkBEo9DJyA/
	 0MNgL72AGO+JxeSbIuwZ4VH7gyxoVrqeEHvB4Ql1p5B/5fr+3L/KAlCmZZt1LHlpCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
	b=4/zDEwD43ZtPdnoqrvSQf+DGWCUCmahKOiEhdrHc2Kcgx4Ve1X6IiLx3K4IOcCO1nAn0
	 DfLff1k/McxtS7jq/nKtve4Wz14+oIW0ZFxj09XgUc2mE70TyCHJ+FEJaUaTf4cAp8WnS
	 cfYzs+zHpHUm9HOovijimOCrxbjXT40ui8w+EHZnmjWB9Q3JiOOryg+asjRpL0yCDzFq7
	 M4uCw18AIITFrHMdELDXEJxenBSlC+jf4juMsHFax2tRjSLl9+2pxyRTbBRt7q0Rla+3d
	 qIz/X6K4zS49RWwhO1xiL4HMX3hGE1rTQyArqJLY0XW+Lwdm+i9odGNVu6VB2SgO2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2CD606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 11:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XMr3q06D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNSSBj5R
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGab83324022
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 11:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=; b=XMr3q06D0QlgRLtR
	BIBhtSu8ldShbWy+RX0JCSZ/35MFkYICvWkY4lv5diKw5B7fwbQOLkmhd0xGTiYG
	mrfvkbW/+QMEqmsgtJ9hE5p54ojSEe8gXTDvv1DwdD/rbKJUeuuw3Dk9I7Ge16Cg
	KQj6JJoRwSfoYhi0ptFcqy0z1xHKE39FKifLFaf2omRxkiQh8FbYq7HH8IINFHLW
	FnKezkLvsU/8Usa9MgcoP/ISfU1fHBfMjb4564aSuksFAX/qLL6xZaC0QJMYdrVN
	KaObMwAgghPt7okeQqiFnVfugUcUQ1vIXJ5uSG7Qu9m7rUPEi5c6PNTMLWyfsYes
	sAT5Og==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79qff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:58:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso37491841cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 03:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299097; x=1796903897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=VNSSBj5RbpfKeQZ29NyquPcvi7I/TBM64FJ7QIoJasU/BM3OsvZxwcdVy1o0JCYQuX
         4cjJQ/jh4oRP49fYufGN7s1u14ptuz5oBEbUFHGASKl7zb+BsH/dkSZFIKwsAIoc6o4X
         tsDBSnX2amS7pwhmWERpzcrqgaNWVMJkdVNxyW7KasR8a7XryVxwj3ch9vJFkZeD7Vn8
         auJRyxmoz9xjXo5C4dGQP5+CrolFqzKq4F6gZPGCNgo9F2B4hxIkiJhzxd2+XHBzT9xo
         0J1Qf/jF/K7fJF9IjUK7PNSfexvLQgW5yXsoosEdp6iGsqh+tUi6bTyGvEggHjPGRqFo
         gSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299097; x=1796903897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O0KKWITiO93uILY8MavFv/OoAq3f3jS/aPaTIecTMU=;
        b=jvcnAEU9rHdLqLd4Vfldv6ClPf6its4FwVd6wLq1Pbh1/xmGC3ukyRVnUz9qcoMau8
         PHX0P2s7y+RB9Tbvjz9i5UepumyjwtJp21ZkAN5/p5mvvWZT26yUjDPoqD/WWzybk6xq
         DEbZuPcdHVz4xaF3hsw+YKm1w80ikTZody14LBIX2veR7XInyWgMMGIVT8V4AScPFqlM
         ikV5fgWCX2SZekAGvhPD1kSsIh20ddQ0qSYz3kdZZzod5mKC+c9cU3xaDSurYSoX8wOB
         oPMki56O+TK5U4HPfYqqErayf2SFkNXpsifuwBY/Boe20PpRWSaNCfVh2aul1Zf6JTFP
         WAdQ==
X-Gm-Message-State: APuU4Z8a1PuaKAGFBB3BqIAbq2l+ODNJlFG7Gg/QybmMPq6guc9IpXEf
	JpzS7rsrxJXPYsnkULsxPmzoN02I6wUDpc7AJE1Fb8AU1y7/sTLpgvFIq5DVKy2e5R0t62J5d2Z
	Q7bLej5VRnGT0BsJQmGdxvV4O/nppOeELGqb4v3z82iRryNgE1eZG4AUAG+z4H0M8QTiA
X-Gm-Gg: AZFdTZd4S0RfQT5HnO1jgxMEMN3Dczqg6rNCPbu3ZuuIZ1AvSRE1X6NDkbitnT8Cq6J
	u3cVSeC8HjgDh0xK3sjg7t/mEvU92iHmuFzLD4JNHEe0knv0JjscnB7Vae2FdsypKo01Q801mKY
	0BFH756k89lMyldTz56OcdGR8BIhgyrJWwYuhGlCBGK7Hi0fhOfKYUr//U6U0JWM/x43s3piglI
	hW8XABxr9TucKngw0akdtdTL+69Yn8Iy2PHj5K30WAZm7y2nzMt4E8rhiMbiaUQoacIST3oBjd0
	NgtcB7GeVhQJJ7uURX5MB5mB9jwyJuPxMjF9zapR1Lz5atn00qMR5LIFLurnKX6pv7Gj0Zm7Mtv
	dseqLfOq4QA0ZwYo4njAtrSAgOabELOmF8yciTFLXXvhKxBuJzYRsWa1UnaIupmRzystqRA==
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31773296d6.2.1796299097386;
        Thu, 03 Dec 2026 03:58:17 -0800 (PST)
X-Received: by 2002:a05:6214:ccd:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921d69ce59bmr31772826d6.2.1796299096869;
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcab2497b2sm291341a12.6.2026.12.03.03.58.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:58:16 -0800 (PST)
Message-ID: <651f651a-a5f2-446e-beec-0cda3aa6c5ee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:13 +0100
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
Subject: Re: [PATCH RESEND v3 2/2] clk: qcom: Add SM7250 graphics clock
 controller driver
To: patches@brar.si, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Imran Shaik <quic_imrashai@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
 <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-gpucc-sm7250-v3-2-df68449f0e36@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX06goAoqoPecN
 skzqRT5g+qRAml8i937EPkei8H+nHo/APflcHNiWtVaYwzljOq6kz86uXRIaUCm/dRHu1iTJ712
 snbsnkbj/jLbIgqXMUmBtj1Hi8ywkxX6vWxOOLCTSW0APcAfUf1KaDoi0LpUa0HhtH4JIxkF9nn
 3kfIsITuJAatFRrMBOzX7wPtqs+OAys+wHSy9wGsMcPPoEehiaw/Y107vk35strikx3ZtOL0uyg
 8XU6XElhSMLQISXV0fojcRThjHaBTI8rXjaBdk5PuMxmmHQ0TLbr7CCEUkoySe+5ysqnpZqd88u
 4OlEummnhKfGoIsIpmro6QLGtZTUZQi2bmalqCaYyUeq5yecnsH/iNrmkiBcIl8cSiUyLS52NCD
 qkR4hfJGXjfaYBYFOX7MH6a+EvXlWPhHajJEvv03+GobqC2U76OpQQ0fV0ugx0GzJO1HPlPGULy
 +BAWzYTcIZqElFAQAeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXxNt87iv2X2i0
 Jm4bnuAn49I1fzEay2qBBHwTMaE6KPT9gCwtuOUQ1NMj0Bgz67XGfAM41TXzqkwcHLO0uKC7Ctc
 fqy74WLjVAiylGXm0nzOBS0bE3ywNec=
X-Proofpoint-ORIG-GUID: EaQK5RCYg09dhX6PTunRBKTjchgEn1Uc
X-Proofpoint-GUID: EaQK5RCYg09dhX6PTunRBKTjchgEn1Uc
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11595a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xljH8BPAhW2nnAZQtf8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030047

On 11/16/26 7:21 AM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Add a driver for the graphics clock controller of the Qualcomm SM7250
> SoC (Snapdragon 765/765G/768G). It provides the GMU clock and its PLL,
> the GPU CX and GX power domains, and the GPU SMMU vote clock. The layout
> follows the SM8250 driver, since both use a Lucid PLL and the same GMU
> clock setup; the PLL settings, frequency table, register offsets and
> GDSC data come from the downstream driver of the platform.
> 
> Tested on a OnePlus Nord: the controller probes and provides the clocks and
> power domains for the Adreno 620 GPU.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
