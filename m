Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042340;
	b=376xzBKWd6Axv37x9SS0x5JtuNHzigsyjWXJMII8KXr+UzuIbXgdZFC6NnLrfhSXWmKw
	 64f8nRSMef56KR7rRTKPLJxZjkQH2txmHKEg7Kdp6m96M7vGotgp7dAWG2REk+6MPxdyj
	 bIUraXN4x0/1UiGundIWyCwn+8N4MZXC+/Fm+hcC8azbl/f7BEngZGY2w2UAa2qFcu6HB
	 aJiOWwSMEhdv35WcVCpPwsYwHyOnDXzn7f2wKOraBdGh1URD0ZS+pHZSwWKOgPmAfaGW+
	 6TCP06qXrSWwNvS8J0qtuIvB662L9EPpNXH5F+lS9afdUXMhTEtwzyYt0KeJITQ6fdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
	b=zi2SPoOHbheKZ3D5d96PmsJbUGl5vLjht9jJLeUoPsLugVHxNUw+0bZfO6luEYuqnETD
	 asE8fD7xgToeDH7y2ktamn+m5H6QSjOx2AGV780SiawmIFMea260mHUbl+IWaZDqAN+Ou
	 WmaRBL5XqaEWJtZ1VSuCXv+fchxKRD6osPew37DMN+aakPeMeM9bsurhofQYDuNfBFCer
	 DpjIx6FXVbonSMwQSDAKiw0wlFm6Rs7EM3S2a4lUBNWFrkmv2Vr0kNiTrbR85eokT1RxY
	 13IaI/9FayFVXtrJ5I+s7eiVHXkVNRCOyTojtTYPMhDkxTjvMG41UvQ9FxZtqMIXKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078D5606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQeEHI7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPajDCm2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uqvc2375753
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=; b=RQeEHI7n/YXUfeEn
	cKwAgcfHItRb67AHdVRWr3wADTfuFL5ZO10yuL3bhC4c0H9BGEWtYp31tqnniQ5X
	Ffe0Zb9ddTy9RFSIuD4cQW1X00PKrfybegeB8IuFspnugkz3azC945OBp3rDktTz
	gOaIJDGZWWZ6FgLJf1aSQBXJeUTQ+6u2KibBqJKHGPKVBXYjQBRRo91mR3tV12Js
	SL7bhTZUEm1LLfHlXw5ko9RQWntBLkOlNWfBBhYnJApvUH2Um6IbkBvhLwrDCIx8
	xjvZeADFLG8m9xm6Lmqy+DbL4zt2MOSgYg0NtAuWcMVX7r8XkrFS/vfvKjXifjfo
	wL/rTg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rsna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cabc2086so295197137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042338; x=1796647138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=LPajDCm2fFudH88Slxqw2zkPrPPMBcMtr/XUfUjMZ9pI1rbnAqsnBVDudOVp373Bws
         ZY7VDS7n/0gK8XNi/FrdiDQeUTQHUB//jvWsLYNN0EcX+H/SwJOfCe8x6NO2IXurukyd
         0RE3DTM5G3bGNkzJdjZW5ZXRt4ZW+agnMPcXzXLyX/G8hfwNOV4iTF/lAy6JOkQY5cpi
         iI6qT4+Sr2fNf5n0W8QcG2NaSNiZllf+BrOj4v+kMsh5+rG7vf8Ix5tm3d5f+8fQNWED
         xRF+Pax7iZ6aJh2or0anY/yd4Ck72CTiz4j/aFpEhACEZNp2qEKFjUOiWoN5cDOAHgK0
         BZUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042338; x=1796647138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZ5WWNoim4xBQIWE7rpvl4vXGVP+12gde7oCu177E3A=;
        b=ejWLmeUbYmLJIrtmlJTPAJ6q2ELKElp6wGQp8v8ZurGGiz4//jzSOA2Xw1M7anlhMd
         wvU97ZAVywCiaqyb+XngeEM5QiOfHiZVmtWMHzydzDhGrH5gUbcbEhVb6JiNK+SfIf0p
         IjNol4E9Lbv7Oz8NsC+s+gJFZ0bojbvE4VvmKmmfTI4wMG69KeGqPm03STtk6FqR3MxL
         Kbd404Ch78B2csusjPYA7OlClsB7gDdtyDj0z/aLLjKhyAG3VNBSjEWaEBkhy7CVkukl
         JbtQOZ6ZrBMthWQlYawg7LFaeRycU3r7jAFE9HPtWj/QwcO3RUEYNt+TY9OTlDTNVVCt
         ifbg==
