Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648444;
	b=Xfj4+0y4onaHXcBUW7aHrGQ28G/mYNzuTioz2KwO+7RlS5wv3Iju0dr6QhqXKha35spd
	 eOsqdsj189nKoYa4lnMQNhktyBEbq1pcptV1A4zXoqR38FuPQ3VspmHYZczlXPyRMBC4P
	 n5DDIms1lj3xsRcwpZryQyOuB+1m3UsmYy6HFJHoqCc3ItllAgdYf5Iu1KHhB13Uj1CGq
	 etzMy7KGXL/OFRjseJN5yKGz+foH1q3Nmx49jBdQXR0538cURl8HfLqze10Mcoy9Gpk0t
	 FcFtZqBed/JgLs6MS+ewuIIYBxWI56XTrlPqnGufOi6lzAnYix5zVK3FfBtqDu+/okA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
	b=iiAkdvjLwpc7Qst/IFevGvlMrwqVEL7Kbm9jiC/BnbM8Ih0I3yhhQXbW2zaVNGZojCyN
	 8bJEOpqpI2krNx7UuhsYvSv9JKQMhI/qhOvaCVxRTsbGVcnorCFrbZ/U2Q31LdW2OlSX+
	 afh2XrtVELaVNg1w9lO7uCRJuZOKeDwM4oaa6fWfohm/okKNe6Y8GKi3PsaKz+sntl0OD
	 5j5r9Axr1Imz/2dIPqSVMwvNrcIeyGtl9ZfDmnOLTZ4czPF+HlyDktCAAH4YoCBrAwZrr
	 +f9YegzIMKNrbWWiTXlKdVLtRFQtHbnuRVdd0TmPLMY8eRvQciSXN+5Xf4O4w3tSrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnxpEAd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HHK/e6cm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B71606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnxpEAd;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHK/e6cm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqA11527210
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=; b=iMnxpEAdYEoFAZpi
	qrbsqERoen8PQAMGkvdeH/ZineZxpJZqxszg1fVZMN7jVzC9O1KcKEvzI8LtdvCP
	invrVL7fhimARgGEDtueN506dDhzjN8JAeX53e4XSTMQ7wOA3/yTlo+CMHNssLq/
	LViVkynYCjaFaQvl845yJ+AN9kkEPZ1ZC0EtFU2clLmwhLf8NTs0gUMcoum/epAL
	Ky4Q/FhwaMQxGK4v2HAHJ/HK6Bi75r0ZzDS0ZdxDFTyo0H6b4IgKMq6TsQPZsXDo
	akq2Gc4QuxZvDtGLuwN5ALmXPRdDVfGHPRPQej4qcvX3vfTDxL+PRb3M0nRvJBZj
	7XcBdA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgknv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:00:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso6444041cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648442; x=1797253242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
        b=HHK/e6cm7b9b8R7WulYYo5aPsDlB0iWAe6lUeGIjMdwH1w/xzzdsyHy9mxz++wwZAL
         xdXgkgC3G9uHYqbrYOFynJ2pIWQk/SF43UXnMU/nv54T7tHY5QIS7SpGPAuzWwfxUj7N
         UFbAPlF62InT1yr5No/mdcxJz/aO/16YBafP+5FeNcVYp0zoSyCmxRVnqEjKE0fDg9X7
         hkbOiljm3h4y6WRP4Xi6OlOnh7r0f5xV1xb8hF8zWBSiNVIxhFOrGnIuU3/C5jrnZ0RO
         W+yMMbVFlp6u4zsuL9ZnJ9FCY1ZmomdGL1Srt6kR4jUf0/kWQtM3CHikAzEuG6tNcvGZ
         w4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648442; x=1797253242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
        b=1OWWoVPln6qeC6+/Aff3+eJdiAhTcCOT/x2Rfo0tUKvgVAwwGHkSTwsw1a+h1WbAkD
         BHTowSxTYTi7T+pxLrnn0k0sxbSQ5ddH7hac6LeTzkLf1GHVraQSYA6RjY0qsybYS8QM
         yWahwfixJImrtAY587HXsCRVAPRamDN8Cjo3+o4eU7vYY5coLrtqlubTxazWNQK8S7sb
         WI0GHG112tdnCHCcpZsYzfB3XXKvaDh7LQBh10rHlmgWLWHGGNN47yzHP3lyNa1QjE77
         OEIWjpRzSRVbs2AXlQ4q4PTnwYtBh0443ZMZnGCNgFCti+OjxovHAvt9qTzkoXAhJHXD
         ZSmA==
