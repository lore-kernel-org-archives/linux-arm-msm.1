Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246468;
	b=IaSJN2Fmi/WDWkW85aZVGb/PBZ8JifIeKGQDpuGqHVG2+WruSbnvVRYaw+RpEEgETQtu
	 BMxWNUS3GLICxUNCsfuFkICBmaMIJGzwhNA0dL0KajX23LQmwQ/WJMPuQL5JSotLS+EjO
	 RaplTR0FlmZSICaLPcFo+1xW+I3N4oGnqL1OYHGp5y11j8Hf//o0zSv6SkoXcOBn7ofXn
	 V9bVY9i1kdj1aLX1nzfcT+iaHT7ozJXQLPeAXxDKWiGB1IbcE3EjE2jRGPE81s9gN+KXZ
	 ucHhh6Xoy2/TIX8yqtaxzCIo/qArq/DQbznRwxNvQpQQZUc0vef5d/POhvrciOahDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
	b=OCyRGGYKFe3ftaZPVymFuc0Ttk7O9KH79mIm+jwdcUMfvwFIn3snh0Xcocs193vQ9Veq
	 sjXQod3vIIs6ALPJ6D/n39kdpu14uEvy5Z7pr0v6fSOpZ3CdyQEIkUokpbJXDUfx92FTG
	 B1lK9Xk6EVaZA2m2WQep5E1171xUCoPKGXg1+1TOQCQMA+u7vnzAJbULnvjXQIfjE72PB
	 h3cncHrj91EEVZExRA+8WBYxSYFcEfpcnCZEburystxDkHwmOLfp8J9bo2wp0eePHuxlQ
	 llDB5YShhKCuMYmwCetLZ//ywQBMv60AU2v+mzlXdmrlSiu+0teGct7TCB9T/4kE9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F27606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F27606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh3q81509833
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=; b=Y0qKcRRjzaMdanqw
	Dhd3XSu3uBiEtibRVVVouCP6XhEVheUbLlcR0Lpc0I96Q/r/MxFEG3K4n8YRGOdW
	WAZQyfozJWx+GOVGp94tOGM21WEH3yDtbIFQb+fc4zL1Bow7XZnzDtUqt0ISRBmZ
	67TIpMZQp7K9ljKAlNJykLoS+x1MKhxUxtz93GdWxab1pAhqUbXk/xUsMwNX/0ee
	2oGZe1arjjFudzG17ZJrlTHkFo1HP+K4bCgUsRHUAA4u1S8xbeCZh8NX7vxdtuIL
	UXXCjPbl7WhbUPyvCcjIySw+d4GDeylxckQZyFBRG1Ymk9+otVMd8uV0Gi/yPFib
	ErPR5A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98887g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so108063137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246467; x=1797851267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=M1pxBGxIoFNdPYA75kyq1BaL7rW1CZ2VTzVXDxDV5ZDl2O2XqNUIqHLL6NKqJiMb7l
         j0yVCdQ6F6xAJFcLe3HA9XWY+5DlaiUoLTEBhxN/c1KpBRuVoskUGYi0LbbHTX7PdM/A
         LodIwuFwwOGvX7CEKESElNyTqKaXEquzccP78xXj+HoG+AxsTvd16Lga/GCD0D7afEFC
         oxRTuWK7+feHeTB06ZZDgH0sqQ7g/1iQPLewYIaouAcfilcv6jnxvPagI/7yOV8DmXvq
         inQWLwAlQmnZ2ra5I270V2i6SkyvsDd0zx7cd44JEJ3e7o4NrfnQdYubpqSJ1Ei9zkgx
         aBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246467; x=1797851267;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=Ze82hazZ0rwVjBV5TZb1rURCE0EEGJ1rPmv4V7DmqXf+9ko4kgvIe+BUQR7c8I/AHD
         RJb79sRUps8VkXPC1SQ8Km8m4366lqWlyVMpSkb+B54BqEZfDMxNRZce5Yfog6N3xP1m
         8ffzgCXTrVRwz0oTBZ+a2VbZQog4tnLN+7bZUqiTHC/LzOQOo8BLpSdcUSvfXs2iEznB
         0z4rehOytAUz7OBYNKyy179tLtA1/cgAVi+hUpVNMwLXtieqjIPdRLJDmA8XgnW4X6P0
         /uOAZqxBcL+84abErqi+JRREnNiRaZgXRNQOeH57ZFdPVGC0ttJmKCDLjoqF6QQ/LhnR
         Q77A==
