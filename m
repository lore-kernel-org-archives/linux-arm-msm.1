Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728671;
	b=lhD7YnKc9JTD0POQrQK5cUb1wEjy3LqEctkNOUv7nTOemVge7aNRLtF2f2JufJUxv3RB
	 HHYZTol7rZjq08tFpwx8pniLOHT0g5C/qRMW0SHQCYYMdsDVuDraTlYmzaHQL161H9fZ8
	 pgibjlZIUhVrJOU7LjLP42gLU6z3iRAghTW0tlRRGvLQVDsaYVJ0otlPurvEWQdLmwC0i
	 +aYte3XMIhww819EpKKf/rMJExatdlEZc6JN0npv8E0JMcxVyZavm58rPuXFW5vMDKGar
	 H78rD37aA7K5sP0u5JPytqjZFf6ClpS5ayIrHAjKlz9VHe0PhnojLAHSZT0EKc8a2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
	b=2p74wqwGRRv7S1P4RgPtkWJ4rQJhPQL0P58MnVo3jXV7Y9fpCM+gaRQjU7tWeEC4BO88
	 Sn/xKsi3ttJue+9vklbHjoyRStUVNtBbUFzq0qSssg5xEvj2hx6K3Gne7p7sxvJiatP/g
	 yuIM5SW1l6lBIYDVbCUowlnJTdNMTK9517oSHFNEMQFcNKexAQ6n2w6rNFui+hKPLmLM4
	 mDmzT1xGKYD16rmjJQbzIUo3vVSJyh8S7DsLVJ7/sSNyMKh+aaYCaRatcosS3ZT8DhBmD
	 ebu5u7vdr7pXSNkd3me7BudhoBbWwId6C2Sc59nbYb+8IBLectZEO+Z4t+1rdgx9kzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E076606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E076606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMhdMM9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFtBGhzG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887HMZ2872460
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Edv/+5r9SeBqAR4Qcy79WJTM
	7Pd8aSPFN4QkbDf7rV8=; b=EMhdMM9lwXcGiP20YY9n68X23ykrhTCnwCgA2j0l
	VorfqhtLki/QOAE7ttdyYj/t3EqCOW0PRgtATs9BWDtVBsRcYYGrBLM3ehYvuyBo
	ZnFd8vf3ljC8GmjUuzOaou3hVzUxJqTic2nRgev7SH5Fuzq5xQ7kk7txoSWGo/+Z
	UxAj0WL7Rw9G6dgFDlLTiBwnLY5zdDEZOxhX2qfkOSeWH7HbO+LVGoU6QwLn2Qro
	MbnG6d3+QdDZ/m51nN2Oghcbp+ORZ4R6yszc6+FH55VmdjQ2bOfFtp+VPkn6ofan
	NzlQhHgg9XUpmL4Yg4sYolZ+qcUpveJ5WE/gGUdnvK9/9w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8nkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:17:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso3207174241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728669; x=1797333469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=SFtBGhzG+mZcq4poEEW2CM85HZpBhAf6guPi8mIp5dZ2anAhre8HkO4qyePXsctePL
         3wnbETMZ6xZ4eIOdyC8hMSTDxFJBICfvzp/L1FpRnXvq4J0MsAV9gsXAH4fV/WswB01k
         d/Fht9v7S+Yjv2nh2zVpUTKPLa+rYmmK9eNy/VXTUzOn8PyLVeP46y8YAx48tzrDROoo
         gRQIXT/e4a3QmX2/nrHHBtFEMlplPQ48sFOHN2W+ZDGcEFnyrN9UcwHw65u94J02Duv4
         Wnki7iDquxiG/Qojzo+T6V15pHfGdgxOxRHRYE/keDY/V6LV47ArIRvFMMjQ8fxdf2Kc
         ucCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728669; x=1797333469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Edv/+5r9SeBqAR4Qcy79WJTM7Pd8aSPFN4QkbDf7rV8=;
        b=tz1IoyEF3X4HKeOyu7DAzwGyUMmgRvKt3GhMS6sc97Gg1Tp/2WTK8gHkyiraY0zBb+
         k4XbjXfm7ZbBdsRZgDAjm5RYtY2RxvpeFiFFr8u4mtXIbJq2N8icScrWjF25o+b1bn5J
         VP7d35ruaZf3OzN9d//zNlzgynft8HgQu4TxRrZSbnxmEPygXwNmmxrTlOR7ABO6wn1A
         2fRZM7+bqt71Xe63SgYmZq4bnVvJfTHF1vhLPJDMElNint5QFj9tywSi2fybK7/jP0mm
         0a+m1FhSpXXT8WWnYtPAldwNYlKXvJjC9RYLD6W+H/RFP4uJ4LUrdTmsMgE4Zun7w+i0
         CXYA==
