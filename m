Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241664;
	b=geGx1Z9TT0n6bbG3MDcXaPvuLKG68jvbCR0UomLNHrFq079QxNbLGCBBQQaYe+xxNIYM
	 WpmEHZgrMNCie5h1CRZWbQ37nPDUJy3kDIGboYxHrinp60u4V3oISA/JwB44jiE/kfCaO
	 G81CNrNHph8DX6f/MDnlUphxQM1ulzcXdzEM8ZUQePv0b6DM1BMOlu3cBUKaZsepQGyPp
	 gUhev1bVP4ohCjAduT456X2/nyaxXvuBZeW31p8Wy6be3rK/PeHZ16JRHTTzgvnmzaxVe
	 g4ne8nACezCmq7FxOrB7odug9w7qp3JQP82PlNObIgLlxPh4kx86x7nckuO/10mO7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
	b=k+lw/hOW/8TIDr3EigJg3BAxaJhe+7/z/FWOFdtUR8Ud2ih/fWxpw2lDwpDd69/njZOy
	 iTxYwcbJSrcy3ii7ztooj8JsorZYQCc2didjJmLozIyYin5RhqzYQskZJKg6YgIWAHFM1
	 BQKQis4PcnEM+CxTHqKrX3qelI3bMw36vRQ30ZrT4X4+hcjsenJg/PLogYkCtpQhxHCx3
	 LYpCZKYu5T/Lztcb3PFoKxw2tSteKSSxOpTcbxpDpWak1gaGwvRNUBaQ6wdrQYs6CSSzs
	 dd3VxnRhcaTZRx6g3dHh0+5KjwazfuGGLKCAnyYZgEtqTm+r8lYaXXj1NDx/NqUr+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB3E606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UtLj1068732
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=; b=knHFHHPyEN5Ke2zK
	f8ZVlirWdX79fba+K3g6K4dAoygOS81LP3owhrF0sW0ptQ6o+1mVAXNCmtlRf2mV
	qRcPVj5O3RDfh61XJHgAVYltWmptTdKoPr3gEbjS11xpO95brjZ1khAYYQUXPP8X
	Rk5UR0n9WQt9LBt9cuHm/HR2QFRww5wXcHfJKcQzFSW1RYu+dIuC6IwHW0tSVao4
	E6avtWnVjd2ciU59bhwjvJCwtaFqsEVn8PCa8D++YH/XHRNrUDyy2EjDWPqfcFNM
	0OuZxixKLYcs6UXIF0UWS+t68bJdW9jSI33vNQwP5EpFR0s5hzpFfr996+6/rH5/
	ybHJWw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt5dmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so10622201cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241662; x=1797846462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=IaFACwl+Mr7BlsnBCEoigkboccZn4Bf4/sIuYprNDwofV2FZP6c7lZlKd4zImv29MX
         lfM9uSgcpqqJIYdQMb23WZ2uZWwpXaq0rr0a8z4H7UlT6+kVCY8/mr+Y2nHojWWuPnaV
         d3NQKQW9q+tiZz9td833zp2xnfUOsnoKZTzeEAxMVdzJ+D0pGeTnftRyKlQJW7DzYvQ/
         7Ir5EnZrhaPHp20YWiKXJzHmpN8QjzLD9zClYM1nQgl53Q2mAJJerBdV3trGJ94l1p3s
         o7CDrJPkh2EgkqJtxWGl4tUDyW+STv47NCpZHyB5v2c1ttlwvlz1dSUToOPTN0i3gyLM
         zhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241662; x=1797846462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=20FHiVACFuzkq+y406ksRVK/1buD2YmrJ88XpLra73k160oUO5i7yLE5xCFp4Wb9+7
         5VZAzqGYHXp7KBClGrdBRuPcABoriUwj4Ik6CmgfATkVi2YcfXt9ytoQ8x2NloJDGU7R
         GzkWiMpGo6wlT1AvfPxKrAgX08KuU2tnBjEE1OmJ4bg4Oqkz3VJCJdXFt8hhxapEYuNs
         9bcPPiE9ov2ZR5bdEaVTMloIyf0y9gVjrc3U9rJK6xroiB4AduWEYfCSoDCdCVn65v3s
         1gWq0cWX9gis7wV5aaxmUt4FSCYnS/04wt1yqIGgJtyEoyEOJszw7xraYocPaqOw+tLN
         BUSA==
