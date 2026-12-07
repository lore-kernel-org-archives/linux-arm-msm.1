Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643622;
	b=PwoIcAu0eG2dOmOSEzJyEp+q6LgG8/ccNd+XH40HePeaY+kpX8yHcXA8595qm7Se9NEb
	 qDe8fEsxS2akpAJH5hzqNNOdTGkydG4Cl9wA5YjFXWVtR1fhTpngcZXKgCt3PqRdgzP2o
	 efWO1te+Cls93iJnM5qwvPO9No6VyGDuCIavtoqMd1Ev6DHTeoAUaMrmVFK8LxowGJ91W
	 pXNpSWJljJTnvCOX1nFQ/xV5w59Cw9vwpLIHqBr7a7peUYNkwYcoeBxhGmquEjuQkea4O
	 bK6nnz9Aq+IJ2q1coOZpPMPj/qIRnP5YQSGYqA0/bRwxo9j/I5pNfE311spxZgPS31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
	b=SjZCCzZ/v8kWp664QHBJ7I7CbA2EQPBqiAjfAJDAwt5qv/EmSafkWk4JrgCH76ZqE18C
	 SgFvLsGWJVf9ZMebMNJBARA95RoVFiUHtAWV60ADhisDvhHhtNuCFCVyvLpjNqCGB7in6
	 Sy4bVj8R9KmvJSu6UVfCTRMzxO1QfNj+nA1SqeEA/6OQ60YvTOuMh5aB08PcGDvpjSc4x
	 n4Bn23OXNHxY8z1rb1+1WoA+tzn76rtsX7S1nfGhfK8qJswDfsNQ6HUGrdljSvz+SGQ2x
	 w53a7uVhsDQ6fURPFxowV/h63cQAizgBJMCgxTcF8pVkdoRIXana2WfWm7/2MsYbz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF12606A699
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF12606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBfd2404885
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:40:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=; b=BR72dcW3pAD3BWU1
	co4kdOB9nw2XylXoXMxKFedcYCs2K5iU9+x9mnNSvLdgJW/28gaWi+TDstxiQKmb
	ikucB/PjbZeyiLaVTRRdU2dYz5UlBfVMVxBoBdH/P0lKSQTs+CDIZTyeNTYklFlR
	0iXYVK7IuXZwKqkdXK3zoWt40fzF8ATXrqKBEcY1wBQYz7r2i6lh+wOQCMAlZ9kg
	05xzx8A/cnWQNBLdg0q4UgsCCqk3Oet3Uw13pwrB7Cbv3f6RfiFNfScl3rmBNW6I
	u3c9CBA2/FvwMBY4ww2bHUU158dQWKoI15SfyOao4dBGmIwHnymJ3dqcKDCuCf09
	CHAJMg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sh33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:40:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso6302091cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643620; x=1797248420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=cBkY2LAxmV2G9UyCp3DYi0az3xOUoJBkGDAIuEpo8LeqPwSR0IfwGgPilKlSwygRn5
         ln46AFKw1iJh0FWs0kmVeoI3xt6sC2K+lB3m4lylVpg7ICtmOj30jylPDILOUhniCOqk
         BZOp9xm6BWRcpJzQv3EbCEOPiSLmYKKARMytSerJStMEtVKF1ZX+9hKnLdU4WRPmS4Gs
         qD3BqXcIv6UEwcFFhvpY9eI2eV/V+vhDGLXJkwVgMc4JRM02r5iCuvEQIH5vwN3tySzb
         UJAguKf3WVoVkZe0+qHbJrcCqLK2SHeF72jeJHLpF5GAqyQUhk40VMSesgUIfwKpYgVb
         AUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643620; x=1797248420;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=lPTHciKoxqfD1aiJiIxRn2DEgW7ADFXDTw3G2AvINXKjxRWUgxOZ9ML/dOv1wAxwYA
         hIZCxZHUQB5kkeHaEAGj5aZbYyBtarsH9OwlHV/marrdEngmyzReXlc/2AKw5UJcpcer
         /nAU5ycqBIK+8+wLafipQxBpwYFJtkscpgauU7+9KYwWq7/y/eUwEM+O24Pz1cFbmmHy
         q4cMo7pRzkR5NBLIr2sMo8fAg21TDLSNHvzeUeZBRchKWua43D1n+i+pCo7GuBti72g6
         7ZSnPiq0dL5tBF2ZqtxdL6ZWHfd+sxIRxvk5PcJtx5pUlyI651XJ6vaegUpa7+C8hnJj
         KI4g==