X-Forwarded-Encrypted: i=1; AL+hErG4HkBXBX8egF2OAA4DMPZfX6zGu4Oyp7SIgt0sdSZBDPtEfkIRv8jj7nb0tKRpbtXzCnRoyw9xBpSwDWTQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHlKWX4Y0cbLTjTH4xHsT/qsPL9l+mbKMKv1GqZLNeG7B8EjYUY
	FVH4/b4E0bVitaDCoKGNQzy6PYb+muitoHhYL9thwFHpl5+VTZ6shVMrsSCzSfkwV4PXF0vj8i6
	ncC6l9Rsgha3ccBWt8aKyryFfIos7axhoMCY5AS9uACqB4jh7RdubfyZqtFL8GOezvUoz
X-Gm-Gg: AZFdTZc7mhnU9j62HOTTHuZ08mcTrfSyesJETzx3+/aKm3AIZGnb1FRfPUh9OoK+QpW
	b3T0s5PDciSkqCmGl41+mHps21UzHn27oHaQEH20+CaQcYP5vD7g4tdVVtjA74y3x/fep4QARJZ
	6Gp3tX5hvx63COOvsVGESWcQO2Jj2Ci5zNGloMUT5m7JxTVK9GGsE127N31F/o1Stx7cMKtG8Ud
	XHfwQ8m2kitOLxjvVVevF81pnhsxT2sQcz6rvCJRiJBYLw88nStKZiq0AzVS9qkEmyO0eGrlZAj
	8I0eQFZ6PR5beT0IgEr1PAfojqv7Pea0SPWX5NCT4K5s2T8jBIC30LzMKxO5P0RqcPaMX+cBkwb
	+eKt6yfTSJtc+JNUJhtuuftEe10H47894ObsV//utcGMPtUks5sygfY8L1mitQpktM5X4TLI=
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273068137.2.1797246466885;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273051137.2.1797246466367;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04ada7sm1881875a12.11.2026.12.14.03.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:45 -0800 (PST)
Message-ID: <ed3328cf-132a-4aaf-bb13-58f8e2cbb931@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:07:43 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in
 cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fce03 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=RMfEcbvsf8JM0JnZggEA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 5HCJAKff_vVmjPDcbL1vVpqeIE4PqMKV
X-Proofpoint-ORIG-GUID: 5HCJAKff_vVmjPDcbL1vVpqeIE4PqMKV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX/Ro7XPDFbKmM
 pMramjQm8Du39xsdh0yCvpTT8vSNTKIQuunKL1exCRg3nvSyvk0S+JjCsp2MnPeNSpKRbmFqkK6
 Y3VBJ+/jB7wXsL9WljdYtoYzmieqCjRsI9rLExjg6/JxDxccWiOLT+z5uFSu24wJl7ZVbToLHO0
 wpn8bBX0/zr9BBdBujXUeo/NOmy16GnKs7P89/VhRldCDCDpvao/cqmDNBjy2qfm6vnBqCHkYAd
 XywK4TVAKl2oLNd1Oa/c0WeSRg//J4D4KSmFWq3350Z8WnyjhgLXIXZN/G4QSj6mXHy3HaTg00J
 KKM7QU8zx9b1xOXN4ENt4gT6xvL9bkwDO3KlfkGO+p48YUXEl4yUJNKYGilLDbomERZaE9xcpIc
 Z62x372fvj+GcVAtXcbgGXeN5d7ypV9htrcM2dVvZnhq7hn/6WqvnNITJqPjncEtYxZJCGUykJv
 F7AXINEN4aYnePW9CtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXyvNLtQjIYdaZ
 Qn+qH5SLV9UWJrwAuSpo4GITYQHtclVN8rfmX/lG8d7oF0buQqfOdPhv2sy+LlLlI/UPC3wf9e8
 MXC3KQxk1IzQPWQD/u5hcsug+nXIDtc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044

On 12/14/26 11:14 AM, Jingyi Sun wrote:
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
> 
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff = 100 MHz,
> uV_high - uV_low = 100,000 uV, and max_volt_scale = 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
> 
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
> 
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reduction)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