X-Forwarded-Encrypted: i=1; AL+hErFQBbc64/t45kI4qIj34DiEVlEU9C6b86hE2RN49tljW3UtVMlf3Dx+qfHzFKRUnwGWM6u3lAFEBItWKPY5@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Qw4mqRERFUzSf9KPbmGKPQAypvOMcRDSSlMorDWRi0ohKkTQ
	nBtpRIh/Cxmj/k4RWKesAIoKmGrrNoOmEWmPhxXQo9UR+b0DdPW9Oi0bKwhTBr0278LcFSFFsrW
	NBAYT6fLqTCpEfLjYGfwcbVKG+TbunFuUKhyKmazip8unThjhrcW5eKFPjeHQJf3wUs7oqnHv2W
	xv
X-Gm-Gg: AZFdTZd3XEmrUdO0gbjIq55XbXDT3huB08q7Ohn3+VJYmoslJtmFcmveR/M55dnrZkv
	HapphNVgBaj5p1uL8oKCWObZ+IitzEovtE+sPPMSGz0YFUe2ZiMrAz0pjaRMH8Gyb3ME5wX1XXl
	/t6XdAK6PMwQGW1cHIdC2ybbzxEjx8ir9dlyGYBjTdkMgslhxWwLp2b7dXljvXHXFhM++L7WDaM
	6u2LvBZ/W/LqdLt298D6DZWbDaq1GA9wPp3zhXVViv9VtJpIFfafbwO8UPMcPmARwr93YhYMk/g
	/MX7UNhWBtZHeoMcBXt+5Da0lro0PIBns7l28bXs6ZrHrZXZLtjWXlQGVEV5CyqmATqgvFCg2Hn
	X4l5PUqtbaYJQFT0GnELItwcO+o8nRZvKw73ZvpkJch6Z50IYMUaiS1UY6I6jEQ==
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664291137.16.1796728668667;
        Tue, 08 Dec 2026 03:17:48 -0800 (PST)
X-Received: by 2002:a05:6102:4186:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db12b328bbmr6664257137.16.1796728667932;
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9990508f8f.19.2026.12.08.03.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:47 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:46 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
Message-ID: <soybdx5x56p254ncegkhzun65k3ydgq4q5uipid4jm7joogzhu@fpbpxk3tfz25>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: pNScNtYYcBLdrvlqhfO360EC6PYKxxNX
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e75d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=vtOBsfQC3umbcw4rDaQA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+GK4b8E7eGWE
 huKk9fYJtIrcrc+6iHckve00hsKFN40Dt3/or98IDwFhIe9h+a7v0p2fWFNukO6RHBUsZ7mmIAN
 CzJR2G5YRDCrOrr1FSYEBIENsf3doUQ=
X-Proofpoint-GUID: pNScNtYYcBLdrvlqhfO360EC6PYKxxNX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxQ3O/FvrLUSG
 LEvOO23tU0dZJwZqnSjJP5xsdpOC9jpEkVlzlDIz+HJQYYcxYsFerZGoEUVLPaenATDkMuH2B6q
 xeBpdkm6p85XpENUPsGpWTC+ippq3Xpj2U4nCCch6wYjJZSvY0ZfX0e3ruZjNvcn87mJcdZLb+q
 Ykv/d8x53YMNP80YymbUj9sZ4F6nWcoxIAtq3QULUghwV1OzgcgCFiTZH8B4lZ0QTimhBlHLCFm
 D+mxshLFgRAOCLRMA5mS2a4bHbFCsy3PT9oNO9dr5fOoNPlkNQe1O6ngNRSV8Q+8GNzxC2ujQw/
 X6XmuNeEofcfVsbr6quQWFvlJKR00ZriRwUu1Kli4YAJvEyJUSirDyDdTndZPG7IW1LSOKDgH1+
 ClT3fXjaSBFKYTgMphSXyJq3eUrTQCp5JqKrhz5zyaR/aPUHDBbSdUhwt5gROgCeNeoi4ZgAXUY
 A3uTJZ0GlULzkGzRMnQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:53, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