X-Forwarded-Encrypted: i=1; AL+hErGi7lZLMqNZ+QpHOY674G1vuJyDgMQwpeCwQPX4rwVgdpWUmWz3Fxo84kl+MEJLw/aZh2uv5NtBMIx7W+QX@vger.kernel.org
X-Gm-Message-State: APuU4Z/drvmayJHFkwkSzGgyz55d6kWJ3ql7YEbKUXz4rKxijYe0KqZf
	KjzsSTSNlgdT/vxlax7llpG41bJNK6gwgNFBvZH9ywO5vkon63RZoAWnKFBhtaQX67rH+kH25uc
	jHoWDd00O2Xy17zsTqXvERu/yiCHrV6JeiwuWPsWj06Ctiqyl+dZ8RdSNHjWntcb+eI4t
X-Gm-Gg: AZFdTZcOpnHIQV6xribgmBCOc0JJvPDg2mKsmSiy/zpA850atjl6e5JP85kuvccWEvy
	TQVREclkxLlviTlOa3QR13L8ZWwyGvcweg6z4LsFkOcSOewcNyKN4D5Mq5tiQKrfHbFKV6zGwyB
	A4FjMvOpRywx7tM84848UKmPoF9XKYmcf4OnFbeBKK0A37ZZa2vgbfeh8SieKVYvhmsiBooUrA1
	y9UFqm5UDH45fb4tHDAVar23TfZfekJqe+EHwk9P2BNfLTV0zN6t1tmKdc0jyR6AhNn9a9NdgD3
	LfWjfMjmZJADpQFxbu9VpIbQwSwT5Gi2fIsg5w/0QPxYnEwCC+8bo6NlsDAmGG67retE9LmRkxw
	gTPNjjIJz5elvyRB926Kda4KWuUjaezi5zIRLmrSIi7Iur1iyYG3mGgO1vuV93hs7Qb/yLw==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115088001cf.3.1796643620226;
        Mon, 07 Dec 2026 03:40:20 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115087531cf.3.1796643619663;
        Mon, 07 Dec 2026 03:40:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm419595066b.30.2026.12.07.03.40.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:40:18 -0800 (PST)
Message-ID: <92d4a506-d4c2-416f-8920-4a0a2f9e3748@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:40:16 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3M0KC3RfmClX
 MN9gnbLVdyICUhPVRvhaTOhKLavyBFsbMCqo5exF78ja032kSeeXABcJ2eDpGPdXpvuIqMVimZe
 8/S9Uxlt01OqNix7ThWIFjOedRwRbP3kamDCj5rV0Asq9wye6i+sgAuhnEDspNjxdvrMV4Y3PfW
 BQJBnIRLbdOovUFZmxayvKx7vVna+afxvHCf/yZQNuJXxW24ixSWt4phAljg6yFuPA2p/uJGSYB
 sOuA492WLEsjzZuvmg0w0kXSzNVdH3s8AdQYh2hjM/krrFqyxdovMpNT35/mP/KwV76zvh97K1+
 GOXit4hb31cdP2AiyXPgUGs+hc9WZfbBk+Wgut9QbJobzEGcRol8Z9nDZFk7jyw53hRjxVvjBIp
 om2XX9Dukyo4Vi34+Jxf4QQKHZ3gklWGxbG7Xlq5tCnWAAxyLijEbwMCAw6Kn3s4VH6Nbvf2qpg
 J7616bDh1PFSVOXgxQA==
X-Proofpoint-ORIG-GUID: smeH4q29mRCU_RkwDZfqSMZ1So_6n32d
X-Proofpoint-GUID: smeH4q29mRCU_RkwDZfqSMZ1So_6n32d
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b169b25 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=4ES7SQQCHAAzjnMDieUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX2vrRTi/JeqMc
 T2GNHBAfvrwm/o31TvrV0RbMSgdELWY7djA6dAuPDWYDF8jVASKHOIxhutCjfWAPP35biG2ppkJ
 emVzaj39yXQlDyTPSfzbCo+dMVRAjJ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sc8180x.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi
> (which should be identical to sc8180x). Tested on a Surface Pro X.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
