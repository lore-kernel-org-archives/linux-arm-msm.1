Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892770;
	b=DIYEeWyTgDNYgeNmzXFrIfHSGky/no9Epx8LAhXqMF4GBMf/t9gY1Iay/t+fGZcTUPWc
	 b9/y9G3TUZvpLx2rSzMHGcTsMGq1xhHY9J3/awI3ln8pFhOdekgFfmQlf703/PPfLiK+I
	 psYCU5EZCc+GfCtuD5osrE4btBEoxQyhXG4dTlPn7pCjzmvRHGsGrBHuEsWUHht3qNJlL
	 7uZtjs4BuR50voBzMcG0R7PO1WM21CBj+CqaWc8PmtvRlD2FgavzFVAH/Lk2MhAPyK/12
	 MaOlCQQ21H+anHKJyxeSVbuvdSwAl2sHD5SeRclvR8Cak9tUiY09wsCo2NJPLcFKcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
	b=UQaWIRoANzH5OkG63Y2CeHGC2Tqoi2zh2QFq2CGM+Q6unn4glMULaF06g3hF6430Re6q
	 Cwux9VGNKhzDYpoNUtVR72EygPw0nD0VL5gTzvKnCgdoclAE33ZXIEGEeg7NHCoyCWAzW
	 o6I2FeRwrycif3VdNtX9phhd+00ZaFCgEfG/9ZUhYvLdnXzD4fRtbhogO686QtbS1Yx8k
	 hq85OWMMyz2YSe+rZVHK36vjz78RI0S9Q4IhvR2FzXDv0fguKTufb0Iix3v6A15+wP+d9
	 Ve7y5Oq222wAtq/ivnRvAETGNgkBD+B+mOT6lo9g2g5APu1JWFC2f2aVon7ODTxVPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAC3606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAC3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6na4S2749071
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=; b=ThyKWZ3jEqs1WTvn
	eRI4T+zq5qV13pYCFUjqi1HOkrirXZVYCHkta6QSRFmIRNv0KUzvSXuCFUwfrI7X
	a7JoPX6PpUjV2kPN/LyzRUvy8E7EkA4aYnzmhoeRbydbeN27N+uno8/LHM210mLp
	GIP0DNf6lgzrtrGMHPdKLp1lMnQB7SpdygGka/5AZx/+Qupf9CVKxem04YZQahmJ
	u84/fHIus1seWpB5HuYd3YAwnhDMvgq+Hu90xoHtHq+eDigaXi3FeHDUzndzmcl4
	e5WgVtWLuD/LXiNWCAY/UI7lxLDU6c3XNhnxUg4V5Ms5WYQenHO1cqh42FkInyjw
	W0Tasw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbce3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so28515485a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892768; x=1797497568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=eI6hLJbSvJLInGdHsv8BD5iEgKKNFnezDkpZkp+sxJQ1ZydCuthzDYO4n8A3DsMBX/
         MK5X7HtsaX3XlB+CwcGkQlWbuax65SvKY1eZmJCDmthyTxaJBEM4BjVYRt879qqocpaM
         ltwfpW5qK8UXxNqAoj3zYUObNHDYmX9nxMiidwe7G4oM7J0Q1/tOqAGhhDMWLXZjdWKD
         fiy58odxd/C3Zp7s6EEA8DxPetvmNui3kspSPTnDxBQgB/eCx6VpDDkHkw7rcWn6OvwT
         YH5Mkg1K/9pCSBJ5CAGc002cBLK7jMysMfThi3/BUP5WC/bPkGGcqKdadbNAi514s2m2
         Fy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892768; x=1797497568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=XYm+qtmbxsqgDrEJ3mnfijCqXmkKkufuQLCDSi2tANSqHDSeLDL2o7ta65oC/Xh5MV
         WQoCEbzE2IjnuHBQjbCDlmmebjJfujihM1ufi8McCKM5yfzAZxfCofa6gAI+jOs2iAQw
         HhCQ2iq8PSlsD1WNnuHdVrbULiaF5xTQDPunIaxq0tzu9NSkRtphjZ0s7YpEu7U22VNL
         OQMh06mfvYLv+PnTJJ7ks6VFM0svgoczMiv7Wp+5scXOBbS3/Pj8ALCCziPZehvofyq1
         0dCc+xK7oW1zfS1cJJx05s8k2x2YRoECyIhD4uX6EHmqGl0c8ICKp84l3K81kX/EjJdP
         xHOQ==