X-Gm-Message-State: APuU4Z/HV4f9ufxD5YYSONZM0edM69BBt7uzpGmox+wnCZ8ebax9kQks
	9gNSQDmeiyi249VN7iBJw0bRxeAuft+THnDl44XSXKtOZORB1kMzQ8XCqN95UBltRCD0MGy7in4
	Hw2QWOFyf+01tuE7Y/Y37JzMe+vPGYZVOZGyv40d+17TNAJ4R00j5w+HHkyoIl+5Upupv
X-Gm-Gg: AZFdTZeEnQkWVWXB6l7PygyBr4MpPjo7+HTh8FIAbKjavDac/RgLaNMJ8NN0hz6iSCF
	rrnEKN+o+Zhtw/qc56N6cKHaLFVRb6XfGMfQpZeEWZeeEgSFEugpzgAxWlBbEqIsR3KiJrpVmYQ
	Czs7H2KkRzHj5o9JBPEhhiw63EASkoUrsrkcqNmhil115Mdd11bc0vt9IKRM3JnjDVG6uPuguJu
	nKhZXDEYM7VPcQ+uxMGKDulFyiIYJ39tXZgcMgXCOS5hpeWcEJTfpXJuIM9IciY57UMyKNCC8n6
	set7RFByVnKMCAKp4eYTfheuQpcb4yaMgQFNmiYanfe+xiwf5UhOpI5GRtziqNuE4/cpk0jM+9J
	V7qJ55mFVC+1rau9XdE+u7qivCC4fPqOdCurcdTngmiT3V5Dwv/7wRFjrqMj8KKneBKhwPbQ=
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284838e0c.1.1796042338459;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr21284804e0c.1.1796042338036;
        Mon, 30 Nov 2026 04:38:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1157214166b.8.2026.11.30.04.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:38:57 -0800 (PST)
Message-ID: <78648eeb-8813-4b81-a736-71c027a0ef88@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:54 +0100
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
Subject: Re: [PATCH V2 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support
 for eMMC via overlay
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-4-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rSHHQfzObedew9xTs6xgVxFlfmFBbOCm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXyQoeXZepu5eU
 RFpnf50UiAgAZLRBRij2ph2OcnJPXZsnkFA79n5sqkYUrxTGXwdQ+aNAeLySxLQDrA4do5k8BB+
 qqQewphi8q4oJAPcQtiIXZEeQHwT6i8=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6e63 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7tiKL81X4lKZbUuvFVQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX4I4ln1+RuRTn
 Jyj1X4PqTUjoAeRM3SMcRmA5D1+Nzs3KP99Ns4a234gQbOMV8c8QogW0zRsMfPdvmhLm7pKTr8n
 87VZT08J6sRbKEx/MLRrAuFr5epnvdsRFhYZi3kU3zzVOlVxzuoJZwn105uPJMzQXhNeigzWSeF
 OJ43HkPvJRqDPmwth1OQTNCmSMCJh8mIBDsV1Eg9QfkO6QFvqMbTulVNBHDdqiKESx3F0vR9b9X
 8dajVSKoYGnpDwR4wXvcWGvHLGvHfnO23gBazYTgmquHWWX+xsLLWNuye1UHR9NolNBt84n7Y8+
 sbFruI5WeH9J49lI5UTZDwz2OtxE3tBXj4AsIkG5qegTroSz7zP2EUIu+VJ2A4GQK8dBOEW3Hm0
 EWwu0YFXmCCISyYW6a8SUFC1vZvZVOn9Nu9bUcOA0Ls/NdnI3EbmrmizTQR0XH/+rO/SVKkZfzy
 nufBiL0PczDB3sDEPsQ==
X-Proofpoint-ORIG-GUID: rSHHQfzObedew9xTs6xgVxFlfmFBbOCm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> Enable the SDHCI controller for eMMC functionality on the lemans EVK
> using a device tree overlay. Configure the corresponding addresse space

typo: 'addresse'

> and resources for eMMC.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

[...]

> +&sdhc {
> +	vmmc-supply = <&vmmc_sdc1>;
> +	vqmmc-supply = <&vqmmc_sdc1>;
> +
> +	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
> +	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
> +
> +	pinctrl-names = "default", "sleep";
> +
> +	supports-cqe;
> +	non-removable;
> +
> +	qcom,dll-config = <0x000F64EC>;

Please use lowercase hex.

Since this value differs between SDHC and eMMC, are there parts
of it that would be constant across platforms and could be pushed
to inside the driver?

Konrad