X-Gm-Message-State: APuU4Z+WHAzvnm7leTiVnLM6MnvUt/NF6lE4c4EY1Exy4yD4oqFEwXca
	V4MyY2ouM7HnuTQyKeE+xC1tmrScDhJEwRUiHusnQnoSZwg0fFqx2HEZEScj0GDC90V02fyNEeR
	XkmUNawiB1EP5MvpJzifSfRaVre4Z50jgK007iop1gilRBbfC6B94FosAQiAtaAoy5CvZKNmdVu
	ER
X-Gm-Gg: AZFdTZfc7rIbuAPDexZpSG2tFf246NDEE4fFFF1rxbN3n8eQWKF2EDXlVRAKSydeJXb
	5LZZQDTDsaau8WStguVfwZt0beuWNAcyRacpBrZZQmrOiYIswJeGGHiYaKDeOrSMsW8BhCnYWEW
	ifchgricAhlW+Rn7iULxawG99gyBwhpt4cEOsmSVJQUM2MNahwC4kw3Ui//3U73fETMWHFoSKAW
	WUgQPsMP1qzFPwJGCEX//NZuZkSXCV12Sa+sOUaMffuJa3kEAllTqpz6zCsj4COlnxFUp9CCDui
	ieSXtKRFTYMg4p6fb+2ZzT8ijLyU4x6UjfHZ5RChMk/MiVI6ZVnJYQVF17zLEE6ib3QW6RPu1Rm
	SolxzHc8zcN1wuGbo8XyUnYQHBYEt3pEB10ZRiq4GQv9mouIo4rZeiCqEdLKFCMDQlByojw==
X-Received: by 2002:a05:622a:8d05:b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e45ebf6b1mr154815681cf.0.1796648441509;
        Mon, 07 Dec 2026 05:00:41 -0800 (PST)
X-Received: by 2002:a05:622a:8d05:b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e45ebf6b1mr154813791cf.0.1796648440518;
        Mon, 07 Dec 2026 05:00:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm422725766b.18.2026.12.07.05.00.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:00:39 -0800 (PST)
Message-ID: <936415ef-9164-4a51-8237-566f302e8e99@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:00:36 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: lemans: Enable the Inline Crypto
 Engine for SDHC
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261124-enable-ice-sdhc-for-lemans-v2-1-0bfa9ed6b4bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-enable-ice-sdhc-for-lemans-v2-1-0bfa9ed6b4bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX/A9eKRV12jCe
 YKjtChJIjmODxQnX4FrnJPdufB2n/jP2qC2b8fArp210tmtkZoGc9tZhVOmCoBiDM79FXsMiHbM
 f0FwrNLEQhtGs+pWBkoy9TRJ1qOYfcE=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16adfa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qZkeo8UN3jEFniS6j9QA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: mO4ZxpFYIlEagPkooPudgLoitiejD-ze
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX4ehqHckX6t1a
 WhQdITNK2SX0yLhl6NWg1Axt+OrVSTvmrgz8I33eX46B3jGJZMHFXypxQgdvPgcPhA0AcQOSQt/
 X3Zi094iJlFim2xvspGlDAO/cofp+HZcX8Baz8QgrVKgfCrazTrliOmeJB5LZTxQ8MIOwwDBqAZ
 2SUq8QC8BzqJzQ4JNyCBzjDGgPVSe+2zEGjlNjtrpRX2+9rlBVS2XY1CWD4BfupVVD7GqV2Dtaf
 XWz8aR4rUmGiNaxjJe3LBDsHQePtgC7+iBezcRLtSYKNLpF5J28xdE5ftZkuziMkkTSRHZ866R7
 Ol7QcvG3dVMvl6bcRkDZkHGDcNgRaP6UmJ+9mXa/wGnwY2Pf4BdNO1jIMqw9O2N0qMBnnN6G8J3
 E+XH4f6Kyw+j64DXgN0jPh0s7L39xHSsTRJGBJWYNVnfYtl+sZWpTYbhww8CJTyjiJ3H9Juav3r
 4u4XuspabAqvgIr2nVw==
X-Proofpoint-GUID: mO4ZxpFYIlEagPkooPudgLoitiejD-ze
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

On 11/24/26 10:13 AM, Abhinaba Rakshit wrote:
> Add an ICE node to LeMans SoC description and enable it by adding a
> phandle to the SDHC node.
> 
> Signed-off-by: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
> ---
> This patchseries enables Inline Crypto Engine for LeMans platform
> for SDHC storage.
> 
> Testing:
> * dtbs_check.
> * Validated on LeMans-evk with custom Mezzanine board for SDHC support.

Sashiko reports (rightly, at a glance) that the ICE isn't considered
since lemans.dtsi lacks a cqhci region under the MMC controller

Either way, the ICE node itself is correct so..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