X-Gm-Message-State: APuU4Z94KZ5kThfXJl3YChZMwiV0ViT9myNK0dAHH5ZAJhe4LflU7H/W
	dE1seZQS/ifpLxKAb3/7YUd6ln5UKkNvhkjmbeMSpAAZubF0SRuA3ozYZpaE+48Z85fY03TGntv
	IQ10e0cx/9w9GJ1hZOKnSKi+KEPZE6wWyHdgftYTshTmDkLmuwTO2SdztPebzxXkqfGmo
X-Gm-Gg: AZFdTZegQMyOi3MGV6FpyUrfpf7w6n+yxeUo99OFoLOhQ9RgEovYBZhXhpv3WQFXdip
	DN3Hsy2oNB0yRhtovtLOT62BSbLsWxN4f0Gq3CFIKDubJJureDao8aLyhdBsL2IfBqG62GhIVEO
	e7SKuwel5mr4OtIHuLlRhLSq2zx/sHhNMG3KIjaJHw8+uA1VCWMD0YJPGGCoRVNnkXGYx8O7DLf
	OwNu75D3B15UJ6U+GxbvtWG58zLGKgDvCnl/B5hryjPRIr/HyyPglBhZ2SImEak4g/az1lpX2Tu
	WAqCmVBamLNKwfgp0vxmUtYgdWMHlzlwZ8BtvdGprpVL3w83gDWaLAX1N7ZJGSsxme7qj8hA303
	H9ClGnliSj3fJCSy5AFmdwPpUmzH29ZfWKVXnMI4lWCBRz8Na9WfJb2dibzbD0NsXCiCLlX8=
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423311cf.3.1797241661848;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423051cf.3.1797241661506;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fc464sm154994966b.71.2026.12.14.01.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:47:40 -0800 (PST)
Message-ID: <5d32b392-8027-4fbf-bc81-7ff875f67f8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:47:38 +0100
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
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fbb3e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX5XI2UxhAifn9
 8Owo9IaswE9OM7WrZeJdsuaDkwYWLowvP+cO7Z/JdpzWbyziyu8JPsbwMUICMArwOFam6xnVxGP
 7CnpB2IIbI2+e8T5vL1Uz9aEoEToBoePmCdIBASF0s2tCiQ3SmY8D4fiC1tlGbvR5meufSoGI60
 6pgrXEcwAvBqDsgqzrXlHl/uUTxO3GKuP+XGzWQBN2GB7dKAZxn4qeWKaZuALaAEOrLC1n/TOX3
 e6AsmvYpv3dU+taWSWhHt+i6E4qeR8A5BPKp5YI7LxaQJW6bOqwOwgB1A2mwdkAtI1Q89C2gBPD
 hfYJWiNjjsI6H7PVChjyDLTDkTQM4ZzrbxUmk7Wz+3WtK+QtTvvPkxfWEZIJBreal31yV3T0Orl
 LA4ivFxr3HLkFpciGAezdmG+g8YIUWnCLEYxN4LVUTAMgdBiV0+CkzBeYmPdA/KOrok9YUjFOA1
 G0tJ2MhKsHeUGS/ThCw==
X-Proofpoint-GUID: 0Mh4xQB1iMAIOJy3mU5Q4z0CdupNqIGQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXwX1knh5t4sYQ
 c3IAxg1bezgFJdiAwZeyR8uhl1Ie22LpEGtyRIN847biGlb0kRndOhioKLzO7OHPmw3AL9SrBdY
 3HFmQv7RWZp7LUr+u4hSIXxkxtzMOV4=
X-Proofpoint-ORIG-GUID: 0Mh4xQB1iMAIOJy3mU5Q4z0CdupNqIGQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:22 AM, Aditya Choudhury wrote:
> Add the power domains exposed by RPMH in the Qualcomm Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