X-Gm-Message-State: APuU4Z8u/fJpK6Pus6D0g8+J1OTxzmk1DvuS3q+2pWEEpt1jR9yu6Dyn
	vvHQsKWgtGmgZC2wBEFw+acr4AuhSNMPEX+nIrKAQ4Rk4vaCF6DJgqyKuXxSlHZPrf/fAn2EE9R
	Ny+cg+gT/ofWxfihjggFfq+hGhCmdoS6PWE6qlstsZfMHqUJnkkp1ICiX3PGpetSYi7DE
X-Gm-Gg: AZFdTZcGugrvOoeBOPSdVEEzX0KNqWHMThz6K81xDVifDhLYAlLMewgo/SceRXGgY+L
	EYRqYWhlRQBCzprGS42LPhbQWVOzHKw7Eu6HaNslrSxkraKk4wW1TD2KCwGGSVgWzIR/WIiLgrM
	Kzu6WrIsSiC4G7sLO9AjBXifHIDVRMwoBCa/eQ+Xy9H34NXLoK8Pgrr+E/KF9WNKpfQzNbQBbkF
	mXgQ9cA2gLjNucPTYzwxs5wLrZldTdGBRgGSPH4hQTRlj7A2qVZFIlWKiUOPmUcNDdts3T2eLL9
	PLyB0Oq8yKBCoRhFWB3e+eMfs/ybZ/b2kpV/v2+LrCBZaKmTIz5cayXrLELATV1+Qn9j1e62wRM
	g41IarpHx5WVKHK7/KhtDwqnBg6AFgWzpbYQjZxzZCFWH3ww5PWb3w7gS7dhp5FDrJNpLuoU=
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199871cf.3.1796892767939;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199691cf.3.1796892767418;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm78596766b.3.2026.12.10.00.52.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:52:46 -0800 (PST)
Message-ID: <0f6b71b6-1090-4cac-8884-461ac5e4756b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:52:44 +0100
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
Subject: Re: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
 <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX/COxfxXHgKlR
 3HhalZJCWSFuynTjxX31KGtzV4TIkpOwgvYp4hMm/7dTx+nheIJKwHOWL+GgbOFoUrWhq3Narzi
 BksHbkuwxC28zxJOBHOj4Q7p/OMMipc=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a6860 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=OP-ERvgGeWBjVY_k52QA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: QktV8nVWTV9g3pG_6hZribq2ngP7U3Vg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX1aYhO+InY8lm
 v8l47xtqGxUjH8H1nhShB7Z/PwtgS4rqUV4PrR4a532TAkbHioptcdW/tatL6JIPMnIWcxqajO9
 +c9iLbHX+nrb+AtDpFWwaZUNSWpUEV46WAyDd2WqgJahr1vDGxwOY16x9KKmiMB9o9xI47xXW3G
 PoJoF0OSYyMvFRu52eYKDWkB+wHzQm/aBG98UCC2qbWVstKNR3KBj/VKL6nr1Lpf7sU+lOBszH6
 QeGcbrhHjA+T6edOvQrSalZIUKu889W25bSZTJr4pnlCR6BWDVQiPCFwIKLiAh85MHpBjIskb+M
 7LoyPmZU72ZzLKT4iI7Jb8Ecubxvg7c11OMbHq2+pBLillcTjJM+j4haxmpPh2yxGiieaTq5Ejb
 EGKf5U90sMDyTPprqRq20qlMcQTxmTZ8eSPfNBMg1x/0miU6zxajwxpaqQutSh5PZlQGa3PNhDH
 6/1j9bpEYAd7dz/RBcw==
X-Proofpoint-ORIG-GUID: QktV8nVWTV9g3pG_6hZribq2ngP7U3Vg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100035

On 12/10/26 5:43 AM, Kathiravan Thirumoorthy wrote:
> IPQ9650 has six PWM channels instead of four. Introduce the device
> data and identify the number of channels based on that.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
